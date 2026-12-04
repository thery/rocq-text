(* lint: signatures of ad hoc code in rocq-text (review, Part C(b)).

   Usage: lint [-rules R1,R2,..] [-list] PATH...   (directories are walked)
   Output: file:line: rule: message        exit status 1 if there are hits.

   The rules are listed in [rule_table] (name, files read, what is matched).
   The Elpi rules work on the AST given by Elpi's own parser (elpi.parser),
   for .elpi files and the lp:{{ }} blocks of .v files; the other rules are
   lexical, line by line.

   A hit is silenced by an annotation in the source, with a reason:
     lint: allow <rule> -- <reason>        (same line or the line before)
     lint: allow-file <rule> -- <reason>   (the whole file)
   in a comment of the language (% Elpi, # shell, (* *) OCaml).  An
   annotation without a reason is itself reported.

   A site that is ad hoc, but whose general fix is not done yet, is marked
     lint: known <id> <rule>                (same line or the line before)
   <id> an entry of KNOWN.md (K1, K2, ..), which says why the site is ad
   hoc and what the general fix is.  These hits are not listed and do not
   fail; a last line counts them per entry. *)

open Elpi_util
open Elpi_parser
module A = Ast

(* ------------------------------------------------------------------ *)
(* files *)

type kind = Elpi | Rocq | OCaml | Shell

let kind_of path =
  let b = Filename.basename path in
  if Filename.check_suffix b ".elpi" then Some Elpi
  else if Filename.check_suffix b ".v" then Some Rocq
  else if Filename.check_suffix b ".ml" then Some OCaml
  else if Filename.check_suffix b ".sh" || b = "Makefile" then Some Shell
  else None

(* the Elpi blocks lp:{{ ... }} of a Rocq file, each as the whole text with
   everything else blanked (newlines kept, so that the lines are the ones of
   the file); the quotations {{ }} inside a block are counted *)
let elpi_blocks_of_rocq text =
  let n = String.length text in
  let blank () = Bytes.map (fun c -> if c = '\n' then '\n' else ' ') (Bytes.of_string text) in
  let at i s = i + String.length s <= n && String.sub text i (String.length s) = s in
  let blocks = ref [] in
  let rec outside i =
    if i >= n then ()
    else if at i "lp:{{" then inside (blank ()) (i + 5) 0
    else outside (i + 1)
  and inside b i depth =
    if i >= n then blocks := Bytes.to_string b :: !blocks
    else if at i "{{" then (Bytes.blit_string text i b i 2; inside b (i + 2) (depth + 1))
    else if at i "}}" then
      (if depth = 0 then (blocks := Bytes.to_string b :: !blocks; outside (i + 2))
       else (Bytes.blit_string text i b i 2; inside b (i + 2) (depth - 1)))
    else (Bytes.set b i text.[i]; inside b (i + 1) depth) in
  outside 0;
  List.rev !blocks

(* all the blocks in one text, for the lexical rules and the annotations *)
let merge_blocks text blocks =
  let b = Bytes.map (fun c -> if c = '\n' then '\n' else ' ') (Bytes.of_string text) in
  List.iter (String.iteri (fun i c -> if c <> ' ' && c <> '\n' then Bytes.set b i c)) blocks;
  Bytes.to_string b

let read_file f =
  let ic = open_in_bin f in
  let s = really_input_string ic (in_channel_length ic) in
  close_in ic; s

let starts_with p s =
  String.length s >= String.length p && String.sub s 0 (String.length p) = p
let contains s sub =
  let n = String.length sub and m = String.length s in
  let rec go i = i + n <= m && (String.sub s i n = sub || go (i + 1)) in go 0

let rec walk acc p =
  if Sys.is_directory p then
    let b = Filename.basename p in
    if b = "_build" || b = ".git" || b = "_opam" || b = "node_modules" then acc
    else
      Array.fold_left (fun acc e -> walk acc (Filename.concat p e)) acc
        (let a = Sys.readdir p in Array.sort compare a; a)
  else match kind_of p with Some k -> (p, k) :: acc | None -> acc

(* ------------------------------------------------------------------ *)
(* hits and annotations *)

type hit = { file : string; line : int; rule : string; msg : string }

let hits : hit list ref = ref []
let report file line rule msg = hits := { file; line; rule; msg } :: !hits

(* annotations of a file: (line, rule) for allow, rule for allow-file;
   (line, rule) -> id for known *)
let annot_re = Str.regexp "lint: *\\(allow\\|allow-file\\) +\\([A-Za-z0-9,]+\\)\\(.*\\)"
let known_re = Str.regexp "lint: *known +\\(K[0-9]+\\) +\\([A-Za-z0-9,]+\\)"

type verdict = Allowed | Known of string | Reported

let annotations file lines =
  let line_allow = Hashtbl.create 7 and file_allow = Hashtbl.create 7
  and line_known = Hashtbl.create 7 in
  Array.iteri (fun i l ->
    match Str.search_forward known_re l 0 with
    | _ ->
      let id = Str.matched_group 1 l in
      List.iter (fun r -> Hashtbl.replace line_known (i + 1, r) id)
        (String.split_on_char ',' (Str.matched_group 2 l))
    | exception Not_found ->
    match Str.search_forward annot_re l 0 with
    | exception Not_found -> ()
    | _ ->
      let what = Str.matched_group 1 l and rs = Str.matched_group 2 l
      and rest = Str.matched_group 3 l in
      let reason = String.trim (Str.global_replace
        (Str.regexp "^[ -:\226\128\148]*\\|\\*)$") "" rest) in
      if reason = "" then
        report file (i + 1) "annotation" "lint annotation without a reason"
      else
        List.iter (fun r ->
          if what = "allow" then Hashtbl.replace line_allow (i + 1, r) ()
          else Hashtbl.replace file_allow r ())
          (String.split_on_char ',' rs)) lines;
  fun line rule ->
    if Hashtbl.mem file_allow rule
       || Hashtbl.mem line_allow (line, rule)
       || Hashtbl.mem line_allow (line - 1, rule) then Allowed
    else match Hashtbl.find_opt line_known (line, rule) with
      | Some id -> Known id
      | None -> match Hashtbl.find_opt line_known (line - 1, rule) with
        | Some id -> Known id
        | None -> Reported

(* ------------------------------------------------------------------ *)
(* Elpi AST helpers *)

module P = Parse.Make (struct
  let versions = Util.StrMap.empty
  let resolver ?cwd:_ ~unit () = unit
  let reader _ = ""            (* accumulated files are not followed *)
  let package_dir ~pkg = pkg
  let plugin ~pkg:_ = None
  let root_of_dir ~dir = dir
end)

let name f = A.Func.show f
let line_of (l : Util.Loc.t) = l.Util.Loc.line

(* the head symbol and arguments of an application *)
let rec call (t : A.Term.t) = match t.A.Term.it with
  | A.Term.App ({ it = A.Term.Const f; _ }, args) -> Some (name f, args)
  | A.Term.Const f -> Some (name f, [])
  | A.Term.Parens t -> call t
  | _ -> None

let string_lit (t : A.Term.t) = match t.A.Term.it with
  | A.Term.CData c when A.cstring.Util.CData.isc c -> Some (A.cstring.Util.CData.cout c)
  | _ -> None

(* every subterm, outermost first *)
let rec iter_sub f (t : A.Term.t) =
  f t;
  match t.A.Term.it with
  | A.Term.App (h, args) -> iter_sub f h; List.iter (iter_sub f) args
  | A.Term.Lam (_, _, _, b) | A.Term.Cast (b, _) | A.Term.Parens b -> iter_sub f b
  | _ -> ()

(* the goals of a clause body: the conjuncts, through the connectives,
   the lambdas (higher-order arguments such as the one of std.map) and the
   spilled goals {p X}; constructors inside data are not goals *)
let rec iter_goals f (t : A.Term.t) =
  match t.A.Term.it with
  | A.Term.Lam (_, _, _, b) | A.Term.Parens b | A.Term.Cast (b, _) -> iter_goals f b
  | _ ->
    match call t with
    | Some (("," | ";" | "if" | "not" | "sigma" | "pi" | "%spill" | "std.do!"), args) ->
      List.iter (iter_goals f) args
    | Some ("=>", [_; g]) -> iter_goals f g
    | Some (_, args) ->
      f t;
      List.iter (fun a -> iter_sub (fun s -> match s.A.Term.it with
        | A.Term.Lam _ -> iter_goals f s
        | _ -> (match spill_of s with Some x -> iter_goals f x | None -> ())) a) args
    | None -> ()

and spill_of t = match call t with
  | Some ("%spill", [x]) -> Some x | _ -> None

(* the variables of a term: capitalised names, and the names bound by a
   lambda inside the clause (lowercase in [x\ ...]) *)
let vars bound t =
  let acc = ref [] in
  iter_sub (fun t -> match t.A.Term.it with
    | A.Term.Const f ->
      let n = name f in
      if (A.Func.is_uvar_name f && not (A.Func.equal f A.Func.dummyname)) || List.mem n bound then acc := n :: !acc
    | _ -> ()) t;
  !acc

let lambda_names t =
  let acc = ref [] in
  iter_sub (fun t -> match t.A.Term.it with
    | A.Term.Lam (f, _, _, _) -> acc := name f :: !acc | _ -> ()) t;
  !acc

(* clause = head args, body *)
let split_clause (t : A.Term.t) =
  match call t with
  | Some (":-", [h; b]) -> h, Some b
  | _ -> t, None

let conjuncts b =
  let rec go t = match call t with
    | Some (",", args) -> List.concat_map go args
    | _ -> [t] in
  go b

type clause = { pred : string; head : A.Term.t list; body : A.Term.t option;
                cloc : Util.Loc.t; whole : A.Term.t }

let clauses_of_file file text =
  let lexbuf = Lexing.from_string text in
  let loc = Util.Loc.initial file in
  let empty = { A.file_name = file; digest = Digest.string ""; deps = []; ast = [] } in
  let prog, errs =
    try let p, e, _ = P.program_from ~loc ~digest:(Digest.string text) lexbuf in p, List.length e
    with _ -> empty, 1 in
  let acc = ref [] in
  (* not a program: a query (Elpi Query lp:{{ ... }}), kept as one body *)
  let prog, errs =
    if errs = 0 then prog, errs
    else match P.query_from ~loc (Lexing.from_string text) with
      | Ok g, _ ->
        acc := [ { pred = "(query)"; head = []; body = Some g; cloc = g.A.Term.loc; whole = g } ];
        empty, 0
      | Error _, _ | exception _ -> prog, errs in
  let decls ds = List.iter (function
    | A.Program.Clause c ->
      let h, b = split_clause c.A.Clause.body in
      (match call h with
       | Some (p, args) ->
         acc := { pred = p; head = args; body = b; cloc = c.A.Clause.loc;
                  whole = c.A.Clause.body } :: !acc
       | None -> ())
    | A.Program.Accumulated _ -> ()
    | _ -> ()) ds in
  decls prog.A.ast;
  List.rev !acc, errs

(* ------------------------------------------------------------------ *)
(* R1: string operations on printed text *)

let base_printers = [ "coq.term->string"; "pp"; "ppf"; "coq.pp->string" ]
let is_base_printer p =
  List.mem p base_printers
  || (let b = match String.rindex_opt p '.' with
        | Some i -> String.sub p (i + 1) (String.length p - i - 1) | None -> p in
      starts_with "write-" b)

(* the string operations: name -> positions of their input arguments *)
let string_ops = [ "rex.match", `All; "rex.replace", `ButLast; "rex.split", `ButLast;
                   "replace-all", `ButLast ]
let inputs op args = match List.assoc_opt op string_ops with
  | Some `All -> args
  | Some `ButLast -> (match List.rev args with _ :: r -> List.rev r | [] -> [])
  | None -> []

(* the variables of a clause holding printed text *)
let tainted printers c =
  let bound = lambda_names c.whole in
  let tv = Hashtbl.create 7 in
  let is_printed_term t =
    List.exists (Hashtbl.mem tv) (vars bound t)
    || (let r = ref false in
        iter_sub (fun s -> match spill_of s with
          | Some x -> (match call x with Some (p, _) when printers p -> r := true | _ -> ())
          | None -> ()) t; !r) in
  (match c.body with
   | None -> ()
   | Some b ->
     let changed = ref true in
     while !changed do
       changed := false;
       iter_goals (fun t -> match call t with
         | Some (p, (_ :: _ as args)) when p <> "," && p <> ";" && p <> "%spill" ->
           let last = List.nth args (List.length args - 1) in
           let ins = List.filteri (fun i _ -> i < List.length args - 1) args in
           if printers p || (p <> "=" && List.exists is_printed_term ins)
              || (p = "=" && List.exists is_printed_term args) then
             List.iter (fun v ->
               if not (Hashtbl.mem tv v) then (Hashtbl.replace tv v (); changed := true))
               (if p = "=" then List.concat_map (vars bound) args else vars bound last)
         | _ -> ()) b
     done);
  is_printed_term

let derived_printers all_clauses =
  (* derived printers: predicates whose output (last head argument) is
     printed text in one of their clauses, one level from the base ones *)
  let derived = Hashtbl.create 17 in
  List.iter (fun (_, cs) -> List.iter (fun c ->
    match List.rev c.head with
    | last :: _ when c.body <> None ->
      let printed = tainted is_base_printer c in
      if printed last && vars [] last <> [] then Hashtbl.replace derived c.pred ()
    | _ -> ()) cs) all_clauses;
  fun p -> is_base_printer p || Hashtbl.mem derived p

let r1 printers all_clauses =
  (* sinks: (pred, arg position) fed to a string operation in a clause *)
  let sinks = Hashtbl.create 17 in
  let seen = Hashtbl.create 17 in
  let hit file t op why =
    let l = line_of t.A.Term.loc in
    if not (Hashtbl.mem seen (file, l)) then begin
      Hashtbl.replace seen (file, l) ();
      report file l "R1" (Printf.sprintf "%s on printed text (%s)" op why) end in
  List.iter (fun (file, cs) -> List.iter (fun c ->
    match c.body with
    | None -> ()
    | Some b ->
      let printed = tainted printers c in
      let hv = List.mapi (fun i a -> i, vars [] a) c.head in
      iter_goals (fun t -> match call t with
        | Some (op, args) when List.mem_assoc op string_ops ->
          let ins = inputs op args in
          if List.exists printed ins then hit file t op "same clause"
          else
            List.iter (fun a -> List.iter (fun v ->
              List.iter (fun (i, hvs) ->
                if List.mem v hvs then
                  Hashtbl.add sinks (c.pred, i) (file, t, op)) hv) (vars [] a)) ins
        | _ -> ()) b) cs) all_clauses;
  (* one call away: a call passes printed text to a sink argument *)
  List.iter (fun (_, cs) -> List.iter (fun c ->
    match c.body with
    | None -> ()
    | Some b ->
      let printed = tainted printers c in
      iter_goals (fun t -> match call t with
        | Some (p, args) ->
          List.iteri (fun i a ->
            if printed a then
              List.iter (fun (f, t, op) ->
                hit f t op (Printf.sprintf "argument %d of %s receives printed text" (i + 1) p))
                (Hashtbl.find_all sinks (p, i))) args
        | None -> ()) b) cs) all_clauses

(* ------------------------------------------------------------------ *)
(* R2, R3, R5, R6: Elpi AST rules within one file *)

let format_markers = [ "{[.]"; "{."; "<details>"; "**["; "[*][*][[]" ]

let r2 file cs = List.iter (fun c -> Option.iter (iter_goals (fun t ->
  match call t with
  | Some (op, args) when starts_with "rex." op ->
    List.iter (iter_sub (fun s -> match string_lit s with
      | Some lit ->
        (match List.find_opt (contains lit) format_markers with
         | Some m -> report file (line_of s.A.Term.loc) "R2"
                       (Printf.sprintf "regexp on generated text (format marker %s)" m)
         | None -> ())
      | None -> ())) args
  | _ -> ())) c.body) cs

let ident_suffix = Str.regexp "^_[a-z]+$"
let qualified = Str.regexp "^[A-Z][A-Za-z0-9_']*\\.[A-Za-z_][A-Za-z0-9_'.]*$" (* lint: allow R7 -- a Rocq name, for R3 *)
let r3 file cs = List.iter (fun c -> Option.iter (iter_sub (fun t ->
  match string_lit t with
  | Some s when Str.string_match ident_suffix s 0 || Str.string_match qualified s 0 ->
    report file (line_of t.A.Term.loc) "R3"
      (Printf.sprintf "Rocq name %S as a literal: recognise the object, not its name" s)
  | _ -> ())) c.body) cs

let r5 file cs = List.iter (fun c -> Option.iter (iter_goals (fun t ->
  match call t with
  | Some ("getenv", _) -> report file (line_of t.A.Term.loc) "R5"
                            "getenv: a hidden input, pass it as an argument or option"
  | _ -> ())) c.body) cs

(* R6: a clause with a cut, later a catch-all clause of the same predicate
   (only variables in its head) whose body takes another path *)
let callees c = match c.body with
  | None -> []
  | Some b ->
    let acc = ref [] in
    iter_goals (fun t -> match call t with
      | Some (p, _) when not (List.mem p ["!"; "="; "is"]) -> acc := p :: !acc
      | _ -> ()) b; !acc
let has_cut c = match c.body with
  | None -> false
  | Some b -> List.exists (fun t -> call t = Some ("!", [])) (conjuncts b)
let is_var t = match t.A.Term.it with
  | A.Term.Const f -> A.Func.is_uvar_name f || A.Func.equal f A.Func.dummyname | _ -> false
(* a head that matches anything: distinct variables only *)
let catch_all head =
  List.for_all is_var head
  && (let ns = List.filter_map (fun t -> match t.A.Term.it with
        | A.Term.Const f when not (A.Func.equal f A.Func.dummyname) -> Some (name f) | _ -> None) head in
      List.length ns = List.length (List.sort_uniq compare ns))
let error_preds = [ "coq.error"; "std.fatal-error"; "fail"; "coq.say"; "halt" ]
let r6 printers file cs =
  let rec go before = function
    | [] -> ()
    | c :: rest ->
      let cut_clauses = List.filter (fun d -> d.pred = c.pred && has_cut d) before in
      if cut_clauses <> [] && c.head <> [] && catch_all c.head && c.body <> None
         && not (List.exists (fun p -> List.mem p error_preds) (callees c)) then begin
        let earlier = List.concat_map callees cut_clauses in
        let other = List.filter (fun p -> p <> c.pred && printers p && not (List.mem p earlier)) (callees c) in
        (* or the same printer under other options: Opt => pp T S *)
        let under_option = ref [] in
        Option.iter (iter_goals (fun _ -> ())) c.body;
        Option.iter (iter_sub (fun t -> match call t with
          | Some ("=>", [_; g]) -> iter_goals (fun t -> match call t with
              | Some (p, _) when printers p -> under_option := ("options => " ^ p) :: !under_option
              | _ -> ()) g
          | _ -> ())) c.body;
        let other = other @ !under_option in
        if other <> [] then
          report file (line_of c.cloc) "R6"
            (Printf.sprintf "catch-all clause of %s after a cut falls back to another printing (%s)"
               c.pred (String.concat ", " (List.sort_uniq compare other)))
      end;
      go (c :: before) rest in
  go [] cs

(* ------------------------------------------------------------------ *)
(* lexical rules: R4 (shell), R7 (all), R8 (OCaml, Elpi) *)

let comment_line kind l =
  let t = String.trim l in
  match kind with
  | Elpi | Rocq -> String.length t > 0 && t.[0] = '%'
  | Shell -> String.length t > 0 && t.[0] = '#'
  | OCaml -> starts_with "(*" t

let found re l = try ignore (Str.search_forward re l 0); true with Not_found -> false
let r4_true = Str.regexp "|| *true"
let r4_null = Str.regexp "> */dev/null +2>&1\\|&> */dev/null"
(* not swallowed: grep (exit status 1 = no match), opam env (an optional
   switch), and a silenced command whose status is tested (if, then, &&) *)
let r4_grep = Str.regexp ".*\\(grep\\|opam env\\)"
let r4_tested = Str.regexp ".*\\(\\bif\\b\\|\\bthen\\b\\|&&\\)"
let r7_re = Str.regexp_string "[A-Za-z_][A-Za-z0-9_" (* lint: allow R7 -- the pattern R7 looks for *)
let r8_fn = Str.regexp "String\\.sub\\|String\\.index_from\\(_opt\\)?\\|substring"
let r8_int = Str.regexp "\\b\\([0-9]+\\)\\b"

let lexical file kind lines =
  Array.iteri (fun i l ->
    let line = i + 1 in
    if not (comment_line kind l) then begin
      if kind = Shell
         && ((found r4_true l && not (Str.string_match r4_grep l 0))
             || (found r4_null l && not (Str.string_match r4_tested l 0))) then
        report file line "R4" "error or output swallowed (|| true, > /dev/null 2>&1)";
      if (try ignore (Str.search_forward r7_re l 0); true with Not_found -> false) then
        report file line "R7" "ASCII-only identifier regexp (rejects α, x₁)";
      if kind <> Shell then
        match Str.search_forward r8_fn l 0 with
        | exception Not_found -> ()
        | p ->
          let rec ints from = match Str.search_forward r8_int l from with
            | exception Not_found -> ()
            | q ->
              let n = int_of_string (Str.matched_group 1 l) in
              if n > 2 then
                report file line "R8"
                  (Printf.sprintf "magic offset %d in a substring operation" n)
              else ints (q + String.length (Str.matched_group 1 l)) in
          ints p
    end) lines

(* ------------------------------------------------------------------ *)

let rule_table = [
  "R1", "Elpi", "rex.* or replace-all on a string printed from a term (coq.term->string, pp, ppf, write-*, or a predicate returning their output), in the same clause or one call away";
  "R2", "Elpi", "a regexp literal with a marker of our own text format ({[.], {., <details>, **[)";
  "R3", "Elpi", "a string literal that is a Rocq name or name suffix (\"_ind\", \"Nat.add\")";
  "R4", "shell", "|| true, or > /dev/null 2>&1 on a command whose status is not tested (grep, opam env excepted)";
  "R5", "Elpi", "getenv (a hidden input)";
  "R6", "Elpi", "a catch-all clause (distinct variables only) after a clause with a cut, that falls back to another printer, or to the same one under other options (Opt => pp T S)";
  "R7", "all", "an ASCII-only identifier regexp [A-Za-z_][A-Za-z0-9_..."; (* lint: allow R7 -- the description of R7 *)
  "R8", "OCaml, Elpi", "an integer literal > 2 in String.sub / String.index_from / substring";
]

let rules_all = List.map (fun (r, _, _) -> r) rule_table

let () =
  let only = ref rules_all and paths = ref [] in
  Arg.parse [ "-rules", Arg.String (fun s -> only := String.split_on_char ',' s),
              "R1,R2,.. the rules to run (default: all)";
              "-list", Arg.Unit (fun () -> List.iter (fun (r, k, d) -> Printf.printf "%s (%s): %s\n" r k d) rule_table; exit 0),
              " the rules" ]
    (fun p -> paths := p :: !paths) "lint [-rules R1,..] PATH...";
  let files = List.rev (List.fold_left walk [] (List.rev !paths)) in
  let files = List.sort compare files in
  let on r = List.mem r !only in
  let elpi = ref [] in
  let allowed = Hashtbl.create 17 in
  List.iter (fun (f, k) ->
    let text = read_file f in
    let blocks = if k = Rocq then elpi_blocks_of_rocq text else [ text ] in
    let text, k = if k = Rocq then merge_blocks text blocks, Elpi else text, k in
    let lines = Array.of_list (String.split_on_char '\n' text) in
    Hashtbl.replace allowed f (annotations f lines);
    lexical f k lines;
    if k = Elpi then begin
      let cs, errs = List.fold_left (fun (cs, errs) b ->
        let cs', e = clauses_of_file f b in cs @ cs', errs + e) ([], 0) blocks in
      if errs > 0 then
        report f 1 "parse" (Printf.sprintf "%d Elpi parse error(s); this file is partly checked"
                              errs);
      elpi := (f, cs) :: !elpi;
      r2 f cs; r3 f cs; r5 f cs
    end) files;
  let elpi = List.rev !elpi in
  let printers = derived_printers elpi in
  r1 printers elpi;
  List.iter (fun (f, cs) -> r6 printers f cs) elpi;
  let verdict h = match Hashtbl.find_opt allowed h.file with
    | Some a -> a h.line h.rule | None -> Reported in
  let hs = List.filter (fun h -> h.rule = "annotation" || h.rule = "parse" || on h.rule) !hits in
  let hs = List.sort_uniq (fun a b -> compare (a.file, a.line, a.rule, a.msg) (b.file, b.line, b.rule, b.msg)) hs in
  let shown = List.filter (fun h -> verdict h = Reported) hs in
  List.iter (fun h -> Printf.printf "%s:%d: %s: %s\n" h.file h.line h.rule h.msg) shown;
  let known = List.filter_map (fun h -> match verdict h with Known id -> Some id | _ -> None) hs in
  if known <> [] then begin
    let ids = List.sort_uniq compare known in
    Printf.printf "known (tools/lint/KNOWN.md): %d hit(s): %s\n" (List.length known)
      (String.concat ", " (List.map (fun id ->
         Printf.sprintf "%s %d" id (List.length (List.filter (( = ) id) known))) ids))
  end;
  exit (if shown = [] then 0 else 1)

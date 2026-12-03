(* Tests of textformat: the writer of a document, the role tags, the
   justification, fresh names, tactic names; the reader, the marks of a
   checked text, the parts of a text and the strings of the Typst writer.
   rocq c -Q ../lexicon Lexicon -Q . TextFormat check.v *)
From elpi Require Import elpi.
From Lexicon Extra Dependency "lexicon.elpi" as lex_core.
From TextFormat Extra Dependency "header.elpi" as pt_header.
From TextFormat Extra Dependency "document.elpi" as pt_document.
From TextFormat Extra Dependency "ident-table.elpi" as pt_ident_table.
From TextFormat Extra Dependency "ident.elpi" as pt_ident.
From TextFormat Extra Dependency "formulas.elpi" as pt_formulas.
From TextFormat Extra Dependency "tree.elpi" as pt_tree.
From TextFormat Extra Dependency "nodes.elpi" as pt_nodes.
From TextFormat Extra Dependency "names.elpi" as pt_names.
From TextFormat Extra Dependency "tactics.elpi" as pt_tactics.

Elpi Command textformat_check.
Elpi Accumulate File lex_core pt_header pt_document pt_ident_table pt_ident pt_formulas pt_names pt_tactics.
Elpi Accumulate lp:{{
  pred expect i:string, i:string, i:string.
  expect What Got Wanted :- if (Got = Wanted) (coq.say What ": ok")
    (coq.error What "gives" Got "expected" Wanted).
  main [] :-
    textformat.formula rhyp "A /\\ B" F, expect "formula" F "`A /\\ B`{.hyp}",
    textformat.role-tag R "claim", !, expect "tag claim" {std.any->string R} "rclaim",
    % lint: allow R3 -- test data: a name in a justification
    textformat.justification-name "Nat.add_comm" JN, expect "justification name" JN "*Nat.add_comm*{.just}",
    (textformat.is-justification "*by lia*", ! ; coq.error "is-justification" "*by lia*"),
    textformat.step-number "" 2 SN1, expect "step number 2" SN1 "2",
    textformat.step-number "2.1" 3 SN2, expect "step number 2.1.3" SN2 "2.1.3",
    textformat.field-value [textformat.field "scope" "Z"] "scope" FV1, expect "field scope" FV1 "Z",
    textformat.field-value [textformat.field "scope" "Z"] "by" FV2, expect "no field by" FV2 "",
    textformat.header-lang [textformat.field "lang" "fr"] HL1, expect "lang fr" HL1 "fr",
    textformat.header-lang [] HL2, expect "no lang" HL2 "en",
    textformat.fresh-name ["h", "h0"] "h" N1, expect "fresh h" N1 "h1",
    textformat.fresh-name ["h"] "x" N2, expect "fresh x" N2 "x",
    % identifiers follow Rocq's lexer (ident.elpi): Unicode letters and
    % subscripts are in, symbols out
    % lint: allow R3 -- test data: a qualified identifier
    (textformat.is-ident "α₁", textformat.is-qualid "Nat.x'", coq.say "identifier α₁: ok" ;
     coq.error "α₁ and Nat.x' are identifiers"),
    (not (textformat.is-ident "∀"), not (textformat.is-ident "x≤y"), not (textformat.is-ident "₁x"),
     coq.say "no identifier ∀, x≤y, ₁x: ok" ; coq.error "∀, x≤y and ₁x are no identifiers"),
    textformat.formula-name " (α₁) ≤ 1" (some FN) FR, expect "formula name α₁" FN "α₁", expect "after the name" FR " ≤ 1",
    textformat.char-prefix "αβγ" 2 CP, expect "two characters" CP "αβ",
    textformat.unknown-tactics ["lia", "omega"] U, expect "unknown tactics" {std.any->string U} "[omega]",
    textformat.lang-fields "fr" LF, textformat.lang-fields "en" LE,
    textformat.by-field ["tauto", "lia"] By,
    std.append [textformat.field "require" "From Stdlib Require Import Lia." | LF] [By] Fields,
    D = textformat.document Fields "and_swap" textformat.unplaced
          "Let `A B : Prop`{.var}. We prove `A /\\ B -> B /\\ A`{.claim}."
          [textformat.step textformat.unplaced "Assume `A /\\ B`{.hyp} (h)."
             [textformat.step textformat.unplaced "We have `B /\\ A`{.claim} *by tauto*." []],
           textformat.step textformat.unplaced "We have proved `A /\\ B -> B /\\ A`{.claim}." []],
    textformat.write-document D T,
    expect "lang en" {std.any->string LE} "[]",
    expect "document" T {std.string.concat "\n" [
      "---",
      "require: From Stdlib Require Import Lia.",
      "lang: fr",
      "by: tauto | lia",
      "---",
      "",
      "# and_swap",
      "",
      "Let `A B : Prop`{.var}. We prove `A /\\ B -> B /\\ A`{.claim}.",
      "",
      "- Assume `A /\\ B`{.hyp} (h).",
      "  - We have `B /\\ A`{.claim} *by tauto*.",
      "- We have proved `A /\\ B -> B /\\ A`{.claim}.",
      ""]},
    % a step with a closing paragraph, after its sub-steps
    DC = textformat.document [] "and_swap" textformat.unplaced "We prove `B /\\ A`{.claim}."
          [textformat.closed-step textformat.unplaced "Assume `A /\\ B`{.hyp} (h)."
             [textformat.step textformat.unplaced "By *h*{.just} we have `A`{.claim}." []]
             "So we have `B /\\ A`{.claim}."],
    textformat.write-document DC TC,
    expect "closing paragraph" TC {std.string.concat "\n" [
      "---", "---", "", "# and_swap", "", "We prove `B /\\ A`{.claim}.", "",
      "- Assume `A /\\ B`{.hyp} (h).",
      "  - By *h*{.just} we have `A`{.claim}.",
      "",
      "  So we have `B /\\ A`{.claim}.",
      ""]}.
}}.
Elpi textformat_check.

(* The reader, the marks of a checked text, the Typst writer. *)
From TextFormat Extra Dependency "checked.elpi" as pt_checked.
From TextFormat Extra Dependency "maths-table.elpi" as pt_maths_table.
From TextFormat Extra Dependency "maths.elpi" as pt_maths.
From TextFormat Extra Dependency "maths-typst.elpi" as pt_maths_typst.
From TextFormat Extra Dependency "links.elpi" as pt_links.
From TextFormat Extra Dependency "typst.elpi" as pt_typst.
From Lexicon Extra Dependency "lang_en.elpi" as lex_en.
From Lexicon Extra Dependency "lang_fr.elpi" as lex_fr.

Elpi Command textformat_check_typst.
Elpi Accumulate File lex_core lex_en lex_fr pt_header pt_document pt_ident_table pt_ident pt_formulas pt_tree pt_nodes pt_checked
  pt_maths_table pt_maths pt_maths_typst pt_links pt_typst.
Elpi Accumulate lp:{{
  pred expect i:string, i:string, i:string.
  expect What Got Wanted :- if (Got = Wanted) (coq.say What ": ok")
    (coq.error What "gives" Got "expected" Wanted).
  pred expect-term i:string, i:A, i:A.
  expect-term What Got Wanted :- if (Got = Wanted) (coq.say What ": ok")
    (coq.error What "gives" {std.any->string Got} "expected" {std.any->string Wanted}).
  main [] :-
    textformat.split-checked "🔶 **[2.1]** We have `C`{.claim}. <details><summary>not proved: C</summary></details>" C1 R1,
    expect-term "checked" C1 (textformat.checked "todo" (some "2.1") (some "not proved: C")),
    expect "checked text" R1 "We have `C`{.claim}.",
    (textformat.split-checked "We have `C`{.claim}." _ _, coq.error "a text that is not checked" ; true),
    textformat.text-parts "From `A`{.fact} (i) we deduce `B \\/ A`{.claim} *by or_intror*, `x` (y z)." Ps,
    expect-term "parts" Ps [textformat.plain "From ", textformat.formula-part "fact" "A" (some "i"),
      textformat.plain " we deduce ",
      textformat.formula-part "claim" "B \\/ A" none, textformat.plain " ", textformat.by-part "or_intror",
      textformat.plain ", ", textformat.formula-part "" "x" none, textformat.plain " (y z)."],
    % a name after any number of spaces; a class that is no role's tag is
    % a class all the same; a backtick with no other after it is text
    textformat.text-parts "Assume `A`{.hyp}  (h) and `B`{.Hyp}(k), `C" Ps2,
    expect-term "parts" Ps2 [textformat.plain "Assume ", textformat.formula-part "hyp" "A" (some "h"),
      textformat.plain " and ", textformat.formula-part "Hyp" "B" (some "k"),
      textformat.plain ", `C"],
    textformat.typst-string "a \\ \"b\"" TS, expect "typst string" TS "\"a \\\\ \\\"b\\\"\"".
}}.
Elpi textformat_check_typst.

(* The tree (tree.elpi, nodes.elpi): the two syntaxes, structured (list
   items, the closing paragraph) and free (spans [ ... ]{.p}, divs ::: p),
   mixed; the justifications *X*{.just}; the remarks; each error of the
   reader, at its node and its line. *)
Elpi Command textformat_check_tree.
Elpi Accumulate File lex_core pt_header pt_document pt_ident_table pt_ident pt_formulas pt_tree pt_nodes.
Elpi Accumulate lp:{{
  pred expect-term i:string, i:A, i:A.
  expect-term What Got Wanted :- if (Got = Wanted) (coq.say What ": ok")
    (coq.error What "gives" {std.any->string Got} "expected" {std.any->string Wanted}).

  % [tree-of Lines Top]: the top node of the text of Lines (a title first)
  pred tree-of i:list string, o:textformat.node.
  tree-of Lines Top :- textformat.lines-tree ["# t", "" | Lines] (textformat.proof-text _ _ Top).

  % [shape Id N Shape]: the nodes of the proof in N, numbered from Id,
  % each "Id: its conclusions" (remarks left out)
  pred shape i:string, i:textformat.node, o:list string.
  shape Id N [S | Ss] :-
    textformat.node-parts N Ps, textformat.claim-parts Ps Cs,
    std.map Cs textformat.part-text Ts, std.string.concat ", " Ts T,
    S is Id ^ ": " ^ T,
    textformat.node-children Id N Children,
    std.map Children (c\ s\ sigma I M\ c = pr I M, shape I M s) Sss, std.flatten Sss Ss.

  % [errors-of Lines Es]: the errors of the text of Lines, "Id line key"
  % (the lines of Lines numbered from 1, as in the messages)
  pred errors-of i:list string, o:list string.
  errors-of Lines Es :-
    tree-of Lines Top, textformat.tree-errors Top Errors,
    std.map Errors (e\ s\ sigma I L K As\ e = textformat.node-error I L (textformat.text-error K As),
      s is I ^ " " ^ {std.any->string {calc (L - 1)} } ^ " " ^ K) Es.

  main [] :-
    % structured: the closing paragraph belongs to the item
    tree-of ["Let `E : Set`{.var}. Assume `P`{.hyp} (h). We prove `P /\\ P`{.claim}.", "",
      "- Let `x : E`{.var}; assume `Q x`{.hyp} (h1).",
      "  - By *h*{.just} we have `P`{.claim}.",
      "  - By *h1*{.just} we have `Q x`{.claim} (q).",
      "",
      "  So by *q*{.just} and *Nat.add_comm*{.just}, we have `P /\\ Q x`{.claim}.",
      "- Hence `P /\\ P`{.claim}."] T1,
    shape "0" T1 S1,
    expect-term "structured, closing paragraph" S1
      ["0: P /\\ P", "1: P /\\ Q x", "1.1: P", "1.2: Q x", "2: P /\\ P"],
    textformat.node-children "0" T1 [pr _ N1 | _], textformat.node-parts N1 Ps1,
    % lint: allow R3 -- test data: a name in a justification
    textformat.justification-names Ps1 J1, expect-term "justifications" J1 ["q", "Nat.add_comm"],
    textformat.hypothesis-names Ps1 H1, expect-term "hypotheses" H1 ["h1"],
    textformat.variable-names Ps1 V1, expect-term "variables" V1 ["x"],
    textformat.node-children "1" N1 [_, pr _ N12], textformat.node-name "1.2" {textformat.node-parts N12} Nm,
    expect-term "node name" Nm "q",
    textformat.node-name "1.1" [] Auto, expect-term "auto name" Auto "c1_1",
    errors-of ["Let `E : Set`{.var}. Assume `P`{.hyp} (h). We prove `P /\\ P`{.claim}.", "",
      "- Let `x : E`{.var}; assume `Q x`{.hyp} (h1).",
      "  - By *h*{.just} we have `P`{.claim}.",
      "",
      "  So by *h1*{.just}, *c1_1*{.just} we have `P /\\ Q x`{.claim}."] E1,
    expect-term "no error" E1 [],
    % free: spans nest, a part goes to the innermost span; a ] inside a
    % formula, and a pair of brackets with no class, are text
    tree-of ["Let `x y z t : Prop`{.var}. If `x -> z`{.hyp} and `y -> t`{.hyp} then `(x /\\ y) -> (z /\\ t)`{.claim}.", "",
      "[Suppose `x /\\ y`{.hyp}. [[We have `x`{.claim}]{.p}, so by `x -> z`{.fact}",
      "we get `z`{.claim}.]{.p} [[We have `y`{.claim}]{.p}, so by `y -> t`{.fact}",
      "we get `t`{.claim} [as said].]{.p} Altogether we have `z /\\ t`{.claim}.]{.p}"] T2,
    shape "0" T2 S2,
    expect-term "free" S2 ["0: (x /\\ y) -> (z /\\ t)", "1: z /\\ t", "1.1: z", "1.1.1: x", "1.2: t", "1.2.1: y"],
    textformat.numbered-subnodes "0" T2 [pr _ (textformat.node O2 P2 M2 _ _)],
    expect-term "a span: its lines and its mark" (triple O2 P2 M2)
      (triple textformat.bracketed (textformat.lines 4 6) (textformat.spot 4 1)),
    tree-of ["We prove `[1] = [1]`{.claim}: [by *eq_refl*{.just}, `[1] = [1]`{.claim}]{.p}."] T3,
    shape "0" T3 S3, expect-term "brackets in a formula" S3 ["0: [1] = [1]", "1: [1] = [1]"],
    % mixed: a list item holds a span; a div is a node of several paragraphs
    tree-of ["We prove `z`{.claim}.", "",
      "- [We have `x`{.claim}]{.p}, so by `x -> z`{.fact} we get `z`{.claim}.",
      "",
      "::: p",
      "Assume `y`{.hyp} (k).",
      "",
      "We have `y`{.claim} *by k*.",
      ":::"] T4,
    shape "0" T4 S4, expect-term "mixed, div" S4 ["0: z", "1: z", "1.1: x", "2: y"],
    textformat.node-children "0" T4 [_, pr _ N4], textformat.node-parts N4 Ps4,
    textformat.justification-names Ps4 J4, expect-term "the transition form *by X*" J4 ["k"],
    % a justification of several words (a declared word: CypJustification),
    % its blanks collapsed
    textformat.text-parts "By *mean  value\tinequality*{.just} and *by  Rolle theorem *, *h*{.just}." Ps7,
    textformat.justification-names Ps7 J7,
    expect-term "words" J7 ["mean value inequality", "Rolle theorem", "h"],
    (std.forall J7 textformat.is-word, coq.say "words: ok" ; coq.error "not words"),
    (if (textformat.is-word "a+b" ; textformat.is-word "a  b" ; textformat.is-word " a")
       (coq.error "a word") (coq.say "not words: ok")),
    % a remark: an item with no tag, shown, not a node; its sub-items are
    % those of the node around it
    tree-of ["We prove `A`{.claim}.", "",
      "- A remark, with `x` untagged and *emphasis*.",
      "  - We have `A`{.claim}."] T5,
    shape "0" T5 S5, expect-term "remark" S5 ["0: A", "1.1: A"],
    textformat.numbered-subnodes "0" T5 [pr _ R5],
    (textformat.is-remark R5, coq.say "is a remark: ok" ; coq.error "not a remark"),
    % the errors, at their nodes and lines
    errors-of ["Let `x : nat`{.var}. We prove `x = x`{.clam}."] Ea,
    expect-term "unknown class, no conclusion" Ea ["0 1 unknown-class", "0 1 statement-no-conclusion"],
    errors-of ["We prove `A`{.claim}.", "",
      "- Assume `A`{.hyp} (k).",
      "  - We have `A`{.claim} *by k*.",
      "- We have `A`{.claim} and `B`{.claim}, *by k*.",
      "- Assume `B`{.hyp} (k). By *m*{.just}, *a+b*{.just} and *x*{.jsut} we have `A`{.claim}.",
      "  - Assume `C`{.hyp} (k). We have `A`{.claim}."] Eb,
    expect-term "node errors" Eb ["1 3 no-conclusion", "2 5 two-conclusions", "2 5 out-of-scope",
      "3 6 not-a-name", "3 6 unknown-class", "3.1 7 name-twice"],
    errors-of ["We prove `A`{.claim} here ]{.p}, there [`]`]{.x}, and [open.", "",
      ":::", "::: p", "We have `A`{.claim}.", "", "::: q", "We have `A`{.claim}."] Ec,
    expect-term "reader errors" Ec ["0 1 unopened-span", "0 1 unknown-class",
      "0 3 unopened-div", "1 4 unclosed-div", "1.1 7 unknown-class", "1.1 7 unclosed-div"],
    % a [ that no ]{.p} closes is text (intervals in prose), not an error
    errors-of ["We have `A`{.claim} on [0, 1) and [2, 3), [x [y]."] Ed,
    expect-term "brackets in prose" Ed [],
    tree-of ["We have `A`{.claim} on [0, 1), and [[we have `B`{.claim}]{.p}."] T6,
    shape "0" T6 S6, expect-term "a span after an open bracket" S6 ["0: A", "1: B"].
}}.
Elpi textformat_check_tree.

(* The links (links.elpi): a name given to a formula is a label, its uses
   (after a fact, in the text, in a justification) link to it, in its
   scope only; a word of the lexicon ("the") is never a name; a lemma of
   the corelib links to its documentation, a tactic does not; the
   legend, in the language of the text. *)
Elpi Command textformat_check_links.
Elpi Accumulate File lex_core lex_en lex_fr pt_header pt_document pt_ident_table pt_ident pt_formulas pt_tree pt_nodes pt_checked
  pt_maths_table pt_maths pt_maths_typst pt_links pt_typst.
Elpi Accumulate lp:{{
  % [expect-in What Text Part]: Part is in Text (Part read as a regexp
  % of rex: its dots match any character)
  pred expect-in i:string, i:string, i:string.
  expect-in What Text Part :-
    % lint: allow R1 -- a test: the written text contains the expected part
    if (rex.split Part Text [_, _ | _]) (coq.say What ": ok")
      (coq.error What ": no" Part "in" Text).
  pred expect-not-in i:string, i:string, i:string.
  expect-not-in What Text Part :-
    % lint: allow R1 -- a test: the written text does not contain the part
    if (rex.split Part Text [_, _ | _]) (coq.error What ":" Part "in" Text)
      (coq.say What ": ok").
  main [] :-
    U = textformat.unplaced,
    D = textformat.document [] "links" U
      "Let `A : Prop`{.var}. Assume `A`{.hyp} (a) and `A`{.hyp} (the). We prove `A /\\ A`{.claim}."
      [textformat.step U "We have `A`{.claim} (P1) *by a*."
         [textformat.step U "Assume `A`{.hyp} (h). By h and the we have `A`{.claim}." []],
       textformat.step U "Applying conj to P1 and h, we have `A /\\ A`{.claim} *by Corelib.Init.Logic.conj*." [],
       textformat.step U "From `A`{.fact} (a) we have `A`{.claim} *by tauto*." []],
    textformat.write-typst-in textformat.code D T,
    expect-in "label of a name of the statement" T "#name(\"a\", label: \"statement:a\")",
    expect-in "label of a name of a step" T "#name(\"P1\", label: \"1:P1\")",
    expect-in "justification by a name" T "#just(\"a\", target: \"statement:a\")",
    expect-in "name in the text" T " By \"#named(\"h\", \"1.1:h\")",
    expect-not-in "a word of the lexicon" T "#named(\"the\"",
    expect-in "name of an earlier step" T "#named(\"P1\", \"1:P1\")",
    expect-in "name out of its scope" T "#\" and h, we have \"",
    expect-in "lemma in the text" T
      "#cited(\"conj\", \"https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj\")",
    expect-in "justification by a lemma" T
      "#just(\"Corelib.Init.Logic.conj\", url: \"https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj\")",
    expect-in "name after a fact" T "#name(\"a\", target: \"statement:a\")",
    expect-in "a tactic" T "#just(\"tauto\")",
    expect-in "legend" T
      "#legend(((\"var\", \"variable\"), (\"hyp\", \"hypothesis\"), (\"claim\", \"claim\"), (\"fact\", \"fact\"), (\"just\", \"justification\"),))",
    textformat.legend-typst "fr" tt ff LegendFr,
    expect-in "legend in French, checked" LegendFr "(\"hyp\", \"hypothèse\")",
    expect-in "legend of the statuses" LegendFr "statuses: ((\"ok\", \"prouvé\")".
}}.
Elpi textformat_check_links.

(* The Typst writer on a tree (typst.elpi): a checked free text, its
   spans (node) with their marks inline, cyp's messages in the order of
   the nodes, each with the status of its node (todo before ko here); a
   checked list item, its closing paragraph after its sub-item. *)
Elpi Command textformat_check_typst_tree.
Elpi Accumulate File lex_core lex_en pt_header pt_document pt_ident_table pt_ident pt_formulas pt_tree pt_nodes pt_checked
  pt_maths_table pt_maths pt_maths_typst pt_links pt_typst.
Elpi Accumulate lp:{{
  pred expect-in i:string, i:string, i:string.
  expect-in What Text Part :-
    % lint: allow R1 -- a test: the written text contains the expected part
    if (rex.split Part Text [_, _ | _]) (coq.say What ": ok")
      (coq.error What ": no" Part "in" Text).
  main [] :-
    rex.split "\n" {std.string.concat "\n" [
      "# free", "",
      % lint: allow R2 -- test input: a checked text read by the reader
      "✅ Let `A : Prop`{.var}. Assume `A`{.hyp} (a). We prove `A`{.claim}.", "",
      % lint: allow R2 -- test input: a checked text read by the reader
      "[🔶 **[1]** We have `A`{.claim} (P)]{.p} and [❌ by *P*{.just} `A`{.claim}]{.p}.", "",
      % lint: allow R2 -- test input: a checked text read by the reader
      "<details><summary>left: A</summary></details>", "",
      % lint: allow R2 -- test input: a checked text read by the reader
      "<details><summary>not proved: A</summary></details>", "",
      % lint: allow R2 -- test input: a checked text read by the reader
      "- ✅ Assume `A`{.hyp} (b).", "  - ✅ We have `A`{.claim}.", "",
      % lint: allow R2 -- test input: a checked text read by the reader
      "  Hence `A`{.claim}."]} Lines,
    textformat.lines-tree Lines T,
    textformat.write-typst-tree textformat.code T Text,
    expect-in "statement, checked" Text "), status: \"ok\")",
    expect-in "a span, its mark inline" Text "#node(\"1\").#mark(\"todo\", conditions: \"1\")#\"We have \"",
    expect-in "the name of a span's conclusion, after it" Text "#just(\"P\", target: \"1:P\")",
    expect-in "the first message, of the first node" Text "message(\"todo\", \"left: A\"),",
    expect-in "the second message, of the second node" Text "message(\"ko\", \"not proved: A\"),",
    expect-in "the closing paragraph after the sub-item" Text
      "We have \"#claim(\"A\")#\".\"., (), status: \"ok\"),\n      )),\n      paragraph.#\"Hence \"".
}}.
Elpi textformat_check_typst_tree.

(* An open goal of a proof in progress, `G`{.goal}: the conclusion of its
   node (claim-parts, the name of the node), a goal node (is-goal-node),
   written #goal by the Typst writer, and the legend has its entry only in
   a text with a goal.  The fixed justifications, match and induction,
   are no tactics. *)
Elpi Command textformat_check_goals.
Elpi Accumulate File lex_core lex_en pt_header pt_document pt_ident_table pt_ident pt_formulas pt_tree pt_nodes pt_checked
  pt_tactics pt_maths_table pt_maths pt_maths_typst pt_links pt_typst.
Elpi Accumulate lp:{{
  pred expect-in i:string, i:string, i:string.
  expect-in What Text Part :-
    % lint: allow R1 -- a test: the written text contains the expected part
    if (rex.split Part Text [_, _ | _]) (coq.say What ": ok")
      (coq.error What ": no" Part "in" Text).
  main [] :-
    textformat.role-tag R "goal", !,
    (R = rgoal, coq.say "tag goal: ok" ; coq.error "tag goal gives" R),
    rex.split "\n" {std.string.concat "\n" [
      "# partial", "",
      % lint: allow R2 -- test input: a text read by the reader
      "Let `A : Prop`{.var}. Assume `A`{.hyp} (a). We prove `A /\\ A`{.claim}.", "",
      % lint: allow R2 -- test input: a text read by the reader
      "- Prove `A`{.goal} (g).",
      % lint: allow R2 -- test input: a text read by the reader
      "- By *g*{.just} we have `A /\\ A`{.claim}."]} Lines,
    textformat.lines-tree Lines T,
    T = textformat.proof-text _ _ Top,
    textformat.all-nodes "0" Top [_, pr "1" N1, pr "2" N2],
    (textformat.is-goal-node N1, coq.say "goal node: ok" ; coq.error "node 1 is no goal node"),
    (textformat.is-goal-node N2, coq.error "node 2 is a goal node" ; coq.say "claim node: ok"),
    textformat.node-parts N1 Ps1, textformat.node-name "1" Ps1 Name1,
    (Name1 = "g", coq.say "name of a goal node: ok" ; coq.error "name of node 1:" Name1),
    textformat.tree-errors Top Errors,
    (Errors = [], coq.say "a goal is a conclusion, no error: ok" ; coq.error "errors:" Errors),
    textformat.write-typst-tree textformat.code T Text,
    expect-in "the goal, #goal" Text "#\"Prove \"#goal(\"A\")",
    expect-in "the legend of a text with a goal" Text "(\"goal\", \"open goal\")",
    textformat.legend-typst "en" ff ff Legend,
    (rex.match ".*goal" Legend, coq.error "a legend without goals lists goal" ; coq.say "no goal in the legend of a text without one: ok"),
    (textformat.method "match", textformat.method "induction", not (textformat.tactic "match"),
     not (textformat.tactic "induction"), coq.say "fixed justifications: ok" ;
     coq.error "match and induction are fixed justifications, no tactics").
}}.
Elpi textformat_check_goals.

(* A lemma of the stdlib, in a module (Nat) of its file (PeanoNat) *)
From Stdlib Require Import Arith.
Elpi Command textformat_check_stdlib_links.
Elpi Accumulate File lex_core pt_ident_table pt_ident pt_links.
Elpi Accumulate lp:{{
  main [] :-
    textformat.text-pieces "α₁ ≤ β by h4, ∀x" TP,
    if (TP = [textformat.word "α₁", textformat.other " ", textformat.other "≤", textformat.other " ", textformat.word "β", textformat.other " ", textformat.word "by", textformat.other " ", textformat.word "h4", textformat.other ", ", textformat.other "∀x"])
      (coq.say "words of a text: ok") (coq.error "words of a text:" TP),
    % lint: allow R3 -- test data: the name whose documentation link is tested
    textformat.documentation-url "Nat.lt_eq_cases" Url,
    if (Url = "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.lt_eq_cases")
      (coq.say "documentation of Nat.lt_eq_cases: ok")
      (coq.error "documentation of Nat.lt_eq_cases:" Url),
    if (textformat.documentation-url "lia" _) (coq.error "a tactic has a documentation") true.
}}.
Elpi textformat_check_stdlib_links.

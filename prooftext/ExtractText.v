(* The command [ExtractText foo.]: print the proof of [foo] as text, after the
   basic transducer of "Extracting Text from Proofs" (TLCA 1995): plain
   text, formulas in Rocq syntax; [#[tags] ExtractText foo.] prints it in
   the format of proof texts, its formulas and justifications tagged.
   [ExtractText foo to "foo.md".] writes the text to the file foo.md.
   [ExtractText foo to "foo.md" in "fr".]: the same in French (the languages of
   the lexicon: en, fr, it, de, nl, ru, zh, ar, ko, la).
   [ExtractText foo to "foo.typ".]: the text in Typst, for its PDF
   (../textformat/pdf.sh foo.typ).
   [ExtractText_partial.], inside a proof, prints the proof so far (with
   #[tags], tagged). *)
From Stdlib Require Import Lia.
From elpi Require Import elpi.
(* the tactics the justification words mean (word_N) and the bounded
   searches, shared with cyp; exported, so that the files that run
   ExtractText see word_N by its name (prooftext-tactic, prooftext-guard-tactic) *)
From TextFormat Require Export Tactics.
(* the lexicon (../lexicon): the roles and the phrases of each language,
   shared with the reader cyp *)
From Lexicon Extra Dependency "lexicon.elpi" as lex_core.
From Lexicon Extra Dependency "lang_en.elpi" as lex_en.
From Lexicon Extra Dependency "lang_fr.elpi" as lex_fr.
From Lexicon Extra Dependency "lang_it.elpi" as lex_it.
From Lexicon Extra Dependency "lang_de.elpi" as lex_de.
From Lexicon Extra Dependency "lang_nl.elpi" as lex_nl.
From Lexicon Extra Dependency "lang_ru.elpi" as lex_ru.
From Lexicon Extra Dependency "lang_zh.elpi" as lex_zh.
From Lexicon Extra Dependency "lang_ar.elpi" as lex_ar.
From Lexicon Extra Dependency "lang_ko.elpi" as lex_ko.
From Lexicon Extra Dependency "lang_la.elpi" as lex_la.
(* the format of proof texts (../textformat), shared with cyp: the document,
   its header, formulas and justifications, fresh names, tactic names, and
   the Typst writer (its formulas in mathematics: maths.elpi and its table)
   with the marks of a checked text that it reads *)
From TextFormat Extra Dependency "header.elpi" as pt_header.
From TextFormat Extra Dependency "document.elpi" as pt_document.
From TextFormat Extra Dependency "formulas.elpi" as pt_formulas.
From TextFormat Extra Dependency "tree.elpi" as pt_tree.
From TextFormat Extra Dependency "nodes.elpi" as pt_nodes.
From TextFormat Extra Dependency "names.elpi" as pt_names.
From TextFormat Extra Dependency "tactics.elpi" as pt_tactics.
From TextFormat Extra Dependency "checked.elpi" as pt_checked.
From TextFormat Extra Dependency "maths-table.elpi" as pt_maths_table.
From TextFormat Extra Dependency "maths.elpi" as pt_maths.
From TextFormat Extra Dependency "maths-typst.elpi" as pt_maths_typst.
From TextFormat Extra Dependency "links.elpi" as pt_links.
From TextFormat Extra Dependency "typst.elpi" as pt_typst.
(* prooftext's writer, in elpi/, one file per subject, in the order they are
   loaded (README.md, "Files") *)
From ProofText Extra Dependency "elpi/text-tree.elpi" as xt_text_tree.
From ProofText Extra Dependency "elpi/printing.elpi" as xt_printing.
From ProofText Extra Dependency "elpi/switches.elpi" as xt_switches.
From ProofText Extra Dependency "elpi/words.elpi" as xt_words.
From ProofText Extra Dependency "elpi/reparse.elpi" as xt_reparse.
From ProofText Extra Dependency "elpi/kinds.elpi" as xt_kinds.
From ProofText Extra Dependency "elpi/inductive.elpi" as xt_inductive.
From ProofText Extra Dependency "elpi/declarations.elpi" as xt_declarations.
From ProofText Extra Dependency "elpi/transducer.elpi" as xt_transducer.
From ProofText Extra Dependency "elpi/expected-types.elpi" as xt_expected_types.
From ProofText Extra Dependency "elpi/abstractions.elpi" as xt_abstractions.
From ProofText Extra Dependency "elpi/applications.elpi" as xt_applications.
From ProofText Extra Dependency "elpi/inductive-text.elpi" as xt_inductive_text.
From ProofText Extra Dependency "elpi/conclusions.elpi" as xt_conclusions.
From ProofText Extra Dependency "elpi/document.elpi" as xt_document.
From ProofText Extra Dependency "elpi/type-expressions.elpi" as xt_type_expressions.
From ProofText Extra Dependency "elpi/staged.elpi" as xt_staged.
From ProofText Extra Dependency "elpi/subproofs.elpi" as xt_subproofs.

(* The tactics tried on long subproofs (see prooftext-tactic below) and those
   that check a guarded contraction (prooftext-guard-tactic).  Each is an Ltac
   definition (rocq-elpi calls Ltac definitions by name): word_N of
   ../textformat/Tactics.v, the tactic the justification word N means, for
   cyp and prooftext alike, so that cyp closes the step the same way.  None
   has a time limit: a time limit makes the text depend on the speed of
   the machine.  The bound of each: cyp's README ("Deterministic
   bounds"), and what each runs: doc/contraction-eliminations-partial.md,
   "No time limit".  The tactics that check a contraction are those of cyp's
   default "by"; arith (word_arith, prooftext-arith-tactic) is the word of a
   step whose conclusion is arithmetic. *)

Elpi Db prooftext.db lp:{{
  % [prooftext-tactic Ltac Text]: the Ltac definition Ltac is tried on a long
  % subproof; if it closes it, the step reads "By *Text*{.just} we have P".
  % Add yours with: Elpi Accumulate prooftext.db lp:{{ prooftext-tactic "my_lra" "lra". }}.
  pred prooftext-tactic o:string, o:string.
  prooftext-tactic "word_tauto" "tauto".
  prooftext-tactic "word_lia" "lia".
  % [prooftext-threshold N]: the tactics are tried on a proper subproof whose
  % proof term has at least N nodes.  Change it with
  % Elpi Accumulate prooftext.db lp:{{ :before "prooftext-threshold" prooftext-threshold 50 :- !. }}.
  pred prooftext-threshold o:int.
  :name "prooftext-threshold"
  prooftext-threshold 300.
  % [prooftext-guard-tactic Ltac Text]: the tactics that check a guarded
  % contraction (the step must still follow from its premises); the one
  % that succeeds becomes the step's justification, *Text*{.just}.
  pred prooftext-guard-tactic o:string, o:string.
  prooftext-guard-tactic "word_tauto" "tauto".
  prooftext-guard-tactic "word_congruence" "congruence".
  prooftext-guard-tactic "word_lia" "lia".
  prooftext-guard-tactic "word_firstorder" "firstorder".
  prooftext-guard-tactic "word_auto" "auto".
  % [prooftext-arith-tactic Ltac Text]: a step closed by prooftext-tactic or by the
  % guard whose conclusion is arithmetic (arith-conclusion, transducer.elpi:
  % under its foralls and implications, an equality, a disequality or an
  % order on nat, Z, N or R) is first tried with this tactic, and then
  % reads "By *arith*{.just} ..."; the others keep the tactic that closes
  % them.  arith runs lia and itauto auto, which both lists have: the same
  % steps are closed, only their name changes.
  pred prooftext-arith-tactic o:string, o:string.
  prooftext-arith-tactic "word_arith" "arith".
  % [prooftext-implicit-choice-limit N]: a formula whose applications with
  % implicit arguments do not all type-check again without them is printed
  % with the arguments of each application decided one by one (doc/generic-mechanisms.md,
  % "Formulas that type-check again"), when it has at most N such
  % applications; above, they are all printed in full.  Each decision
  % elaborates the whole formula once.  The default 60 is the value the
  % mechanism was written with; no measurement chose it.
  pred prooftext-implicit-choice-limit o:int.
  :name "prooftext-implicit-choice-limit"
  prooftext-implicit-choice-limit 60.
  % [prooftext-header-require S]: the require field of the header of a text
  % (the libraries cyp loads to read the formulas; the module of the
  % theorem is added).  The default loads the libraries of the example
  % files.
  pred prooftext-header-require o:string.
  :name "prooftext-header-require"
  prooftext-header-require "From Stdlib Require Import Arith Lia List Bool. Import ListNotations.".
  % [prooftext-switch Name Variable Default]: a switch of the writer, the
  % environment variable that sets it, and its default value.  What each
  % switch does, its values, and when it is read: README.md, "Switches"
  % (the values the writer knows: elpi/switches.elpi, switch-values).
  % Change a default with
  % Elpi Accumulate prooftext.db lp:{{ :before "prooftext-switch" prooftext-switch "contraction" "PROOFTEXT_CONTRACTION" "none" :- !. }}.
  pred prooftext-switch o:string, o:string, o:string.
  :name "prooftext-switch"
  prooftext-switch "translation" "PROOFTEXT_TRANSLATION" "staged".
  prooftext-switch "contraction" "PROOFTEXT_CONTRACTION" "guarded".
  prooftext-switch "selection" "PROOFTEXT_SELECTION" "none".
  prooftext-switch "naming" "PROOFTEXT_NAMING" "none".
  prooftext-switch "lang" "PROOFTEXT_LANG" "en".
}}.

Elpi Command ExtractText.
Elpi Accumulate Db prooftext.db.
Elpi Accumulate File lex_core lex_en lex_fr lex_it lex_de
  lex_nl lex_ru lex_zh lex_ar lex_ko lex_la.
Elpi Accumulate File pt_header pt_document pt_formulas pt_tree pt_nodes pt_names pt_tactics
  pt_checked pt_maths_table pt_maths pt_maths_typst pt_links pt_typst.
Elpi Accumulate File xt_text_tree xt_printing xt_switches xt_words xt_reparse
  xt_kinds xt_inductive xt_declarations xt_transducer xt_expected_types
  xt_abstractions xt_applications xt_inductive_text xt_conclusions xt_document
  xt_type_expressions xt_staged xt_subproofs.
Elpi Accumulate lp:{{
  main [str N] :- !, with-switches (extract-text N D), say-document D.
  main [str N, str "in", str L] :- !, in-language L (extract-text N D), say-document D.
  main [str N, str "to", str F] :- !, with-switches (extract-text N D), write-text F D.
  main [str N, str "to", str F, str "in", str L] :- !,
    in-language L (extract-text N D), write-text F D.
  main _ :- coq.error "usage: ExtractText name [to \"file.md\" | to \"file.typ\"] [in \"lang\"].".
  % G with the switches, the language being L (the "in" of the command)
  pred in-language i:string, i:prop.
  in-language L G :- with-switches (with-switch "lang" "the command" L G).
  % the document D written to the file F: in Typst if F ends with .typ,
  % else in Markdown (textformat.write-as)
  pred write-text i:string, i:textformat.document.
  write-text F D :- textformat.write-as F D T,
    open_out F O, output O T, close_out O, coq.say "ExtractText: written" F.
}}.
Elpi Export ExtractText.

(* [ExtractText_partial.] inside a proof: prints the text of the proof so far,
   each open goal written "Prove G" at its place.  It ends the proof (as
   Abort does): rocq-elpi gives the partial proof only to a command that
   closes the proof. *)
Elpi Command ExtractText_partial.
Elpi Accumulate Db prooftext.db.
Elpi Accumulate File lex_core lex_en lex_fr lex_it lex_de
  lex_nl lex_ru lex_zh lex_ar lex_ko lex_la.
Elpi Accumulate File pt_header pt_document pt_formulas pt_tree pt_nodes pt_names pt_tactics
  pt_checked pt_maths_table pt_maths pt_maths_typst pt_links pt_typst.
Elpi Accumulate File xt_text_tree xt_printing xt_switches xt_words xt_reparse
  xt_kinds xt_inductive xt_declarations xt_transducer xt_expected_types
  xt_abstractions xt_applications xt_inductive_text xt_conclusions xt_document
  xt_type_expressions xt_staged xt_subproofs.
Elpi Accumulate lp:{{
  main-interp-qed [str "to", str F] _ P _ Name :- !,
    (if (var Name) (N = "proof") (N = Name)),
    with-switches (extract-text-partial N P D), textformat.write-as F D T,
    open_out F O, output O T, close_out O,
    coq.say "ExtractText_partial: written" F.
  main-interp-qed _ _ P _ Name :-
    (if (var Name) (N = "proof") (N = Name)),
    with-switches (extract-text-partial N P D), say-document D.
}}.
#[proof="end"]
Elpi Export ExtractText_partial.

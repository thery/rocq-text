(* The command [Convert "in.md" to "out.md" as free.] (or [as structured.]):
   the proof text in.md written again in out.md in the free style (prose,
   a node a span [ ... ]{.p} or a div ::: p ... :::) or in the structured
   style (one list item per node).  It reads the text with textformat's
   reader (tree.elpi, read-tree: both styles give the same tree) and
   writes the tree with convert.elpi (write-free, write-structured); the
   lines before the body (header, title) are copied unchanged.  The rules
   are in README.md, "Converting between the two styles"; convert.sh runs
   the command.
   rocq c -Q ../lexicon Lexicon -Q . TextFormat Convert.v *)
From elpi Require Import elpi.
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
From TextFormat Extra Dependency "header.elpi" as pt_header.
From TextFormat Extra Dependency "document.elpi" as pt_document.
From TextFormat Extra Dependency "ident-table.elpi" as pt_ident_table.
From TextFormat Extra Dependency "ident.elpi" as pt_ident.
From TextFormat Extra Dependency "formulas.elpi" as pt_formulas.
From TextFormat Extra Dependency "tree.elpi" as pt_tree.
From TextFormat Extra Dependency "nodes.elpi" as pt_nodes.
From TextFormat Extra Dependency "convert.elpi" as pt_convert.

Elpi Command Convert.
Elpi Accumulate File lex_core lex_en lex_fr lex_it lex_de lex_nl lex_ru lex_zh lex_ar lex_ko lex_la.
(* the capital letters of the languages (lexicon.elpi, capital): convert.elpi
   capitalises the start of a paragraph with them *)
Elpi Accumulate File pt_header pt_document pt_ident_table pt_ident pt_formulas pt_tree pt_nodes pt_convert.
Elpi Accumulate lp:{{
  main [str In, str "to", str Out, str "as", str Style] :- !, convert In Out Style.
  main _ :- coq.error "usage: Convert \"in.md\" to \"out.md\" as free.  (or as structured.)".

  % [convert In Out Style]: the text In written in Out in the style Style
  pred convert i:string, i:string, i:string.
  convert In Out "free" :- !, textformat.write-free In Text, written In Out Text "free".
  convert In Out "structured" :- !, textformat.write-structured In Text, written In Out Text "structured".
  convert _ _ S :- coq.error "Convert: no style" S "(free or structured)".

  pred written i:string, i:string, i:string, i:string.
  written In Out Text Style :-
    open_out Out O, output O Text, close_out O,
    coq.say {calc ("Convert: written " ^ Out ^ " (" ^ Style ^ ")")},
    (if (textformat.same-tree In Text) true
        (coq.warning "textformat" "convert" "Convert:" Out "read back has not the tree of" In
          "(the nodes and their tags differ: a [ that nothing closes in a text written free?)")).

}}.
Elpi Export Convert.

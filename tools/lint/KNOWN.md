# Known ad hoc sites

Sites that the lint finds, that are ad hoc, and whose general fix is not
done yet: it is big or needs a design decision. Each site is marked in the
source with `lint: known <id> <rule>`; `make lint` counts them on its last
line and does not fail on them. When a fix is done, its entry and its
marks go.

| Id | Sites (rule) | Why it is ad hoc | General fix | Size |
|---|---|---|---|---|
| K1 | `prooftext/elpi/reparse.elpi`: `pp-keep` fallback (R6), `placeholder-prefix` (R1), `explicit-app` (R1, two) | Implicit arguments kept are shown by printing placeholder names, then replacing them in the string; the prefix is grown until it does not occur in the printed text; parentheses are decided by a regexp on the printed argument (wrong for notations without spaces, `-x`); if this path fails everything is printed with `@ppall!`, silently | Print the term at the term level with the kept applications marked (a printer with subterm positions, or a precedence-aware printer as in `textformat/maths.elpi`); count the fallback in the statistics | big: a new printing path for formulas, checked on the 200 texts |
| K2 | `cyp/vernac/elpi/stats.elpi` `extract-print` (R1, R7) | The holes of an extracted statement are removed by a regexp on the `@ppall!` printing (`?X@{..}` made `_`) | Replace the existential variables by holes in the term, then print; needs a way to make Rocq print a hole as `_` | small to medium: depends on what the printer offers |
| K3 | `cyp/bin/cyp.ml` `univ_counts` (R7) | The universe state printed by Rocq (`coq.univ.print`) is parsed by regexps to count sort variables and levels | Count in Elpi and print the counts (JSON), as the review's A4 says | medium: an Elpi API for the universe state is needed |
| K4 | `prooftext/elpi/inductive.elpi` `standard-scheme` (R3) | An elimination scheme is recognised by its name, `T_ind`, `T_rec`, `T_rect`, `T_sind` | Recognise a scheme by its shape (its type and body, the elimination of the inductive type) | medium |
| K5 | `textformat/maths.elpi` `is-declaration`, `definition-declaration`, `definition-parts` (R7) | A formula of the text is classified (declaration, definition, formula) by regexps on Rocq syntax: ASCII names only, misses binders `{x}`, `forall` inside a type | Let Rocq's parser decide: `coq.parse.argument` as a declaration, then as a term | medium: a design decision on the order of the tries and the errors |
| K6 | `textformat/maths.elpi` `numeral` (R1) | A number is recognised by a regexp on its printing, its scope stripped from the string | Recognise the number constructors in the term (`Z0`, `Zpos`, `xI`.., `IZR`, `S^n O`), or Rocq's number-notation printer through a term API | medium |
| K7 | `textformat/typst.elpi` `write-typst-in` (R1) | The Typst text of a document is made by writing its Markdown, then reading it back (lines split, tree read) | Build the tree from the document directly (one writer path, the review's B2) | medium |
| K9 | `textformat/formulas.elpi` `is-name`, `formula-name`; `textformat/links.elpi` `documentation-url`, `text-pieces`; `textformat/nodes.elpi` `declared-names` (R7) | The identifier class of the readers is ASCII only: a name `α` or `x₁` (accepted by Rocq) is not read as a name | One identifier class, defined once, that follows Rocq's lexer (Unicode letters, subscripts); `rex` (OCaml `Str`) works on bytes, so this needs a decision: a UTF-8 aware test, or non-ASCII bytes accepted (which would also accept `∀`, `≤`) | small to medium, after the decision |

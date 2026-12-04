# lint: signatures of ad hoc code

A small checker for the patterns listed in the code review (Part C: regexps on
printed terms, regexps on our own output format, Rocq names as strings,
swallowed errors, hidden inputs, silent fallbacks, ASCII-only identifiers,
magic offsets). It reports places to look at; a hit is not always a bug.

    make lint                                   # from the top of rocq-text
    tools/lint/_build/default/lint.exe PATH...  # any files or directories
    tools/lint/_build/default/lint.exe -list    # the rules
    tools/lint/_build/default/lint.exe -rules R1,R6 PATH...

Output: `file:line: rule: message`, exit status 1 when there is a hit.
`make lint` is part of `make test` and `make test-fast`.

## Rules

| Rule | Files | Matches |
|---|---|---|
| R1 | Elpi | `rex.*` or `replace-all` on a string printed from a term (`coq.term->string`, `pp`, `ppf`, `write-*`, or a predicate that returns their output), in the same clause or one call away |
| R2 | Elpi | a regexp literal with a marker of our own text format (`{[.]`, `{.`, `<details>`, `**[`) |
| R3 | Elpi | a string literal that is a Rocq name or name suffix (`"_ind"`, `"Nat.add"`) |
| R4 | shell | `\|\| true`, or `> /dev/null 2>&1` on a command whose status is not tested (`grep` and `opam env` excepted) |
| R5 | Elpi | `getenv` (a hidden input) |
| R6 | Elpi | a catch-all clause (only distinct variables in its head) after a clause with a cut, which falls back to another printer, or to the same printer under other options (`Opt => pp T S`) |
| R7 | all | an ASCII-only identifier regexp `[A-Za-z_][A-Za-z0-9_…` |
| R8 | OCaml, Elpi | an integer literal greater than 2 in `String.sub`, `String.index_from`, `substring` |

The Elpi rules read the AST from Elpi's own parser (library `elpi.parser`),
for `.elpi` files and for the `lp:{{ }}` blocks of `.v` files. R1 follows the
variables of a clause (a printed string stays printed through `is`, `=` and
any call that takes it as input). R4, R7 and R8 are line by line.

## Silencing a justified site

Write the reason in the source, in a comment, on the line of the hit or the
line before:

    % lint: allow R2 -- this is the reader of the text format
    (* lint: allow R8 -- the length of the fixed prefix "cyp: stats " *)

or for a whole file (a notation table, a reader):

    % lint: allow-file R3 -- a table of notations

An annotation without a reason is reported. The tool has no list of files.

## Known ad hoc sites

A site that is ad hoc, but whose general fix is not done yet (big, or a
design decision), is listed in [KNOWN.md](KNOWN.md) and marked

    % lint: known K1 R1

(the entry, then the rules). These hits are not listed one by one and do
not fail; the last line of the output counts them per entry.

## Build

OCaml with dune, Elpi 4.1.1 (`opam` switch with `elpi`):

    cd tools/lint && dune build ./lint.exe

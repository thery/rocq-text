<!---
This file was generated from `meta.yml`, please do not edit manually.
Follow the instructions on https://github.com/coq-community/templates to regenerate.
--->
# Rocq text

[![Docker CI][docker-action-shield]][docker-action-link]

[docker-action-shield]: https://github.com/thery/rocq-text/actions/workflows/docker-action.yml/badge.svg?branch=main
[docker-action-link]: https://github.com/thery/rocq-text/actions/workflows/docker-action.yml




Proofs written as text, read and written by Rocq.  Three opam packages:

- `rocq-textformat` ([lexicon/](lexicon/README.md) and
  [textformat/](textformat/README.md), logical names `Lexicon` and
  `TextFormat`): the words of proof texts in ten languages, and the format
  of proof texts (a proof as a Markdown file, its formulas in Rocq
  syntax), its reader and writer, the tactics a text may name, the PDF
  and web page (Typst), the converter between the two styles;
- `rocq-cyp` ([cyp/](cyp/README.md), logical name `CypV`, and the
  program `cyp`): reads a proof text and checks it step by step in Rocq,
  writing it back with ✅ / ❌ on each step, after *Colouring proofs: a
  lightweight approach to adding formal structure to proofs* (UITP 2003);
  tutorial: [cyp/TUTORIAL.md](cyp/TUTORIAL.md);
- `rocq-prooftext` ([prooftext/](prooftext/README.md), logical name `ProofText`): the
  command `ExtractText foo.`, which writes the proof term of `foo` as a
  proof text, after *Extracting Text from Proofs* (Coscoy, Kahn, Théry,
  TLCA 1995) and Y. Coscoy's thesis (2000);
  tutorial: [prooftext/TUTORIAL.md](prooftext/TUTORIAL.md).

cyp and prooftext both use textformat and lexicon, and not each other (a text
written by prooftext can be checked by cyp: `prooftext/cyprun.sh`).  These parts
were developed in [coq_tmp](https://github.com/thery/coq_tmp), where
prooftext/ was named xtext/ (logical name XText) and textformat/ was
named prooftext/ (logical name ProofText), and moved
here with their history.

## Meta

- Author(s):
  - Laurent Théry
- License: [GNU Lesser General Public License v2.1](LICENSE)
- Compatible Rocq/Coq versions: 9.2 or later
- Additional dependencies:
  - `rocq-textformat` (this repository: lexicon and textformat)
  - [Rocq-Elpi](https://github.com/LPCIC/coq-elpi) 3.7.0 or later
(`coq.parse.argument`, `coq.ltac.name-uvar`)
  - [itauto](https://gitlab.inria.fr/fbesson/itauto) 9.2 or later (opam
package rocq-itauto)
  - The Rocq standard library
  - for cyp's program: OCaml and [dune](https://dune.build); for the PDF
and web pages: [Typst](https://typst.app) 0.15 and qpdf
- Rocq/Coq namespace: `CypV, ProofText, TextFormat, Lexicon`
- Related publication(s): none

## Building and tests

The three packages from the sources (opam switch with the dependencies
above: Rocq 9.2, rocq-elpi 3.7.0 or later):

```shell
git clone https://github.com/thery/rocq-text.git
cd rocq-text
opam install ./rocq-textformat.opam ./rocq-prooftext.opam ./rocq-cyp.opam
```

or without installing:

```shell
make          # textformat, prooftext (ExtractText) and cyp (library and program)
make test-fast  # lexicon, textformat (check.v, check_maths.v, lia_guard_check.v),
               # prooftext (examples_check.sh: its examples written in a copy and
               # compared with the committed ones; tutorial/check.sh), cyp (the
               # demos of vernac/, examples_check.sh, extract_check.sh,
               # tutorial/check.sh); run by the CI
make test       # test-fast, then the converter (textformat/convert_check.sh)
               # and Typst (textformat/typst/check.sh)
```

The test scripts run in the current opam switch; set `OPAM_SWITCH`
(and `OPAMROOT` if needed) to run them in another one, for instance
`OPAM_SWITCH=rocq92 make test`.

`make install PART=textformat` (or `prooftext`, `cyp`) installs one part
(`make install`: all three).  Without installing, cyp is run with
`CYP_LIB=$PWD/cyp/vernac` (see [cyp/README.md](cyp/README.md)).

Two tests also use the examples of the proposal of the format, which stay
in coq_tmp (`proposal/examples`): they look for them in `$PROPOSAL_DIR`,
by default `../coq_tmp/proposal` next to this repository, and leave them
out, saying so, when they are absent.

## The web site

`sh site.sh` (or `make site`) builds the site
(https://thery.github.io/rocq-text/) into `_site/`, from the
repository's own examples: a home page and the gallery of proof texts
(`textformat/gallery.sh`: prooftext's texts in ten languages, the same
checked by cyp, cyp's examples checked), each text as a web page and a
PDF.  It stops when cyp cannot run on one of its examples (exit code 2, or
no checked text written).  It takes about 18 minutes and needs typst and the switch above, so
it is not built by CI: the site is published from the branch `gh-pages`,
made from `_site/` by hand:

```shell
sh site.sh
git worktree add --orphan -b gh-pages ../rocq-text-pages   # the first time
rsync -a --delete --exclude .git _site/ ../rocq-text-pages/
(cd ../rocq-text-pages && git add -A && git commit -m "site" && git push origin gh-pages)
```



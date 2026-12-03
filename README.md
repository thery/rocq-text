<!---
This file was generated from `meta.yml`, please do not edit manually.
Follow the instructions on https://github.com/coq-community/templates to regenerate.
--->
# Rocq text

[![Docker CI][docker-action-shield]][docker-action-link]

[docker-action-shield]: https://github.com/thery/rocq-text/actions/workflows/docker-action.yml/badge.svg?branch=main
[docker-action-link]: https://github.com/thery/rocq-text/actions/workflows/docker-action.yml




Proofs written as text, read and written by Rocq.  Three opam packages:

- `rocq-prooftext` ([lexicon/](lexicon/README.md) and
  [prooftext/](prooftext/README.md), logical names `Lexicon` and
  `ProofText`): the words of proof texts in ten languages, and the format
  of proof texts (a proof as a Markdown file, its formulas in Rocq
  syntax), its reader and writer, the tactics a text may name, the PDF
  and web page (Typst), the converter between the two styles;
- `rocq-cyp` ([cyp/](cyp/README.md), logical name `CypV`, and the
  program `cyp`): reads a proof text and checks it step by step in Rocq,
  writing it back with ✅ / ❌ on each step, after *Colouring proofs: a
  lightweight approach to adding formal structure to proofs* (UITP 2003);
  tutorial: [cyp/TUTORIAL.md](cyp/TUTORIAL.md);
- `rocq-xtext` ([xtext/](xtext/README.md), logical name `XText`): the
  command `ExtractText foo.`, which writes the proof term of `foo` as a
  proof text, after *Extracting Text from Proofs* (Coscoy, Kahn, Théry,
  TLCA 1995) and Y. Coscoy's thesis (2000).

cyp and xtext both use prooftext and lexicon, and not each other (a text
written by xtext can be checked by cyp: `xtext/cyprun.sh`).  These parts
were developed in [coq_tmp](https://github.com/thery/coq_tmp) and moved
here with their history.

## Meta

- Author(s):
  - Laurent Théry
- Compatible Rocq/Coq versions: 9.1 or later
- Additional dependencies:
  - `rocq-prooftext` (this repository: lexicon and prooftext)
  - [Rocq-Elpi](https://github.com/LPCIC/coq-elpi) 3.5.1 or later (master
from 4a8efd9: `coq.parse.argument`, `coq.ltac.name-uvar`)
  - [itauto](https://gitlab.inria.fr/fbesson/itauto) 9.1.0 or later, with
the two fixes for Rocq 9 given in [cyp/README.md](cyp/README.md)
  - The Rocq standard library
  - for cyp's program: OCaml and [dune](https://dune.build); for the PDF
and web pages: [Typst](https://typst.app) 0.15 and qpdf
- Rocq/Coq namespace: `CypV, XText, ProofText, Lexicon`
- Related publication(s): none

## Building and tests

The three packages from the sources (opam switch with the dependencies
above, as `elpi5`: Rocq 9.1.1, Elpi 4.0.0, rocq-elpi master):

```shell
git clone https://github.com/thery/rocq-text.git
cd rocq-text
opam install ./rocq-prooftext.opam ./rocq-xtext.opam ./rocq-cyp.opam
```

or without installing:

```shell
make          # prooftext, xtext (ExtractText) and cyp (library and program)
make test     # lexicon, prooftext (check.v, check_maths.v, lia_guard_check.v),
              # xtext's examples, cyp (examples_check.sh, tutorial/check.sh),
              # the converter (prooftext/convert_check.sh), Typst (prooftext/typst/check.sh)
```

`make install PART=prooftext` (or `xtext`, `cyp`) installs one part
(`make install`: all three).  Without installing, cyp is run with
`CYP_LIB=$PWD/cyp/vernac` (see [cyp/README.md](cyp/README.md)).

Two tests also use the examples of the proposal of the format, which stay
in coq_tmp (`proposal/examples`): they look for them in `$PROPOSAL_DIR`,
by default `../coq_tmp/proposal` next to this repository, and leave them
out, saying so, when they are absent.



<!---
This file was generated from `meta.yml`, please do not edit manually.
Follow the instructions on https://github.com/coq-community/templates to regenerate.
--->
# Rocq text

[![Docker CI][docker-action-shield]][docker-action-link]

[docker-action-shield]: https://github.com/thery/rocq-text/actions/workflows/docker-action.yml/badge.svg?branch=main
[docker-action-link]: https://github.com/thery/rocq-text/actions/workflows/docker-action.yml




Proofs written as text, read and written by Rocq.

- **prooftext**: the command `ExtractText foo.` writes the proof of `foo`
  as a readable text, in ten languages, after *Extracting Text from
  Proofs* (Coscoy, Kahn, Théry, TLCA 1995).
- **cyp**: checks a proof written as text, step by step in Rocq, and
  writes it back with ✅ or ❌ on each step, after *Colouring proofs: a
  lightweight approach to adding formal structure to proofs* (Théry,
  UITP 2003).

Try them:

- live demos in the browser:
  [prooftext](https://thery.github.io/rocq-web/?example=prooftext) and
  [cyp](https://thery.github.io/rocq-web/?example=cyp);
- tutorials: [prooftext/TUTORIAL.md](prooftext/TUTORIAL.md) and
  [cyp/TUTORIAL.md](cyp/TUTORIAL.md);
- the gallery of proof texts, as web pages and PDFs:
  https://thery.github.io/rocq-text/txt/.

Two opam packages: `rocq-prooftext` (prooftext, with the format of proof
texts in [textformat/](textformat/README.md) and its words in
[lexicon/](lexicon/README.md)) and `rocq-cyp` ([cyp/](cyp/README.md)),
which uses the text format of rocq-prooftext.

## Meta

- Author(s):
  - Laurent Théry
- License: [GNU Lesser General Public License v2.1](LICENSE)
- Compatible Rocq/Coq versions: 9.2 or later
- Additional dependencies:
  - `rocq-prooftext` (this repository: lexicon, textformat and prooftext), for rocq-cyp
  - [Rocq-Elpi](https://github.com/LPCIC/coq-elpi) 3.7.0 or later
(`coq.parse.argument`, `coq.ltac.name-uvar`)
  - [itauto](https://gitlab.inria.fr/fbesson/itauto) 9.2 or later (opam
package rocq-itauto)
  - The Rocq standard library
  - for cyp's program: OCaml and [dune](https://dune.build); for the PDF
and web pages: [Typst](https://typst.app) 0.15 and qpdf
- Rocq/Coq namespace: `CypV, ProofText, TextFormat, Lexicon`
- Related publication(s):
  - *Extracting Text from Proofs*, Y. Coscoy, G. Kahn, L. Théry, TLCA 1995 (LNCS 902)
  - *Colouring proofs: a lightweight approach to adding formal structure to proofs*, L. Théry, UITP 2003

## Building and tests

The two packages from the sources (opam switch with the dependencies
above: Rocq 9.2, rocq-elpi 3.7.0 or later):

```shell
git clone https://github.com/thery/rocq-text.git
cd rocq-text
opam install ./rocq-prooftext.opam ./rocq-cyp.opam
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

`make install PART=prooftext` (lexicon, textformat and prooftext) or
`make install PART=cyp` installs one package (`make install`: both).
Without installing, cyp is run with `CYP_LIB=$PWD/cyp/vernac` (see
[cyp/README.md](cyp/README.md)).

Two tests also use the examples of the proposal of the format
([textformat/proposal/PROPOSAL.md](textformat/proposal/PROPOSAL.md), its
examples in `textformat/proposal/examples`).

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



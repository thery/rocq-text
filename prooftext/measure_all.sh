#!/bin/sh
# Regenerate every example with the attributes ATTRIBUTES on each
# ExtractText (e.g. 'off="args,motive"': mechanisms switched off, see
# README.md, "Switches"); print one line per text: name, time, items,
# chars.  The texts are written in a temporary copy of this directory: the
# committed ones are not touched.  A file that does not compile stops the
# script (exit 1).
#   usage: sh measure_all.sh [ATTRIBUTES]
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
ln -s "$root/lexicon" "$tmp/lexicon"; ln -s "$root/textformat" "$tmp/textformat"
mkdir "$tmp/prooftext"
(cd "$here" && tar cf - --exclude=./cyp-check .) | (cd "$tmp/prooftext" && tar xf -)
cd "$tmp/prooftext" || exit 2
files="paper lemmas inductive thesis stdlib elim_type"
for v in $files; do sh add_attributes.sh "${1:-}" $v.v; done
for v in $files; do sh measure.sh $v.v || exit 1; done

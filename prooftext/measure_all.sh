#!/bin/sh
# Regenerate every example with the mechanisms of PROOFTEXT_OFF switched off;
# print one line per text: name, time, items, chars.  The texts are written
# in a temporary copy of this directory: the committed ones are not touched.
# A file that does not compile stops the script (exit 1).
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
for v in paper lemmas inductive thesis stdlib elim_type; do sh measure.sh $v.v || exit 1; done

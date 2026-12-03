#!/bin/sh
# Checks that prooftext still writes its examples as committed: builds
# ExtractText.vo and the example files (make all) in a copy of this
# directory, where they write examples/ and examples-typst/ afresh, and
# compares these with the committed ones (exit 1 on a difference, the diff
# printed).  The files of this directory are not touched.
#   usage: sh examples_check.sh            compare
#          sh examples_check.sh --update   copy the new texts over the committed ones
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
ulimit -v 8000000
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
# the copy: prooftext without its outputs, next to lexicon and textformat
ln -s "$root/lexicon" "$tmp/lexicon"; ln -s "$root/textformat" "$tmp/textformat"
mkdir "$tmp/prooftext"
(cd "$here" && tar cf - --exclude='./examples*' --exclude=./cyp-check \
   --exclude='*.vo' --exclude='*.vok' --exclude='*.vos' --exclude='*.glob' --exclude='.*.aux' .) |
  (cd "$tmp/prooftext" && tar xf -)
for d in examples examples-typst; do
  (cd "$here" && find "$d" -type d) | while read -r s; do mkdir -p "$tmp/prooftext/$s"; done
done
make -s -C "$tmp/prooftext" all > "$tmp/make.log" 2>&1 ||
  { echo "examples_check: make all failed:"; tail -30 "$tmp/make.log"; exit 1; }
bad=0
for d in examples examples-typst; do
  diff -r "$here/$d" "$tmp/prooftext/$d" > "$tmp/$d.diff" || {
    if [ "${1:-}" = --update ]; then
      cp -r "$tmp/prooftext/$d/." "$here/$d/"; echo "examples_check: $d/ updated"
    else echo "examples_check: $d/ differs from the committed texts:"; cat "$tmp/$d.diff"; bad=1; fi; }
done
[ $bad = 0 ] && echo "examples_check: $(cd "$here" && find examples examples-typst -type f | wc -l) texts as committed"
exit $bad

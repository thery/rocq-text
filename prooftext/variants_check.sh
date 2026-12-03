#!/bin/sh
# Checks that the committed texts with other switches (examples-NAME/, README.md)
# are still those make_variant.sh writes: each is written afresh into a
# temporary directory and compared with the committed one (exit 1 on a
# difference, the diff printed).  The files of this directory are not touched.
#   usage: sh variants_check.sh            compare
#          sh variants_check.sh --update   copy the new texts over the committed ones
here=$(cd "$(dirname "$0")" && pwd)
ulimit -v 8000000
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
cd "$here" || exit 2
bad=0
# NAME and the attributes of each variant
while IFS='|' read -r name attrs; do
  VARIANT_OUT="$tmp/$name" sh make_variant.sh "$name" "$attrs" > "$tmp/$name.log" 2>&1
  if grep -q '^FAIL' "$tmp/$name.log"; then echo "variants_check: $name: make_variant failed:"; cat "$tmp/$name.log"; bad=1; continue; fi
  diff -r "examples-$name" "$tmp/$name" > "$tmp/$name.diff" || {
    if [ "${1:-}" = --update ]; then cp "$tmp/$name/"*.md "examples-$name/"; echo "variants_check: examples-$name/ updated"
    else echo "variants_check: examples-$name/ differs from the committed texts:"; cat "$tmp/$name.diff"; bad=1; fi; }
done <<'VARIANTS'
staged-none|contraction="none"
staged-maximal|contraction="maximal"
staged-selection|selection="thesis"
staged-naming|selection="thesis", naming="all"
staged-shared|selection="thesis", naming="shared"
direct|translation="direct"
VARIANTS
[ $bad = 0 ] && echo "variants_check: examples-{staged-none,staged-maximal,staged-selection,staged-naming,staged-shared,direct}/ as committed"
exit $bad

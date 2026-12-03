#!/bin/bash
# Regression test of cyp --extract (the Rocq file of one condition, with
# the script of how cyp closed it): for each example (examples/NAME.md),
# in a temporary copy of examples/, cyp --extract N is run on every node N
# that its committed JSON gives as proved ("status":"ok"); the files
# written (NAME_cN.v) are joined in that order, and compared with the
# committed examples/extract/NAME.v.
#   usage: bash extract_check.sh            (exit 1 on a difference)
#          bash extract_check.sh --update   (rewrite the committed files)
# The paths of the copy are written cyp/examples/, as in examples_check.sh.
# Needs what examples_check.sh needs.
here=$(cd "$(dirname "$0")" && pwd)
update=no; [ "${1:-}" = --update ] && update=yes
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
export CYP_LIB="$here/vernac"
exe=${CYP_EXE:-$here/_build/default/bin/cyp.exe}
[ -x "$exe" ] || { echo "extract_check: no driver $exe (dune build ./bin/cyp.exe)"; exit 2; }
ulimit -v 8000000
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
cp -r "$here/examples" "$tmp/examples"
mkdir -p "$here/examples/extract"
status=0; n=0; changed=""
for md in "$tmp"/examples/*.md; do
  case $md in *.checked.md|*/README.md) continue ;; esac
  name=$(basename "$md" .md)
  ids=$(grep -o '"id":"[0-9.]*"[^}]*"status":"ok"' "$here/examples/$name.cyp.json" | sed 's/"id":"\([0-9.]*\)".*/\1/')
  out=$tmp/$name.v; : > "$out"
  for id in $ids; do
    c=${md%.md}_c${id//./_}.v; rm -f "$c"
    nice -n 19 "$exe" --extract "$id" "$md" > "$tmp/$name.out" 2>&1
    if [ ! -f "$c" ]; then
      echo "extract_check: cyp --extract $id wrote no $(basename "$c") (see its messages:)"; cat "$tmp/$name.out"; status=1; continue
    fi
    sed "s|$tmp/examples/|cyp/examples/|g" "$c" >> "$out"; n=$((n + 1))
  done
  ref=$here/examples/extract/$name.v
  if ! cmp -s "$out" "$ref"; then
    if [ $update = yes ]; then
      cp "$out" "$ref"; changed="$changed $name"
    else
      echo "extract_check: extract/$name.v differs:"; diff "$ref" "$out" | head -20; status=1
    fi
  fi
done
if [ $update = yes ]; then
  echo "extract_check: $n conditions, rewritten:${changed:- none}"
else
  [ $status = 0 ] && echo "extract_check: the $n extracted conditions are the committed ones"
fi
exit $status

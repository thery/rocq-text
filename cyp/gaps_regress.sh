#!/bin/sh
# Run cyp on its own examples and demos and keep what they print, to check
# that a change to cyp does not change their results.
#   usage: sh gaps_regress.sh OUTDIR
# OUTDIR/NAME.out: cyp's messages (the .md) or Rocq's output (the .v), with
# the times of #[time] (cyp --time; the demos .v are compiled in a copy of
# vernac/ with #[time] put on each Cyp command); OUTDIR/NAME.json: the
# statuses of the steps.
out=$1; mkdir -p "$out"; out=$(cd "$out" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
export CYP_LIB="$here/vernac"
exe=${CYP_EXE:-$here/_build/default/bin/cyp.exe}
ulimit -v 8000000
# cyp writes NAME.cyp.json next to each text: it runs on a copy of
# examples/ and vernac/, at the same relative paths (cyp/examples/...), so
# that the committed files are not touched
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/cyp" && cp -r "$here/examples" "$here/vernac" "$tmp/cyp/"
cd "$tmp" || exit 1
for md in cyp/examples/*.md cyp/vernac/*.md; do
  case $md in *.checked.md|*/README.md) continue ;; esac
  n=$(basename "$md" .md)
  s=$(date +%s%N)
  nice -n 19 "$exe" --time "$md" > "$out/$n.out" 2>&1
  echo "total $(( ($(date +%s%N) - s) / 1000000 )) ms" >> "$out/$n.out"
  j=${md%.md}.cyp.json; [ -f "$j" ] && cp "$j" "$out/$n.json"
done
cd "$tmp/cyp/vernac" || exit 1
# #[time] on each Cyp command (Cyp Lemma, Cyp File, CypFile, CypQed,
# CypJustification), at the start of a line or after a period, with the
# attributes it has
demos="vc_demo vc_file bare_demo square_pos named_v wrong errors_v errors_file goal_file match_v"
for v in $demos; do sed -i -e 's/#\[\([^]]*\)\] *Cyp/#[time, \1] Cyp/g' -e 's/\(^\|[.] \)\(Fail \)\{0,1\}Cyp/\1\2#[time] Cyp/g' $v.v; done
for v in $demos; do
  s=$(date +%s%N)
  nice -n 19 rocq c -Q . CypV -Q "$here/../lexicon" Lexicon -Q "$here/../textformat" TextFormat $v.v > "$out/$v.v.out" 2>&1
  echo "exit $? total $(( ($(date +%s%N) - s) / 1000000 )) ms" >> "$out/$v.v.out"
done
# the paths of the copy written from the root (cyp/examples/..., as
# examples_check.sh), so that two runs can be compared
sed -i "s|$tmp/||g" "$out"/*

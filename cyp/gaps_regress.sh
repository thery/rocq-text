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
for md in "$here"/examples/*.md "$here"/vernac/*.md; do
  case $md in *.checked.md|*/README.md) continue ;; esac
  n=$(basename "$md" .md)
  s=$(date +%s%N)
  nice -n 19 "$exe" --time "$md" > "$out/$n.out" 2>&1
  echo "total $(( ($(date +%s%N) - s) / 1000000 )) ms" >> "$out/$n.out"
  j=${md%.md}.cyp.json; [ -f "$j" ] && cp "$j" "$out/$n.json"
done
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
cp -r "$here/vernac" "$tmp/vernac"
cd "$tmp/vernac" || exit 1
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

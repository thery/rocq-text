#!/bin/sh
# Try the candidate tactics of Probe.v on the conditions that cyp leaves
# open in prooftext's texts, one text at a time, under nice, with at most
# CYP_MEMORY_GB (default 8) GB of memory.
#   usage: [PROBE=gap_final] sh probe.sh OUTDIR text.md...
# No time limit: each candidate is bounded, or ends, or is lia/nia behind
# lia_guard (README.md, "No time limit").
# BARE=1: every condition of the text, nothing tried by cyp (#[bare]).
# PROBE: the Ltac run on each open condition, gap_probe (the candidates,
# default) or gap_final (cyp_gap alone); CYP_LIB: the cyp library to use.
# For each text it writes OUTDIR/name.v (the header's require:, Cyp File
# in proof mode, gap_probe on every open condition) and OUTDIR/name.log,
# and prints: name, seconds, open conditions, maximum memory (KB).
out=$1; shift
here=$(cd "$(dirname "$0")" && pwd)
xt=$(cd "$here/.." && pwd)
lex=$(cd "$xt/../lexicon" && pwd)
pt=$(cd "$xt/../textformat" && pwd)
CYP_LIB=${CYP_LIB:-$(cd "$xt/../cyp/vernac" && pwd)}
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
ulimit -v $(( ${CYP_MEMORY_GB:-8} * 1000000 ))
mkdir -p "$out/probe"; out=$(cd "$out" && pwd)
# Probe.v is compiled in OUTDIR/probe: prooftext/ is mapped to ProofText, gaps/ with it
cp "$here/Probe.v" "$out/probe/"
(cd "$out/probe" && rocq c -Q "$CYP_LIB" CypV -Q "$lex" Lexicon -Q "$pt" TextFormat -Q . Gaps Probe.v) || exit 1
for md in "$@"; do
  n=$(basename "$md" .md)
  cp "$md" "$out/$n.md"
  req=$(sed -n 's/^require: //p' "$md")
  sc=$(sed -n 's/^scope: //p' "$md")
  { echo "$req"
    echo "From CypV Require Import Cyp. From Gaps Require Import Probe."
    [ -n "$sc" ] && echo "Open Scope $sc."
    echo "${BARE:+#[bare] }Cyp File \"$out/$n.md\"."
    echo "Proof. all: (match goal with |- _ => ${PROBE:-gap_probe} end). Abort."; } > "$out/$n.v"
  s=$(date +%s)
  (cd "$out" && nice -n 19 /usr/bin/time -f "MAXRSS %M" rocq c -Q "$CYP_LIB" CypV -Q "$lex" Lexicon -Q "$pt" TextFormat \
     -Q "$out/probe" Gaps -R "$xt" ProofText "$n.v" > "$n.log" 2>&1)
  printf "%s\t%s\t%s\t%s\n" "$n" "$(( $(date +%s) - s ))" "$(grep -c "^COND" "$out/$n.log")" "$(sed -n "s/^MAXRSS //p" "$out/$n.log")"
done

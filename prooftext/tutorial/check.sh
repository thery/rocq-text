#!/bin/sh
# Checks that the tutorial (../TUTORIAL.md) is still true: compiles
# tutorial.v (the whole tutorial in one file, also for rocq-web) and
# compares what Rocq prints with expected/tutorial.out; then checks that
# each block of TUTORIAL.md after a line "<!-- tutorial: PATH -->" is an
# exact excerpt (consecutive whole lines) of PATH, relative to here.
#   usage: sh check.sh            compare (exit 1 on a difference)
#          sh check.sh --update   rewrite expected/ from this run
# Needs ExtractText.vo compiled (cd .. && make ExtractText.vo).
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
ulimit -v 8000000
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
cp "$here/tutorial.v" "$tmp/"
# 1. Rocq on tutorial.v, in a copy (the absolute paths of the run removed)
(cd "$tmp" && { rocq c -R "$root/prooftext" ProofText -Q "$root/lexicon" Lexicon \
    -Q "$root/textformat" TextFormat tutorial.v 2>&1; echo "exit $?"; }) |
  sed -e "s|$tmp/||g" > "$tmp/tutorial.out"
if [ "${1:-}" = --update ]; then
  cp "$tmp/tutorial.out" "$here/expected/tutorial.out"; echo "check.sh: expected/ rewritten"
fi
bad=0
diff "$here/expected/tutorial.out" "$tmp/tutorial.out" > "$tmp/diff" ||
  { echo "check.sh: tutorial.v prints other than expected/tutorial.out:"; cat "$tmp/diff"; bad=1; }
# 2. the blocks of TUTORIAL.md are excerpts of their files
mkdir -p "$tmp/blocks"
awk -v d="$tmp/blocks" '
  /^<!-- tutorial: .* -->$/ { p = $3; next }
  p != "" && /^```/ && !inb { inb = 1; k++; print p > (d "/list"); f = d "/" k; printf "" > f; next }
  inb && /^```$/ { inb = 0; p = ""; close(f); next }
  inb { print > f }
' "$here/../TUTORIAL.md"
k=0
while read -r p; do
  k=$((k + 1))
  awk 'NR == FNR { b[++nb] = $0; next } { f[++nf] = $0 }
       END { for (i = 1; i + nb - 1 <= nf; i++) { ok = 1
               for (j = 1; j <= nb; j++) if (f[i + j - 1] != b[j]) { ok = 0; break }
               if (ok) exit 0 }
             exit 1 }' "$tmp/blocks/$k" "$here/$p" ||
    { echo "check.sh: block $k of the tutorial is no excerpt of $p"; bad=1; }
done < "$tmp/blocks/list"
[ $bad = 0 ] && echo "check.sh: tutorial.v prints as expected, the $k blocks of TUTORIAL.md are excerpts"
exit $bad

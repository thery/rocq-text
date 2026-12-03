#!/bin/sh
# Compile one example file and print, for each ExtractText, the output file,
# its generation time (s), its number of list items and its size (chars).
# The texts are written where the file says (in place: use measure_all.sh
# to keep the committed ones).  A failed compilation, e.g. an unknown name
# in the attribute off, stops the script (exit 1) with Rocq's message.
# usage: sh measure.sh file.v [extra rocq flags]
f=$1; shift
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
rocq c -R . ProofText -Q ../lexicon Lexicon -Q ../textformat TextFormat "$@" "$f" > "$tmp/out" 2>&1 ||
  { echo "measure.sh: $f does not compile:" >&2; tail -20 "$tmp/out" >&2; exit 1; }
grep "Finished transaction" "$tmp/out" | sed 's/Finished transaction in \([0-9.]*\) secs.*/\1/' > "$tmp/times"
grep "^Time \(#\[[^]]*\] \)\{0,1\}ExtractText" "$f" | sed 's/.*to "\(.*\)"\./\1/' > "$tmp/files"
paste "$tmp/files" "$tmp/times" | while read md t; do
  printf "%s\t%s\t%s\t%s\n" "$(basename "$md" .md)" "$t" "$(grep -c '^ *- ' "$md")" "$(wc -c < "$md")"
done

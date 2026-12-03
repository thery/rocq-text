#!/bin/sh
# Compile one example file and print, for each ExtractText, the output file,
# its generation time (s), its number of list items and its size (chars).
# usage: sh measure.sh file.v [extra rocq flags]
f=$1; shift
out=$(rocq c -R . ProofText -Q ../lexicon Lexicon -Q ../textformat TextFormat "$@" "$f" 2>&1)
echo "$out" | grep "Finished transaction" | sed 's/Finished transaction in \([0-9.]*\) secs.*/\1/' > /tmp/prooftext_times.$$
grep '^Time ExtractText' "$f" | sed 's/.*to "\(.*\)"\./\1/' > /tmp/prooftext_files.$$
paste /tmp/prooftext_files.$$ /tmp/prooftext_times.$$ | while read md t; do
  printf "%s\t%s\t%s\t%s\n" "$(basename "$md" .md)" "$t" "$(grep -c '^ *- ' "$md")" "$(wc -c < "$md")"
done
rm -f /tmp/prooftext_times.$$ /tmp/prooftext_files.$$

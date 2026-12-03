#!/bin/sh
# Regenerate every text of the example files with some switches set, into
# examples-NAME/, from a copy of this directory (examples/ and the .vo
# files here are not touched).  Prints, per example file, the time of its
# ExtractText commands (sum of Rocq's Time).
#   usage: sh make_variant.sh NAME [ATTRIBUTES]
#   e.g.   sh make_variant.sh staged-none 'translation="staged", contraction="none"'
#          sh make_variant.sh direct 'translation="direct"'
# The switches are attributes of ExtractText (README.md, "Switches"):
# add_attributes.sh puts ATTRIBUTES on every command of the copied files.
name=$1; attrs=${2:-}
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
here=$(pwd)
lexicon=$(cd ../lexicon && pwd)
textformat=$(cd ../textformat && pwd)
copy=$(mktemp -d)
rsync -a --exclude 'examples*' --exclude cyp-check ./ "$copy/"
# the texts go to examples-NAME/, or to the directory VARIANT_OUT when set
out=${VARIANT_OUT:-$here/examples-$name}
mkdir -p "$copy/examples" "$out"
cd "$copy" || exit 1
rocq c -R . ProofText -Q "$lexicon" Lexicon -Q "$textformat" TextFormat ExtractText.v || exit 1
sh add_attributes.sh "$attrs" paper.v lemmas.v inductive.v thesis.v stdlib.v elim_type.v partial.v
for f in paper lemmas inductive thesis stdlib elim_type partial; do
  rocq c -R . ProofText -Q "$lexicon" Lexicon -Q "$textformat" TextFormat $f.v > log.txt 2>&1 || { echo "FAIL $f"; cat log.txt; }
  printf "%s\t%s\n" $f "$(grep 'Finished transaction' log.txt | awk '{s+=$4} END {print s}')"
done
cp examples/*.md "$out/"
cd "$here" && rm -rf "$copy"

#!/bin/sh
# Installs the tutorial in rocq-web (Rocq in the browser,
# https://thery.github.io/rocq-web/) as the example "prooftext-tutorial": the one
# file tutorial.v, the whole tutorial to step through.
#   usage: sh rocq-web.sh EXAMPLES
# EXAMPLES is the examples directory of a rocq-web checkout
# (app/public/examples).  Copies tutorial.v to EXAMPLES/prooftext-tutorial, and
# adds the entry of the example to EXAMPLES/index.json, after the entry
# "xtext" (the prooftext example of rocq-web), unless an entry "prooftext-tutorial" is there already.  The page opens
# it with ?example=prooftext-tutorial&file=tutorial.v.
here=$(cd "$(dirname "$0")" && pwd)
ex=$1
[ -n "$ex" ] && [ -f "$ex/index.json" ] ||
  { echo "usage: sh rocq-web.sh EXAMPLES (a directory with index.json)" >&2; exit 2; }
dest=$ex/prooftext-tutorial
rm -rf "$dest"; mkdir -p "$dest"
cp "$here/tutorial.v" "$dest/"
entry='  {"id": "prooftext-tutorial", "title": "prooftext tutorial", "description": "The prooftext tutorial in one file to step through: the proof of a lemma written as text, in other languages, with its tags, for a proof in progress, with switches (github.com/thery/rocq-text, prooftext/TUTORIAL.md).", "files": ["tutorial.v"]},'
if grep -q '"id": "prooftext-tutorial"' "$ex/index.json"; then
  echo "rocq-web.sh: index.json has an entry prooftext-tutorial already: not changed"
else
  awk -v e="$entry" '{ print } /"id": "xtext",/ && !done { print e; done = 1 }' \
    "$ex/index.json" > "$ex/index.json.new" && mv "$ex/index.json.new" "$ex/index.json"
  grep -q '"id": "prooftext-tutorial"' "$ex/index.json" ||
    { echo "rocq-web.sh: no entry xtext in index.json; add this line by hand:"; echo "$entry"; }
fi
echo "rocq-web.sh: $dest/tutorial.v"

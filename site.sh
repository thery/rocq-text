#!/bin/sh
# The web site of rocq-text (https://thery.github.io/rocq-text/), from the
# repository's own examples only:
#   OUT/index.html        the home page: the parts, their documents, the galleries
#   OUT/txt/              the gallery of proof texts (textformat/gallery.sh):
#                         prooftext's texts (and in the other languages),
#                         the same checked by cyp, cyp's examples checked
#   usage: sh site.sh [OUT]          (default: _site; under the home directory,
#                                     typst is a snap)
# Needs what `make` and textformat/gallery.sh need: an opam switch with rocq-elpi >= 3.7.0,
# typst 0.15, qpdf.  The repository is not written (cyp runs on a copy of
# its examples).
set -e
here=$(cd "$(dirname "$0")" && pwd)
out=${1:-$here/_site}
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
ulimit -v 8000000
make -C "$here" all > /dev/null
rm -rf "$out"; mkdir -p "$out"
out=$(cd "$out" && pwd)

# cyp's examples, checked, in a copy
ex=$out/.work/examples   # named examples: gallery.sh keeps no directory for it
mkdir -p "$out/.work"; cp -r "$here/cyp/examples" "$ex"
rm -f "$ex"/*.checked.md
export CYP_LIB="$here/cyp/vernac"
# exit code 1 (a step not proved: some examples show errors) is expected;
# 2 (cyp cannot run) or no checked text written stops the site
for f in "$ex"/*.md; do
  b=$(basename "$f" .md)
  rc=0
  (cd "$ex" && "$here/cyp/_build/default/bin/cyp.exe" "$b.md" > "$out/.work/$b.log" 2>&1) || rc=$?
  if [ $rc -ge 2 ] || [ ! -f "$ex/$b.checked.md" ]; then
    echo "site.sh: cyp failed on cyp/examples/$b.md (exit $rc):"; cat "$out/.work/$b.log"; exit 1
  fi
done

pt="-R $here/prooftext ProofText"
sh "$here/textformat/gallery.sh" \
  --source-root "CypV=https://github.com/thery/rocq-text/blob/main/cyp/vernac/" \
  "$out/txt" \
  "prooftext:Texts written by prooftext from Rocq proofs:$pt:$here/prooftext/examples/*.md" \
  "prooftext-languages:The same texts in other languages:$pt:$here/prooftext/examples/*/*.md" \
  "prooftext-checked:prooftext's texts checked by cyp:$pt:$here/prooftext/cyp-check/*.checked.md $here/prooftext/cyp-check/*/*.checked.md" \
  "cyp:cyp's examples, checked:-Q $ex CypExamples:$ex/*.checked.md"
rm -rf "$out/.work"
touch "$out/.nojekyll"

gh=https://github.com/thery/rocq-text/blob/main
cat > "$out/index.html" <<EOF
<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>rocq-text</title>
<style>
:root { --bg: #fdfdfb; --fg: #1d1d1b; --muted: #6b6b66; --link: #1f5fa8; --rule: #e3e3dc; }
@media (prefers-color-scheme: dark) {
  :root { --bg: #17181a; --fg: #e8e8e3; --muted: #9a9a94; --link: #7fb2ee; --rule: #33343a; }
}
body { background: var(--bg); color: var(--fg); font: 16px/1.5 system-ui, sans-serif;
       max-width: 44rem; margin: 2rem auto; padding: 0 1rem; }
h1 { font-size: 1.6rem; margin-bottom: .3rem; }
h2 { font-size: 1.15rem; margin: 1.8rem 0 .2rem; }
p.intro, span.what { color: var(--muted); }
ul { list-style: none; padding: 0; }
li { padding: .7rem 0; border-top: 1px solid var(--rule); }
a { color: var(--link); text-decoration: none; font-weight: 600; }
a:hover { text-decoration: underline; }
span.what { display: block; }
span.what a { font-weight: 400; }
</style></head><body>
<h1>rocq-text</h1>
<p class="intro">Generating text for Rocq: proofs written as text, checked step by step,
and text written from Rocq proofs.  Sources:
<a href="https://github.com/thery/rocq-text">github.com/thery/rocq-text</a>.</p>

<h2>The gallery</h2>
<ul>
  <li><a href="txt/index.html">Proof texts</a>
    <span class="what">Each text as a web page (its formulas as mathematics) and a PDF:
    the texts written by prooftext from Rocq proofs, in ten languages, the same checked by cyp,
    and cyp's own examples, checked.</span></li>
</ul>

<h2>The parts</h2>
<ul>
  <li><a href="$gh/prooftext/README.md">prooftext</a>
    <span class="what"><code>ExtractText foo.</code> writes the proof term of <code>foo</code> as a text,
    after <i>Extracting Text from Proofs</i> (Coscoy, Kahn, Théry, TLCA 1995) and Y. Coscoy's thesis.</span></li>
  <li><a href="$gh/cyp/README.md">cyp</a>
    <span class="what">A proof written in Markdown, checked step by step by Rocq;
    tutorial: <a href="$gh/cyp/TUTORIAL.md">TUTORIAL.md</a>.</span></li>
  <li><a href="$gh/textformat/README.md">textformat</a> and <a href="$gh/lexicon/README.md">lexicon</a>
    <span class="what">The format of proof texts, their PDF and web pages, and their words in ten languages,
    shared by prooftext and cyp.</span></li>
</ul>
</body></html>
EOF
n=$(grep -c . "$out/txt/failures.txt" || true)
echo "site.sh: $out ($(find "$out" -name '*.html' | wc -l) pages, $n failures in txt/failures.txt)"

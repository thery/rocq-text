# Maintaining rocq-text

Notes for the maintainer; users need only [README.md](README.md).

## The web site

`sh site.sh` (or `make site`) builds the site
(https://thery.github.io/rocq-text/) into `_site/`, from the
repository's own examples: a home page and the gallery of proof texts
(`textformat/gallery.sh`: prooftext's texts in ten languages, the same
checked by cyp, cyp's examples checked), each text as a web page and a
PDF.  It stops when cyp cannot run on one of its examples (exit code 2, or
no checked text written).  It takes about 18 minutes and needs typst and the switch above, so
it is not built by CI: the site is published from the branch `gh-pages`,
made from `_site/` by hand:

```shell
sh site.sh
git worktree add --orphan -b gh-pages ../rocq-text-pages   # the first time
rsync -a --delete --exclude .git _site/ ../rocq-text-pages/
(cd ../rocq-text-pages && git add -A && git commit -m "site" && git push origin gh-pages)
```



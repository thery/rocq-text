#!/bin/sh
# Regenerate every example with the mechanisms of PROOFTEXT_OFF switched off;
# print one line per text: name, time, items, chars.
# the current opam switch; OPAM_SWITCH (and OPAMROOT) choose another one
if [ -n "${OPAM_SWITCH:-}" ]; then eval "$(opam env --switch="$OPAM_SWITCH" --set-switch 2>/dev/null)" || true; fi
for v in paper lemmas inductive thesis stdlib elim_type; do sh measure.sh $v.v; done

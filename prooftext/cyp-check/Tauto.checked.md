---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis.
flags: -R /home/thery/git/coq_tmp-goals/prooftext ProofText
by: tauto | congruence | lia | firstorder | auto
---

# Tauto

✅ Let `A B C : Prop`{.var}. Assume `A`{.hyp} (h1), `B`{.hyp} (h2) and `A -> B -> C`{.hyp} (h3). We prove `C`{.claim}.

- ✅ Applying *h3*{.just} to *h1*{.just} and *h2*{.just}, we have `C`{.claim}.

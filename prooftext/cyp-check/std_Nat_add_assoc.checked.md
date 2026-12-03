---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations.
flags: -R /home/thery/git/coq_tmp-prooftextnt/prooftext ProofText
by: tauto | congruence | lia | firstorder | auto
---

# Nat.add_assoc

✅ Let `n m p : nat`{.var}. We prove `n + (m + p) = n + m + p`{.claim}.

- ✅ By *arith*{.just} we have `n + (m + p) = n + m + p`{.claim}.

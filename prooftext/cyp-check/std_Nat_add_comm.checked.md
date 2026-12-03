---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations.
flags: -R /home/thery/git/rocq-text/prooftext ProofText
by: tauto | congruence | lia | firstorder | auto
---

# Nat.add_comm

✅ Let `n m : nat`{.var}. We prove `n + m = m + n`{.claim}.

- ✅ By *arith*{.just} we have `n + m = m + n`{.claim}.

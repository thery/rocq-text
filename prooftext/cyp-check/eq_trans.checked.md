---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive.
flags: -R /home/thery/git/coq_tmp-goals/prooftext ProofText
by: tauto | congruence | lia | firstorder | auto
---

# eq_trans'

✅ Let `a b c : nat`{.var}. Assume `a = b`{.hyp} (H1) and `b = c`{.hyp} (H2). We prove `a = c`{.claim}.

- ✅ By *H2*{.just} we have `b = c`{.claim}.
- ✅ By *H1*{.just} we have `a = b`{.claim}.
- ✅ Rewriting with `a = b`{.fact} from right to left (eq_ind_r), we get `a = c`{.claim}.

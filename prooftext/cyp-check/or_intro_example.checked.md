---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper.
flags: -R /home/thery/git/coq_tmp-goals/prooftext ProofText
by: tauto | congruence | lia | firstorder | auto
---

# or_intro_example

✅ Let `A B C : Prop`{.var}. Assume `A`{.hyp} (h). We prove `B \/ A \/ C`{.claim}.

- ✅ By definition of or (*or_introl*{.just}), from *h*{.just} we deduce `A \/ C`{.claim}.
- ✅ By definition of or (*or_intror*{.just}), we have `B \/ A \/ C`{.claim}.

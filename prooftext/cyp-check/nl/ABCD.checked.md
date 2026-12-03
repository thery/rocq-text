---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis.
lang: nl
flags: -R /home/thery/git/coq_tmp-goals/prooftext ProofText
by: tauto | congruence | lia | firstorder | auto
---

# ABCD

✅ Laat `A B C D : Prop`{.var}. Stel `A -> B -> C -> D`{.hyp} (h1), `A -> C -> B`{.hyp} (h2), `A -> C`{.hyp} (h3) en `A`{.hyp} (h4). We bewijzen `D`{.claim}.

- ✅ Volgens *h4*{.just} er geldt `A`{.claim}.
- ✅ Door toepassing van *h2*{.just}, er geldt `B`{.claim}.
  - ✅ Volgens *h4*{.just} er geldt `A`{.claim}.
  - ✅ Door toepassing van *h3*{.just} op *h4*{.just}, er geldt `C`{.claim}.
- ✅ Door toepassing van *h3*{.just} op *h4*{.just}, er geldt `C`{.claim}.
- ✅ Door toepassing van *h1*{.just}, er geldt `D`{.claim}.

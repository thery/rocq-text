(* The condition 0 of cyp/examples/features.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Ltac rule1_lia := lia.
Elpi Accumulate cyp.db lp:{{
  justify_first {{ (0 < _)%Z }} (ltac "rule1_lia").
}}.
Lemma features_c0
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (c1 : Z.lt Z0 (Z.sub (Z.mul (Zpos (xO xH)) b) a)) :
  Z.lt Z0 (Z.sub (Z.mul (Zpos (xO xH)) b) a).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats features_c0 4.
(* The condition 1 of cyp/examples/features.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: rule rule1_lia
   the proof cyp built: nodes=387 matches=0 funs=4 lets=7 fixes=0 consts=231 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Ltac rule1_lia := lia.
Elpi Accumulate cyp.db lp:{{
  justify_first {{ (0 < _)%Z }} (ltac "rule1_lia").
}}.
Lemma features_c1
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (u : Z := Z.sub b a)
  (c1_1 : Z.lt Z0 u) :
  Z.lt Z0 (Z.sub (Z.mul (Zpos (xO xH)) b) a).
Proof.
  rule1_lia.
Defined.
CypTermStats features_c1 5.
(* The condition 1.1 of cyp/examples/features.md, alone (cyp --extract 1.1).
   Flags of its header: 
   cyp closed it by: rule rule1_lia
   the proof cyp built: nodes=291 matches=0 funs=4 lets=7 fixes=0 consts=169 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Ltac rule1_lia := lia.
Elpi Accumulate cyp.db lp:{{
  justify_first {{ (0 < _)%Z }} (ltac "rule1_lia").
}}.
Lemma features_c1_1
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (u : Z := Z.sub b a) :
  Z.lt Z0 u.
Proof.
  rule1_lia.
Defined.
CypTermStats features_c1_1 4.

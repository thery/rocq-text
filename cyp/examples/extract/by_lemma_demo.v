(* The condition 0 of cyp/examples/by_lemma_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma by_lemma_demo_c0
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d))
  (c1 : Rle (Rmult a c) (Rmult b d)) :
  Rle (Rmult a c) (Rmult b d).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats by_lemma_demo_c0 7.
(* The condition 1 of cyp/examples/by_lemma_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: apply Rmult_le_compat(lra; lra; lra; lra)
   the proof cyp built: nodes=690 matches=0 funs=10 lets=24 fixes=0 consts=389 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma by_lemma_demo_c1
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d)) :
  Rle (Rmult a c) (Rmult b d).
Proof.
  cyp_eapply (Rmult_le_compat); [ (word_lra) | (word_lra) | (word_lra) | (word_lra) ].
Defined.
CypTermStats by_lemma_demo_c1 6.

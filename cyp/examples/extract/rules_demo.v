(* The condition 0 of cyp/examples/rules_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: rule apply Rmult_le_compat(lra; lra; lra; lra)
   the proof cyp built: nodes=690 matches=0 funs=10 lets=24 fixes=0 consts=389 holes=0
 *)
From Stdlib Require Import Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma rules_demo_c0
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d))
  (c1 : Rle (Rmult a c) (Rmult b c))
  (c2 : Rle (Rmult b c) (Rmult b d)) :
  Rle (Rmult a c) (Rmult b d).
Proof.
  cyp_eapply (Rmult_le_compat); [ (word_lra) | (word_lra) | (word_lra) | (word_lra) ].
Defined.
CypTermStats rules_demo_c0 8.
(* The condition 1 of cyp/examples/rules_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: rule apply Rmult_le_compat(lra; lra; lra; lra)
   the proof cyp built: nodes=602 matches=0 funs=8 lets=24 fixes=0 consts=336 holes=0
 *)
From Stdlib Require Import Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma rules_demo_c1
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d)) :
  Rle (Rmult a c) (Rmult b c).
Proof.
  cyp_first (H1); cyp_eapply (Rmult_le_compat); [ (word_lra) | (word_lra) | (word_lra) | (word_lra) ].
Defined.
CypTermStats rules_demo_c1 6.
(* The condition 2 of cyp/examples/rules_demo.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: rule apply Rmult_le_compat(lra; lra; lra; lra)
   the proof cyp built: nodes=652 matches=0 funs=8 lets=24 fixes=0 consts=372 holes=0
 *)
From Stdlib Require Import Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma rules_demo_c2
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d))
  (c1 : Rle (Rmult a c) (Rmult b c)) :
  Rle (Rmult b c) (Rmult b d).
Proof.
  cyp_eapply (Rmult_le_compat); [ (word_lra) | (word_lra) | (word_lra) | (word_lra) ].
Defined.
CypTermStats rules_demo_c2 7.

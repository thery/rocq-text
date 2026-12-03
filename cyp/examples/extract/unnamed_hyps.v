(* The condition 0 of cyp/examples/unnamed_hyps.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)

From CypV Require Import Cyp.
Lemma unnamed_hyps_c0
  (A : Prop)
  (B : Prop)
  (C : Prop)
  (H1 : C)
  (c1 : forall (_ : A) (_ : B), and A (and B C)) :
  forall (_ : A) (_ : B), and A (and B C).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats unnamed_hyps_c0 5.
(* The condition 1 of cyp/examples/unnamed_hyps.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)

From CypV Require Import Cyp.
Lemma unnamed_hyps_c1
  (A : Prop)
  (B : Prop)
  (C : Prop)
  (H1 : C)
  (H2 : A)
  (c1_1 : forall _ : B, and A (and B C)) :
  forall _ : B, and A (and B C).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats unnamed_hyps_c1 6.
(* The condition 1.1 of cyp/examples/unnamed_hyps.md, alone (cyp --extract 1.1).
   Flags of its header: 
   cyp closed it by: split(hypothesis; split(hypothesis; hypothesis))
   the proof cyp built: nodes=14 matches=0 funs=0 lets=0 fixes=0 consts=3 holes=0
 *)

From CypV Require Import Cyp.
Lemma unnamed_hyps_c1_1
  (A : Prop)
  (B : Prop)
  (C : Prop)
  (H1 : C)
  (H2 : A)
  (H3 : B) :
  and A (and B C).
Proof.
  cyp_split; [ (cyp_hypothesis) | (cyp_split; [ (cyp_hypothesis) | (cyp_hypothesis) ]) ].
Defined.
CypTermStats unnamed_hyps_c1_1 6.

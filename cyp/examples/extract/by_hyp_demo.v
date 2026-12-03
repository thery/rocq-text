(* The condition 0 of cyp/examples/by_hyp_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma by_hyp_demo_c0
  (A : Prop)
  (B : Prop)
  (P : forall _ : nat, Prop)
  (Q : forall _ : nat, Prop)
  (n : nat)
  (ha : A)
  (hab : forall _ : A, B)
  (hp : forall (m : nat) (_ : le m n), P m)
  (hq : forall (m : nat) (_ : P m) (_ : B), Q m)
  (c1 : B)
  (c2 : forall _ : le n n, P n)
  (c3 : P n)
  (c4 : Q n) :
  Q n.
Proof.
  cyp_hypothesis.
Defined.
CypTermStats by_hyp_demo_c0 13.
(* The condition 1 of cyp/examples/by_hyp_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: apply hab(hypothesis)
   the proof cyp built: nodes=3 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma by_hyp_demo_c1
  (A : Prop)
  (B : Prop)
  (P : forall _ : nat, Prop)
  (Q : forall _ : nat, Prop)
  (n : nat)
  (ha : A)
  (hab : forall _ : A, B)
  (hp : forall (m : nat) (_ : le m n), P m)
  (hq : forall (m : nat) (_ : P m) (_ : B), Q m) :
  B.
Proof.
  cyp_eapply hab; [ (cyp_hypothesis) ].
Defined.
CypTermStats by_hyp_demo_c1 9.
(* The condition 2 of cyp/examples/by_hyp_demo.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: apply hp
   the proof cyp built: nodes=3 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma by_hyp_demo_c2
  (A : Prop)
  (B : Prop)
  (P : forall _ : nat, Prop)
  (Q : forall _ : nat, Prop)
  (n : nat)
  (ha : A)
  (hab : forall _ : A, B)
  (hp : forall (m : nat) (_ : le m n), P m)
  (hq : forall (m : nat) (_ : P m) (_ : B), Q m)
  (c1 : B) :
  forall _ : le n n, P n.
Proof.
  cyp_eapply hp.
Defined.
CypTermStats by_hyp_demo_c2 10.
(* The condition 3 of cyp/examples/by_hyp_demo.md, alone (cyp --extract 3).
   Flags of its header: 
   cyp closed it by: apply c2(lia)
   the proof cyp built: nodes=224 matches=0 funs=1 lets=7 fixes=0 consts=97 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma by_hyp_demo_c3
  (A : Prop)
  (B : Prop)
  (P : forall _ : nat, Prop)
  (Q : forall _ : nat, Prop)
  (n : nat)
  (ha : A)
  (hab : forall _ : A, B)
  (hp : forall (m : nat) (_ : le m n), P m)
  (hq : forall (m : nat) (_ : P m) (_ : B), Q m)
  (c1 : B)
  (c2 : forall _ : le n n, P n) :
  P n.
Proof.
  cyp_eapply c2; [ (word_lia) ].
Defined.
CypTermStats by_hyp_demo_c3 11.
(* The condition 4 of cyp/examples/by_hyp_demo.md, alone (cyp --extract 4).
   Flags of its header: 
   cyp closed it by: apply hq(hypothesis; hypothesis)
   the proof cyp built: nodes=5 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma by_hyp_demo_c4
  (A : Prop)
  (B : Prop)
  (P : forall _ : nat, Prop)
  (Q : forall _ : nat, Prop)
  (n : nat)
  (ha : A)
  (hab : forall _ : A, B)
  (hp : forall (m : nat) (_ : le m n), P m)
  (hq : forall (m : nat) (_ : P m) (_ : B), Q m)
  (c1 : B)
  (c2 : forall _ : le n n, P n)
  (c3 : P n) :
  Q n.
Proof.
  cyp_eapply hq; [ (cyp_hypothesis) | (cyp_hypothesis) ].
Defined.
CypTermStats by_hyp_demo_c4 12.

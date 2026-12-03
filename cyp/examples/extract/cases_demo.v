(* The condition 0 of cyp/examples/cases_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Lia.
From CypV Require Import Cyp.
Lemma cases_demo_c0
  (n : nat)
  (h : or (@eq nat n O) (@eq nat n (S O)))
  (c1 : @eq nat (Nat.mul n n) n) :
  @eq nat (Nat.mul n n) n.
Proof.
  cyp_hypothesis.
Defined.
CypTermStats cases_demo_c0 3.
(* The condition 1 of cyp/examples/cases_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: match h(lia; lia)
   the proof cyp built: nodes=2385 matches=1 funs=31 lets=18 fixes=0 consts=1330 holes=0
 *)
From Stdlib Require Import Lia.
From CypV Require Import Cyp.
Lemma cases_demo_c1
  (n : nat)
  (h : or (@eq nat n O) (@eq nat n (S O)))
  (c1_1 : forall _ : @eq nat n O, @eq nat (Nat.mul n n) n)
  (c1_2 : forall _ : @eq nat n (S O), @eq nat (Nat.mul n n) n) :
  @eq nat (Nat.mul n n) n.
Proof.
  (cyp_match h); [ (word_lia) | (word_lia) ].
Defined.
CypTermStats cases_demo_c1 4.
(* The condition 1.1 of cyp/examples/cases_demo.md, alone (cyp --extract 1.1).
   Flags of its header: 
   cyp closed it by: no name applies, lia
   the proof cyp built: nodes=747 matches=0 funs=9 lets=8 fixes=0 consts=436 holes=0
 *)
From Stdlib Require Import Lia.
From CypV Require Import Cyp.
Lemma cases_demo_c1_1
  (n : nat)
  (h : or (@eq nat n O) (@eq nat n (S O)))
  (h0 : @eq nat n O) :
  @eq nat (Nat.mul n n) n.
Proof.
  cyp_first (h0); word_lia.
Defined.
CypTermStats cases_demo_c1_1 3.
(* The condition 1.2 of cyp/examples/cases_demo.md, alone (cyp --extract 1.2).
   Flags of its header: 
   cyp closed it by: no name applies, lia
   the proof cyp built: nodes=1136 matches=0 funs=13 lets=9 fixes=0 consts=656 holes=0
 *)
From Stdlib Require Import Lia.
From CypV Require Import Cyp.
Lemma cases_demo_c1_2
  (n : nat)
  (h : or (@eq nat n O) (@eq nat n (S O)))
  (c1_1 : forall _ : @eq nat n O, @eq nat (Nat.mul n n) n)
  (h1 : @eq nat n (S O)) :
  @eq nat (Nat.mul n n) n.
Proof.
  cyp_first (h1); word_lia.
Defined.
CypTermStats cases_demo_c1_2 4.

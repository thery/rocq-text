(* The condition 0 of cyp/examples/gaps_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Bool.
From CypV Require Import Cyp.
Lemma gaps_demo_c0
  (b1 : bool)
  (b2 : bool)
  (c1 : @eq bool (andb b1 b2) (andb b2 b1)) :
  @eq bool (andb b1 b2) (andb b2 b1).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats gaps_demo_c0 3.
(* The condition 1 of cyp/examples/gaps_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: tauto (itauto)
   the proof cyp built: nodes=264 matches=0 funs=0 lets=10 fixes=0 consts=134 holes=0
 *)
From Stdlib Require Import Bool.
From CypV Require Import Cyp.
Lemma gaps_demo_c1
  (b1 : bool)
  (b2 : bool) :
  @eq bool (andb b1 b2) (andb b2 b1).
Proof.
  word_tauto.
Defined.
CypTermStats gaps_demo_c1 2.

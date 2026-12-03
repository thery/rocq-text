(* The condition 0 of cyp/examples/induction_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import List Lia. Import ListNotations.
From CypV Require Import Cyp.
Lemma induction_demo_c0
  (A : Type)
  (a : A)
  (l : list A)
  (c1 : @eq nat (@length A (@app A l (@cons A a (@nil A)))) (S (@length A l))) :
  @eq nat (@length A (@app A l (@cons A a (@nil A)))) (S (@length A l)).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats induction_demo_c0 4.
(* The condition 1 of cyp/examples/induction_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: induction l(hypothesis; auto)
   the proof cyp built: nodes=182 matches=0 funs=6 lets=0 fixes=0 consts=59 holes=8
   holes: 2 in the context (implicit arguments that the proof of another step fixes), printed _: Rocq may not read them
 *)
From Stdlib Require Import List Lia. Import ListNotations.
From CypV Require Import Cyp.
Lemma induction_demo_c1
  (A : Type)
  (a : A)
  (l : list A)
  (c1_1 : @eq nat (@length A (@app A (@nil A) (@cons A a (@nil A))))
  (S (@length _ (@nil _))))
  (c1_2 : forall (x : A) (l' : list A)
  (_ : @eq nat (@length A (@app A l' (@cons A a (@nil A)))) (S (@length A l'))),
@eq nat (@length A (@app A (@cons A x l') (@cons A a (@nil A))))
  (S (@length A (@cons A x l')))) :
  @eq nat (@length A (@app A l (@cons A a (@nil A)))) (S (@length A l)).
Proof.
  (cyp_induction l); [ (cyp_hypothesis) | (word_auto) ].
Defined.
CypTermStats induction_demo_c1 5.
(* The condition 1.1 of cyp/examples/induction_demo.md, alone (cyp --extract 1.1).
   Flags of its header: 
   cyp closed it by: easy
   the proof cyp built: nodes=11 matches=0 funs=0 lets=0 fixes=0 consts=5 holes=2
   holes: 2 in the context (implicit arguments that the proof of another step fixes), printed _: Rocq may not read them
 *)
From Stdlib Require Import List Lia. Import ListNotations.
From CypV Require Import Cyp.
Lemma induction_demo_c1_1
  (A : Type)
  (a : A)
  (l : list A) :
  @eq nat (@length A (@app A (@nil A) (@cons A a (@nil A))))
  (S (@length _ (@nil _))).
Proof.
  word_easy.
Defined.
CypTermStats induction_demo_c1_1 3.
(* The condition 1.2 of cyp/examples/induction_demo.md, alone (cyp --extract 1.2).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
   holes: 2 in the context (implicit arguments that the proof of another step fixes), printed _: Rocq may not read them
 *)
From Stdlib Require Import List Lia. Import ListNotations.
From CypV Require Import Cyp.
Lemma induction_demo_c1_2
  (A : Type)
  (a : A)
  (l : list A)
  (c1_1 : @eq nat (@length A (@app A (@nil A) (@cons A a (@nil A))))
  (S (@length _ (@nil _))))
  (x : A)
  (l' : list A)
  (IH : @eq nat (@length A (@app A l' (@cons A a (@nil A)))) (S (@length A l')))
  (c1_2_1 : @eq nat (S (@length A (@app A l' (@cons A a (@nil A))))) (S (S (@length A l')))) :
  @eq nat (@length A (@app A (@cons A x l') (@cons A a (@nil A))))
  (S (@length A (@cons A x l'))).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats induction_demo_c1_2 8.
(* The condition 1.2.1 of cyp/examples/induction_demo.md, alone (cyp --extract 1.2.1).
   Flags of its header: 
   cyp closed it by: no name applies, auto
   the proof cyp built: nodes=25 matches=0 funs=0 lets=0 fixes=0 consts=9 holes=0
   holes: 2 in the context (implicit arguments that the proof of another step fixes), printed _: Rocq may not read them
 *)
From Stdlib Require Import List Lia. Import ListNotations.
From CypV Require Import Cyp.
Lemma induction_demo_c1_2_1
  (A : Type)
  (a : A)
  (l : list A)
  (c1_1 : @eq nat (@length A (@app A (@nil A) (@cons A a (@nil A))))
  (S (@length _ (@nil _))))
  (x : A)
  (l' : list A)
  (IH : @eq nat (@length A (@app A l' (@cons A a (@nil A)))) (S (@length A l'))) :
  @eq nat (S (@length A (@app A l' (@cons A a (@nil A))))) (S (S (@length A l'))).
Proof.
  cyp_first (IH); word_auto.
Defined.
CypTermStats induction_demo_c1_2_1 7.

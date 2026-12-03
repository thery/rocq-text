(* The condition 0 of cyp/examples/sqrt_square.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma sqrt_square_c0
  (x : R)
  (y : R)
  (H1 : Rle (IZR Z0) x)
  (H2 : Rlt (IZR Z0) y)
  (c1 : @eq R (sqrt (pow x (S (S O)))) x)
  (c2 : @eq R (Rdiv (sqrt (pow x (S (S O)))) y) (Rdiv x y))
  (c3 : @eq R (Rabs (Ropp x)) (Rabs x))
  (c4 : @eq R (Rabs x) x)
  (c5 : @eq R (Rplus (Rdiv (sqrt (pow x (S (S O)))) y) (Rabs (Ropp x)))
  (Rplus (Rdiv x y) x)) :
  @eq R (Rplus (Rdiv (sqrt (pow x (S (S O)))) y) (Rabs (Ropp x)))
  (Rplus (Rdiv x y) x).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats sqrt_square_c0 9.
(* The condition 1 of cyp/examples/sqrt_square.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: apply sqrt_pow2(hypothesis)
   the proof cyp built: nodes=4 matches=0 funs=0 lets=0 fixes=0 consts=1 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma sqrt_square_c1
  (x : R)
  (y : R)
  (H1 : Rle (IZR Z0) x)
  (H2 : Rlt (IZR Z0) y) :
  @eq R (sqrt (pow x (S (S O)))) x.
Proof.
  cyp_eapply (sqrt_pow2); [ (cyp_hypothesis) ].
Defined.
CypTermStats sqrt_square_c1 4.
(* The condition 2 of cyp/examples/sqrt_square.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: congruence
   the proof cyp built: nodes=154 matches=0 funs=2 lets=0 fixes=0 consts=76 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma sqrt_square_c2
  (x : R)
  (y : R)
  (H1 : Rle (IZR Z0) x)
  (H2 : Rlt (IZR Z0) y)
  (c1 : @eq R (sqrt (pow x (S (S O)))) x) :
  @eq R (Rdiv (sqrt (pow x (S (S O)))) y) (Rdiv x y).
Proof.
  word_congruence.
Defined.
CypTermStats sqrt_square_c2 5.
(* The condition 3 of cyp/examples/sqrt_square.md, alone (cyp --extract 3).
   Flags of its header: 
   cyp closed it by: apply Rabs_Ropp
   the proof cyp built: nodes=3 matches=0 funs=0 lets=0 fixes=0 consts=1 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma sqrt_square_c3
  (x : R)
  (y : R)
  (H1 : Rle (IZR Z0) x)
  (H2 : Rlt (IZR Z0) y)
  (c1 : @eq R (sqrt (pow x (S (S O)))) x)
  (c2 : @eq R (Rdiv (sqrt (pow x (S (S O)))) y) (Rdiv x y)) :
  @eq R (Rabs (Ropp x)) (Rabs x).
Proof.
  cyp_eapply (Rabs_Ropp).
Defined.
CypTermStats sqrt_square_c3 6.
(* The condition 4 of cyp/examples/sqrt_square.md, alone (cyp --extract 4).
   Flags of its header: 
   cyp closed it by: apply Rabs_pos_eq(hypothesis)
   the proof cyp built: nodes=4 matches=0 funs=0 lets=0 fixes=0 consts=1 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma sqrt_square_c4
  (x : R)
  (y : R)
  (H1 : Rle (IZR Z0) x)
  (H2 : Rlt (IZR Z0) y)
  (c1 : @eq R (sqrt (pow x (S (S O)))) x)
  (c2 : @eq R (Rdiv (sqrt (pow x (S (S O)))) y) (Rdiv x y))
  (c3 : @eq R (Rabs (Ropp x)) (Rabs x)) :
  @eq R (Rabs x) x.
Proof.
  cyp_eapply (Rabs_pos_eq); [ (cyp_hypothesis) ].
Defined.
CypTermStats sqrt_square_c4 7.
(* The condition 5 of cyp/examples/sqrt_square.md, alone (cyp --extract 5).
   Flags of its header: 
   cyp closed it by: congruence
   the proof cyp built: nodes=216 matches=0 funs=2 lets=0 fixes=0 consts=99 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
Lemma sqrt_square_c5
  (x : R)
  (y : R)
  (H1 : Rle (IZR Z0) x)
  (H2 : Rlt (IZR Z0) y)
  (c1 : @eq R (sqrt (pow x (S (S O)))) x)
  (c2 : @eq R (Rdiv (sqrt (pow x (S (S O)))) y) (Rdiv x y))
  (c3 : @eq R (Rabs (Ropp x)) (Rabs x))
  (c4 : @eq R (Rabs x) x) :
  @eq R (Rplus (Rdiv (sqrt (pow x (S (S O)))) y) (Rabs (Ropp x)))
  (Rplus (Rdiv x y) x).
Proof.
  word_congruence.
Defined.
CypTermStats sqrt_square_c5 8.

(* The condition 0 of cyp/examples/forall_premise.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c0
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))))
  (c12 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH)))))))
  (c13 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xI xH)))))))
  (c14 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xI xH)))))))
  (c15 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xI xH)))))))
  (c16 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO (xO xH))))))))
  (c17 : Rle (Rabs x) (IZR (Zpos (xI (xI (xO xH)))))) :
  Rle (Rabs x) (IZR (Zpos (xI (xI (xO xH))))).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats forall_premise_c0 23.
(* The condition 1 of cyp/examples/forall_premise.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=162 matches=0 funs=1 lets=6 fixes=0 consts=95 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c1
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c1 6.
(* The condition 2 of cyp/examples/forall_premise.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=168 matches=0 funs=1 lets=6 fixes=0 consts=98 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c2
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH)))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c2 7.
(* The condition 3 of cyp/examples/forall_premise.md, alone (cyp --extract 3).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=168 matches=0 funs=1 lets=6 fixes=0 consts=98 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c3
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c3 8.
(* The condition 4 of cyp/examples/forall_premise.md, alone (cyp --extract 4).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=174 matches=0 funs=1 lets=6 fixes=0 consts=101 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c4
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c4 9.
(* The condition 5 of cyp/examples/forall_premise.md, alone (cyp --extract 5).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=174 matches=0 funs=1 lets=6 fixes=0 consts=101 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c5
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH)))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c5 10.
(* The condition 6 of cyp/examples/forall_premise.md, alone (cyp --extract 6).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=174 matches=0 funs=1 lets=6 fixes=0 consts=101 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c6
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH)))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c6 11.
(* The condition 7 of cyp/examples/forall_premise.md, alone (cyp --extract 7).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=174 matches=0 funs=1 lets=6 fixes=0 consts=101 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c7
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH)))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c7 12.
(* The condition 8 of cyp/examples/forall_premise.md, alone (cyp --extract 8).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c8
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH)))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c8 13.
(* The condition 9 of cyp/examples/forall_premise.md, alone (cyp --extract 9).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c9
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c9 14.
(* The condition 10 of cyp/examples/forall_premise.md, alone (cyp --extract 10).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c10
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c10 15.
(* The condition 11 of cyp/examples/forall_premise.md, alone (cyp --extract 11).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c11
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c11 16.
(* The condition 12 of cyp/examples/forall_premise.md, alone (cyp --extract 12).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c12
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c12 17.
(* The condition 13 of cyp/examples/forall_premise.md, alone (cyp --extract 13).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c13
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))))
  (c12 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xI xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c13 18.
(* The condition 14 of cyp/examples/forall_premise.md, alone (cyp --extract 14).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c14
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))))
  (c12 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH)))))))
  (c13 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xI xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xI xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c14 19.
(* The condition 15 of cyp/examples/forall_premise.md, alone (cyp --extract 15).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=180 matches=0 funs=1 lets=6 fixes=0 consts=104 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c15
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))))
  (c12 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH)))))))
  (c13 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xI xH)))))))
  (c14 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xI xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xI xH)))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c15 20.
(* The condition 16 of cyp/examples/forall_premise.md, alone (cyp --extract 16).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=186 matches=0 funs=1 lets=6 fixes=0 consts=107 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c16
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))))
  (c12 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH)))))))
  (c13 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xI xH)))))))
  (c14 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xI xH)))))))
  (c15 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xI xH))))))) :
  Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO (xO xH))))))).
Proof.
  word_lra.
Defined.
CypTermStats forall_premise_c16 21.
(* The condition 17 of cyp/examples/forall_premise.md, alone (cyp --extract 17).
   Flags of its header: 
   cyp closed it by: apply grid_bound(rule bound_from_hyp; rule bound_from_hyp; lia)
   the proof cyp built: nodes=1041 matches=0 funs=8 lets=9 fixes=0 consts=603 holes=0
 *)
From Stdlib Require Import ZArith Reals Lra Lia.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of forall_premise.md: a lemma with a premise on all the
   integers k, which cyp closes by its default tactics (lia) *)
From Stdlib Require Import ZArith Reals Lra Lia.
Local Open Scope R_scope.
(* x = j 2^e - n, with |x| <= c: a bound b of all the integers of the form
   k 2^e - n bounded by c bounds x too *)
Lemma grid_bound (x : R) (j e n c b : Z) :
  x = IZR (j * 2 ^ e - n) -> Rabs x <= IZR c ->
  (forall k : Z, (Z.abs (k * 2 ^ e - n) <= c)%Z -> (Z.abs (k * 2 ^ e - n) <= b)%Z) ->
  Rabs x <= IZR b.
Proof.
  intros -> Hc Hb.
  rewrite <- abs_IZR in *.
  apply IZR_le, Hb, le_IZR, Hc.
Qed.
(* the premises x = IZR (j * 2 ^ e - n) and Rabs x <= IZR c of grid_bound
   have j, e, n, c to be found: a hypothesis gives them *)
Ltac bound_from_hyp := eassumption.
Elpi Accumulate cyp.db lp:{{
  justify {{ (Rabs _ <= IZR _)%R }} (ltac "bound_from_hyp").
  justify {{ _ = IZR _ }} (ltac "bound_from_hyp").
}}.
Lemma forall_premise_c17
  (x : R)
  (y : R)
  (j : Z)
  (H1 : @eq R x
  (IZR
     (Z.sub (Z.mul j (Z.pow (Zpos (xO xH)) (Zpos (xO (xO xH)))))
        (Zneg (xI (xO xH))))))
  (H2 : Rle (Rabs x) (IZR (Zpos (xO (xO (xI xH))))))
  (H3 : Rlt (IZR Z0) y)
  (c1 : Rlt (IZR Z0) (Rplus y (IZR (Zpos xH))))
  (c2 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO xH)))))
  (c3 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI xH)))))
  (c4 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO xH))))))
  (c5 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO xH))))))
  (c6 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI xH))))))
  (c7 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI xH))))))
  (c8 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO xH)))))))
  (c9 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xO xH)))))))
  (c10 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xO xH)))))))
  (c11 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xO xH)))))))
  (c12 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xI xH)))))))
  (c13 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xO (xI xH)))))))
  (c14 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xI (xI xH)))))))
  (c15 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xI (xI (xI xH)))))))
  (c16 : Rlt (IZR Z0) (Rplus y (IZR (Zpos (xO (xO (xO (xO xH)))))))) :
  Rle (Rabs x) (IZR (Zpos (xI (xI (xO xH))))).
Proof.
  cyp_eapply (grid_bound); [ (bound_from_hyp) | (bound_from_hyp) | (word_lia) ].
Defined.
CypTermStats forall_premise_c17 22.

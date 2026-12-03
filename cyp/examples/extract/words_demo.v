(* The condition 0 of cyp/examples/words_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The words of words_demo.md: a justification word may be several words,
   as a paper writes them: *monotone product*{.just} *)
Elpi Accumulate cyp.db lp:{{
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the rules named "monotone product", and only them *)
CypJustification "monotone product" := rules.
(* an Ltac tactic; the blanks are collapsed: the word is "linear arithmetic" *)
Ltac words_lra := lra.
CypJustification "linear  arithmetic" := words_lra.
Lemma words_demo_c0
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d))
  (c1 : Rle (Rmult a c) (Rmult b c))
  (c2 : Rle (Rmult b c) (Rmult b d))
  (c3 : Rle (IZR Z0) (Rmult b c))
  (c4 : Rle (Rmult a c) (Rmult b d)) :
  Rle (Rmult a c) (Rmult b d).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats words_demo_c0 10.
(* The condition 1 of cyp/examples/words_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: rule monotone product: apply Rmult_le_compat_r(lra; lra)
   the proof cyp built: nodes=347 matches=0 funs=5 lets=12 fixes=0 consts=195 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The words of words_demo.md: a justification word may be several words,
   as a paper writes them: *monotone product*{.just} *)
Elpi Accumulate cyp.db lp:{{
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the rules named "monotone product", and only them *)
CypJustification "monotone product" := rules.
(* an Ltac tactic; the blanks are collapsed: the word is "linear arithmetic" *)
Ltac words_lra := lra.
CypJustification "linear  arithmetic" := words_lra.
Lemma words_demo_c1
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d)) :
  Rle (Rmult a c) (Rmult b c).
Proof.
  cyp_eapply (Rmult_le_compat_r); [ (word_lra) | (word_lra) ].
Defined.
CypTermStats words_demo_c1 6.
(* The condition 2 of cyp/examples/words_demo.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: rule monotone product: apply Rmult_le_compat_l(lra; lra)
   the proof cyp built: nodes=397 matches=0 funs=5 lets=12 fixes=0 consts=231 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The words of words_demo.md: a justification word may be several words,
   as a paper writes them: *monotone product*{.just} *)
Elpi Accumulate cyp.db lp:{{
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the rules named "monotone product", and only them *)
CypJustification "monotone product" := rules.
(* an Ltac tactic; the blanks are collapsed: the word is "linear arithmetic" *)
Ltac words_lra := lra.
CypJustification "linear  arithmetic" := words_lra.
Lemma words_demo_c2
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d))
  (c1 : Rle (Rmult a c) (Rmult b c)) :
  Rle (Rmult b c) (Rmult b d).
Proof.
  cyp_eapply (Rmult_le_compat_l); [ (word_lra) | (word_lra) ].
Defined.
CypTermStats words_demo_c2 7.
(* The condition 4 of cyp/examples/words_demo.md, alone (cyp --extract 4).
   Flags of its header: 
   cyp closed it by: linear arithmetic
   the proof cyp built: nodes=314 matches=0 funs=4 lets=6 fixes=0 consts=181 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The words of words_demo.md: a justification word may be several words,
   as a paper writes them: *monotone product*{.just} *)
Elpi Accumulate cyp.db lp:{{
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotone product" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the rules named "monotone product", and only them *)
CypJustification "monotone product" := rules.
(* an Ltac tactic; the blanks are collapsed: the word is "linear arithmetic" *)
Ltac words_lra := lra.
CypJustification "linear  arithmetic" := words_lra.
Lemma words_demo_c4
  (a : R)
  (b : R)
  (c : R)
  (d : R)
  (H1 : and (Rle (IZR Z0) a) (Rle a b))
  (H2 : and (Rle (IZR Z0) c) (Rle c d))
  (c1 : Rle (Rmult a c) (Rmult b c))
  (c2 : Rle (Rmult b c) (Rmult b d))
  (c3 : Rle (IZR Z0) (Rmult b c)) :
  Rle (Rmult a c) (Rmult b d).
Proof.
  words_lra.
Defined.
CypTermStats words_demo_c4 9.

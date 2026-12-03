(* The condition 0 of cyp/examples/named_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: lra
   the proof cyp built: nodes=314 matches=0 funs=4 lets=6 fixes=0 consts=181 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of named_demo.md: a product of nonnegative reals is monotone
   in each factor, the rules named monotonicity *)
Elpi Accumulate cyp.db lp:{{
  named "monotonicity" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotonicity" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the justification *monotonicity*{.just} means these rules, and only them *)
CypJustification "monotonicity" := rules.
Lemma named_demo_c0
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
  word_lra.
Defined.
CypTermStats named_demo_c0 8.
(* The condition 1 of cyp/examples/named_demo.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: rule monotonicity: apply Rmult_le_compat_r(lra; lra)
   the proof cyp built: nodes=347 matches=0 funs=5 lets=12 fixes=0 consts=195 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of named_demo.md: a product of nonnegative reals is monotone
   in each factor, the rules named monotonicity *)
Elpi Accumulate cyp.db lp:{{
  named "monotonicity" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotonicity" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the justification *monotonicity*{.just} means these rules, and only them *)
CypJustification "monotonicity" := rules.
Lemma named_demo_c1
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
CypTermStats named_demo_c1 6.
(* The condition 2 of cyp/examples/named_demo.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: rule monotonicity: apply Rmult_le_compat_l(lra; lra)
   the proof cyp built: nodes=397 matches=0 funs=5 lets=12 fixes=0 consts=231 holes=0
 *)
From Stdlib Require Import Reals Lra.
From CypV Require Import Cyp.
Open Scope R_scope.
(* The rules of named_demo.md: a product of nonnegative reals is monotone
   in each factor, the rules named monotonicity *)
Elpi Accumulate cyp.db lp:{{
  named "monotonicity" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_r }}).
  named "monotonicity" {{ (_ * _ <= _ * _)%R }} (apply {{ Rmult_le_compat_l }}).
}}.
(* the justification *monotonicity*{.just} means these rules, and only them *)
CypJustification "monotonicity" := rules.
Lemma named_demo_c2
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
CypTermStats named_demo_c2 7.

(* The condition 0 of cyp/examples/square_pos.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: lia
   the proof cyp built: nodes=189 matches=0 funs=2 lets=5 fixes=0 consts=111 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Lemma square_pos_c0
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (c1 : Z.lt Z0 (Z.sub (Z.mul b b) (Z.mul a a)))
  (c2 : Z.lt Z0 (Z.add (Z.sub b a) (Zpos xH)))
  (c3 : Z.lt Z0 (Z.sub a b))
  (c4 : Z.le Z0 (Z.mul a a)) :
  Z.lt (Z.mul a a) (Z.mul b b).
Proof.
  word_lia.
Defined.
CypTermStats square_pos_c0 7.
(* The condition 1 of cyp/examples/square_pos.md, alone (cyp --extract 1).
   Flags of its header: 
   cyp closed it by: lia
   the proof cyp built: nodes=199 matches=0 funs=2 lets=5 fixes=0 consts=118 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Lemma square_pos_c1
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (c1_1 : Z.lt Z0 (Z.mul (Z.add b a) (Z.sub b a))) :
  Z.lt Z0 (Z.sub (Z.mul b b) (Z.mul a a)).
Proof.
  word_lia.
Defined.
CypTermStats square_pos_c1 4.
(* The condition 1.1 of cyp/examples/square_pos.md, alone (cyp --extract 1.1).
   Flags of its header: 
   cyp closed it by: nia
   the proof cyp built: nodes=386 matches=0 funs=3 lets=5 fixes=0 consts=241 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Lemma square_pos_c1_1
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (c1_1_1 : and (Z.lt Z0 (Z.add b a)) (Z.lt Z0 (Z.sub b a))) :
  Z.lt Z0 (Z.mul (Z.add b a) (Z.sub b a)).
Proof.
  word_nia.
Defined.
CypTermStats square_pos_c1_1 4.
(* The condition 1.1.1 of cyp/examples/square_pos.md, alone (cyp --extract 1.1.1).
   Flags of its header: 
   cyp closed it by: split(lia; lia)
   the proof cyp built: nodes=416 matches=0 funs=5 lets=10 fixes=0 consts=249 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Lemma square_pos_c1_1_1
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b)) :
  and (Z.lt Z0 (Z.add b a)) (Z.lt Z0 (Z.sub b a)).
Proof.
  cyp_first (H1); cyp_split; [ (word_lia) | (word_lia) ].
Defined.
CypTermStats square_pos_c1_1_1 3.
(* The condition 2 of cyp/examples/square_pos.md, alone (cyp --extract 2).
   Flags of its header: 
   cyp closed it by: lia
   the proof cyp built: nodes=189 matches=0 funs=3 lets=5 fixes=0 consts=111 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Lemma square_pos_c2
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (c1 : Z.lt Z0 (Z.sub (Z.mul b b) (Z.mul a a))) :
  Z.lt Z0 (Z.add (Z.sub b a) (Zpos xH)).
Proof.
  word_lia.
Defined.
CypTermStats square_pos_c2 4.
(* The condition 4 of cyp/examples/square_pos.md, alone (cyp --extract 4).
   Flags of its header: 
   cyp closed it by: lia
   the proof cyp built: nodes=211 matches=0 funs=4 lets=5 fixes=0 consts=121 holes=0
 *)
From Stdlib Require Import ZArith Lia.
From CypV Require Import Cyp.
Open Scope Z_scope.
Lemma square_pos_c4
  (a : Z)
  (b : Z)
  (H1 : and (Z.lt Z0 a) (Z.lt a b))
  (c1 : Z.lt Z0 (Z.sub (Z.mul b b) (Z.mul a a)))
  (c2 : Z.lt Z0 (Z.add (Z.sub b a) (Zpos xH)))
  (c3 : Z.lt Z0 (Z.sub a b)) :
  Z.le Z0 (Z.mul a a).
Proof.
  word_lia.
Defined.
CypTermStats square_pos_c4 6.

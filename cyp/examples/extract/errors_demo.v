(* The condition 0 of cyp/examples/errors_demo.md, alone (cyp --extract 0).
   Flags of its header: 
   cyp closed it by: hypothesis
   the proof cyp built: nodes=1 matches=0 funs=0 lets=0 fixes=0 consts=0 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma errors_demo_c0
  (n : nat)
  (h : le n (S (S (S O))))
  (c2 : le n (S (S (S (S (S (S O)))))))
  (c3 : le n (S (S (S (S (S (S (S O))))))))
  (c5 : le n (S (S (S (S (S (S (S (S O)))))))))
  (c6 : le n (S (S (S (S (S O)))))) :
  le n (S (S (S (S (S O))))).
Proof.
  cyp_hypothesis.
Defined.
CypTermStats errors_demo_c0 6.
(* The condition 4.1 of cyp/examples/errors_demo.md, alone (cyp --extract 4.1).
   Flags of its header: 
   cyp closed it by: lia
   the proof cyp built: nodes=516 matches=0 funs=3 lets=10 fixes=0 consts=285 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma errors_demo_c4_1
  (n : nat)
  (h : le n (S (S (S O))))
  (c2 : le n (S (S (S (S (S (S O)))))))
  (c3 : le n (S (S (S (S (S (S (S O))))))))
  (k : @eq nat n O) :
  le n (S O).
Proof.
  cyp_first (k); word_lia.
Defined.
CypTermStats errors_demo_c4_1 5.
(* The condition 6 of cyp/examples/errors_demo.md, alone (cyp --extract 6).
   Flags of its header: 
   cyp closed it by: lia
   the proof cyp built: nodes=593 matches=0 funs=1 lets=10 fixes=0 consts=324 holes=0
 *)
From Stdlib Require Import Arith Lia.
From CypV Require Import Cyp.
Lemma errors_demo_c6
  (n : nat)
  (h : le n (S (S (S O))))
  (c2 : le n (S (S (S (S (S (S O)))))))
  (c3 : le n (S (S (S (S (S (S (S O))))))))
  (c5 : le n (S (S (S (S (S (S (S (S O))))))))) :
  le n (S (S (S (S (S O))))).
Proof.
  cyp_first (h); word_lia.
Defined.
CypTermStats errors_demo_c6 5.

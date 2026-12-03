(* The reals are arithmetic for prooftext (arith-conclusion,
   elpi/transducer.elpi): their equality and their orders.  Required by the
   files whose proofs are on the reals, after ExtractText.  (R and Rlt are
   notations for the constants RbaseSymbolsImpl.R and RbaseSymbolsImpl.Rlt,
   which ProofText Arith records.) *)
From Stdlib Require Import Reals.
From ProofText Require Import ExtractText.

ProofText Arith Type R.
ProofText Arith Relation Rle.
ProofText Arith Relation Rlt.
ProofText Arith Relation Rge.
ProofText Arith Relation Rgt.

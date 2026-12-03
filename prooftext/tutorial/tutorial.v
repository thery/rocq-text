(* ================================================================== *)
(*  prooftext tutorial, in one Rocq file                               *)
(* ================================================================== *)

(* This file follows the tutorial prooftext/TUTORIAL.md
   (https://github.com/thery/rocq-text), section by section.  Step through
   it (Alt+↓ in rocq-web, or your editor's "next command") and read what
   Rocq prints after each ExtractText command.

   prooftext does the opposite of cyp: it takes a proof that Rocq has
   checked and writes it as a text, one list item per step. *)

From Stdlib Require Import Arith.
From ProofText Require Import ExtractText.

(* ------------------------------------------------------------------ *)
(* 2. A first text *)

(* Any proof will do: a script, or a term.  ExtractText reads the proof
   term that Rocq built, not the script. *)
Lemma or_commut (A B : Prop) : A \/ B -> B \/ A.
Proof. intros h. destruct h as [a|b]. right. exact a. left. exact b. Qed.

(* The text, printed in the messages.  The first line is the statement
   (Let, Assume, We prove); each item is one step; the names in
   parentheses are the rules and lemmas used. *)
ExtractText or_commut.

(* ------------------------------------------------------------------ *)
(* 3. The tagged form *)

(* The same text in the format of proof texts: a header, a title, and
   each formula with its role ({.var}, {.hyp}, {.claim}, {.fact}) and each
   justification *in this form*{.just}.  This is the form cyp checks. *)
#[tags] ExtractText or_commut.

(* ------------------------------------------------------------------ *)
(* 4. Induction *)

(* An induction is a case analysis with an induction hypothesis: one
   item per case; the induction hypothesis keeps the name the script gave
   it (IH). *)
Lemma add_0_r (n : nat) : n + 0 = n.
Proof. induction n as [|m IH]. reflexivity. simpl. rewrite IH. reflexivity. Qed.

ExtractText add_0_r.

(* ------------------------------------------------------------------ *)
(* 5. Other languages *)

(* The same proofs in French and in German.  The languages are those of
   the lexicon: en, fr, it, de, nl, ru, zh, ar, ko, la. *)
ExtractText or_commut in "fr".
ExtractText add_0_r in "de".

(* ------------------------------------------------------------------ *)
(* 6. A proof in progress *)

(* Inside an unfinished proof, ExtractText_partial writes the proof so
   far; each open goal is written "Prove G" where it is.  It ends the
   proof, as Abort does. *)
Lemma and_swap (A B : Prop) : A /\ B -> B /\ A.
Proof. intros [a b]. split.
ExtractText_partial.

(* ------------------------------------------------------------------ *)
(* 7. Switches *)

(* Switches change how texts are written.  Each is set by an environment
   variable (PROOFTEXT_CONTRACTION=none, ...), or its default is changed
   in the file, as here; this lasts to the end of the file.

   By default (contraction guarded) an application of hypotheses is one
   step: "Applying f to a, we have B". *)
Lemma imp_trans (A B C : Prop) : (A -> B) -> (B -> C) -> A -> C.
Proof. intros f g a. exact (g (f a)). Qed.

ExtractText imp_trans.

(* With the contraction none, every function and argument is a step of
   its own. *)
Elpi Accumulate prooftext.db lp:{{
  :before "prooftext-switch"
  prooftext-switch "contraction" "PROOFTEXT_CONTRACTION" "none" :- !.
}}.

ExtractText imp_trans.

(* ------------------------------------------------------------------ *)
(* 9. Arithmetic *)

(* A long subproof (here: of at least 50 nodes) is first tried with
   tactics; one whose conclusion is arithmetic (an equality or an order on
   nat, Z, N, or R with ArithReals) is named "arith".  Pos.lt, the order
   of the positive numbers, is not in the list: its step reads "lia". *)
From Stdlib Require Import PArith Lia.
Elpi Accumulate prooftext.db lp:{{
  :before "prooftext-threshold" prooftext-threshold 50 :- !.
}}.
Lemma pos_lt (p q : positive) :
  (p <= q)%positive -> (forall n : nat, n = n) /\ (p < q + 1)%positive.
Proof. intro H. split; [reflexivity | lia]. Qed.

ExtractText pos_lt.

(* ProofText Arith adds a relation (or, with Type, a type for equalities)
   to the list, until the end of the file. *)
ProofText Arith Relation Pos.lt.

ExtractText pos_lt.

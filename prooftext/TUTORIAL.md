# Writing a Rocq proof as text: a prooftext tutorial

This tutorial is for a Rocq user who has never used prooftext.  It shows,
one small example at a time, how to turn a proof that Rocq has checked
into a text.  All the examples are in one Rocq file,
[tutorial/tutorial.v](tutorial/tutorial.v), with the same sections; the
outputs shown here are what Rocq prints for it.  The script
[tutorial/check.sh](tutorial/check.sh) compiles the file again and compares
what it prints, and the blocks of this page, with the expected ones
(`make test` runs it).  The reference is [README.md](README.md).

**Stepping through.**  Open tutorial.v in your editor (VsRocq: "next
command", Alt+↓) and read what Rocq prints after each command.
[tutorial/rocq-web.sh](tutorial/rocq-web.sh) installs the file in a
rocq-web checkout as the example `prooftext-tutorial`, to step through
in the browser; this needs a rocq-web build that has the library
`ProofText`.

Contents:

1. [The idea](#1-the-idea)
2. [A first text](#2-a-first-text)
3. [The tagged form](#3-the-tagged-form)
4. [Induction](#4-induction)
5. [Other languages](#5-other-languages)
6. [A proof in progress](#6-a-proof-in-progress)
7. [Switches](#7-switches)
8. [Writing to a file](#8-writing-to-a-file)

## 1. The idea

A Rocq proof is a term.  prooftext reads that term and writes it as a
text: one list item per step, every formula in Rocq syntax, and the rule
or lemma that each step uses.  It follows *Extracting Text from Proofs*
(Y. Coscoy, G. Kahn, L. Théry, TLCA 1995) and Y. Coscoy's thesis.  The
text is plain but faithful; it can be rewritten into nicer prose later.
cyp ([../cyp/TUTORIAL.md](../cyp/TUTORIAL.md)) goes the other way: it
checks a text.

The file starts with:

<!-- tutorial: tutorial.v -->
```coq
From Stdlib Require Import Arith.
From ProofText Require Import ExtractText.
```

## 2. A first text

Prove a lemma as usual.  The script does not matter: prooftext reads the
proof term that Rocq built.

<!-- tutorial: tutorial.v -->
```coq
Lemma or_commut (A B : Prop) : A \/ B -> B \/ A.
Proof. intros h. destruct h as [a|b]. right. exact a. left. exact b. Qed.
```

Then ask for its text:

<!-- tutorial: tutorial.v -->
```coq
ExtractText or_commut.
```

Rocq prints:

<!-- tutorial: expected/tutorial.out -->
```
Let A B : Prop. Assume A \/ B (h). We prove B \/ A.

- We prove B \/ A by case analysis on h (or, match):
  - Case 1: we prove A -> B \/ A.
    - Assume A (a). By definition of or (or_intror), from a we deduce B \/ A.
  - Case 2: we prove B -> B \/ A.
    - Assume B (b). By definition of or (or_introl), from b we deduce B \/ A.

  We have B \/ A in all cases.
```

The first line is the statement: the variables (`Let`), the hypotheses
(`Assume`, each with its name in parentheses) and what is proved (`We
prove`).  Each item is a step.  The names in parentheses after a step
say what justifies it: here the type `or`, eliminated by `match`, and its
constructors `or_intror`, `or_introl`.  A sub-item is a step inside the
step above it; the last line of a case analysis closes it.

## 3. The tagged form

With the attribute `#[tags]`, the same text is printed in the format of
proof texts, the format that cyp checks:

<!-- tutorial: tutorial.v -->
```coq
#[tags] ExtractText or_commut.
```

<!-- tutorial: expected/tutorial.out -->
```markdown
---
require: From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import tutorial.
by: tauto | congruence | lia | firstorder | auto
---

# or_commut

Let `A B : Prop`{.var}. Assume `A \/ B`{.hyp} (h). We prove `B \/ A`{.claim}.

- We prove `B \/ A` by case analysis on *h*{.just} (*or*{.just}, *match*{.just}):
  - Case 1: we prove `A -> B \/ A`{.claim}.
    - Assume `A`{.hyp} (a). By definition of or (*or_intror*{.just}), from *a*{.just} we deduce `B \/ A`{.claim}.
  - Case 2: we prove `B -> B \/ A`{.claim}.
    - Assume `B`{.hyp} (b). By definition of or (*or_introl*{.just}), from *b*{.just} we deduce `B \/ A`{.claim}.

  We have `B \/ A`{.claim} in all cases.
```

The header gives the libraries to load (`require`) and the tactics cyp
may try (`by`).  Each formula that matters carries its role: `{.var}`
a variable, `{.hyp}` a hypothesis, `{.claim}` what the step proves; each
justification is written `*name*{.just}`.  The format is described in
[../textformat/README.md](../textformat/README.md).

## 4. Induction

<!-- tutorial: tutorial.v -->
```coq
Lemma add_0_r (n : nat) : n + 0 = n.
Proof. induction n as [|m IH]. reflexivity. simpl. rewrite IH. reflexivity. Qed.

ExtractText add_0_r.
```

<!-- tutorial: expected/tutorial.out -->
```
Let n : nat. We prove n + 0 = n.

- We prove n + 0 = n by induction on n (nat, induction):
  - Case 1 (base): we prove 0 = 0.
    - By definition of eq (eq_refl), we have 0 = 0.
  - Case 2 (inductive): we prove forall m : nat, m + 0 = m -> S m + 0 = S m.
    - Let us choose arbitrarily m : nat; assume by induction hypothesis m + 0 = m (IH).
      - By definition of eq (eq_refl), we have S m = S m.
      - By IH we have m + 0 = m.

      Rewriting with m + 0 = m from right to left (eq_ind_r), we get S (m + 0) = S m.

  These cases being exhaustive, we deduce n + 0 = n.
```

An induction is a case analysis with an induction hypothesis: one item
per case.  The induction hypothesis keeps the name that the script gave
it (`IH`).  A rewriting step says the equation and its direction.

## 5. Other languages

`in "fr"` writes the text in another language.  The languages are those
of the lexicon ([../lexicon/README.md](../lexicon/README.md)): `en`,
`fr`, `it`, `de`, `nl`, `ru`, `zh`, `ar`, `ko`, `la`.

<!-- tutorial: tutorial.v -->
```coq
ExtractText or_commut in "fr".
ExtractText add_0_r in "de".
```

<!-- tutorial: expected/tutorial.out -->
```
Soient A B : Prop. Supposons A \/ B (h). Montrons B \/ A.

- Montrons B \/ A par analyse de cas sur h (or, match):
  - Cas 1: montrons A -> B \/ A.
    - Supposons A (a). Par définition de or (or_intror), à partir de a nous en déduisons B \/ A.
  - Cas 2: montrons B -> B \/ A.
    - Supposons B (b). Par définition de or (or_introl), à partir de b nous en déduisons B \/ A.

  Nous avons B \/ A dans tous les cas.
```

The formulas and the names stay as they are; only the words change.
`#[tags] ExtractText or_commut in "fr".` gives the tagged form in French.

## 6. A proof in progress

Inside a proof that is not finished, `ExtractText_partial` writes the
proof so far.  Each open goal is written `Prove G` at its place.  The
command ends the proof, as `Abort` does.

<!-- tutorial: tutorial.v -->
```coq
Lemma and_swap (A B : Prop) : A /\ B -> B /\ A.
Proof. intros [a b]. split.
ExtractText_partial.
```

<!-- tutorial: expected/tutorial.out -->
```
Let A B : Prop. Assume A /\ B (H). We prove B /\ A.

- Going back to the definition of and (match) in H, we prove B /\ A:
  - Assume A (a) and B (b).
    - Prove B.
    - Prove A.

    So by definition of and (conj), we have B /\ A.
```

## 7. Switches

Switches change how a text is written.  Each one is set by an
environment variable, read when `ExtractText` runs:

| variable | values | default |
|---|---|---|
| `PROOFTEXT_TRANSLATION` | `staged`, `direct` | `staged` |
| `PROOFTEXT_CONTRACTION` | `none`, `guarded`, `maximal` | `guarded` |
| `PROOFTEXT_SELECTION` | `none`, `thesis` | `none` |
| `PROOFTEXT_NAMING` | `none`, `all`, `shared` (needs `PROOFTEXT_SELECTION=thesis`) | `none` |
| `PROOFTEXT_LANG` | the languages of section 5 | `en` |

What each one does: [README.md, "Switches"](README.md#switches).  A
default can also be changed inside a file, which is what tutorial.v does
(the change lasts to the end of the file).  First the default, the
contraction `guarded`, on a small lemma:

<!-- tutorial: tutorial.v -->
```coq
Lemma imp_trans (A B C : Prop) : (A -> B) -> (B -> C) -> A -> C.
Proof. intros f g a. exact (g (f a)). Qed.

ExtractText imp_trans.
```

<!-- tutorial: expected/tutorial.out -->
```
Let A B C : Prop. Assume A -> B (f), B -> C (g) and A (a). We prove C.

- Applying f to a, we have B.
- Applying g, we have C.
```

The application `f a` is one step, "Applying f to a".  With the
contraction `none`, each function and each argument is a step of its
own:

<!-- tutorial: tutorial.v -->
```coq
Elpi Accumulate prooftext.db lp:{{
  :before "prooftext-switch"
  prooftext-switch "contraction" "PROOFTEXT_CONTRACTION" "none" :- !.
}}.

ExtractText imp_trans.
```

<!-- tutorial: expected/tutorial.out -->
```
Let A B C : Prop. Assume A -> B (f), B -> C (g) and A (a). We prove C.

- By g we have B -> C.
- By application, we have B.
  - By f we have A -> B.
  - By a we have A.
- By application, we have C.
```

## 8. Writing to a file

`to` writes the tagged text to a file instead of printing it; a name
ending in `.typ` gives Typst, for a PDF:

```coq
ExtractText or_commut to "or_commut.md".
ExtractText or_commut to "fr/or_commut.md" in "fr".
ExtractText or_commut to "or_commut.typ".
ExtractText_partial to "and_swap.md".
```

A file written this way can be checked by cyp
([../cyp/README.md](../cyp/README.md)); the examples of
[examples/](examples) are written so, by the example files of this
directory (`make`).

## 9. Arithmetic

A long subproof is first tried with tactics; when its conclusion is
arithmetic (an equality or an order on `nat`, `Z`, `N`, and on `R` after
`From ProofText Require Import ArithReals.`) the step is named `arith`.
`Pos.lt` is not in that list, so its step reads `lia` (the threshold is
lowered to 50 nodes for this small lemma):

<!-- tutorial: tutorial.v -->
```coq
Lemma pos_lt (p q : positive) :
  (p <= q)%positive -> (forall n : nat, n = n) /\ (p < q + 1)%positive.
Proof. intro H. split; [reflexivity | lia]. Qed.

ExtractText pos_lt.
```

<!-- tutorial: expected/tutorial.out -->
```
- By lia we have (p < q + 1)%positive.
```

`ProofText Arith Relation` adds a relation to the list (`ProofText
Arith Type` adds a type, for its equality), until the end of the file:

<!-- tutorial: tutorial.v -->
```coq
ProofText Arith Relation Pos.lt.

ExtractText pos_lt.
```

<!-- tutorial: expected/tutorial.out -->
```
- By arith we have (p < q + 1)%positive.
```

[Back to the README of prooftext](../README.md)

# Inferable arguments, tactics, unfolding

Four generic mechanisms, after Coscoy's thesis.  Each can be switched
off for measurements with the attribute `off` of `ExtractText`
(`#[off="args,motive"] ExtractText foo.`; `sh measure_all.sh 'off="args"'`
for all the examples), a comma-separated list of `explicit`, `args`, `tactics`, `thatis`; and
`motive`, the motive of an elimination left out, thesis 6.4.1, see ["Rules
of the thesis"](rules.md#rules-of-the-thesis-chapter-6-inductive-constructions)).

## (3a) Formulas that type-check again (thesis 5.4, applied to formulas)

Rocq's printer leaves out the implicit arguments, so `@eq (list A) []
[]` prints as `[] = []`, which does not type-check again.  For each
formula, prooftext builds its *skeleton*: the implicit arguments of every
application become holes.  It elaborates the skeleton
(`coq.elaborate-skeleton`) and keeps the printed form only if the result
is ground and convertible to the formula.  Otherwise it decides
application by application, in the order of the term: the arguments of
an application are left out if the skeleton still elaborates back,
with the earlier applications as decided and the later ones written in
full.  The kept applications are printed `@f a1 .. an`, for example
`[] = (@nil A)` or `RelationClasses.Reflexive (@eq nat)`.

- Rocq's implicit status (`coq.arguments.implicit`) only says which
  arguments the printer can drop.  Re-elaboration decides which ones may
  stay dropped.
- Limits: a kept application under a binder cannot be put back into the
  printed text by the placeholder method used here, so the whole formula
  is printed with `Printing All` (`@eq nat (@length A ...)`).  A formula
  with more than 60 such applications (`prooftext-implicit-choice-limit`)
  is printed in full when the fast
  test fails.  The test is up to conversion and assumes that Rocq parses
  the printed text back to the skeleton (notations, scopes).
- Binder types (`Let`, `Assume`) and the local definitions get the same
  treatment.

## (3b) Inferable arguments of an application (thesis 5.4, the extended App)

A run of specialisations followed by a run of premises (`h z y x h2 h1`)
is written as one modus ponens step when the specialised arguments can be
inferred.  The test: the application with these arguments as holes
elaborates, against its type, back to the same term.  The step `In
particular R z y -> R y x -> R z x` then disappears.  Nothing is
dropped by name.

## (5) Tactic-built subproofs (thesis 5.4, the pragmatic method)

A proper subproof whose proof term has at least `prooftext-threshold` nodes
(default 300) is first tried with the tactics of `prooftext-tactic`, in
order, on its statement in its own context.  The defaults are
`tauto` then `lia`; a subproof whose conclusion is arithmetic is first
tried with `arith` (`prooftext-arith-tactic`, see "The word `arith`" in
[contraction-eliminations-partial.md](contraction-eliminations-partial.md#2-contraction-of-application-steps-thesis-342-fig-311-313)).
What each runs, with no time limit, and its bound: the table "No time
limit" of the same section.  The first tactic that closes it gives one
step, `By *arith*{.just} we have P` (or `*tauto*`, `*lia*`), instead of
the walk through the term.  The success of the tactic is the guarantee; no
constant is recognised by its name.

- Where: on every subproof but the whole proof (the body of the theorem,
  and the body of a cast or `let` that is the whole proof).  The size is
  that of the proof term, so the large terms built by `lia`, `ring` or
  setoid rewriting are the ones tried.  Short subproofs keep their text.
- Parameters, in the Elpi database `prooftext.db` (`ExtractText.v`):
  `prooftext-tactic Ltac Text` (an Ltac definition, and the name the text
  gives as the justification, `*lia*{.just}`), `prooftext-threshold N`.  To
  add `lra`, write `Ltac my_lra := lra.` (with no time limit, see "No
  time limit" above) then `Elpi Accumulate prooftext.db lp:{{ prooftext-tactic "my_lra" "lra".
  }}`.  To change the threshold, write `:before "prooftext-threshold"
  prooftext-threshold 50 :- !.`
- Limits: a subproof that a tactic closes loses its explanation, even if
  it was written by hand (e.g. the inductive step of `Nat.add_assoc` at a
  lower threshold).  The threshold is the only control.  Tactics are run
  in ExtractText's environment; one not loaded there must be added as above.

## (4) "that is" (thesis 3.3 and 5.2.2, Cast')

When the type a subproof proves (synthesised) differs syntactically
from the type expected at its place (inherited) but Rocq finds them
convertible (`coq.unify-eq`), its conclusion says both: `By h2 we have Inv
E R y z, that is R z y`.  The expected types come from the type of the
function applied (premises of an application, of a constructor) and from
the declared type of the theorem for the whole proof.  The statement now
shows the declared type (`We prove Inv E R x z`, not `R z x`).  A
function whose type is a product only after unfolding gets the unfolded
type too (`By h we have Trans E R, that is forall x0 y0 z0 : E, ...`).
This is any definition, with no list of names.  With it, `Trans_Inv`
reads as Fig. 3.13 of the thesis.

- Limits: the cases of an elimination and the branches of a `match` do
  not get it (their goals are stated from the eliminator).  Many "that is"
  in the setoid-rewriting proofs (`Proper ...`, that is `forall x y, ...`)
  are true but noisy.

## Local definitions

`let u := e in M`, when `e` is not a proof, is now written *Let `u : T :=
e`* (role `{.var}`), the local definition of cyp, so that the steps after
it may use `u`.

## Measurements
## Measurements

The 73 texts of `measure_all.sh` (the example files `paper`, `lemmas`,
`inductive`, `thesis`, `stdlib`, `elim_type`), generated with each
mechanism alone and with all of them, rerun 2026-12-03 (Rocq 9.2,
rocq-elpi 3.7.0, the staged translation; `#[off]`, the motive
always on; generation time is the sum of Rocq's `Time` over the texts, on
one machine):

| mechanisms on | list items | characters | generation time (s) |
|---|---|---|---|
| none | 2572 | 293398 | 12.4 |
| formulas that type-check (3a) | 2572 | 294781 | 16.0 |
| inferable arguments (3b) | 2572 | 293398 | 12.2 |
| tactics (5) | 905 | 113373 | 5.4 |
| "that is" (4) | 2572 | 293478 | 12.2 |
| all | 905 | 113685 | 6.5 |

The tactics shorten the texts by 65 % in items; the formulas that type-check and "that is" make
them slightly longer (by 0.5 % and 0.03 % in characters).  With all four,
the texts have 65 % fewer items, and are generated in 6.5 s in all.
(An earlier round, before 6.4.1 and before the tree, on 76 texts: 2916
items with none, 1856 with all; the inferable arguments alone then took
17 % of the items off.)

The inferable arguments are a rule of the direct translation only (the
staged one, the default, names every argument: [staged
translation](staged-translation.md)), so they change no text above.
With `#[translation="direct"]` (same texts, same day):

| mechanisms on (direct) | list items | characters | generation time (s) |
|---|---|---|---|
| none | 1976 | 287277 | 17.4 |
| formulas that type-check (3a) | 1976 | 295740 | 21.1 |
| inferable arguments (3b) | 1581 | 229150 | 13.5 |
| tactics (5) | 1280 | 177293 | 9.8 |
| "that is" (4) | 2031 | 305443 | 17.3 |
| all | 1167 | 166674 | 9.1 |

There the inferable arguments take 20 % of the items off, the tactics
35 %, all four 41 %.

Per text: items and characters with no mechanism and with all, and the
generation time with all.

| example | items none → all | chars none → all | time all (s) |
|---|---|---|---|
| identity | 1 → 1 | 285 → 285 | 0.05 |
| S_proof | 3 → 3 | 443 → 443 | 0.01 |
| or_intro_example | 2 → 2 | 433 → 433 | 0.01 |
| or_commut | 5 → 5 | 701 → 701 | 0.02 |
| le_0_m | 5 → 5 | 768 → 768 | 0.02 |
| praeclarum | 5 → 5 | 819 → 819 | 0.03 |
| nearly_reflexive | 4 → 4 | 826 → 826 | 0.03 |
| drinker | 16 → 16 | 2127 → 2127 | 0.09 |
| and_swap | 2 → 2 | 508 → 508 | 0.07 |
| or_swap | 5 → 5 | 700 → 700 | 0.02 |
| imp_trans | 2 → 2 | 399 → 399 | 0.01 |
| not_not_intro | 2 → 2 | 410 → 410 | 0.01 |
| ex_forall | 3 → 3 | 769 → 769 | 0.02 |
| forall_and | 3 → 3 | 559 → 559 | 0.02 |
| add_0_r | 7 → 7 | 926 → 926 | 0.03 |
| le_add_r | 9 → 9 | 1227 → 1227 | 0.06 |
| double_neg_em | 7 → 7 | 775 → 775 | 0.02 |
| plus_n_Sm | 7 → 7 | 1081 → 1081 | 0.09 |
| app_nil_r | 7 → 7 | 1025 → 1037 | 0.04 |
| eq_trans | 3 → 3 | 459 → 459 | 0.01 |
| le_n_S | 5 → 5 | 867 → 867 | 0.03 |
| le_0_n_fix | 8 → 8 | 979 → 979 | 0.02 |
| length_app_fix | 13 → 13 | 1666 → 1666 | 0.07 |
| bool_cases | 7 → 7 | 897 → 897 | 0.02 |
| Tauto | 1 → 1 | 372 → 372 | 0.07 |
| Trans_Inv | 5 → 5 | 841 → 841 | 0.03 |
| ABCD | 6 → 6 | 623 → 623 | 0.02 |
| or_com | 5 → 5 | 703 → 703 | 0.05 |
| or_sym_nd | 5 → 5 | 708 → 708 | 0.02 |
| praeclarum_nd | 11 → 11 | 916 → 916 | 0.04 |
| ADD0 | 10 → 10 | 1024 → 1024 | 0.04 |
| std_app_assoc | 35 → 35 | 3470 → 3470 | 0.31 |
| std_app_nil_r | 29 → 29 | 2667 → 2677 | 0.20 |
| std_app_comm_cons | 1 → 1 | 361 → 361 | 0.01 |
| std_rev_involutive | 10 → 10 | 1357 → 1367 | 0.10 |
| std_rev_app_distr | 15 → 15 | 1966 → 1966 | 0.10 |
| std_length_rev | 15 → 15 | 2041 → 2051 | 0.10 |
| std_map_app | 7 → 7 | 1545 → 1545 | 0.23 |
| std_map_map | 7 → 7 | 1480 → 1485 | 0.06 |
| std_length_app | 10 → 10 | 1562 → 1610 | 0.07 |
| std_in_app_or | 17 → 17 | 2596 → 2596 | 0.20 |
| std_in_or_app | 37 → 9 | 4607 → 1436 | 0.15 |
| std_in_map | 19 → 19 | 2576 → 2576 | 0.13 |
| std_in_eq | 2 → 2 | 425 → 425 | 0.01 |
| std_in_cons | 1 → 1 | 414 → 414 | 0.01 |
| std_Nat_add_comm | 195 → 1 | 20036 → 264 | 0.02 |
| std_Nat_add_assoc | 274 → 1 | 29968 → 287 | 0.02 |
| std_Nat_mul_comm | 200 → 1 | 20263 → 264 | 0.01 |
| std_Nat_le_trans | 505 → 184 | 57135 → 21043 | 1.13 |
| std_Nat_add_0_r | 139 → 1 | 13687 → 253 | 0.01 |
| std_Nat_add_succ_r | 213 → 1 | 22260 → 278 | 0.11 |
| std_Nat_le_refl | 14 → 14 | 1443 → 1474 | 0.07 |
| std_Nat_lt_irrefl | 42 → 42 | 4172 → 4172 | 0.18 |
| std_Nat_mul_1_r | 108 → 108 | 11025 → 11165 | 0.66 |
| std_Nat_pred_succ | 1 → 1 | 282 → 282 | 0.01 |
| std_plus_n_O | 9 → 9 | 942 → 942 | 0.03 |
| std_plus_n_Sm | 10 → 10 | 1094 → 1094 | 0.04 |
| std_andb_comm | 13 → 13 | 1485 → 1485 | 0.04 |
| std_orb_comm | 13 → 13 | 1480 → 1480 | 0.04 |
| std_negb_involutive | 5 → 5 | 654 → 654 | 0.02 |
| std_andb_true_r | 5 → 5 | 630 → 630 | 0.02 |
| std_orb_false_r | 5 → 5 | 635 → 635 | 0.01 |
| std_andb_assoc | 29 → 1 | 3723 → 308 | 0.01 |
| std_negb_andb | 13 → 13 | 1702 → 1702 | 0.04 |
| std_and_comm | 7 → 7 | 973 → 973 | 0.22 |
| std_or_comm | 13 → 13 | 1370 → 1370 | 0.04 |
| std_and_assoc | 14 → 14 | 1779 → 1779 | 0.07 |
| std_or_assoc | 25 → 25 | 2741 → 2741 | 0.18 |
| std_eq_sym | 2 → 2 | 416 → 416 | 0.01 |
| std_eq_trans | 2 → 2 | 418 → 418 | 0.01 |
| std_f_equal | 2 → 2 | 455 → 455 | 0.01 |
| half_le | 43 → 43 | 5394 → 5394 | 0.33 |
| even_or_odd | 292 → 18 | 35333 → 2900 | 0.37 |

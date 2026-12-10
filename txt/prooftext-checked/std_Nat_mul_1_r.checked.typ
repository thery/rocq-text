// The proof text Nat.mul_1_r, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Nat.mul_1_r", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n ∈ ℕ$)#". We prove "#claim($n ⋅ 1 = n$)#"."], (
  steps((
    step("1", [#"By application, with "#just("PeanoNat.Nat.one_succ", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.one_succ")#", we have "#formula($"flip"\("impl"\, n ⋅ 1 = n\, n ⋅ 1 = n\)$)#", that is "#claim($n ⋅ 1 = n → n ⋅ 1 = n$)#"."], (
      steps((
        step("1.1", [#"We have proved "#claim($1 = 1 → "flip"\("impl"\, n ⋅ 1 = n\, n ⋅ 1 = n\)$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($1 = 1$)#" "#name("lemma", label: "1.1.1:lemma")#"."], (
              steps((
                step("1.1.1.1", [#"By application, we have "#formula($"respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(n ⋅ 1\)\, "eq"\(n ⋅ 1\)\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "flip"\("impl"\, n ⋅ 1 = x\, n ⋅ 1 = y\)$)#"."], (
                  steps((
                    step("1.1.1.1.1", [#"Applying "#just("Morphisms.trans_co_eq_inv_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#trans_co_eq_inv_impl_morphism")#", we have "#formula($"Proper"\("respectful"\("eq"\, "respectful"\("eq"\, "flip"\("impl"\)\)\)\, "eq"\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(x\)\, "eq"\(y\)\)$)#"."], (
                      steps((
                        step("1.1.1.1.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("1.1.1.1.1.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                        step("1.1.1.1.1.3", [#"Applying "#just("RelationClasses.Equivalence_Transitive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Transitive")#", we have "#claim($"Transitive"\("eq"\)$)#"."], (
                          steps((
                            step("1.1.1.1.1.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("1.1.1.1.1.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                            step("1.1.1.1.1.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                          )),
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("1.1.1.1.2", [#"The element "#formula($n ⋅ 1$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.1.1.3", [#"The element "#formula($n ⋅ 1$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.1.1.4", [#"By application, we have "#claim($n ⋅ 1 = n ⋅ 1$)#"."], (
                      steps((
                        step("1.1.1.1.4.1", [#"Applying "#just("Morphisms.Reflexive_partial_app_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#Reflexive_partial_app_morphism")#", we have "#formula($"Proper"\("respectful"\("eq"\, "eq"\)\, "mul"\(n\)\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → n ⋅ x = n ⋅ y$)#"."], (
                          steps((
                            step("1.1.1.1.4.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("1.1.1.1.4.1.2", [#"The element "#formula($ℕ → ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("1.1.1.1.4.1.3", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                            step("1.1.1.1.4.1.4", [#"The element "#formula($"respectful"\("eq"\, "eq"\)$)#" belongs to "#formula($"relation"\(ℕ → ℕ\)$)#"."], (), status: "none"),
                            step("1.1.1.1.4.1.5", [#"The element "#formula($"mul"$)#" belongs to "#formula($ℕ → ℕ → ℕ$)#"."], (), status: "none"),
                            step("1.1.1.1.4.1.6", [#"By "#just("PeanoNat.Nat.mul_wd", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.mul_wd")#" we have "#claim($"Proper"\("respectful"\("eq"\, "respectful"\("eq"\, "eq"\)\)\, "mul"\)$)#"."], (), status: "ok"),
                            step("1.1.1.1.4.1.7", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#claim($"ProperProxy"\("eq"\, n\)$)#"."], (
                              steps((
                                step("1.1.1.1.4.1.7.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("1.1.1.1.4.1.7.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                step("1.1.1.1.4.1.7.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("eq"\)$)#"."], (
                                  steps((
                                    step("1.1.1.1.4.1.7.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("1.1.1.1.4.1.7.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                    step("1.1.1.1.4.1.7.3.3", [#"Applying "#just("RelationClasses.Equivalence_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Reflexive")#", we have "#claim($"Reflexive"\("eq"\)$)#"."], (
                                      steps((
                                        step("1.1.1.1.4.1.7.3.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("1.1.1.1.4.1.7.3.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                        step("1.1.1.1.4.1.7.3.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                                      )),
                                    ), status: "ok"),
                                  )),
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                        step("1.1.1.1.4.2", [#"The element "#formula($1$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                        step("1.1.1.1.4.3", [#"The element "#formula($1$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                        step("1.1.1.1.4.4", [#"By "#just("lemma", target: "1.1.1:lemma")#" we have "#claim($1 = 1$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.1.1.2", [#"Applying "#just("Morphisms.eq_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#eq_proper_proxy")#" to "#cited("nat", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#" and n, we have "#formula($"ProperProxy"\("eq"\, n\)$)#", that is "#claim($n = n$)#"."], (), status: "ok"),
              )),
              paragraph[#"By application, we have "#claim($"flip"\("impl"\, n ⋅ 1 = n\, n ⋅ 1 = n\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"By application, we have "#claim($n ⋅ 1 = n$)#"."], (
      steps((
        step("2.1", [#"By application, we have "#formula($"flip"\("impl"\, n ⋅ 1 = n\, n ⋅ 0 + n = n\)$)#", that is "#claim($n ⋅ 0 + n = n → n ⋅ 1 = n$)#"."], (
          steps((
            step("2.1.1", [#"We have proved "#claim($n ⋅ 1 = n ⋅ 0 + n → "flip"\("impl"\, n ⋅ 1 = n\, n ⋅ 0 + n = n\)$)#"."], (
              steps((
                step("2.1.1.1", [#"Assume "#hyp($n ⋅ 1 = n ⋅ 0 + n$)#" "#name("lemma", label: "2.1.1.1:lemma")#"."], (
                  steps((
                    step("2.1.1.1.1", [#"By application, we have "#formula($"respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(n ⋅ 1\)\, "eq"\(n ⋅ 0 + n\)\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "flip"\("impl"\, n ⋅ 1 = x\, n ⋅ 0 + n = y\)$)#"."], (
                      steps((
                        step("2.1.1.1.1.1", [#"Applying "#just("Morphisms.trans_co_eq_inv_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#trans_co_eq_inv_impl_morphism")#", we have "#formula($"Proper"\("respectful"\("eq"\, "respectful"\("eq"\, "flip"\("impl"\)\)\)\, "eq"\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(x\)\, "eq"\(y\)\)$)#"."], (
                          steps((
                            step("2.1.1.1.1.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("2.1.1.1.1.1.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                            step("2.1.1.1.1.1.3", [#"Applying "#just("RelationClasses.Equivalence_Transitive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Transitive")#", we have "#claim($"Transitive"\("eq"\)$)#"."], (
                              steps((
                                step("2.1.1.1.1.1.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.1.1.1.1.1.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                step("2.1.1.1.1.1.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                        step("2.1.1.1.1.2", [#"The element "#formula($n ⋅ 1$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                        step("2.1.1.1.1.3", [#"The element "#formula($n ⋅ 0 + n$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                        step("2.1.1.1.1.4", [#"By "#just("lemma", target: "2.1.1.1:lemma")#" we have "#claim($n ⋅ 1 = n ⋅ 0 + n$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("2.1.1.1.2", [#"Applying "#just("Morphisms.eq_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#eq_proper_proxy")#" to "#cited("nat", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#" and n, we have "#formula($"ProperProxy"\("eq"\, n\)$)#", that is "#claim($n = n$)#"."], (), status: "ok"),
                  )),
                  paragraph[#"By application, we have "#claim($"flip"\("impl"\, n ⋅ 1 = n\, n ⋅ 0 + n = n\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
            step("2.1.2", [#"Applying "#just("PeanoNat.Nat.mul_succ_r", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.mul_succ_r")#" to n and "#cited("O", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#O")#", we have "#claim($n ⋅ 1 = n ⋅ 0 + n$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"By application, we have "#claim($n ⋅ 0 + n = n$)#"."], (
          steps((
            step("2.2.1", [#"By application, we have "#formula($"flip"\("impl"\, n ⋅ 0 + n = n\, 0 + n = n\)$)#", that is "#claim($0 + n = n → n ⋅ 0 + n = n$)#"."], (
              steps((
                step("2.2.1.1", [#"We have proved "#claim($n ⋅ 0 = 0 → "flip"\("impl"\, n ⋅ 0 + n = n\, 0 + n = n\)$)#"."], (
                  steps((
                    step("2.2.1.1.1", [#"Assume "#hyp($n ⋅ 0 = 0$)#" "#name("lemma", label: "2.2.1.1.1:lemma")#"."], (
                      steps((
                        step("2.2.1.1.1.1", [#"By application, we have "#formula($"respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(n ⋅ 0 + n\)\, "eq"\(0 + n\)\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "flip"\("impl"\, n ⋅ 0 + n = x\, 0 + n = y\)$)#"."], (
                          steps((
                            step("2.2.1.1.1.1.1", [#"Applying "#just("Morphisms.trans_co_eq_inv_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#trans_co_eq_inv_impl_morphism")#", we have "#formula($"Proper"\("respectful"\("eq"\, "respectful"\("eq"\, "flip"\("impl"\)\)\)\, "eq"\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(x\)\, "eq"\(y\)\)$)#"."], (
                              steps((
                                step("2.2.1.1.1.1.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.1.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.1.3", [#"Applying "#just("RelationClasses.Equivalence_Transitive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Transitive")#", we have "#claim($"Transitive"\("eq"\)$)#"."], (
                                  steps((
                                    step("2.2.1.1.1.1.1.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.1.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.1.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                                  )),
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("2.2.1.1.1.1.2", [#"The element "#formula($n ⋅ 0 + n$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.3", [#"The element "#formula($0 + n$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.4", [#"By application, we have "#claim($n ⋅ 0 + n = 0 + n$)#"."], (
                              steps((
                                step("2.2.1.1.1.1.4.1", [#"By application, we have "#formula($"respectful"\("eq"\, "eq"\, "add"\(n ⋅ 0\)\, "add"\(0\)\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → n ⋅ 0 + x = 0 + y$)#"."], (
                                  steps((
                                    step("2.2.1.1.1.1.4.1.1", [#"By "#just("PeanoNat.Nat.add_wd", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.add_wd")#" we have "#formula($"Proper"\("respectful"\("eq"\, "respectful"\("eq"\, "eq"\)\)\, "add"\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "respectful"\("eq"\, "eq"\, "add"\(x\)\, "add"\(y\)\)$)#"."], (), status: "ok"),
                                    step("2.2.1.1.1.1.4.1.2", [#"The element "#formula($n ⋅ 0$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.4.1.3", [#"The element "#formula($0$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.4.1.4", [#"By "#just("lemma", target: "2.2.1.1.1:lemma")#" we have "#claim($n ⋅ 0 = 0$)#"."], (), status: "ok"),
                                  )),
                                ), status: "ok"),
                                step("2.2.1.1.1.1.4.2", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#formula($"ProperProxy"\("eq"\, n\)$)#", that is "#claim($n = n$)#"."], (
                                  steps((
                                    step("2.2.1.1.1.1.4.2.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.4.2.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.4.2.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("eq"\)$)#"."], (
                                      steps((
                                        step("2.2.1.1.1.1.4.2.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.4.2.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.4.2.3.3", [#"Applying "#just("RelationClasses.Equivalence_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Reflexive")#", we have "#claim($"Reflexive"\("eq"\)$)#"."], (
                                          steps((
                                            step("2.2.1.1.1.1.4.2.3.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                            step("2.2.1.1.1.1.4.2.3.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                            step("2.2.1.1.1.1.4.2.3.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                                          )),
                                        ), status: "ok"),
                                      )),
                                    ), status: "ok"),
                                  )),
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                        step("2.2.1.1.1.2", [#"Applying "#just("Morphisms.eq_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#eq_proper_proxy")#" to "#cited("nat", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#" and n, we have "#formula($"ProperProxy"\("eq"\, n\)$)#", that is "#claim($n = n$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"By application, we have "#claim($"flip"\("impl"\, n ⋅ 0 + n = n\, 0 + n = n\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("2.2.1.2", [#"Applying "#just("PeanoNat.Nat.mul_0_r", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.mul_0_r")#" to n, we have "#claim($n ⋅ 0 = 0$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("2.2.2", [#"By application, we have "#claim($0 + n = n$)#"."], (
              steps((
                step("2.2.2.1", [#"By application, we have "#formula($"flip"\("impl"\, 0 + n = n\, n = n\)$)#", that is "#claim($n = n → 0 + n = n$)#"."], (
                  steps((
                    step("2.2.2.1.1", [#"We have proved "#claim($0 + n = n → "flip"\("impl"\, 0 + n = n\, n = n\)$)#"."], (
                      steps((
                        step("2.2.2.1.1.1", [#"Assume "#hyp($0 + n = n$)#" "#name("lemma", label: "2.2.2.1.1.1:lemma")#"."], (
                          steps((
                            step("2.2.2.1.1.1.1", [#"By application, we have "#formula($"respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(0 + n\)\, "eq"\(n\)\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "flip"\("impl"\, 0 + n = x\, n = y\)$)#"."], (
                              steps((
                                step("2.2.2.1.1.1.1.1", [#"Applying "#just("Morphisms.trans_co_eq_inv_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#trans_co_eq_inv_impl_morphism")#", we have "#formula($"Proper"\("respectful"\("eq"\, "respectful"\("eq"\, "flip"\("impl"\)\)\)\, "eq"\)$)#", that is "#claim($∀ x , y ∈ ℕ , x = y → "respectful"\("eq"\, "flip"\("impl"\)\, "eq"\(x\)\, "eq"\(y\)\)$)#"."], (
                                  steps((
                                    step("2.2.2.1.1.1.1.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.2.1.1.1.1.1.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                    step("2.2.2.1.1.1.1.1.3", [#"Applying "#just("RelationClasses.Equivalence_Transitive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Transitive")#", we have "#claim($"Transitive"\("eq"\)$)#"."], (
                                      steps((
                                        step("2.2.2.1.1.1.1.1.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.2.2.1.1.1.1.1.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                                        step("2.2.2.1.1.1.1.1.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                                      )),
                                    ), status: "ok"),
                                  )),
                                ), status: "ok"),
                                step("2.2.2.1.1.1.1.2", [#"The element "#formula($0 + n$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                                step("2.2.2.1.1.1.1.3", [#"By "#just("lemma", target: "2.2.2.1.1.1:lemma")#" we have "#claim($0 + n = n$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("2.2.2.1.1.1.2", [#"Applying "#just("Morphisms.eq_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#eq_proper_proxy")#" to "#cited("nat", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#" and n, we have "#formula($"ProperProxy"\("eq"\, n\)$)#", that is "#claim($n = n$)#"."], (), status: "ok"),
                          )),
                          paragraph[#"By application, we have "#claim($"flip"\("impl"\, 0 + n = n\, n = n\)$)#"."],
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("2.2.2.1.2", [#"Applying "#just("PeanoNat.Nat.add_0_l", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.add_0_l")#" to n, we have "#claim($0 + n = n$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("2.2.2.2", [#"Applying "#just("RelationClasses.reflexivity", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#reflexivity")#", we have "#claim($n = n$)#"."], (
                  steps((
                    step("2.2.2.2.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                    step("2.2.2.2.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                    step("2.2.2.2.3", [#"Applying "#just("RelationClasses.Equivalence_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Reflexive")#", we have "#claim($"Reflexive"\("eq"\)$)#"."], (
                      steps((
                        step("2.2.2.2.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("2.2.2.2.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
                        step("2.2.2.2.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"By application, we have "#claim($n ⋅ 1 = n$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

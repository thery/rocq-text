// The proof text Nat.le_trans, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Nat.le_trans", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n , m , p ∈ ℕ$)#". We prove "#claim($n ≤ m → m ≤ p → n ≤ p$)#"."], (
  steps((
    step("1", [#"By application, we have "#formula($"flip"\("impl"\, "impl"\(n ≤ m\, m ≤ p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)\)$)#", that is "#claim($"impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\) → "impl"\(n ≤ m\, m ≤ p → n ≤ p\)$)#"."], (
      steps((
        step("1.1", [#"We have proved "#claim($n ≤ m ↔ n < m ∨ n = m → "flip"\("impl"\, "impl"\(n ≤ m\, m ≤ p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)\)$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($n ≤ m ↔ n < m ∨ n = m$)#" "#name("lemma", label: "1.1.1:lemma")#"."], (
              steps((
                step("1.1.1.1", [#"By application, we have "#formula($"respectful"\("iff"\, "flip"\("impl"\)\, "impl"\(n ≤ m\)\, "impl"\(n < m ∨ n = m\)\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "flip"\("impl"\, "impl"\(n ≤ m\, x\)\, "impl"\(n < m ∨ n = m\, y\)\)$)#"."], (
                  steps((
                    step("1.1.1.1.1", [#"Applying "#just("Morphisms.subrelation_proper", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_proper")#", we have "#formula($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\, "impl"\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "respectful"\("iff"\, "flip"\("impl"\)\, "impl"\(x\)\, "impl"\(y\)\)$)#"."], (
                      steps((
                        step("1.1.1.1.1.1", [#"The element "#formula($"Prop" → "Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("1.1.1.1.1.2", [#"The element "#formula($"respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop" → "Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.1.1.3", [#"The element "#formula($"impl"$)#" belongs to "#formula($"Prop" → "Prop" → "Prop"$)#"."], (), status: "none"),
                        step("1.1.1.1.1.4", [#"By "#just("Morphisms_Prop.iff_iff_iff_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms_Prop.html#iff_iff_iff_impl_morphism")#" we have "#claim($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "impl"\)$)#"."], (), status: "ok"),
                        step("1.1.1.1.1.5", [#"The element "#formula($"respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop" → "Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.1.1.6", [#"The element "#formula($"tt"$)#" belongs to "#formula($"Unconvertible"\("relation"\("Prop" → "Prop" → "Prop"\)\, "respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\, "respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\)$)#"."], (), status: "none"),
                        step("1.1.1.1.1.7", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\)$)#"."], (
                          steps((
                            step("1.1.1.1.1.7.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("1.1.1.1.1.7.2", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("1.1.1.1.1.7.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                            step("1.1.1.1.1.7.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                            step("1.1.1.1.1.7.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                              steps((
                                step("1.1.1.1.1.7.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                              )),
                            ), status: "ok"),
                            step("1.1.1.1.1.7.6", [#"The element "#formula($"respectful"\("iff"\, "iff"\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                            step("1.1.1.1.1.7.7", [#"The element "#formula($"respectful"\("iff"\, "flip"\("impl"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                            step("1.1.1.1.1.7.8", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "iff"\)\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#"."], (
                              steps((
                                step("1.1.1.1.1.7.8.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.8.2", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.8.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.8.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.8.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                                  steps((
                                    step("1.1.1.1.1.7.8.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("1.1.1.1.1.7.8.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                  )),
                                ), status: "ok"),
                                step("1.1.1.1.1.7.8.6", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.8.7", [#"The element "#formula($"flip"\("impl"\)$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("1.1.1.1.1.7.8.8", [#"By "#just("Morphisms.iff_flip_impl_subrelation", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#iff_flip_impl_subrelation")#" we have "#claim($"subrelation"\("iff"\, "flip"\("impl"\)\)$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("1.1.1.1.2", [#"The element "#formula($n ≤ m$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                    step("1.1.1.1.3", [#"The element "#formula($n < m ∨ n = m$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                    step("1.1.1.1.4", [#"By "#just("lemma", target: "1.1.1:lemma")#" we have "#claim($n ≤ m ↔ n < m ∨ n = m$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.1.1.2", [#"The element "#formula($m ≤ p → n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                step("1.1.1.3", [#"The element "#formula($m ≤ p → n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                step("1.1.1.4", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#formula($"ProperProxy"\("iff"\, m ≤ p → n ≤ p\)$)#", that is "#claim($\(m ≤ p → n ≤ p\) ↔ \(m ≤ p → n ≤ p\)$)#"."], (
                  steps((
                    step("1.1.1.4.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.1.4.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                    step("1.1.1.4.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("iff"\)$)#"."], (
                      steps((
                        step("1.1.1.4.3.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("1.1.1.4.3.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.4.3.3", [#"By "#just("RelationClasses.iff_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#iff_Reflexive")#" we have "#claim($"Reflexive"\("iff"\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("1.1.1.4.4", [#"The element "#formula($m ≤ p → n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"By application, we have "#claim($"flip"\("impl"\, "impl"\(n ≤ m\, m ≤ p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Applying "#just("PeanoNat.Nat.lt_eq_cases", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.lt_eq_cases")#" to n and m, we have "#claim($n ≤ m ↔ n < m ∨ n = m$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"By application, we have "#claim($"impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)$)#"."], (
      steps((
        step("2.1", [#"By application, we have "#formula($"flip"\("impl"\, "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)\)$)#", that is "#claim($"impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\) → "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)$)#"."], (
          steps((
            step("2.1.1", [#"We have proved "#claim($m ≤ p ↔ m < p ∨ m = p → "flip"\("impl"\, "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)\)$)#"."], (
              steps((
                step("2.1.1.1", [#"Assume "#hyp($m ≤ p ↔ m < p ∨ m = p$)#" "#name("lemma", label: "2.1.1.1:lemma")#"."], (
                  steps((
                    step("2.1.1.1.1", [#"Applying "#just("Morphisms.Reflexive_partial_app_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#Reflexive_partial_app_morphism")#", we have "#formula($"Proper"\("respectful"\("iff"\, "flip"\("impl"\)\)\, "impl"\(n < m ∨ n = m\)\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "flip"\("impl"\, "impl"\(n < m ∨ n = m\, x\)\, "impl"\(n < m ∨ n = m\, y\)\)$)#"."], (
                      steps((
                        step("2.1.1.1.1.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("2.1.1.1.1.2", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("2.1.1.1.1.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                        step("2.1.1.1.1.4", [#"The element "#formula($"respectful"\("iff"\, "flip"\("impl"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                        step("2.1.1.1.1.5", [#"The element "#formula($"impl"$)#" belongs to "#formula($"Prop" → "Prop" → "Prop"$)#"."], (), status: "none"),
                        step("2.1.1.1.1.6", [#"Applying "#just("Morphisms.subrelation_proper", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_proper")#", we have "#claim($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\, "impl"\)$)#"."], (
                          steps((
                            step("2.1.1.1.1.6.1", [#"The element "#formula($"Prop" → "Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("2.1.1.1.1.6.2", [#"The element "#formula($"respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop" → "Prop"\)$)#"."], (), status: "none"),
                            step("2.1.1.1.1.6.3", [#"The element "#formula($"impl"$)#" belongs to "#formula($"Prop" → "Prop" → "Prop"$)#"."], (), status: "none"),
                            step("2.1.1.1.1.6.4", [#"By "#just("Morphisms_Prop.iff_iff_iff_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms_Prop.html#iff_iff_iff_impl_morphism")#" we have "#claim($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "impl"\)$)#"."], (), status: "ok"),
                            step("2.1.1.1.1.6.5", [#"The element "#formula($"respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop" → "Prop"\)$)#"."], (), status: "none"),
                            step("2.1.1.1.1.6.6", [#"The element "#formula($"tt"$)#" belongs to "#formula($"Unconvertible"\("relation"\("Prop" → "Prop" → "Prop"\)\, "respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\, "respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\)$)#"."], (), status: "none"),
                            step("2.1.1.1.1.6.7", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\)$)#"."], (
                              steps((
                                step("2.1.1.1.1.6.7.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.1.1.1.1.6.7.2", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.1.1.1.1.6.7.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("2.1.1.1.1.6.7.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("2.1.1.1.1.6.7.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                                  steps((
                                    step("2.1.1.1.1.6.7.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                  )),
                                ), status: "ok"),
                                step("2.1.1.1.1.6.7.6", [#"The element "#formula($"respectful"\("iff"\, "iff"\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                                step("2.1.1.1.1.6.7.7", [#"The element "#formula($"respectful"\("iff"\, "flip"\("impl"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                                step("2.1.1.1.1.6.7.8", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "iff"\)\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#"."], (
                                  steps((
                                    step("2.1.1.1.1.6.7.8.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.8.2", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.8.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.8.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.8.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                                      steps((
                                        step("2.1.1.1.1.6.7.8.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.1.1.1.1.6.7.8.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                      )),
                                    ), status: "ok"),
                                    step("2.1.1.1.1.6.7.8.6", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.8.7", [#"The element "#formula($"flip"\("impl"\)$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.1.1.1.1.6.7.8.8", [#"By "#just("Morphisms.iff_flip_impl_subrelation", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#iff_flip_impl_subrelation")#" we have "#claim($"subrelation"\("iff"\, "flip"\("impl"\)\)$)#"."], (), status: "ok"),
                                  )),
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                        step("2.1.1.1.1.7", [#"The element "#formula($n < m ∨ n = m$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                        step("2.1.1.1.1.8", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#claim($"ProperProxy"\("iff"\, n < m ∨ n = m\)$)#"."], (
                          steps((
                            step("2.1.1.1.1.8.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("2.1.1.1.1.8.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                            step("2.1.1.1.1.8.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("iff"\)$)#"."], (
                              steps((
                                step("2.1.1.1.1.8.3.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.1.1.1.1.8.3.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("2.1.1.1.1.8.3.3", [#"By "#just("RelationClasses.iff_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#iff_Reflexive")#" we have "#claim($"Reflexive"\("iff"\)$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("2.1.1.1.1.8.4", [#"The element "#formula($n < m ∨ n = m$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                          )),
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("2.1.1.1.2", [#"The element "#formula($m ≤ p → n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                    step("2.1.1.1.3", [#"The element "#formula($m < p ∨ m = p → n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                    step("2.1.1.1.4", [#"By application, we have "#formula($"impl"\(m ≤ p\, n ≤ p\) ↔ "impl"\(m < p ∨ m = p\, n ≤ p\)$)#", that is "#claim($\(m ≤ p → n ≤ p\) ↔ \(m < p ∨ m = p → n ≤ p\)$)#"."], (
                      steps((
                        step("2.1.1.1.4.1", [#"By application, we have "#formula($"respectful"\("iff"\, "iff"\, "impl"\(m ≤ p\)\, "impl"\(m < p ∨ m = p\)\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "impl"\(m ≤ p\, x\) ↔ "impl"\(m < p ∨ m = p\, y\)$)#"."], (
                          message("ko", "not proved: forall x y : Prop, x <-> y -> Basics.impl (m <= p) x <-> Basics.impl (m < p \\/ m = p) y"),
                          steps((
                            step("2.1.1.1.4.1.1", [#"By "#just("Morphisms_Prop.iff_iff_iff_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms_Prop.html#iff_iff_iff_impl_morphism")#" we have "#formula($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "impl"\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "respectful"\("iff"\, "iff"\, "impl"\(x\)\, "impl"\(y\)\)$)#"."], (), status: "ok"),
                            step("2.1.1.1.4.1.2", [#"The element "#formula($m ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                            step("2.1.1.1.4.1.3", [#"The element "#formula($m < p ∨ m = p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                            step("2.1.1.1.4.1.4", [#"By "#just("lemma", target: "2.1.1.1:lemma")#" we have "#claim($m ≤ p ↔ m < p ∨ m = p$)#"."], (), status: "ok"),
                          )),
                        ), status: "ko"),
                        step("2.1.1.1.4.2", [#"The element "#formula($n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                        step("2.1.1.1.4.3", [#"The element "#formula($n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                        step("2.1.1.1.4.4", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#formula($"ProperProxy"\("iff"\, n ≤ p\)$)#", that is "#claim($n ≤ p ↔ n ≤ p$)#"."], (
                          steps((
                            step("2.1.1.1.4.4.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("2.1.1.1.4.4.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                            step("2.1.1.1.4.4.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("iff"\)$)#"."], (
                              steps((
                                step("2.1.1.1.4.4.3.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.1.1.1.4.4.3.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("2.1.1.1.4.4.3.3", [#"By "#just("RelationClasses.iff_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#iff_Reflexive")#" we have "#claim($"Reflexive"\("iff"\)$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("2.1.1.1.4.4.4", [#"The element "#formula($n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                          )),
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"By application, we have "#claim($"flip"\("impl"\, "impl"\(n < m ∨ n = m\, m ≤ p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
            step("2.1.2", [#"Applying "#just("PeanoNat.Nat.lt_eq_cases", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.lt_eq_cases")#" to m and p, we have "#claim($m ≤ p ↔ m < p ∨ m = p$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"By application, we have "#claim($"impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)$)#"."], (
          steps((
            step("2.2.1", [#"By application, we have "#formula($"flip"\("impl"\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n < p ∨ n = p\)\)$)#", that is "#claim($"impl"\(n < m ∨ n = m\, m < p ∨ m = p → n < p ∨ n = p\) → "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)$)#"."], (
              steps((
                step("2.2.1.1", [#"We have proved "#claim($n ≤ p ↔ n < p ∨ n = p → "flip"\("impl"\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n < p ∨ n = p\)\)$)#"."], (
                  steps((
                    step("2.2.1.1.1", [#"Assume "#hyp($n ≤ p ↔ n < p ∨ n = p$)#" "#name("lemma", label: "2.2.1.1.1:lemma")#"."], (
                      steps((
                        step("2.2.1.1.1.1", [#"Applying "#just("Morphisms.Reflexive_partial_app_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#Reflexive_partial_app_morphism")#", we have "#formula($"Proper"\("respectful"\("iff"\, "flip"\("impl"\)\)\, "impl"\(n < m ∨ n = m\)\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "flip"\("impl"\, "impl"\(n < m ∨ n = m\, x\)\, "impl"\(n < m ∨ n = m\, y\)\)$)#"."], (
                          steps((
                            step("2.2.1.1.1.1.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.2", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.4", [#"The element "#formula($"respectful"\("iff"\, "flip"\("impl"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.5", [#"The element "#formula($"impl"$)#" belongs to "#formula($"Prop" → "Prop" → "Prop"$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.6", [#"Applying "#just("Morphisms.subrelation_proper", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_proper")#", we have "#claim($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\, "impl"\)$)#"."], (
                              steps((
                                step("2.2.1.1.1.1.6.1", [#"The element "#formula($"Prop" → "Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.6.2", [#"The element "#formula($"respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop" → "Prop"\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.6.3", [#"The element "#formula($"impl"$)#" belongs to "#formula($"Prop" → "Prop" → "Prop"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.6.4", [#"By "#just("Morphisms_Prop.iff_iff_iff_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms_Prop.html#iff_iff_iff_impl_morphism")#" we have "#claim($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "impl"\)$)#"."], (), status: "ok"),
                                step("2.2.1.1.1.1.6.5", [#"The element "#formula($"respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop" → "Prop"\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.6.6", [#"The element "#formula($"tt"$)#" belongs to "#formula($"Unconvertible"\("relation"\("Prop" → "Prop" → "Prop"\)\, "respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\, "respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.6.7", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "respectful"\("iff"\, "respectful"\("iff"\, "flip"\("impl"\)\)\)\)$)#"."], (
                                  steps((
                                    step("2.2.1.1.1.1.6.7.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.6.7.2", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.6.7.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.6.7.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.6.7.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                                      steps((
                                        step("2.2.1.1.1.1.6.7.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                      )),
                                    ), status: "ok"),
                                    step("2.2.1.1.1.1.6.7.6", [#"The element "#formula($"respectful"\("iff"\, "iff"\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.6.7.7", [#"The element "#formula($"respectful"\("iff"\, "flip"\("impl"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.6.7.8", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "iff"\)\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#"."], (
                                      steps((
                                        step("2.2.1.1.1.1.6.7.8.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.8.2", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.8.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.8.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.8.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                                          steps((
                                            step("2.2.1.1.1.1.6.7.8.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                            step("2.2.1.1.1.1.6.7.8.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                          )),
                                        ), status: "ok"),
                                        step("2.2.1.1.1.1.6.7.8.6", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.8.7", [#"The element "#formula($"flip"\("impl"\)$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.1.6.7.8.8", [#"By "#just("Morphisms.iff_flip_impl_subrelation", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#iff_flip_impl_subrelation")#" we have "#claim($"subrelation"\("iff"\, "flip"\("impl"\)\)$)#"."], (), status: "ok"),
                                      )),
                                    ), status: "ok"),
                                  )),
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("2.2.1.1.1.1.7", [#"The element "#formula($n < m ∨ n = m$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                            step("2.2.1.1.1.1.8", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#claim($"ProperProxy"\("iff"\, n < m ∨ n = m\)$)#"."], (
                              steps((
                                step("2.2.1.1.1.1.8.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.8.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.1.8.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("iff"\)$)#"."], (
                                  steps((
                                    step("2.2.1.1.1.1.8.3.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.8.3.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.1.8.3.3", [#"By "#just("RelationClasses.iff_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#iff_Reflexive")#" we have "#claim($"Reflexive"\("iff"\)$)#"."], (), status: "ok"),
                                  )),
                                ), status: "ok"),
                                step("2.2.1.1.1.1.8.4", [#"The element "#formula($n < m ∨ n = m$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                              )),
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                        step("2.2.1.1.1.2", [#"The element "#formula($m < p ∨ m = p → n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                        step("2.2.1.1.1.3", [#"The element "#formula($m < p ∨ m = p → n < p ∨ n = p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                        step("2.2.1.1.1.4", [#"By application, we have "#formula($"impl"\(m < p ∨ m = p\, n ≤ p\) ↔ "impl"\(m < p ∨ m = p\, n < p ∨ n = p\)$)#", that is "#claim($\(m < p ∨ m = p → n ≤ p\) ↔ \(m < p ∨ m = p → n < p ∨ n = p\)$)#"."], (
                          steps((
                            step("2.2.1.1.1.4.1", [#"Applying "#just("Morphisms.Reflexive_partial_app_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#Reflexive_partial_app_morphism")#", we have "#formula($"Proper"\("respectful"\("iff"\, "iff"\)\, "impl"\(m < p ∨ m = p\)\)$)#", that is "#claim($∀ x , y : "Prop" , x ↔ y → "impl"\(m < p ∨ m = p\, x\) ↔ "impl"\(m < p ∨ m = p\, y\)$)#"."], (
                              steps((
                                step("2.2.1.1.1.4.1.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.4.1.2", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.4.1.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.4.1.4", [#"The element "#formula($"respectful"\("iff"\, "iff"\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                                step("2.2.1.1.1.4.1.5", [#"The element "#formula($"impl"$)#" belongs to "#formula($"Prop" → "Prop" → "Prop"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.4.1.6", [#"By "#just("Morphisms_Prop.iff_iff_iff_impl_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms_Prop.html#iff_iff_iff_impl_morphism")#" we have "#claim($"Proper"\("respectful"\("iff"\, "respectful"\("iff"\, "iff"\)\)\, "impl"\)$)#"."], (), status: "ok"),
                                step("2.2.1.1.1.4.1.7", [#"The element "#formula($m < p ∨ m = p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                                step("2.2.1.1.1.4.1.8", [#"Applying "#just("Morphisms.reflexive_proper_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_proper_proxy")#", we have "#claim($"ProperProxy"\("iff"\, m < p ∨ m = p\)$)#"."], (
                                  steps((
                                    step("2.2.1.1.1.4.1.8.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.4.1.8.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                    step("2.2.1.1.1.4.1.8.3", [#"Applying "#just("Morphisms.reflexive_reflexive_proxy", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#reflexive_reflexive_proxy")#", we have "#claim($"ReflexiveProxy"\("iff"\)$)#"."], (
                                      steps((
                                        step("2.2.1.1.1.4.1.8.3.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.4.1.8.3.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                                        step("2.2.1.1.1.4.1.8.3.3", [#"By "#just("RelationClasses.iff_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#iff_Reflexive")#" we have "#claim($"Reflexive"\("iff"\)$)#"."], (), status: "ok"),
                                      )),
                                    ), status: "ok"),
                                    step("2.2.1.1.1.4.1.8.4", [#"The element "#formula($m < p ∨ m = p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                                  )),
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("2.2.1.1.1.4.2", [#"The element "#formula($n ≤ p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                            step("2.2.1.1.1.4.3", [#"The element "#formula($n < p ∨ n = p$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                            step("2.2.1.1.1.4.4", [#"By "#just("lemma", target: "2.2.1.1.1:lemma")#" we have "#claim($n ≤ p ↔ n < p ∨ n = p$)#"."], (), status: "ok"),
                          )),
                        ), status: "ok"),
                      )),
                      paragraph[#"By application, we have "#claim($"flip"\("impl"\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n ≤ p\)\, "impl"\(n < m ∨ n = m\, m < p ∨ m = p → n < p ∨ n = p\)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("2.2.1.2", [#"Applying "#just("PeanoNat.Nat.lt_eq_cases", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.lt_eq_cases")#" to n and p, we have "#claim($n ≤ p ↔ n < p ∨ n = p$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("2.2.2", [#"By "#just("lia", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L422")#" we have "#claim($n < m ∨ n = m → m < p ∨ m = p → n < p ∨ n = p$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"By application, we have "#formula($"impl"\(n ≤ m\, m ≤ p → n ≤ p\)$)#", that is "#claim($n ≤ m → m ≤ p → n ≤ p$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

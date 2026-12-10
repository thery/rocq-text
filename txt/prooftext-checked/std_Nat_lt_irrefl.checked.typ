// The proof text Nat.lt_irrefl, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Nat.lt_irrefl", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($x ∈ ℕ$)#". We prove "#claim($¬ x < x$)#"."], (
  steps((
    step("1", [#"By application, we have "#formula($"flip"\("impl"\, ¬ x < x\, "compare"\(x\, x\) ≠ "Lt"\)$)#", that is "#claim($"compare"\(x\, x\) ≠ "Lt" → ¬ x < x$)#"."], (
      steps((
        step("1.1", [#"We have proved "#claim($"compare"\(x\, x\) = "Lt" ↔ x < x → "flip"\("impl"\, ¬ x < x\, "compare"\(x\, x\) ≠ "Lt"\)$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($"compare"\(x\, x\) = "Lt" ↔ x < x$)#" "#name("lemma", label: "1.1.1:lemma")#"."], (
              steps((
                step("1.1.1.1", [#"Applying "#just("Morphisms.subrelation_proper", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_proper")#", we have "#formula($"Proper"\("respectful"\("iff"\, "flip"\("impl"\)\)\, "not"\)$)#", that is "#claim($∀ x_(0) , y : "Prop" , x_(0) ↔ y → "flip"\("impl"\, ¬ x_(0)\, ¬ y\)$)#"."], (
                  steps((
                    step("1.1.1.1.1", [#"The element "#formula($"Prop" → "Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.1.1.2", [#"The element "#formula($"respectful"\("iff"\, "iff"\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                    step("1.1.1.1.3", [#"The element "#formula($"not"$)#" belongs to "#formula($"Prop" → "Prop"$)#"."], (), status: "none"),
                    step("1.1.1.1.4", [#"By "#just("Morphisms_Prop.not_iff_morphism", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms_Prop.html#not_iff_morphism")#" we have "#claim($"Proper"\("respectful"\("iff"\, "iff"\)\, "not"\)$)#"."], (), status: "ok"),
                    step("1.1.1.1.5", [#"The element "#formula($"respectful"\("iff"\, "flip"\("impl"\)\)$)#" belongs to "#formula($"relation"\("Prop" → "Prop"\)$)#"."], (), status: "none"),
                    step("1.1.1.1.6", [#"The element "#formula($"tt"$)#" belongs to "#formula($"Unconvertible"\("relation"\("Prop" → "Prop"\)\, "respectful"\("iff"\, "flip"\("impl"\)\)\, "respectful"\("iff"\, "iff"\)\)$)#"."], (), status: "none"),
                    step("1.1.1.1.7", [#"Applying "#just("Morphisms.subrelation_respectful", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_respectful")#", we have "#claim($"subrelation"\("respectful"\("iff"\, "iff"\)\, "respectful"\("iff"\, "flip"\("impl"\)\)\)$)#"."], (
                      steps((
                        step("1.1.1.1.7.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("1.1.1.1.7.2", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                        step("1.1.1.1.7.3", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.1.7.4", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.1.7.5", [#"Applying "#just("Morphisms.subrelation_refl", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#subrelation_refl")#", we have "#claim($"subrelation"\("iff"\, "iff"\)$)#"."], (
                          steps((
                            step("1.1.1.1.7.5.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                            step("1.1.1.1.7.5.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                          )),
                        ), status: "ok"),
                        step("1.1.1.1.7.6", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.1.7.7", [#"The element "#formula($"flip"\("impl"\)$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                        step("1.1.1.1.7.8", [#"By "#just("Morphisms.iff_flip_impl_subrelation", url: "https://rocq-prover.org/corelib/Corelib.Classes.Morphisms.html#iff_flip_impl_subrelation")#" we have "#claim($"subrelation"\("iff"\, "flip"\("impl"\)\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.1.1.2", [#"The element "#formula($x < x$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                step("1.1.1.3", [#"The element "#formula($"compare"\(x\, x\) = "Lt"$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                step("1.1.1.4", [#"Applying "#just("RelationClasses.symmetry", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#symmetry")#", we have "#claim($x < x ↔ "compare"\(x\, x\) = "Lt"$)#"."], (
                  steps((
                    step("1.1.1.4.1", [#"The element "#formula($"Prop"$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.1.4.2", [#"The element "#formula($"iff"$)#" belongs to "#formula($"relation"\("Prop"\)$)#"."], (), status: "none"),
                    step("1.1.1.4.3", [#"By "#just("RelationClasses.iff_Symmetric", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#iff_Symmetric")#" we have "#claim($"Symmetric"\("iff"\)$)#"."], (), status: "ok"),
                    step("1.1.1.4.4", [#"The element "#formula($"compare"\(x\, x\) = "Lt"$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                    step("1.1.1.4.5", [#"The element "#formula($x < x$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
                    step("1.1.1.4.6", [#"By "#just("lemma", target: "1.1.1:lemma")#" we have "#claim($"compare"\(x\, x\) = "Lt" ↔ x < x$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"By application, we have "#claim($"flip"\("impl"\, ¬ x < x\, "compare"\(x\, x\) ≠ "Lt"\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Applying "#just("PeanoNat.Nat.compare_lt_iff", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.compare_lt_iff")#" to x and x, we have "#claim($"compare"\(x\, x\) = "Lt" ↔ x < x$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"Rewriting with "#fact($"compare"\(x\, x\) = "Eq"$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"compare"\(x\, x\) ≠ "Lt"$)#"."], (
      steps((
        step("2.1", [#"We have proved "#claim($"Eq" = "Lt" → ⊥$)#"."], (
          steps((
            step("2.1.1", [#"Assume "#hyp($"Eq" = "Lt"$)#" "#name("H", label: "2.1.1:H")#"."], (
              steps((
                step("2.1.1.1", [#"Going back to the definition of "#just("eq", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("match")#") in "#just("H", target: "2.1.1:H")#", we prove "#claim($"Lt" = "Lt" → ⊥$)#" "#name("H0", label: "2.1.1.1:H0")#":"], (
                  steps((
                    step("2.1.1.1.1", [#"Assume "#hyp($"Eq" = "Lt"$)#" "#name("H0", label: "2.1.1.1.1:H0")#"."], (
                      steps((
                        step("2.1.1.1.1.1", [#"Rewriting with "#fact($"Eq" = "Lt"$)#" from left to right ("#cited("eq_ind", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind")#"), we get "#claim($"match Lt with | Eq => True | _ => False end"$)#" "#name("H1", label: "2.1.1.1.1.1:H1")#"."], (
                          steps((
                            step("2.1.1.1.1.1.1", [#"By "#just("I", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#I")#" we have "#claim($⊤$)#"."], (), status: "ok"),
                            step("2.1.1.1.1.1.2", [#"By "#just("H0", target: "2.1.1.1.1:H0")#" we have "#claim($"Eq" = "Lt"$)#"."], (), status: "ok"),
                          )),
                        ), status: "ok"),
                      )),
                      paragraph[#"By contradiction ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), from "#just("H1", target: "2.1.1.1.1.1:H1")#" we can deduce "#claim($⊥$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("2.1.1.2", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"Lt" = "Lt"$)#"."], (), status: "ok"),
              )),
              paragraph[#"Applying "#just("H0", target: "2.1.1.1:H0")#", we have "#claim($⊥$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"Applying "#just("PeanoNat.Nat.compare_refl", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.compare_refl")#" to x, we have "#claim($"compare"\(x\, x\) = "Eq"$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"By application, we have "#claim($¬ x < x$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

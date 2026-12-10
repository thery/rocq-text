// The proof text drinker, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("drinker", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Set"$)#". Let "#var($P : A → "Prop"$)#". Let "#var($y ∈ A$)#". We prove "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (
  steps((
    step("1", [#"Applying "#just("Classical_Prop.classic", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Prop.html#classic")#", we have "#claim($\(∀ z ∈ A , P\(z\)\) ∨ ¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("o", label: "1:o")#"."], (
      steps((
        step("1.1", [#"The element "#formula($∀ z ∈ A , P\(z\)$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
      )),
    ), status: "ok"),
    step("2", [#"We prove "#formula($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" by case analysis on "#just("o", target: "1:o")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("2.1", [#"Case 1: we prove "#claim($\(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.1.1", [#"Assume "#hyp($∀ z ∈ A , P\(z\)$)#" "#name("H", label: "2.1.1:H")#"."], (
              steps((
                step("2.1.1.1", [#"Assume "#hyp($P\(y\)$)#" "#name("_H", label: "2.1.1.1:_H")#". By "#just("H", target: "2.1.1:H")#" we have "#claim($∀ z ∈ A , P\(z\)$)#"."], (), status: "ok"),
                step("2.1.1.2", [#"We have proved "#claim($P\(y\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($y$)#", we have "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"Case 2: we prove "#claim($¬ \(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.2.1", [#"Assume "#hyp($¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("H", label: "2.2.1:H")#"."], (
              steps((
                step("2.2.1.1", [#"Applying "#just("Classical_Pred_Type.not_all_ex_not", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Pred_Type.html#not_all_ex_not")#" to A, P and "#just("H", target: "2.2.1:H")#", we have "#claim($∃ n ∈ A , ¬ P\(n\)$)#" "#name("e", label: "2.2.1.1:e")#"."], (), status: "ok"),
                step("2.2.1.2", [#"Going back to the definition of "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") in "#just("e", target: "2.2.1.1:e")#", we prove "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#":"], (
                  steps((
                    step("2.2.1.2.1", [#"Let us choose arbitrarily "#var($t ∈ A$)#"; assume "#hyp($¬ P\(t\)$)#" "#name("i", label: "2.2.1.2.1:i")#"."], (
                      steps((
                        step("2.2.1.2.1.1", [#"Assume "#hyp($P\(t\)$)#" "#name("h", label: "2.2.1.2.1.1:h")#"."], (
                          steps((
                            step("2.2.1.2.1.1.1", [#"By application, with "#just("h", target: "2.2.1.2.1.1:h")#", we have "#claim($⊥$)#" "#name("f", label: "2.2.1.2.1.1.1:f")#"."], (
                              steps((
                                step("2.2.1.2.1.1.1.1", [#"By "#just("i", target: "2.2.1.2.1:i")#" we have "#formula($¬ P\(t\)$)#", that is "#claim($P\(t\) → ⊥$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"By contradiction ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), from "#just("f", target: "2.2.1.2.1.1.1:f")#" we can deduce "#claim($∀ z ∈ A , P\(z\)$)#"."],
                        ), status: "ok"),
                        step("2.2.1.2.1.2", [#"We have proved "#claim($P\(t\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($t$)#", we have "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"We have "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"We have "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" in all cases."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

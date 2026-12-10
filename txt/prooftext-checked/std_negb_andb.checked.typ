// The proof text negb_andb, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("negb_andb", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($b_(1) , b_(2) ∈ 𝔹$)#". We prove "#claim($\(¬ \(b_(1) ∧ b_(2)\)\) = \(¬ b_(1) ∨ ¬ b_(2)\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($\(¬ \(b_(1) ∧ b_(2)\)\) = \(¬ b_(1) ∨ ¬ b_(2)\)$)#" by case analysis on "#just("b2")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Case 1: we prove "#claim($\(¬ \(b_(1) ∧ "true"\)\) = \(¬ b_(1) ∨ ¬ "true"\)$)#"."], (
          steps((
            step("1.1.1", [#"We prove "#formula($\(¬ \(b_(1) ∧ "true"\)\) = \(¬ b_(1) ∨ ¬ "true"\)$)#" by case analysis on "#just("b1")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
              steps((
                step("1.1.1.1", [#"Case 1.1: we prove "#claim($\(¬ \("true" ∧ "true"\)\) = \(¬ "true" ∨ ¬ "true"\)$)#"."], (
                  steps((
                    step("1.1.1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"false" = "false"$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.1.1.2", [#"Case 1.2: we prove "#claim($\(¬ \("false" ∧ "true"\)\) = \(¬ "false" ∨ ¬ "true"\)$)#"."], (
                  steps((
                    step("1.1.1.2.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"true" = "true"$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"These cases being exhaustive, we deduce "#claim($\(¬ \(b_(1) ∧ "true"\)\) = \(¬ b_(1) ∨ ¬ "true"\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2: we prove "#claim($\(¬ \(b_(1) ∧ "false"\)\) = \(¬ b_(1) ∨ ¬ "false"\)$)#"."], (
          steps((
            step("1.2.1", [#"We prove "#formula($\(¬ \(b_(1) ∧ "false"\)\) = \(¬ b_(1) ∨ ¬ "false"\)$)#" by case analysis on "#just("b1")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
              steps((
                step("1.2.1.1", [#"Case 2.1: we prove "#claim($\(¬ \("true" ∧ "false"\)\) = \(¬ "true" ∨ ¬ "false"\)$)#"."], (
                  steps((
                    step("1.2.1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"true" = "true"$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.2.1.2", [#"Case 2.2: we prove "#claim($\(¬ \("false" ∧ "false"\)\) = \(¬ "false" ∨ ¬ "false"\)$)#"."], (
                  steps((
                    step("1.2.1.2.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"true" = "true"$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"These cases being exhaustive, we deduce "#claim($\(¬ \(b_(1) ∧ "false"\)\) = \(¬ b_(1) ∨ ¬ "false"\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($\(¬ \(b_(1) ∧ b_(2)\)\) = \(¬ b_(1) ∨ ¬ b_(2)\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

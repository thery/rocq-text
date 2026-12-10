// The proof text or_comm, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("or_comm", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B : "Prop"$)#". We prove "#claim($A ∨ B ↔ B ∨ A$)#"."], (
  steps((
    step("1", [#"We have proved "#claim($A ∨ B → B ∨ A$)#"."], (
      steps((
        step("1.1", [#"Assume "#hyp($A ∨ B$)#" "#name("H", label: "1.1:H")#". We prove "#formula($B ∨ A$)#" by case analysis on "#just("H", target: "1.1:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
          steps((
            step("1.1.1", [#"Case 1: we prove "#claim($A → B ∨ A$)#"."], (
              steps((
                step("1.1.1.1", [#"Assume "#hyp($A$)#" "#name("H0", label: "1.1.1.1:H0")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H0", target: "1.1.1.1:H0")#" we deduce "#claim($B ∨ A$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"Case 2: we prove "#claim($B → B ∨ A$)#"."], (
              steps((
                step("1.1.2.1", [#"Assume "#hyp($B$)#" "#name("H0", label: "1.1.2.1:H0")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), from "#just("H0", target: "1.1.2.1:H0")#" we deduce "#claim($B ∨ A$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"We have "#claim($B ∨ A$)#" in all cases."],
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"We have proved "#claim($B ∨ A → A ∨ B$)#"."], (
      steps((
        step("2.1", [#"Assume "#hyp($B ∨ A$)#" "#name("H", label: "2.1:H")#". We prove "#formula($A ∨ B$)#" by case analysis on "#just("H", target: "2.1:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
          steps((
            step("2.1.1", [#"Case 1: we prove "#claim($B → A ∨ B$)#"."], (
              steps((
                step("2.1.1.1", [#"Assume "#hyp($B$)#" "#name("H0", label: "2.1.1.1:H0")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H0", target: "2.1.1.1:H0")#" we deduce "#claim($A ∨ B$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("2.1.2", [#"Case 2: we prove "#claim($A → A ∨ B$)#"."], (
              steps((
                step("2.1.2.1", [#"Assume "#hyp($A$)#" "#name("H0", label: "2.1.2.1:H0")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), from "#just("H0", target: "2.1.2.1:H0")#" we deduce "#claim($A ∨ B$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"We have "#claim($A ∨ B$)#" in all cases."],
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($\(A ∨ B → B ∨ A\) ∧ \(B ∨ A → A ∨ B\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

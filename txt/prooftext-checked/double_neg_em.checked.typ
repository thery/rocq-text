// The proof text double_neg_em, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("double_neg_em", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Prop"$)#". We prove "#claim($¬ ¬ \(A ∨ ¬ A\)$)#"."], (
  steps((
    step("1", [#"Assume "#hyp($¬ \(A ∨ ¬ A\)$)#" "#name("H", label: "1:H")#"."], (
      steps((
        step("1.1", [#"By "#just("H", target: "1:H")#" we have "#formula($¬ \(A ∨ ¬ A\)$)#", that is "#claim($A ∨ ¬ A → ⊥$)#"."], (), status: "ok"),
        step("1.2", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), we have "#claim($A ∨ ¬ A$)#"."], (
          steps((
            step("1.2.1", [#"Assume "#hyp($A$)#" "#name("a", label: "1.2.1:a")#"."], (
              steps((
                step("1.2.1.1", [#"By "#just("H", target: "1:H")#" we have "#formula($¬ \(A ∨ ¬ A\)$)#", that is "#claim($A ∨ ¬ A → ⊥$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), from "#just("a", target: "1.2.1:a")#" we deduce "#claim($A ∨ ¬ A$)#"."], (), status: "ok"),
              )),
              paragraph[#"By application, we have "#claim($⊥$)#"."],
            ), status: "ok"),
            step("1.2.2", [#"We have proved "#claim($A → ⊥$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"By application, we have "#claim($⊥$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

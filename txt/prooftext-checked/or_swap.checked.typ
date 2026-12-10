// The proof text or_swap, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("or_swap", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B : "Prop"$)#". Assume "#hyp($A ∨ B$)#" "#name("H", label: "statement:H")#". We prove "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"We prove "#formula($B ∨ A$)#" by case analysis on "#just("H", target: "statement:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Case 1: we prove "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($A$)#" "#name("a", label: "1.1.1:a")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("a", target: "1.1.1:a")#" we deduce "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2: we prove "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Assume "#hyp($B$)#" "#name("b", label: "1.2.1:b")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), from "#just("b", target: "1.2.1:b")#" we deduce "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"We have "#claim($B ∨ A$)#" in all cases."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text or_sym_nd, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("or_sym_nd", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($a , b : "Prop"$)#". Assume "#hyp($a ∨ b$)#" "#name("H1", label: "statement:H1")#". We prove "#claim($b ∨ a$)#"."], (
  steps((
    step("1", [#"We prove "#formula($b ∨ a$)#" by case analysis on "#just("H1", target: "statement:H1")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Case 1: we prove "#claim($a → b ∨ a$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($a$)#" "#name("H2", label: "1.1.1:H2")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H2", target: "1.1.1:H2")#" we deduce "#claim($b ∨ a$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2: we prove "#claim($b → b ∨ a$)#"."], (
          steps((
            step("1.2.1", [#"Assume "#hyp($b$)#" "#name("H3", label: "1.2.1:H3")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), from "#just("H3", target: "1.2.1:H3")#" we deduce "#claim($b ∨ a$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"We have "#claim($b ∨ a$)#" in all cases."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

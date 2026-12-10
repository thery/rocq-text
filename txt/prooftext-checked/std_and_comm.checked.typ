// The proof text and_comm, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("and_comm", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B : "Prop"$)#". We prove "#claim($A ∧ B ↔ B ∧ A$)#"."], (
  steps((
    step("1", [#"We have proved "#claim($A ∧ B → B ∧ A$)#"."], (
      steps((
        step("1.1", [#"Assume "#hyp($A ∧ B$)#" "#name("H", label: "1.1:H")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H", target: "1.1:H")#", we prove "#claim($B ∧ A$)#":"], (
          steps((
            step("1.1.1", [#"Assume "#hyp($A$)#" "#name("H0", label: "1.1.1:H0")#" and "#hyp($B$)#" "#name("H00", label: "1.1.1:H00")#". By definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), from "#just("H00", target: "1.1.1:H00")#" and "#just("H0", target: "1.1.1:H0")#" we deduce "#claim($B ∧ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"We have proved "#claim($B ∧ A → A ∧ B$)#"."], (
      steps((
        step("2.1", [#"Assume "#hyp($B ∧ A$)#" "#name("H", label: "2.1:H")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H", target: "2.1:H")#", we prove "#claim($A ∧ B$)#":"], (
          steps((
            step("2.1.1", [#"Assume "#hyp($B$)#" "#name("H0", label: "2.1.1:H0")#" and "#hyp($A$)#" "#name("H00", label: "2.1.1:H00")#". By definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), from "#just("H00", target: "2.1.1:H00")#" and "#just("H0", target: "2.1.1:H0")#" we deduce "#claim($A ∧ B$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($\(A ∧ B → B ∧ A\) ∧ \(B ∧ A → A ∧ B\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text and_assoc, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("and_assoc", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B , C : "Prop"$)#". We prove "#claim($\(A ∧ B\) ∧ C ↔ A ∧ B ∧ C$)#"."], (
  steps((
    step("1", [#"We have proved "#claim($\(A ∧ B\) ∧ C → A ∧ B ∧ C$)#"."], (
      steps((
        step("1.1", [#"Assume "#hyp($\(A ∧ B\) ∧ C$)#" "#name("H", label: "1.1:H")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H", target: "1.1:H")#", we prove "#claim($A ∧ B ∧ C$)#":"], (
          steps((
            step("1.1.1", [#"Assume "#hyp($A ∧ B$)#" "#name("H0", label: "1.1.1:H0")#" and "#hyp($C$)#" "#name("h", label: "1.1.1:h")#"."], (
              steps((
                step("1.1.1.1", [#"Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H0", target: "1.1.1:H0")#", we prove "#claim($C → A ∧ B ∧ C$)#":"], (
                  steps((
                    step("1.1.1.1.1", [#"Assume "#hyp($A$)#" "#name("H1", label: "1.1.1.1.1:H1")#", "#hyp($B$)#" "#name("H00", label: "1.1.1.1.1:H00")#" and "#hyp($C$)#" "#name("H10", label: "1.1.1.1.1:H10")#"."], (
                      steps((
                        step("1.1.1.1.1.1", [#"By "#just("H1", target: "1.1.1.1.1:H1")#" we have "#claim($A$)#"."], (), status: "ok"),
                        step("1.1.1.1.1.2", [#"By definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), from "#just("H00", target: "1.1.1.1.1:H00")#" and "#just("H10", target: "1.1.1.1.1:H10")#" we deduce "#claim($B ∧ C$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($A ∧ B ∧ C$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"By application, with "#just("h", target: "1.1.1:h")#", we have "#claim($A ∧ B ∧ C$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"We have proved "#claim($A ∧ B ∧ C → \(A ∧ B\) ∧ C$)#"."], (
      steps((
        step("2.1", [#"Assume "#hyp($A ∧ B ∧ C$)#" "#name("H", label: "2.1:H")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H", target: "2.1:H")#", we prove "#claim($\(A ∧ B\) ∧ C$)#":"], (
          steps((
            step("2.1.1", [#"Assume "#hyp($A$)#" "#name("H0", label: "2.1.1:H0")#" and "#hyp($B ∧ C$)#" "#name("H00", label: "2.1.1:H00")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H00", target: "2.1.1:H00")#", we prove "#claim($\(A ∧ B\) ∧ C$)#":"], (
              steps((
                step("2.1.1.1", [#"Assume "#hyp($B$)#" "#name("H01", label: "2.1.1.1:H01")#" and "#hyp($C$)#" "#name("H1", label: "2.1.1.1:H1")#"."], (
                  steps((
                    step("2.1.1.1.1", [#"By definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), from "#just("H0", target: "2.1.1:H0")#" and "#just("H01", target: "2.1.1.1:H01")#" we deduce "#claim($A ∧ B$)#"."], (), status: "ok"),
                    step("2.1.1.1.2", [#"By "#just("H1", target: "2.1.1.1:H1")#" we have "#claim($C$)#"."], (), status: "ok"),
                  )),
                  paragraph[#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($\(A ∧ B\) ∧ C$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($\(\(A ∧ B\) ∧ C → A ∧ B ∧ C\) ∧ \(A ∧ B ∧ C → \(A ∧ B\) ∧ C\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

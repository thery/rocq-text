// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($x , y , z , t : "Prop"$)#". Assume "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" and "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". We prove "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h1", target: "statement:h1")#", we prove "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Assume "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" and "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h2", target: "statement:h2")#", we prove "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Assume "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" and "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"Applying "#just("i", target: "1.1:i")#" to "#just("k", target: "1.1.1:k")#", we have "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"Applying "#just("j", target: "1.1:j")#" to "#just("l", target: "1.1.1:l")#", we have "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

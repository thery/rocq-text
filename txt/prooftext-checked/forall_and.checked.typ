// The proof text forall_and, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("forall_and", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($P , Q : ℕ → "Prop"$)#". Assume "#hyp($∀ x ∈ ℕ , P\(x\) ∧ Q\(x\)$)#" "#name("H", label: "statement:H")#". Let "#var($x ∈ ℕ$)#". We prove "#claim($P\(x\)$)#"."], (
  steps((
    step("1", [#"Applying "#just("H", target: "statement:H")#" to x, we have "#claim($P\(x\) ∧ Q\(x\)$)#" "#name("a", label: "1:a")#"."], (), status: "ok"),
    step("2", [#"Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("a", target: "1:a")#", we prove "#claim($P\(x\)$)#":"], (
      steps((
        step("2.1", [#"Assume "#hyp($P\(x\)$)#" "#name("p", label: "2.1:p")#" and "#hyp($Q\(x\)$)#" "#name("_H", label: "2.1:_H")#". By "#just("p", target: "2.1:p")#" we have "#claim($P\(x\)$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

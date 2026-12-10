// The proof text nearly_reflexive, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("nearly_reflexive", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Set"$)#". Let "#var($R : A → A → "Prop"$)#". Assume "#hyp($∀ x , y ∈ A , R\(x\, y\) → R\(y\, x\)$)#" "#name("symmetry", label: "statement:symmetry")#" and "#hyp($∀ x , y , z ∈ A , R\(x\, y\) → R\(y\, z\) → R\(x\, z\)$)#" "#name("transitivity", label: "statement:transitivity")#". Let "#var($x ∈ A$)#". Assume "#hyp($∃ y_(0) ∈ A , R\(x\, y_(0)\)$)#" "#name("h", label: "statement:h")#". We prove "#claim($R\(x\, x\)$)#"."], (
  steps((
    step("1", [#"Going back to the definition of "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") in "#just("h", target: "statement:h")#", we prove "#claim($R\(x\, x\)$)#":"], (
      steps((
        step("1.1", [#"Let us choose arbitrarily "#var($y_(0) ∈ A$)#"; assume "#hyp($R\(x\, y_(0)\)$)#" "#name("i", label: "1.1:i")#"."], (
          steps((
            step("1.1.1", [#"By "#just("i", target: "1.1:i")#" we have "#claim($R\(x\, y_(0)\)$)#"."], (), status: "ok"),
            step("1.1.2", [#"Applying "#just("symmetry", target: "statement:symmetry")#" to x, y0 and "#just("i", target: "1.1:i")#", we have "#claim($R\(y_(0)\, x\)$)#"."], (), status: "ok"),
          )),
          paragraph[#"Applying "#just("transitivity", target: "statement:transitivity")#", we have "#claim($R\(x\, x\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

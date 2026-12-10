// The proof text prod_P, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("prod_P", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.implicit_motive."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($E , F : "Set"$)#". Let "#var($P : E × F → "Prop"$)#". Assume "#hyp($∀ x ∈ E , ∀ y ∈ F , P\("pair"\(x\, y\)\)$)#" "#name("h", label: "statement:h")#". Let "#var($p_(0) ∈ E × F$)#". We prove "#claim($P\(p_(0)\)$)#"."], (
  steps((
    step("1", [#"By definition of "#just("prod", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#prod")#" ("#just("match")#") on "#just("p0")#", we prove "#claim($P\(p_(0)\)$)#":"], (
      steps((
        step("1.1", [#"By "#just("h", target: "statement:h")#" we have "#claim($∀ x ∈ E , ∀ y ∈ F , P\("pair"\(x\, y\)\)$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text gaps_demo, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("gaps_demo", (
  ("require", "From Stdlib Require Import Bool."),
))

#proof([#"Let "#var($b_(1) , b_(2) ∈ 𝔹$)#". We prove "#claim($\(b_(1) ∧ b_(2)\) = \(b_(2) ∧ b_(1)\)$)#"."], (
  steps((
    step("1", [#"The two sides are equal in each of the four cases, so we have "#claim($\(b_(1) ∧ b_(2)\) = \(b_(2) ∧ b_(1)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text product_le, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("product_le", (
  ("require", "From Stdlib Require Import Reals Lra Lia."),
  ("scope", "R_scope"),
  ("by", "lra"),
  ("rules", "rules_demo.elpi"),
))

#proof([#"Let "#var($a , b , c , d ∈ ℝ$)#". If "#hyp($0 ≤ a ≤ b$)#" and "#hyp($0 ≤ c ≤ d$)#" then "#claim($a ⋅ c ≤ b ⋅ d$)#"."], (
  steps((
    step("1", [#"From "#fact($0 ≤ a ≤ b$)#" we have "#claim($a ⋅ c ≤ b ⋅ c$)#"."], (), status: "ok"),
    step("2", [#"Since "#formula($c ≤ d$)#" and "#formula($0 ≤ b$)#" (plain words: neither is a hypothesis as written) we have "#claim($b ⋅ c ≤ b ⋅ d$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text named_demo, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("named_demo", (
  ("require", "From Stdlib Require Import Reals Lra."),
  ("scope", "R_scope"),
  ("by", "lra"),
  ("rules", "named_demo.v"),
))

#proof([#"Let "#var($a , b , c , d ∈ ℝ$)#". If "#hyp($0 ≤ a ≤ b$)#" and "#hyp($0 ≤ c ≤ d$)#" then "#claim($a ⋅ c ≤ b ⋅ d$)#"."], (
  steps((
    step("1", [#"By "#just("monotonicity")#", "#claim($a ⋅ c ≤ b ⋅ c$)#"."], (), status: "ok"),
    step("2", [#"Again "#claim($b ⋅ c ≤ b ⋅ d$)#", by "#just("monotonicity")#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text features, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("features", (
  ("require", "From Stdlib Require Import ZArith Lia."),
  ("scope", "Z_scope"),
  ("by", "lia"),
  ("rules", "features_rules1.v features_rules2.v"),
))

#proof([#"Let "#var($a , b ∈ ℤ$)#". If "#hyp($0 < a < b$)#" then "#claim($0 < 2 ⋅ b - a$)#"."], (
  steps((
    step("1", [#"Let "#var($u ≔ b - a$)#"."], (
      steps((
        step("1.1", [#"It is enough to check all the cases, so we have "#claim($0 < u$)#"."], (), status: "ok"),
      )),
      paragraph[#"Hence "#claim($0 < 2 ⋅ b - a$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text square_pos, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("square_pos", (
  ("require", "From Stdlib Require Import ZArith Lia."),
  ("scope", "Z_scope"),
  ("by", "lia | nia"),
))

#proof([#"Let "#var($a , b ∈ ℤ$)#". If "#hyp($0 < a < b$)#" then "#claim($a ⋅ a < b ⋅ b$)#"."], (
  steps((
    step("1", [#"It is equivalent to prove "#claim($0 < b ⋅ b - a ⋅ a$)#"."], (
      steps((
        step("1.1", [#"That can also be written as "#claim($0 < \(b + a\) ⋅ \(b - a\)$)#"."], (
          steps((
            step("1.1.1", [#"From "#fact($0 < a < b$)#" we have "#claim($0 < b + a ∧ 0 < b - a$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"Hence "#claim($0 < b - a + 1$)#" by "#just("lia", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L424")#"."], (), status: "ok"),
    step("3", [#"So "#claim($0 < a - b$)#", a wrong step on purpose."], (
      message("ko", "not proved: 0 < a - b"),
    ), status: "ko"),
    step("4", [#"A tagged formula "#claim($0 ≤ a ⋅ a$)#", whatever the words before it."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

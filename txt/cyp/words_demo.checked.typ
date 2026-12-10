// The proof text words_demo, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("words_demo", (
  ("require", "From Stdlib Require Import Reals Lra."),
  ("scope", "R_scope"),
  ("by", "lra"),
  ("rules", "words_demo.v"),
))

#proof([#"Let "#var($a , b , c , d ∈ ℝ$)#". If "#hyp($0 ≤ a ≤ b$)#" and "#hyp($0 ≤ c ≤ d$)#" then "#claim($a ⋅ c ≤ b ⋅ d$)#"."], (
  steps((
    step("1", [#"By "#just("monotone product")#", "#claim($a ⋅ c ≤ b ⋅ c$)#"."], (), status: "ok"),
    step("2", [#"Again "#claim($b ⋅ c ≤ b ⋅ d$)#", by the "#just("monotone product")#" (a word cut by the end of a line)."], (), status: "ok"),
    step("3", [#"Also "#claim($0 ≤ b ⋅ c$)#", by the "#just("mean value inequality")#", which no file declares: an "#cited("error", "https://rocq-prover.org/corelib/Corelib.Init.Specif.html#error")#" of the node."], (
      message("ko", "mean value inequality names nothing known: no hypothesis, node, lemma or declared justification word (declare it: CypJustification \"mean value inequality\" := tactic. or := rules.)"),
    ), status: "ko"),
    step("4", [#"Hence "#claim($a ⋅ c ≤ b ⋅ d$)#", by "#just("linear arithmetic")#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

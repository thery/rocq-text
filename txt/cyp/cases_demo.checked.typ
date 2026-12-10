// The proof text square_small, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("square_small", (
  ("require", "From Stdlib Require Import Lia."),
  ("by", "lia"),
))

#proof([#"Let "#var($n ∈ ℕ$)#". Assume "#hyp($n = 0 ∨ n = 1$)#" "#name("h", label: "statement:h")#". We prove "#claim($n ⋅ n = n$)#"."], (
  steps((
    step("1", [#"By case analysis ("#just("match")#") on "#just("h", target: "statement:h")#", of type "#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#":"], (
      steps((
        step("1.1", [#"If "#hyp($n = 0$)#" "#name("h0", label: "1.1:h0")#", then by "#just("h0", target: "1.1:h0")#" we have "#claim($n ⋅ n = n$)#"."], (), status: "ok"),
        step("1.2", [#"If "#hyp($n = 1$)#" "#name("h1", label: "1.2:h1")#", then by "#just("h1", target: "1.2:h1")#" we have "#claim($n ⋅ n = n$)#"."], (), status: "ok"),
      )),
      paragraph[#"In both cases, "#claim($n ⋅ n = n$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

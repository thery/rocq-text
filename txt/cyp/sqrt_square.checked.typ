// The proof text sqrt_square, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("sqrt_square", (
  ("require", "From Stdlib Require Import Reals Lra."),
  ("scope", "R_scope"),
  ("by", "congruence | lra"),
))

#proof([#"Let "#var($x , y ∈ ℝ$)#". If "#hyp($0 ≤ x$)#" and "#hyp($0 < y$)#" then "#claim($frac(sqrt(x^(2)), y) + lr(| - x |) = frac(x, y) + x$)#"."], (
  steps((
    step("1", [#"First "#claim($sqrt(x^(2)) = x$)#", by "#just("sqrt_pow2", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.R_sqrt.html#sqrt_pow2")#"."], (), status: "ok"),
    step("2", [#"So "#claim($frac(sqrt(x^(2)), y) = frac(x, y)$)#"."], (), status: "ok"),
    step("3", [#"The absolute "#cited("value", "https://rocq-prover.org/corelib/Corelib.Init.Specif.html#value")#" of the opposite is "#claim($lr(| - x |) = lr(| x |)$)#" ("#just("Rabs_Ropp", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.Rbasic_fun.html#Rabs_Ropp")#")."], (), status: "ok"),
    step("4", [#"As "#fact($0 ≤ x$)#", we have "#claim($lr(| x |) = x$)#" by "#just("Rabs_pos_eq", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.Rbasic_fun.html#Rabs_pos_eq")#"."], (), status: "ok"),
    step("5", [#"Hence "#claim($frac(sqrt(x^(2)), y) + lr(| - x |) = frac(x, y) + x$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

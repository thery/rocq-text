// The proof text forall_premise, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("forall_premise", (
  ("require", "From Stdlib Require Import ZArith Reals Lra Lia."),
  ("scope", "R_scope"),
  ("by", "lra"),
  ("rules", "forall_premise.v"),
))

#proof([#"A lemma with a premise on all the integers, "#formula("forall k : Z, ...")#", closed by lia in a context of many facts on reals: lia reads none of them (lia_guard counts only the hypotheses lia reads, textformat/Tactics.v)."], (
  paragraph[#"Let "#var($x , y ∈ ℝ$)#" and "#var($j ∈ ℤ$)#". If "#hyp($x = j ⋅ 2^(4) - \(-5\)$)#", "#hyp($lr(| x |) ≤ 12$)#" and "#hyp($0 < y$)#" then "#claim($lr(| x |) ≤ 11$)#"."],
  steps((
    step("1", [#"First "#claim($0 < y + 1$)#","], (), status: "ok"),
    step("2", [#"then "#claim($0 < y + 2$)#","], (), status: "ok"),
    step("3", [#"then "#claim($0 < y + 3$)#","], (), status: "ok"),
    step("4", [#"then "#claim($0 < y + 4$)#","], (), status: "ok"),
    step("5", [#"then "#claim($0 < y + 5$)#","], (), status: "ok"),
    step("6", [#"then "#claim($0 < y + 6$)#","], (), status: "ok"),
    step("7", [#"then "#claim($0 < y + 7$)#","], (), status: "ok"),
    step("8", [#"then "#claim($0 < y + 8$)#","], (), status: "ok"),
    step("9", [#"then "#claim($0 < y + 9$)#","], (), status: "ok"),
    step("10", [#"then "#claim($0 < y + 10$)#","], (), status: "ok"),
    step("11", [#"then "#claim($0 < y + 11$)#","], (), status: "ok"),
    step("12", [#"then "#claim($0 < y + 12$)#","], (), status: "ok"),
    step("13", [#"then "#claim($0 < y + 13$)#","], (), status: "ok"),
    step("14", [#"then "#claim($0 < y + 14$)#","], (), status: "ok"),
    step("15", [#"then "#claim($0 < y + 15$)#","], (), status: "ok"),
    step("16", [#"then "#claim($0 < y + 16$)#","], (), status: "ok"),
    step("17", [#"The integer "#formula("j * 2 ^ 4 - -5")#" is 16 j + 5, at most 12 in absolute "#cited("value", "https://rocq-prover.org/corelib/Corelib.Init.Specif.html#value")#", so 5 "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" -11, thus "#claim($lr(| x |) ≤ 11$)#". "#just("grid_bound")], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

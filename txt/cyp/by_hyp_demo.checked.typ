// The proof text by_hyp_demo, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("by_hyp_demo", (
  ("require", "From Stdlib Require Import Arith Lia."),
  ("by", "lia"),
))

#proof([#"Let "#var($A , B : "Prop"$)#". Let "#var($P , Q : ℕ → "Prop"$)#". Let "#var($n ∈ ℕ$)#". Assume "#hyp($A$)#" "#name("ha", label: "statement:ha")#", "#hyp($A → B$)#" "#name("hab", label: "statement:hab")#", "#hyp($∀ m ∈ ℕ , m ≤ n → P\(m\)$)#" "#name("hp", label: "statement:hp")#" and "#hyp($∀ m ∈ ℕ , P\(m\) → B → Q\(m\)$)#" "#name("hq", label: "statement:hq")#". We prove "#claim($Q\(n\)$)#"."], (
  steps((
    step("1", [#"By modus ponens on "#just("hab", target: "statement:hab")#", "#claim($B$)#"."], (), status: "ok"),
    step("2", [#"By "#just("hp", target: "statement:hp")#" we have "#claim($n ≤ n → P\(n\)$)#"."], (), status: "ok"),
    step("3", [#"So, by the step before ("#just("c2")#"), "#claim($P\(n\)$)#"."], (), status: "ok"),
    step("4", [#"Hence "#claim($Q\(n\)$)#", by "#just("hq", target: "statement:hq")#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

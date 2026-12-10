// The proof text eq_trans', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("eq_trans'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($a , b , c ∈ ℕ$)#". Assume "#hyp($a = b$)#" "#name("H1", label: "statement:H1")#" and "#hyp($b = c$)#" "#name("H2", label: "statement:H2")#". We prove "#claim($a = c$)#"."], (
  steps((
    step("1", [#"By "#just("H2", target: "statement:H2")#" we have "#claim($b = c$)#"."], (), status: "ok"),
    step("2", [#"By "#just("H1", target: "statement:H1")#" we have "#claim($a = b$)#"."], (), status: "ok"),
    step("3", [#"Rewriting with "#fact($a = b$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($a = c$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

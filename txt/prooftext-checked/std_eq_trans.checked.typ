// The proof text eq_trans, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("eq_trans", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($x , y , z ∈ A$)#". Assume "#hyp($x = y$)#" "#name("H", label: "statement:H")#" and "#hyp($y = z$)#" "#name("H0", label: "statement:H0")#". We prove "#claim($x = z$)#"."], (
  steps((
    step("1", [#"Going back to the definition of "#just("eq", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("match")#") in "#just("H0", target: "statement:H0")#", we prove "#claim($x = z$)#":"], (
      steps((
        step("1.1", [#"By "#just("H", target: "statement:H")#" we have "#claim($x = y$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

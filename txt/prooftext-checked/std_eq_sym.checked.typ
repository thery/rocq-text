// The proof text eq_sym, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("eq_sym", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($x , y ∈ A$)#". Assume "#hyp($x = y$)#" "#name("H", label: "statement:H")#". We prove "#claim($y = x$)#"."], (
  steps((
    step("1", [#"Going back to the definition of "#just("eq", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("match")#") in "#just("H", target: "statement:H")#", we prove "#claim($y = x$)#":"], (
      steps((
        step("1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($x = x$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

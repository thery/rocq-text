// The proof text app_comm_cons, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("app_comm_cons", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($x , y ∈ "list"\(A\)$)#". Let "#var($a ∈ A$)#". We prove "#claim($a class("binary", "::") x class("binary", "++") y = \(a class("binary", "::") x\) class("binary", "++") y$)#"."], (
  steps((
    step("1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($\(a class("binary", "::") x\) class("binary", "++") y = \(a class("binary", "::") x\) class("binary", "++") y$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

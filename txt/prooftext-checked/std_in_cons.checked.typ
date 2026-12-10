// The proof text in_cons, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("in_cons", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". We prove "#claim($∀ a , b ∈ A , ∀ l ∈ "list"\(A\) , b ∈ l → b ∈ a class("binary", "::") l$)#"."], (
  steps((
    step("1", [#"Let "#var($a , b ∈ A$)#" and "#var($l ∈ "list"\(A\)$)#"; assume "#hyp($b ∈ l$)#" "#name("H", label: "1:H")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H", target: "1:H")#" we deduce "#claim($a = b ∨ b ∈ l$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

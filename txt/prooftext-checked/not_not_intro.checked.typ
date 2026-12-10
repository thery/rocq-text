// The proof text not_not_intro, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("not_not_intro", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Prop"$)#". Assume "#hyp($A$)#" "#name("a", label: "statement:a")#". We prove "#claim($¬ ¬ A$)#"."], (
  steps((
    step("1", [#"Assume "#hyp($¬ A$)#" "#name("na", label: "1:na")#"."], (
      steps((
        step("1.1", [#"By "#just("na", target: "1:na")#" we have "#formula($¬ A$)#", that is "#claim($A → ⊥$)#"."], (), status: "ok"),
      )),
      paragraph[#"By application, with "#just("a", target: "statement:a")#", we have "#claim($⊥$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

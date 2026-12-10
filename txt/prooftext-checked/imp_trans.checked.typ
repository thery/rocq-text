// The proof text imp_trans, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("imp_trans", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B , C : "Prop"$)#". Assume "#hyp($A → B$)#" "#name("f", label: "statement:f")#", "#hyp($B → C$)#" "#name("g", label: "statement:g")#" and "#hyp($A$)#" "#name("a", label: "statement:a")#". We prove "#claim($C$)#"."], (
  steps((
    step("1", [#"Applying "#just("f", target: "statement:f")#" to "#just("a", target: "statement:a")#", we have "#claim($B$)#"."], (), status: "ok"),
    step("2", [#"Applying "#just("g", target: "statement:g")#", we have "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

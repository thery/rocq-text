// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B , C : "Prop"$)#". Assume "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" and "#hyp($A$)#" "#name("h1", label: "statement:h1")#". We prove "#claim($C$)#"."], (
  steps((
    step("1", [#"By "#just("h1", target: "statement:h1")#" we have "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Applying "#just("h0", target: "statement:h0")#" to "#just("h1", target: "statement:h1")#", we have "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"Applying "#just("h", target: "statement:h")#", we have "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

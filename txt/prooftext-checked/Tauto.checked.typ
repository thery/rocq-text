// The proof text Tauto, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Tauto", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B , C : "Prop"$)#". Assume "#hyp($A$)#" "#name("h1", label: "statement:h1")#", "#hyp($B$)#" "#name("h2", label: "statement:h2")#" and "#hyp($A → B → C$)#" "#name("h3", label: "statement:h3")#". We prove "#claim($C$)#"."], (
  steps((
    step("1", [#"Applying "#just("h3", target: "statement:h3")#" to "#just("h1", target: "statement:h1")#" and "#just("h2", target: "statement:h2")#", we have "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

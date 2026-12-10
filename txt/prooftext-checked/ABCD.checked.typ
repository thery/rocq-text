// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B , C , D : "Prop"$)#". Assume "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" and "#hyp($A$)#" "#name("h4", label: "statement:h4")#". We prove "#claim($D$)#"."], (
  steps((
    step("1", [#"By "#just("h4", target: "statement:h4")#" we have "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Applying "#just("h2", target: "statement:h2")#", we have "#claim($B$)#"."], (
      steps((
        step("2.1", [#"By "#just("h4", target: "statement:h4")#" we have "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"Applying "#just("h3", target: "statement:h3")#" to "#just("h4", target: "statement:h4")#", we have "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Applying "#just("h3", target: "statement:h3")#" to "#just("h4", target: "statement:h4")#", we have "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"Applying "#just("h1", target: "statement:h1")#", we have "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

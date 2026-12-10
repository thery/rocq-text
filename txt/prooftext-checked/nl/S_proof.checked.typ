// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($A , B , C : "Prop"$)#". Stel "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" en "#hyp($A$)#" "#name("h1", label: "statement:h1")#". We bewijzen "#claim($C$)#"."], (
  steps((
    step("1", [#"Volgens "#just("h1", target: "statement:h1")#" er geldt "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Door toepassing van "#just("h0", target: "statement:h0")#" op "#just("h1", target: "statement:h1")#", er geldt "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"Door toepassing van "#just("h", target: "statement:h")#", er geldt "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

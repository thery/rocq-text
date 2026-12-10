// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($A , B , C , D : "Prop"$)#". Stel "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" en "#hyp($A$)#" "#name("h4", label: "statement:h4")#". We bewijzen "#claim($D$)#"."], (
  steps((
    step("1", [#"Volgens "#just("h4", target: "statement:h4")#" er geldt "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Door toepassing van "#just("h2", target: "statement:h2")#", er geldt "#claim($B$)#"."], (
      steps((
        step("2.1", [#"Volgens "#just("h4", target: "statement:h4")#" er geldt "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"Door toepassing van "#just("h3", target: "statement:h3")#" op "#just("h4", target: "statement:h4")#", er geldt "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Door toepassing van "#just("h3", target: "statement:h3")#" op "#just("h4", target: "statement:h4")#", er geldt "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"Door toepassing van "#just("h1", target: "statement:h1")#", er geldt "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

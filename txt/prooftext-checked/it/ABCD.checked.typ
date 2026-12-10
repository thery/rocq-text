// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Siano "#var($A , B , C , D : "Prop"$)#". Supponiamo "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" e "#hyp($A$)#" "#name("h4", label: "statement:h4")#". Dimostriamo "#claim($D$)#"."], (
  steps((
    step("1", [#"Per "#just("h4", target: "statement:h4")#" abbiamo "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Applicando "#just("h2", target: "statement:h2")#", abbiamo "#claim($B$)#"."], (
      steps((
        step("2.1", [#"Per "#just("h4", target: "statement:h4")#" abbiamo "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"Applicando "#just("h3", target: "statement:h3")#" a "#just("h4", target: "statement:h4")#", abbiamo "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Applicando "#just("h3", target: "statement:h3")#" a "#just("h4", target: "statement:h4")#", abbiamo "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"Applicando "#just("h1", target: "statement:h1")#", abbiamo "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

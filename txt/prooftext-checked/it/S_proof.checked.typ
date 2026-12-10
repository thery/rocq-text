// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Siano "#var($A , B , C : "Prop"$)#". Supponiamo "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" e "#hyp($A$)#" "#name("h1", label: "statement:h1")#". Dimostriamo "#claim($C$)#"."], (
  steps((
    step("1", [#"Per "#just("h1", target: "statement:h1")#" abbiamo "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Applicando "#just("h0", target: "statement:h0")#" a "#just("h1", target: "statement:h1")#", abbiamo "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"Applicando "#just("h", target: "statement:h")#", abbiamo "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

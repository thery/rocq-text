// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sia "#var($E : "Set"$)#". Sia "#var($R ∈ "Rel"\(E\)$)#". Supponiamo "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". Dimostriamo "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"Scegliamo arbitrariamente "#var($x , y , z ∈ E$)#"; supponiamo "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" e "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"Per "#just("h", target: "statement:h")#" abbiamo "#formula($"Trans"\(E\, R\)$)#", cioè "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"Per "#just("h2", target: "1:h2")#" abbiamo "#formula($"Inv"\(E\, R\, y\, z\)$)#", cioè "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"Per "#just("h1", target: "1:h1")#" abbiamo "#formula($"Inv"\(E\, R\, x\, y\)$)#", cioè "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"Per applicazione, abbiamo "#formula($R\(z\, x\)$)#", cioè "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"Abbiamo dimostrato "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", cioè "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

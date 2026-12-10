// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Siano "#var($A , B : "Prop"$)#". Supponiamo "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". Dimostriamo "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"Dimostriamo "#formula($B ∨ A$)#" per casi su "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Caso 1: dimostriamo "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Supponiamo "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". Per definizione di "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), da "#just("i", target: "1.1.1:i")#" ne deduciamo "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Caso 2: dimostriamo "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Supponiamo "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". Per definizione di "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), da "#just("j", target: "1.2.1:j")#" ne deduciamo "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Abbiamo "#claim($B ∨ A$)#" in tutti i casi."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

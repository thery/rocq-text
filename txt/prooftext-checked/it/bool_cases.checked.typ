// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sia "#var($b ∈ 𝔹$)#". Dimostriamo "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"Dimostriamo "#formula($b = "true" ∨ b = "false"$)#" per casi su "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Caso 1: dimostriamo "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"Per definizione di "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), abbiamo "#claim($"true" = "true"$)#"."], (), status: "ok"),
            step("1.1.2", [#"Per definizione di "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), abbiamo "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Caso 2: dimostriamo "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"Per definizione di "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), abbiamo "#claim($"false" = "false"$)#"."], (), status: "ok"),
            step("1.2.2", [#"Per definizione di "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), abbiamo "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Essendo questi casi esaustivi, ne deduciamo "#claim($b = "true" ∨ b = "false"$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

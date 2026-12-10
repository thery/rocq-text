// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sia "#var($m ∈ ℕ$)#". Dimostriamo "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"Dimostriamo "#formula($m + 0 = m$)#" per induzione su "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Caso 1 (base): dimostriamo "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"Per definizione di "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), abbiamo "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Caso 2 (induttivo): dimostriamo "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Scegliamo arbitrariamente "#var($m_(0) ∈ ℕ$)#"; supponiamo per ipotesi di induzione "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"L'elemento "#formula($ℕ$)#" appartiene a "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"L'elemento "#formula($ℕ$)#" appartiene a "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"L'elemento "#formula($"S"$)#" appartiene a "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"L'elemento "#formula($m_(0) + 0$)#" appartiene a "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"Per "#just("IH", target: "1.2.1:IH")#" abbiamo "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Applicando "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", abbiamo "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Essendo questi casi esaustivi, ne deduciamo "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

// The proof text add_0_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("add_0_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sia "#var($n ∈ ℕ$)#". Dimostriamo "#claim($n + 0 = n$)#"."], (
  steps((
    step("1", [#"Dimostriamo "#formula($n + 0 = n$)#" per induzione su "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Caso 1 (base): dimostriamo "#claim($0 = 0$)#"."], (
          steps((
            step("1.1.1", [#"Per definizione di "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), abbiamo "#claim($0 = 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Caso 2 (induttivo): dimostriamo "#claim($∀ m ∈ ℕ , m + 0 = m → "S"\(m\) + 0 = "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Scegliamo arbitrariamente "#var($m ∈ ℕ$)#"; supponiamo per ipotesi di induzione "#hyp($m + 0 = m$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Per definizione di "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), abbiamo "#claim($"S"\(m\) = "S"\(m\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Per "#just("IH", target: "1.2.1:IH")#" abbiamo "#claim($m + 0 = m$)#"."], (), status: "ok"),
              )),
              paragraph[#"Riscrivendo con "#fact($m + 0 = m$)#" da destra a sinistra ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), otteniamo "#claim($"S"\(m + 0\) = "S"\(m\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Essendo questi casi esaustivi, ne deduciamo "#claim($n + 0 = n$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

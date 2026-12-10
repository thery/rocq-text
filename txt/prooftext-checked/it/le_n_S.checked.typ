// The proof text le_n_S', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("le_n_S'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Siano "#var($n , m ∈ ℕ$)#". Supponiamo "#hyp($n ≤ m$)#" "#name("H", label: "statement:H")#". Dimostriamo "#claim($"S"\(n\) ≤ "S"\(m\)$)#"."], (
  steps((
    step("1", [#"Dimostriamo "#formula($"S"\(n\) ≤ "S"\(m\)$)#" per induzione su "#just("H", target: "statement:H")#" ("#just("le", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Caso 1 (base): dimostriamo "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (
          steps((
            step("1.1.1", [#"Per definizione di "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), abbiamo "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Caso 2 (induttivo): dimostriamo "#claim($∀ m_(0) ∈ ℕ , n ≤ m_(0) → "S"\(n\) ≤ "S"\(m_(0)\) → "S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Scegliamo arbitrariamente "#var($m_(0) ∈ ℕ$)#"; supponiamo "#hyp($n ≤ m_(0)$)#" "#name("H0", label: "1.2.1:H0")#" e per ipotesi di induzione "#hyp($"S"\(n\) ≤ "S"\(m_(0)\)$)#" "#name("IH", label: "1.2.1:IH")#". Per definizione di "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") con testimone "#formula($"S"\(m_(0)\)$)#", da "#just("IH", target: "1.2.1:IH")#" ne deduciamo "#claim($"S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Abbiamo "#claim($"S"\(n\) ≤ "S"\(m\)$)#" in tutti i casi."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

// The proof text le_n_S', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("le_n_S'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($n , m ∈ ℕ$)#". Предположим, что "#hyp($n ≤ m$)#" "#name("H", label: "statement:H")#". Докажем, что "#claim($"S"\(n\) ≤ "S"\(m\)$)#"."], (
  steps((
    step("1", [#"Докажем, что "#formula($"S"\(n\) ≤ "S"\(m\)$)#" индукцией по "#just("H", target: "statement:H")#" ("#just("le", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Случай 1 (база): докажем, что "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (
          steps((
            step("1.1.1", [#"По определению "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), имеем "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Случай 2 (шаг): докажем, что "#claim($∀ m_(0) ∈ ℕ , n ≤ m_(0) → "S"\(n\) ≤ "S"\(m_(0)\) → "S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Выберем произвольно "#var($m_(0) ∈ ℕ$)#"; предположим, что "#hyp($n ≤ m_(0)$)#" "#name("H0", label: "1.2.1:H0")#" и по предположению индукции "#hyp($"S"\(n\) ≤ "S"\(m_(0)\)$)#" "#name("IH", label: "1.2.1:IH")#". По определению "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") со свидетелем "#formula($"S"\(m_(0)\)$)#", из "#just("IH", target: "1.2.1:IH")#" следовательно "#claim($"S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Имеем "#claim($"S"\(n\) ≤ "S"\(m\)$)#" во всех случаях."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

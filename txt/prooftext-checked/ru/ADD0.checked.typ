// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($m ∈ ℕ$)#". Докажем, что "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"Докажем, что "#formula($m + 0 = m$)#" индукцией по "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Случай 1 (база): докажем, что "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"По определению "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), имеем "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Случай 2 (шаг): докажем, что "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Выберем произвольно "#var($m_(0) ∈ ℕ$)#"; предположим, что по предположению индукции "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Элемент "#formula($ℕ$)#" принадлежит "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"Элемент "#formula($ℕ$)#" принадлежит "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"Элемент "#formula($"S"$)#" принадлежит "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"Элемент "#formula($m_(0) + 0$)#" принадлежит "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"По "#just("IH", target: "1.2.1:IH")#" имеем "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Применяя "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", имеем "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Эти случаи исчерпывают все возможности, следовательно "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

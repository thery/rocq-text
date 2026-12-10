// The proof text plus_n_Sm', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("plus_n_Sm'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($n , m ∈ ℕ$)#". Докажем, что "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."], (
  steps((
    step("1", [#"Докажем, что "#formula($"S"\(n + m\) = n + "S"\(m\)$)#" индукцией по "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Случай 1 (база): докажем, что "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (
          steps((
            step("1.1.1", [#"По определению "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), имеем "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Случай 2 (шаг): докажем, что "#claim($∀ n_(0) ∈ ℕ , "S"\(n_(0) + m\) = n_(0) + "S"\(m\) → "S"\("S"\(n_(0)\) + m\) = "S"\(n_(0)\) + "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Выберем произвольно "#var($n_(0) ∈ ℕ$)#"; предположим, что по предположению индукции "#hyp($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"По определению "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), имеем "#claim($"S"\(n_(0) + "S"\(m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"По "#just("IH", target: "1.2.1:IH")#" имеем "#claim($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Переписывая с помощью "#fact($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" справа налево ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), получаем "#claim($"S"\("S"\(n_(0) + m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Эти случаи исчерпывают все возможности, следовательно "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

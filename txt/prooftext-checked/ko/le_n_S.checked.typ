// The proof text le_n_S', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("le_n_S'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($n , m ∈ ℕ$)#" 라 하자. "#hyp($n ≤ m$)#" "#name("H", label: "statement:H")#" 라고 가정하자. "#claim($"S"\(n\) ≤ "S"\(m\)$)#" 임을 보이자."], (
  steps((
    step("1", [#formula($"S"\(n\) ≤ "S"\(m\)$)#" 임을 보이자 "#just("H", target: "statement:H")#" ("#just("le", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#", "#just("induction")#") 에 대한 귀납법으로:"], (
      steps((
        step("1.1", [#"경우 1 (기저): "#claim($"S"\(n\) ≤ "S"\(n\)$)#" 임을 보이자."], (
          steps((
            step("1.1.1", [#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#") 의 정의에 의해, "#claim($"S"\(n\) ≤ "S"\(n\)$)#" 이다."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"경우 2 (귀납): "#claim($∀ m_(0) ∈ ℕ , n ≤ m_(0) → "S"\(n\) ≤ "S"\(m_(0)\) → "S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#" 임을 보이자."], (
          steps((
            step("1.2.1", [#"임의로 택한 "#var($m_(0) ∈ ℕ$)#"; "#hyp($n ≤ m_(0)$)#" "#name("H0", label: "1.2.1:H0")#" 그리고 귀납 가정에 의해 "#hyp($"S"\(n\) ≤ "S"\(m_(0)\)$)#" "#name("IH", label: "1.2.1:IH")#" 라고 가정하자. "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") 의 정의에 의해 증인 "#formula($"S"\(m_(0)\)$)#", "#just("IH", target: "1.2.1:IH")#" 로부터 따라서 "#claim($"S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#claim($"S"\(n\) ≤ "S"\(m\)$)#" 모든 경우에 이다."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($m ∈ ℕ$)#" 라 하자. "#claim($m + 0 = m$)#" 임을 보이자."], (
  steps((
    step("1", [#formula($m + 0 = m$)#" 임을 보이자 "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#") 에 대한 귀납법으로:"], (
      steps((
        step("1.1", [#"경우 1 (기저): "#claim($0 + 0 = 0 + 0$)#" 임을 보이자."], (
          steps((
            step("1.1.1", [#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#") 의 정의에 의해, "#claim($0 + 0 = 0 + 0$)#" 이다."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"경우 2 (귀납): "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#" 임을 보이자."], (
          steps((
            step("1.2.1", [#"임의로 택한 "#var($m_(0) ∈ ℕ$)#"; 귀납 가정에 의해 "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#" 라고 가정하자."], (
              steps((
                step("1.2.1.1", [#"원소 "#formula($ℕ$)#" 에 속한다 "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"원소 "#formula($ℕ$)#" 에 속한다 "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"원소 "#formula($"S"$)#" 에 속한다 "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"원소 "#formula($m_(0) + 0$)#" 에 속한다 "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#just("IH", target: "1.2.1:IH")#" 에 의해 "#claim($m_(0) + 0 = m_(0)$)#" 이다."], (), status: "ok"),
              )),
              paragraph[#"적용하여 "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#" 이다."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"이 경우들이 전부이므로, 따라서 "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

// The proof text drinker, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("drinker", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($A : "Set"$)#" 라 하자. "#var($P : A → "Prop"$)#" 라 하자. "#var($y ∈ A$)#" 라 하자. "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 임을 보이자."], (
  steps((
    step("1", [#"적용하여 "#just("Classical_Prop.classic", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Prop.html#classic")#", "#claim($\(∀ z ∈ A , P\(z\)\) ∨ ¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("o", label: "1:o")#" 이다."], (
      steps((
        step("1.1", [#"원소 "#formula($∀ z ∈ A , P\(z\)$)#" 에 속한다 "#formula($"Prop"$)#"."], (), status: "none"),
      )),
    ), status: "ok"),
    step("2", [#formula($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 임을 보이자 "#just("o", target: "1:o")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#") 에 대한 경우 분석으로:"], (
      steps((
        step("2.1", [#"경우 1: "#claim($\(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#" 임을 보이자."], (
          steps((
            step("2.1.1", [#hyp($∀ z ∈ A , P\(z\)$)#" "#name("H", label: "2.1.1:H")#" 라고 가정하자."], (
              steps((
                step("2.1.1.1", [#hyp($P\(y\)$)#" "#name("_H", label: "2.1.1.1:_H")#" 라고 가정하자. "#just("H", target: "2.1.1:H")#" 에 의해 "#claim($∀ z ∈ A , P\(z\)$)#" 이다."], (), status: "ok"),
                step("2.1.1.2", [#claim($P\(y\) → \(∀ z ∈ A , P\(z\)\)$)#" 임을 보였다."], (), status: "ok"),
              )),
              paragraph[#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") 의 정의에 의해 증인 "#formula($y$)#", "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 이다."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"경우 2: "#claim($¬ \(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#" 임을 보이자."], (
          steps((
            step("2.2.1", [#hyp($¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("H", label: "2.2.1:H")#" 라고 가정하자."], (
              steps((
                step("2.2.1.1", [#"적용하여 "#just("Classical_Pred_Type.not_all_ex_not", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Pred_Type.html#not_all_ex_not")#" 에 A, P 그리고 "#just("H", target: "2.2.1:H")#", "#claim($∃ n ∈ A , ¬ P\(n\)$)#" "#name("e", label: "2.2.1.1:e")#" 이다."], (), status: "ok"),
                step("2.2.1.2", [#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") "#just("e", target: "2.2.1.1:e")#" 에서 의 정의로 돌아가서, "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 임을 보이자:"], (
                  steps((
                    step("2.2.1.2.1", [#"임의로 택한 "#var($t ∈ A$)#"; "#hyp($¬ P\(t\)$)#" "#name("i", label: "2.2.1.2.1:i")#" 라고 가정하자."], (
                      steps((
                        step("2.2.1.2.1.1", [#hyp($P\(t\)$)#" "#name("h", label: "2.2.1.2.1.1:h")#" 라고 가정하자."], (
                          steps((
                            step("2.2.1.2.1.1.1", [#"적용에 의해, 와 함께 "#just("h", target: "2.2.1.2.1.1:h")#", "#claim($⊥$)#" "#name("f", label: "2.2.1.2.1.1.1:f")#" 이다."], (
                              steps((
                                step("2.2.1.2.1.1.1.1", [#just("i", target: "2.2.1.2.1:i")#" 에 의해 "#formula($¬ P\(t\)$)#" 이다, 즉 "#claim($P\(t\) → ⊥$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"모순에 의해 ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), "#just("f", target: "2.2.1.2.1.1.1:f")#" 로부터 "#claim($∀ z ∈ A , P\(z\)$)#" 임을 유도할 수 있다."],
                        ), status: "ok"),
                        step("2.2.1.2.1.2", [#claim($P\(t\) → \(∀ z ∈ A , P\(z\)\)$)#" 임을 보였다."], (), status: "ok"),
                      )),
                      paragraph[#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") 의 정의에 의해 증인 "#formula($t$)#", "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 이다."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 이다."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 모든 경우에 이다."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

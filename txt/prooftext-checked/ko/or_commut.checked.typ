// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($A , B : "Prop"$)#" 라 하자. "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#" 라고 가정하자. "#claim($B ∨ A$)#" 임을 보이자."], (
  steps((
    step("1", [#formula($B ∨ A$)#" 임을 보이자 "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#") 에 대한 경우 분석으로:"], (
      steps((
        step("1.1", [#"경우 1: "#claim($A → B ∨ A$)#" 임을 보이자."], (
          steps((
            step("1.1.1", [#hyp($A$)#" "#name("i", label: "1.1.1:i")#" 라고 가정하자. "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#") 의 정의에 의해, "#just("i", target: "1.1.1:i")#" 로부터 따라서 "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"경우 2: "#claim($B → B ∨ A$)#" 임을 보이자."], (
          steps((
            step("1.2.1", [#hyp($B$)#" "#name("j", label: "1.2.1:j")#" 라고 가정하자. "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#") 의 정의에 의해, "#just("j", target: "1.2.1:j")#" 로부터 따라서 "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#claim($B ∨ A$)#" 모든 경우에 이다."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

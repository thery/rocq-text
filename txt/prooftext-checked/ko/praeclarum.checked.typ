// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($x , y , z , t : "Prop"$)#" 라 하자. "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" 그리고 "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#" 라고 가정하자. "#claim($z ∧ t$)#" 임을 보이자."], (
  steps((
    step("1", [#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") "#just("h1", target: "statement:h1")#" 에서 의 정의로 돌아가서, "#claim($z ∧ t$)#" 임을 보이자:"], (
      steps((
        step("1.1", [#hyp($x → z$)#" "#name("i", label: "1.1:i")#" 그리고 "#hyp($y → t$)#" "#name("j", label: "1.1:j")#" 라고 가정하자. "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") "#just("h2", target: "statement:h2")#" 에서 의 정의로 돌아가서, "#claim($z ∧ t$)#" 임을 보이자:"], (
          steps((
            step("1.1.1", [#hyp($x$)#" "#name("k", label: "1.1.1:k")#" 그리고 "#hyp($y$)#" "#name("l", label: "1.1.1:l")#" 라고 가정하자."], (
              steps((
                step("1.1.1.1", [#"적용하여 "#just("i", target: "1.1:i")#" 에 "#just("k", target: "1.1.1:k")#", "#claim($z$)#" 이다."], (), status: "ok"),
                step("1.1.1.2", [#"적용하여 "#just("j", target: "1.1:j")#" 에 "#just("l", target: "1.1.1:l")#", "#claim($t$)#" 이다."], (), status: "ok"),
              )),
              paragraph[#"그러므로 "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#") 의 정의에 의해, "#claim($z ∧ t$)#" 이다."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

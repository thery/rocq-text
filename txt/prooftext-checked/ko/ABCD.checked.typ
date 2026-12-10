// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($A , B , C , D : "Prop"$)#" 라 하자. "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" 그리고 "#hyp($A$)#" "#name("h4", label: "statement:h4")#" 라고 가정하자. "#claim($D$)#" 임을 보이자."], (
  steps((
    step("1", [#just("h4", target: "statement:h4")#" 에 의해 "#claim($A$)#" 이다."], (), status: "ok"),
    step("2", [#"적용하여 "#just("h2", target: "statement:h2")#", "#claim($B$)#" 이다."], (
      steps((
        step("2.1", [#just("h4", target: "statement:h4")#" 에 의해 "#claim($A$)#" 이다."], (), status: "ok"),
        step("2.2", [#"적용하여 "#just("h3", target: "statement:h3")#" 에 "#just("h4", target: "statement:h4")#", "#claim($C$)#" 이다."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"적용하여 "#just("h3", target: "statement:h3")#" 에 "#just("h4", target: "statement:h4")#", "#claim($C$)#" 이다."], (), status: "ok"),
    step("4", [#"적용하여 "#just("h1", target: "statement:h1")#", "#claim($D$)#" 이다."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

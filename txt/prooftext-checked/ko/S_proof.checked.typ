// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($A , B , C : "Prop"$)#" 라 하자. "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" 그리고 "#hyp($A$)#" "#name("h1", label: "statement:h1")#" 라고 가정하자. "#claim($C$)#" 임을 보이자."], (
  steps((
    step("1", [#just("h1", target: "statement:h1")#" 에 의해 "#claim($A$)#" 이다."], (), status: "ok"),
    step("2", [#"적용하여 "#just("h0", target: "statement:h0")#" 에 "#just("h1", target: "statement:h1")#", "#claim($B$)#" 이다."], (), status: "ok"),
    step("3", [#"적용하여 "#just("h", target: "statement:h")#", "#claim($C$)#" 이다."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

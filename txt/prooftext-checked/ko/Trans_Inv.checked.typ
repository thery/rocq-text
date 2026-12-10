// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($E : "Set"$)#" 라 하자. "#var($R ∈ "Rel"\(E\)$)#" 라 하자. "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#" 라고 가정하자. "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#" 임을 보이자."], (
  steps((
    step("1", [#"임의로 택한 "#var($x , y , z ∈ E$)#"; "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" 그리고 "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#" 라고 가정하자."], (
      steps((
        step("1.1", [#just("h", target: "statement:h")#" 에 의해 "#formula($"Trans"\(E\, R\)$)#" 이다, 즉 "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#just("h2", target: "1:h2")#" 에 의해 "#formula($"Inv"\(E\, R\, y\, z\)$)#" 이다, 즉 "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#just("h1", target: "1:h1")#" 에 의해 "#formula($"Inv"\(E\, R\, x\, y\)$)#" 이다, 즉 "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"적용에 의해, "#formula($R\(z\, x\)$)#" 이다, 즉 "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#" 임을 보였다, 즉 "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

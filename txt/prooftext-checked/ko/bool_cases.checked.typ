// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($b ∈ 𝔹$)#" 라 하자. "#claim($b = "true" ∨ b = "false"$)#" 임을 보이자."], (
  steps((
    step("1", [#formula($b = "true" ∨ b = "false"$)#" 임을 보이자 "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#") 에 대한 경우 분석으로:"], (
      steps((
        step("1.1", [#"경우 1: "#claim($"true" = "true" ∨ "true" = "false"$)#" 임을 보이자."], (
          steps((
            step("1.1.1", [#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#") 의 정의에 의해, "#claim($"true" = "true"$)#" 이다."], (), status: "ok"),
            step("1.1.2", [#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#") 의 정의에 의해, "#claim($"true" = "true" ∨ "true" = "false"$)#" 이다."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"경우 2: "#claim($"false" = "true" ∨ "false" = "false"$)#" 임을 보이자."], (
          steps((
            step("1.2.1", [#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#") 의 정의에 의해, "#claim($"false" = "false"$)#" 이다."], (), status: "ok"),
            step("1.2.2", [#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#") 의 정의에 의해, "#claim($"false" = "true" ∨ "false" = "false"$)#" 이다."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"이 경우들이 전부이므로, 따라서 "#claim($b = "true" ∨ b = "false"$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

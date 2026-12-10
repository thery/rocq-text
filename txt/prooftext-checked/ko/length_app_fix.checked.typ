// The proof text length_app', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("length_app'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" 임을 보이자."], (
  steps((
    step("1", [#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" 임을 보이자 "#formula("l1")#" (fix length_app') 에 대한 재귀로:"], (
      steps((
        step("1.1", [#var($A : "Type"$)#" 그리고 "#var($l_(1) , l_(2) ∈ "list"\(A\)$)#" 라 하자. "#formula($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" 임을 보이자 "#just("l1")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#") 에 대한 귀납법으로:"], (
          steps((
            step("1.1.1", [#"경우 1 (기저): "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#" 임을 보이자."], (
              steps((
                step("1.1.1.1", [#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#") 의 정의에 의해, "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#" 이다."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"경우 2 (귀납): "#claim($A → \(∀ l ∈ "list"\(A\) , "S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)\)$)#" 임을 보이자."], (
              steps((
                step("1.1.2.1", [#var($x ∈ A$)#" 그리고 "#var($l ∈ "list"\(A\)$)#" 라 하자."], (
                  steps((
                    step("1.1.2.1.1", [#"원소 "#formula($ℕ$)#" 에 속한다 "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.2", [#"원소 "#formula($ℕ$)#" 에 속한다 "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.3", [#"원소 "#formula($"S"$)#" 에 속한다 "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.4", [#"원소 "#formula($"length"\(l class("binary", "++") l_(2)\)$)#" 에 속한다 "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.5", [#"원소 "#formula($"length"\(l\) + "length"\(l_(2)\)$)#" 에 속한다 "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.6", [#"특히 "#claim($"length"\(l class("binary", "++") l_(2)\) = "length"\(l\) + "length"\(l_(2)\)$)#"."], (
                      steps((
                        step("1.1.2.1.6.1", [#"귀납 가정에 의해 (재귀 호출 length_app') "#claim($∀ A_(0) : "Type" , ∀ l_(10) , l_(20) ∈ "list"\(A_(0)\) , "length"\(l_(10) class("binary", "++") l_(20)\) = "length"\(l_(10)\) + "length"\(l_(20)\)$)#" 이다."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"적용하여 "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", "#claim($"S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)$)#" 이다."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"이 경우들이 전부이므로, 따라서 "#claim($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

// The proof text plus_n_Sm', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ko", numbers: true)

#title-block("plus_n_Sm'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ko"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#var($n , m ∈ ℕ$)#" 라 하자. "#claim($"S"\(n + m\) = n + "S"\(m\)$)#" 임을 보이자."], (
  steps((
    step("1", [#formula($"S"\(n + m\) = n + "S"\(m\)$)#" 임을 보이자 "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#") 에 대한 귀납법으로:"], (
      steps((
        step("1.1", [#"경우 1 (기저): "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#" 임을 보이자."], (
          steps((
            step("1.1.1", [#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#") 의 정의에 의해, "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#" 이다."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"경우 2 (귀납): "#claim($∀ n_(0) ∈ ℕ , "S"\(n_(0) + m\) = n_(0) + "S"\(m\) → "S"\("S"\(n_(0)\) + m\) = "S"\(n_(0)\) + "S"\(m\)$)#" 임을 보이자."], (
          steps((
            step("1.2.1", [#"임의로 택한 "#var($n_(0) ∈ ℕ$)#"; 귀납 가정에 의해 "#hyp($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" "#name("IH", label: "1.2.1:IH")#" 라고 가정하자."], (
              steps((
                step("1.2.1.1", [#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#") 의 정의에 의해, "#claim($"S"\(n_(0) + "S"\(m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#" 이다."], (), status: "ok"),
                step("1.2.1.2", [#just("IH", target: "1.2.1:IH")#" 에 의해 "#claim($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" 이다."], (), status: "ok"),
              )),
              paragraph[#fact($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" 오른쪽에서 왼쪽으로 ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#") 을(를) 이용하여 다시 쓰면, "#claim($"S"\("S"\(n_(0) + m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#" 임을 얻는다."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"이 경우들이 전부이므로, 따라서 "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "변수"), ("hyp", "가정"), ("claim", "주장"), ("fact", "사실"), ("just", "근거"),), statuses: (("ok", "증명됨"), ("ko", "증명되지 않음"), ("todo", "Proof 블록에 남김"), ("none", "확인할 것 없음"),))

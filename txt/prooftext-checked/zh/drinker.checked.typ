// The proof text drinker, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("drinker", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($A : "Set"$)#". 设 "#var($P : A → "Prop"$)#". 设 "#var($y ∈ A$)#". 我们证明 "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (
  steps((
    step("1", [#"将 "#just("Classical_Prop.classic", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Prop.html#classic")#", 我们有 "#claim($\(∀ z ∈ A , P\(z\)\) ∨ ¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("o", label: "1:o")#"."], (
      steps((
        step("1.1", [#"元素 "#formula($∀ z ∈ A , P\(z\)$)#" 属于 "#formula($"Prop"$)#"."], (), status: "none"),
      )),
    ), status: "ok"),
    step("2", [#"我们证明 "#formula($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 分情形讨论，对 "#just("o", target: "1:o")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("2.1", [#"情形 1: 我们证明 "#claim($\(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.1.1", [#"假设 "#hyp($∀ z ∈ A , P\(z\)$)#" "#name("H", label: "2.1.1:H")#"."], (
              steps((
                step("2.1.1.1", [#"假设 "#hyp($P\(y\)$)#" "#name("_H", label: "2.1.1.1:_H")#". 根据 "#just("H", target: "2.1.1:H")#" 我们有 "#claim($∀ z ∈ A , P\(z\)$)#"."], (), status: "ok"),
                step("2.1.1.2", [#"我们已证明 "#claim($P\(y\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"根据定义 "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") 取见证 "#formula($y$)#", 我们有 "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"情形 2: 我们证明 "#claim($¬ \(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.2.1", [#"假设 "#hyp($¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("H", label: "2.2.1:H")#"."], (
              steps((
                step("2.2.1.1", [#"将 "#just("Classical_Pred_Type.not_all_ex_not", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Pred_Type.html#not_all_ex_not")#" 应用于 A, P 且 "#just("H", target: "2.2.1:H")#", 我们有 "#claim($∃ n ∈ A , ¬ P\(n\)$)#" "#name("e", label: "2.2.1.1:e")#"."], (), status: "ok"),
                step("2.2.1.2", [#"回到定义 "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") 于 "#just("e", target: "2.2.1.1:e")#", 我们证明 "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#":"], (
                  steps((
                    step("2.2.1.2.1", [#"任意选取 "#var($t ∈ A$)#"; 假设 "#hyp($¬ P\(t\)$)#" "#name("i", label: "2.2.1.2.1:i")#"."], (
                      steps((
                        step("2.2.1.2.1.1", [#"假设 "#hyp($P\(t\)$)#" "#name("h", label: "2.2.1.2.1.1:h")#"."], (
                          steps((
                            step("2.2.1.2.1.1.1", [#"由应用, 以 "#just("h", target: "2.2.1.2.1.1:h")#", 我们有 "#claim($⊥$)#" "#name("f", label: "2.2.1.2.1.1.1:f")#"."], (
                              steps((
                                step("2.2.1.2.1.1.1.1", [#"根据 "#just("i", target: "2.2.1.2.1:i")#" 我们有 "#formula($¬ P\(t\)$)#", 即 "#claim($P\(t\) → ⊥$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"根据矛盾 ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), 由 "#just("f", target: "2.2.1.2.1.1.1:f")#" 可以推出 "#claim($∀ z ∈ A , P\(z\)$)#"."],
                        ), status: "ok"),
                        step("2.2.1.2.1.2", [#"我们已证明 "#claim($P\(t\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"根据定义 "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") 取见证 "#formula($t$)#", 我们有 "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"我们有 "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"我们有 "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" 在所有情形下."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

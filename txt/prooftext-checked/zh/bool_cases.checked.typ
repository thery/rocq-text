// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($b ∈ 𝔹$)#". 我们证明 "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"我们证明 "#formula($b = "true" ∨ b = "false"$)#" 分情形讨论，对 "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"情形 1: 我们证明 "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"根据定义 "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), 我们有 "#claim($"true" = "true"$)#"."], (), status: "ok"),
            step("1.1.2", [#"根据定义 "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), 我们有 "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"情形 2: 我们证明 "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"根据定义 "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), 我们有 "#claim($"false" = "false"$)#"."], (), status: "ok"),
            step("1.2.2", [#"根据定义 "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), 我们有 "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"这些情形是穷尽的, 由此可得 "#claim($b = "true" ∨ b = "false"$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

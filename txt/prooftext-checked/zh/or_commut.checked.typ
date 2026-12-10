// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($A , B : "Prop"$)#". 假设 "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". 我们证明 "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"我们证明 "#formula($B ∨ A$)#" 分情形讨论，对 "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"情形 1: 我们证明 "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"假设 "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". 根据定义 "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), 由 "#just("i", target: "1.1.1:i")#" 由此可得 "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"情形 2: 我们证明 "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"假设 "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". 根据定义 "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), 由 "#just("j", target: "1.2.1:j")#" 由此可得 "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"我们有 "#claim($B ∨ A$)#" 在所有情形下."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

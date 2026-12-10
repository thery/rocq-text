// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($x , y , z , t : "Prop"$)#". 假设 "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" 且 "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". 我们证明 "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"回到定义 "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") 于 "#just("h1", target: "statement:h1")#", 我们证明 "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"假设 "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" 且 "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". 回到定义 "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") 于 "#just("h2", target: "statement:h2")#", 我们证明 "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"假设 "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" 且 "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"将 "#just("i", target: "1.1:i")#" 应用于 "#just("k", target: "1.1.1:k")#", 我们有 "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"将 "#just("j", target: "1.1:j")#" 应用于 "#just("l", target: "1.1.1:l")#", 我们有 "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"所以 根据定义 "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), 我们有 "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

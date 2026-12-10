// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($A , B , C , D : "Prop"$)#". 假设 "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" 且 "#hyp($A$)#" "#name("h4", label: "statement:h4")#". 我们证明 "#claim($D$)#"."], (
  steps((
    step("1", [#"根据 "#just("h4", target: "statement:h4")#" 我们有 "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"将 "#just("h2", target: "statement:h2")#", 我们有 "#claim($B$)#"."], (
      steps((
        step("2.1", [#"根据 "#just("h4", target: "statement:h4")#" 我们有 "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"将 "#just("h3", target: "statement:h3")#" 应用于 "#just("h4", target: "statement:h4")#", 我们有 "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"将 "#just("h3", target: "statement:h3")#" 应用于 "#just("h4", target: "statement:h4")#", 我们有 "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"将 "#just("h1", target: "statement:h1")#", 我们有 "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

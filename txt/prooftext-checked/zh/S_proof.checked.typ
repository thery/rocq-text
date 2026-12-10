// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($A , B , C : "Prop"$)#". 假设 "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" 且 "#hyp($A$)#" "#name("h1", label: "statement:h1")#". 我们证明 "#claim($C$)#"."], (
  steps((
    step("1", [#"根据 "#just("h1", target: "statement:h1")#" 我们有 "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"将 "#just("h0", target: "statement:h0")#" 应用于 "#just("h1", target: "statement:h1")#", 我们有 "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"将 "#just("h", target: "statement:h")#", 我们有 "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

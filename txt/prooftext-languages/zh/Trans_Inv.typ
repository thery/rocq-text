// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: false)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($E : "Set"$)#". 设 "#var($R ∈ "Rel"\(E\)$)#". 假设 "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". 我们证明 "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"任意选取 "#var($x , y , z ∈ E$)#"; 假设 "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" 且 "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"根据 "#just("h", target: "statement:h")#" 我们有 "#formula($"Trans"\(E\, R\)$)#", 即 "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], ()),
        step("1.2", [#"根据 "#just("h2", target: "1:h2")#" 我们有 "#formula($"Inv"\(E\, R\, y\, z\)$)#", 即 "#claim($R\(z\, y\)$)#"."], ()),
        step("1.3", [#"根据 "#just("h1", target: "1:h1")#" 我们有 "#formula($"Inv"\(E\, R\, x\, y\)$)#", 即 "#claim($R\(y\, x\)$)#"."], ()),
      )),
      paragraph[#"由应用, 我们有 "#formula($R\(z\, x\)$)#", 即 "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    )),
    step("2", [#"我们已证明 "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", 即 "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], ()),
  )),
))

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),))

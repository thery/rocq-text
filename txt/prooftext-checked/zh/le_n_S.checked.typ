// The proof text le_n_S', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("le_n_S'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($n , m ∈ ℕ$)#". 假设 "#hyp($n ≤ m$)#" "#name("H", label: "statement:H")#". 我们证明 "#claim($"S"\(n\) ≤ "S"\(m\)$)#"."], (
  steps((
    step("1", [#"我们证明 "#formula($"S"\(n\) ≤ "S"\(m\)$)#" 用归纳法，对 "#just("H", target: "statement:H")#" ("#just("le", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"情形 1 (基础): 我们证明 "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (
          steps((
            step("1.1.1", [#"根据定义 "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), 我们有 "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"情形 2 (归纳): 我们证明 "#claim($∀ m_(0) ∈ ℕ , n ≤ m_(0) → "S"\(n\) ≤ "S"\(m_(0)\) → "S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (
          steps((
            step("1.2.1", [#"任意选取 "#var($m_(0) ∈ ℕ$)#"; 假设 "#hyp($n ≤ m_(0)$)#" "#name("H0", label: "1.2.1:H0")#" 且 根据归纳假设 "#hyp($"S"\(n\) ≤ "S"\(m_(0)\)$)#" "#name("IH", label: "1.2.1:IH")#". 根据定义 "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") 取见证 "#formula($"S"\(m_(0)\)$)#", 由 "#just("IH", target: "1.2.1:IH")#" 由此可得 "#claim($"S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"我们有 "#claim($"S"\(n\) ≤ "S"\(m\)$)#" 在所有情形下."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

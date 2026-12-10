// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"设 "#var($m ∈ ℕ$)#". 我们证明 "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"我们证明 "#formula($m + 0 = m$)#" 用归纳法，对 "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"情形 1 (基础): 我们证明 "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"根据定义 "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), 我们有 "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"情形 2 (归纳): 我们证明 "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"任意选取 "#var($m_(0) ∈ ℕ$)#"; 假设 根据归纳假设 "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"元素 "#formula($ℕ$)#" 属于 "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"元素 "#formula($ℕ$)#" 属于 "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"元素 "#formula($"S"$)#" 属于 "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"元素 "#formula($m_(0) + 0$)#" 属于 "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"根据 "#just("IH", target: "1.2.1:IH")#" 我们有 "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"将 "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", 我们有 "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"这些情形是穷尽的, 由此可得 "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

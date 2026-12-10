// The proof text length_app', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "zh", numbers: true)

#title-block("length_app'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "zh"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"我们证明 "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."], (
  steps((
    step("1", [#"我们证明 "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" 用递归，对 "#formula("l1")#" (fix length_app'):"], (
      steps((
        step("1.1", [#"设 "#var($A : "Type"$)#" 且 "#var($l_(1) , l_(2) ∈ "list"\(A\)$)#". 我们证明 "#formula($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" 用归纳法，对 "#just("l1")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
          steps((
            step("1.1.1", [#"情形 1 (基础): 我们证明 "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (
              steps((
                step("1.1.1.1", [#"根据定义 "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), 我们有 "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"情形 2 (归纳): 我们证明 "#claim($A → \(∀ l ∈ "list"\(A\) , "S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)\)$)#"."], (
              steps((
                step("1.1.2.1", [#"设 "#var($x ∈ A$)#" 且 "#var($l ∈ "list"\(A\)$)#"."], (
                  steps((
                    step("1.1.2.1.1", [#"元素 "#formula($ℕ$)#" 属于 "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.2", [#"元素 "#formula($ℕ$)#" 属于 "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.3", [#"元素 "#formula($"S"$)#" 属于 "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.4", [#"元素 "#formula($"length"\(l class("binary", "++") l_(2)\)$)#" 属于 "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.5", [#"元素 "#formula($"length"\(l\) + "length"\(l_(2)\)$)#" 属于 "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.6", [#"特别地 "#claim($"length"\(l class("binary", "++") l_(2)\) = "length"\(l\) + "length"\(l_(2)\)$)#"."], (
                      steps((
                        step("1.1.2.1.6.1", [#"根据归纳假设 (递归调用 length_app') 我们有 "#claim($∀ A_(0) : "Type" , ∀ l_(10) , l_(20) ∈ "list"\(A_(0)\) , "length"\(l_(10) class("binary", "++") l_(20)\) = "length"\(l_(10)\) + "length"\(l_(20)\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"将 "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", 我们有 "#claim($"S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"这些情形是穷尽的, 由此可得 "#claim($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "变量"), ("hyp", "假设"), ("claim", "断言"), ("fact", "事实"), ("just", "依据"),), statuses: (("ok", "已证明"), ("ko", "未证明"), ("todo", "留给 Proof 块"), ("none", "无需检查"),))

// The proof text length_app', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("length_app'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Ostendamus "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."], (
  steps((
    step("1", [#"Ostendamus "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" per recursionem in "#formula("l1")#" (fix length_app'):"], (
      steps((
        step("1.1", [#"Sit "#var($A : "Type"$)#" et "#var($l_(1) , l_(2) ∈ "list"\(A\)$)#". Ostendamus "#formula($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" per inductionem in "#just("l1")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
          steps((
            step("1.1.1", [#"Casus 1 (basis): ostendamus "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (
              steps((
                step("1.1.1.1", [#"Ex definitione "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), habemus "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"Casus 2 (gradus): ostendamus "#claim($A → \(∀ l ∈ "list"\(A\) , "S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)\)$)#"."], (
              steps((
                step("1.1.2.1", [#"Sit "#var($x ∈ A$)#" et "#var($l ∈ "list"\(A\)$)#"."], (
                  steps((
                    step("1.1.2.1.1", [#"Elementum "#formula($ℕ$)#" pertinet ad "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.2", [#"Elementum "#formula($ℕ$)#" pertinet ad "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.3", [#"Elementum "#formula($"S"$)#" pertinet ad "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.4", [#"Elementum "#formula($"length"\(l class("binary", "++") l_(2)\)$)#" pertinet ad "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.5", [#"Elementum "#formula($"length"\(l\) + "length"\(l_(2)\)$)#" pertinet ad "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.6", [#"Speciatim "#claim($"length"\(l class("binary", "++") l_(2)\) = "length"\(l\) + "length"\(l_(2)\)$)#"."], (
                      steps((
                        step("1.1.2.1.6.1", [#"Per hypothesim inductionis (vocatio recursiva length_app') habemus "#claim($∀ A_(0) : "Type" , ∀ l_(10) , l_(20) ∈ "list"\(A_(0)\) , "length"\(l_(10) class("binary", "++") l_(20)\) = "length"\(l_(10)\) + "length"\(l_(20)\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"Applicando "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", habemus "#claim($"S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"His casibus exhaustis, unde sequitur "#claim($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

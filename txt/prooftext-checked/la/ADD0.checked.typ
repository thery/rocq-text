// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sit "#var($m ∈ ℕ$)#". Ostendamus "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"Ostendamus "#formula($m + 0 = m$)#" per inductionem in "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Casus 1 (basis): ostendamus "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"Ex definitione "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), habemus "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Casus 2 (gradus): ostendamus "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Eligamus quaelibet "#var($m_(0) ∈ ℕ$)#"; ponamus per hypothesim inductionis "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Elementum "#formula($ℕ$)#" pertinet ad "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"Elementum "#formula($ℕ$)#" pertinet ad "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"Elementum "#formula($"S"$)#" pertinet ad "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"Elementum "#formula($m_(0) + 0$)#" pertinet ad "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"Per "#just("IH", target: "1.2.1:IH")#" habemus "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Applicando "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", habemus "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"His casibus exhaustis, unde sequitur "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

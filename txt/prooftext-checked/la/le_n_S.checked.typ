// The proof text le_n_S', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("le_n_S'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sint "#var($n , m ∈ ℕ$)#". Ponamus "#hyp($n ≤ m$)#" "#name("H", label: "statement:H")#". Ostendamus "#claim($"S"\(n\) ≤ "S"\(m\)$)#"."], (
  steps((
    step("1", [#"Ostendamus "#formula($"S"\(n\) ≤ "S"\(m\)$)#" per inductionem in "#just("H", target: "statement:H")#" ("#just("le", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Casus 1 (basis): ostendamus "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (
          steps((
            step("1.1.1", [#"Ex definitione "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), habemus "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Casus 2 (gradus): ostendamus "#claim($∀ m_(0) ∈ ℕ , n ≤ m_(0) → "S"\(n\) ≤ "S"\(m_(0)\) → "S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Eligamus quaelibet "#var($m_(0) ∈ ℕ$)#"; ponamus "#hyp($n ≤ m_(0)$)#" "#name("H0", label: "1.2.1:H0")#" et per hypothesim inductionis "#hyp($"S"\(n\) ≤ "S"\(m_(0)\)$)#" "#name("IH", label: "1.2.1:IH")#". Ex definitione "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") cum teste "#formula($"S"\(m_(0)\)$)#", ex "#just("IH", target: "1.2.1:IH")#" unde sequitur "#claim($"S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Habemus "#claim($"S"\(n\) ≤ "S"\(m\)$)#" in omnibus casibus."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

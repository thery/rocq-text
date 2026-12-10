// The proof text le_n_S', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("le_n_S'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($n , m ∈ ℕ$)#". Stel "#hyp($n ≤ m$)#" "#name("H", label: "statement:H")#". We bewijzen "#claim($"S"\(n\) ≤ "S"\(m\)$)#"."], (
  steps((
    step("1", [#"We bewijzen "#formula($"S"\(n\) ≤ "S"\(m\)$)#" met inductie naar "#just("H", target: "statement:H")#" ("#just("le", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Geval 1 (basis): we bewijzen "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (
          steps((
            step("1.1.1", [#"Volgens de definitie van "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), er geldt "#claim($"S"\(n\) ≤ "S"\(n\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Geval 2 (inductief): we bewijzen "#claim($∀ m_(0) ∈ ℕ , n ≤ m_(0) → "S"\(n\) ≤ "S"\(m_(0)\) → "S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Kies willekeurig "#var($m_(0) ∈ ℕ$)#"; stel "#hyp($n ≤ m_(0)$)#" "#name("H0", label: "1.2.1:H0")#" en volgens de inductiehypothese "#hyp($"S"\(n\) ≤ "S"\(m_(0)\)$)#" "#name("IH", label: "1.2.1:IH")#". Volgens de definitie van "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") met getuige "#formula($"S"\(m_(0)\)$)#", uit "#just("IH", target: "1.2.1:IH")#" hieruit volgt "#claim($"S"\(n\) ≤ "S"\("S"\(m_(0)\)\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Er geldt "#claim($"S"\(n\) ≤ "S"\(m\)$)#" in alle gevallen."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

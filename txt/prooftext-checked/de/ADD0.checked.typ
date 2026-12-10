// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sei "#var($m ∈ ℕ$)#". Wir zeigen "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"Wir zeigen "#formula($m + 0 = m$)#" durch Induktion über "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Fall 1 (Anfang): wir zeigen "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Fall 2 (Schritt): wir zeigen "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Seien beliebig "#var($m_(0) ∈ ℕ$)#"; angenommen nach Induktionsvoraussetzung "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Das Element "#formula($ℕ$)#" gehört zu "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"Das Element "#formula($ℕ$)#" gehört zu "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"Das Element "#formula($"S"$)#" gehört zu "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"Das Element "#formula($m_(0) + 0$)#" gehört zu "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"Nach "#just("IH", target: "1.2.1:IH")#" es gilt "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Durch Anwendung von "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", es gilt "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Da diese Fälle vollständig sind, daraus folgt "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

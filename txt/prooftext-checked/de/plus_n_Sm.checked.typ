// The proof text plus_n_Sm', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("plus_n_Sm'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Seien "#var($n , m ∈ ℕ$)#". Wir zeigen "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."], (
  steps((
    step("1", [#"Wir zeigen "#formula($"S"\(n + m\) = n + "S"\(m\)$)#" durch Induktion über "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Fall 1 (Anfang): wir zeigen "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (
          steps((
            step("1.1.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Fall 2 (Schritt): wir zeigen "#claim($∀ n_(0) ∈ ℕ , "S"\(n_(0) + m\) = n_(0) + "S"\(m\) → "S"\("S"\(n_(0)\) + m\) = "S"\(n_(0)\) + "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Seien beliebig "#var($n_(0) ∈ ℕ$)#"; angenommen nach Induktionsvoraussetzung "#hyp($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($"S"\(n_(0) + "S"\(m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Nach "#just("IH", target: "1.2.1:IH")#" es gilt "#claim($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Durch Umschreiben mit "#fact($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" von rechts nach links ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), wir erhalten "#claim($"S"\("S"\(n_(0) + m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Da diese Fälle vollständig sind, daraus folgt "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

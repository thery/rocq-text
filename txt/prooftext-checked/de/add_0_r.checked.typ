// The proof text add_0_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("add_0_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sei "#var($n ∈ ℕ$)#". Wir zeigen "#claim($n + 0 = n$)#"."], (
  steps((
    step("1", [#"Wir zeigen "#formula($n + 0 = n$)#" durch Induktion über "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Fall 1 (Anfang): wir zeigen "#claim($0 = 0$)#"."], (
          steps((
            step("1.1.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($0 = 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Fall 2 (Schritt): wir zeigen "#claim($∀ m ∈ ℕ , m + 0 = m → "S"\(m\) + 0 = "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Seien beliebig "#var($m ∈ ℕ$)#"; angenommen nach Induktionsvoraussetzung "#hyp($m + 0 = m$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($"S"\(m\) = "S"\(m\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Nach "#just("IH", target: "1.2.1:IH")#" es gilt "#claim($m + 0 = m$)#"."], (), status: "ok"),
              )),
              paragraph[#"Durch Umschreiben mit "#fact($m + 0 = m$)#" von rechts nach links ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), wir erhalten "#claim($"S"\(m + 0\) = "S"\(m\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Da diese Fälle vollständig sind, daraus folgt "#claim($n + 0 = n$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

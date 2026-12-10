// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soit "#var($m ∈ ℕ$)#". Montrons "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"Montrons "#formula($m + 0 = m$)#" par récurrence sur "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Cas 1 (base): montrons "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"Par définition de "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), nous avons "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Cas 2 (inductif): montrons "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Choisissons arbitrairement "#var($m_(0) ∈ ℕ$)#"; supposons par hypothèse de récurrence "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"L'élément "#formula($ℕ$)#" appartient à "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"L'élément "#formula($ℕ$)#" appartient à "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"L'élément "#formula($"S"$)#" appartient à "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"L'élément "#formula($m_(0) + 0$)#" appartient à "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"Par "#just("IH", target: "1.2.1:IH")#" nous avons "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"En appliquant "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", nous avons "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Ces cas étant exhaustifs, nous en déduisons "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

// The proof text add_0_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("add_0_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soit "#var($n ∈ ℕ$)#". Montrons "#claim($n + 0 = n$)#"."], (
  steps((
    step("1", [#"Montrons "#formula($n + 0 = n$)#" par récurrence sur "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Cas 1 (base): montrons "#claim($0 = 0$)#"."], (
          steps((
            step("1.1.1", [#"Par définition de "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), nous avons "#claim($0 = 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Cas 2 (inductif): montrons "#claim($∀ m ∈ ℕ , m + 0 = m → "S"\(m\) + 0 = "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Choisissons arbitrairement "#var($m ∈ ℕ$)#"; supposons par hypothèse de récurrence "#hyp($m + 0 = m$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Par définition de "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), nous avons "#claim($"S"\(m\) = "S"\(m\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Par "#just("IH", target: "1.2.1:IH")#" nous avons "#claim($m + 0 = m$)#"."], (), status: "ok"),
              )),
              paragraph[#"En réécrivant avec "#fact($m + 0 = m$)#" de droite à gauche ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), nous obtenons "#claim($"S"\(m + 0\) = "S"\(m\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Ces cas étant exhaustifs, nous en déduisons "#claim($n + 0 = n$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

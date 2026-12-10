// The proof text plus_n_Sm', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("plus_n_Sm'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soient "#var($n , m ∈ ℕ$)#". Montrons "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."], (
  steps((
    step("1", [#"Montrons "#formula($"S"\(n + m\) = n + "S"\(m\)$)#" par récurrence sur "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Cas 1 (base): montrons "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (
          steps((
            step("1.1.1", [#"Par définition de "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), nous avons "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Cas 2 (inductif): montrons "#claim($∀ n_(0) ∈ ℕ , "S"\(n_(0) + m\) = n_(0) + "S"\(m\) → "S"\("S"\(n_(0)\) + m\) = "S"\(n_(0)\) + "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Choisissons arbitrairement "#var($n_(0) ∈ ℕ$)#"; supposons par hypothèse de récurrence "#hyp($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Par définition de "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), nous avons "#claim($"S"\(n_(0) + "S"\(m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Par "#just("IH", target: "1.2.1:IH")#" nous avons "#claim($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"En réécrivant avec "#fact($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" de droite à gauche ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), nous obtenons "#claim($"S"\("S"\(n_(0) + m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Ces cas étant exhaustifs, nous en déduisons "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

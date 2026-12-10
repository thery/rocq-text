// The proof text drinker, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("drinker", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soit "#var($A : "Set"$)#". Soit "#var($P : A → "Prop"$)#". Soit "#var($y ∈ A$)#". Montrons "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (
  steps((
    step("1", [#"En appliquant "#just("Classical_Prop.classic", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Prop.html#classic")#", nous avons "#claim($\(∀ z ∈ A , P\(z\)\) ∨ ¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("o", label: "1:o")#"."], (
      steps((
        step("1.1", [#"L'élément "#formula($∀ z ∈ A , P\(z\)$)#" appartient à "#formula($"Prop"$)#"."], (), status: "none"),
      )),
    ), status: "ok"),
    step("2", [#"Montrons "#formula($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" par analyse de cas sur "#just("o", target: "1:o")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("2.1", [#"Cas 1: montrons "#claim($\(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.1.1", [#"Supposons "#hyp($∀ z ∈ A , P\(z\)$)#" "#name("H", label: "2.1.1:H")#"."], (
              steps((
                step("2.1.1.1", [#"Supposons "#hyp($P\(y\)$)#" "#name("_H", label: "2.1.1.1:_H")#". Par "#just("H", target: "2.1.1:H")#" nous avons "#claim($∀ z ∈ A , P\(z\)$)#"."], (), status: "ok"),
                step("2.1.1.2", [#"Nous avons prouvé "#claim($P\(y\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Par définition de "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") avec le témoin "#formula($y$)#", nous avons "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"Cas 2: montrons "#claim($¬ \(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.2.1", [#"Supposons "#hyp($¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("H", label: "2.2.1:H")#"."], (
              steps((
                step("2.2.1.1", [#"En appliquant "#just("Classical_Pred_Type.not_all_ex_not", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Pred_Type.html#not_all_ex_not")#" à A, P et "#just("H", target: "2.2.1:H")#", nous avons "#claim($∃ n ∈ A , ¬ P\(n\)$)#" "#name("e", label: "2.2.1.1:e")#"."], (), status: "ok"),
                step("2.2.1.2", [#"En revenant à la définition de "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") dans "#just("e", target: "2.2.1.1:e")#", montrons "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#":"], (
                  steps((
                    step("2.2.1.2.1", [#"Choisissons arbitrairement "#var($t ∈ A$)#"; supposons "#hyp($¬ P\(t\)$)#" "#name("i", label: "2.2.1.2.1:i")#"."], (
                      steps((
                        step("2.2.1.2.1.1", [#"Supposons "#hyp($P\(t\)$)#" "#name("h", label: "2.2.1.2.1.1:h")#"."], (
                          steps((
                            step("2.2.1.2.1.1.1", [#"Par application, avec "#just("h", target: "2.2.1.2.1.1:h")#", nous avons "#claim($⊥$)#" "#name("f", label: "2.2.1.2.1.1.1:f")#"."], (
                              steps((
                                step("2.2.1.2.1.1.1.1", [#"Par "#just("i", target: "2.2.1.2.1:i")#" nous avons "#formula($¬ P\(t\)$)#", c'est-à-dire "#claim($P\(t\) → ⊥$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"Par contradiction ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), à partir de "#just("f", target: "2.2.1.2.1.1.1:f")#" nous pouvons déduire "#claim($∀ z ∈ A , P\(z\)$)#"."],
                        ), status: "ok"),
                        step("2.2.1.2.1.2", [#"Nous avons prouvé "#claim($P\(t\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"Par définition de "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") avec le témoin "#formula($t$)#", nous avons "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"Nous avons "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Nous avons "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" dans tous les cas."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

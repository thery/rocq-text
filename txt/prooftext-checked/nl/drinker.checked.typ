// The proof text drinker, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("drinker", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($A : "Set"$)#". Laat "#var($P : A → "Prop"$)#". Laat "#var($y ∈ A$)#". We bewijzen "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (
  steps((
    step("1", [#"Door toepassing van "#just("Classical_Prop.classic", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Prop.html#classic")#", er geldt "#claim($\(∀ z ∈ A , P\(z\)\) ∨ ¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("o", label: "1:o")#"."], (
      steps((
        step("1.1", [#"Het element "#formula($∀ z ∈ A , P\(z\)$)#" behoort tot "#formula($"Prop"$)#"."], (), status: "none"),
      )),
    ), status: "ok"),
    step("2", [#"We bewijzen "#formula($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" met gevalsonderscheiding naar "#just("o", target: "1:o")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("2.1", [#"Geval 1: we bewijzen "#claim($\(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.1.1", [#"Stel "#hyp($∀ z ∈ A , P\(z\)$)#" "#name("H", label: "2.1.1:H")#"."], (
              steps((
                step("2.1.1.1", [#"Stel "#hyp($P\(y\)$)#" "#name("_H", label: "2.1.1.1:_H")#". Volgens "#just("H", target: "2.1.1:H")#" er geldt "#claim($∀ z ∈ A , P\(z\)$)#"."], (), status: "ok"),
                step("2.1.1.2", [#"We hebben bewezen "#claim($P\(y\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Volgens de definitie van "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") met getuige "#formula($y$)#", er geldt "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"Geval 2: we bewijzen "#claim($¬ \(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.2.1", [#"Stel "#hyp($¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("H", label: "2.2.1:H")#"."], (
              steps((
                step("2.2.1.1", [#"Door toepassing van "#just("Classical_Pred_Type.not_all_ex_not", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Pred_Type.html#not_all_ex_not")#" op A, P en "#just("H", target: "2.2.1:H")#", er geldt "#claim($∃ n ∈ A , ¬ P\(n\)$)#" "#name("e", label: "2.2.1.1:e")#"."], (), status: "ok"),
                step("2.2.1.2", [#"Terug naar de definitie van "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") in "#just("e", target: "2.2.1.1:e")#", we bewijzen "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#":"], (
                  steps((
                    step("2.2.1.2.1", [#"Kies willekeurig "#var($t ∈ A$)#"; stel "#hyp($¬ P\(t\)$)#" "#name("i", label: "2.2.1.2.1:i")#"."], (
                      steps((
                        step("2.2.1.2.1.1", [#"Stel "#hyp($P\(t\)$)#" "#name("h", label: "2.2.1.2.1.1:h")#"."], (
                          steps((
                            step("2.2.1.2.1.1.1", [#"Door toepassing, met "#just("h", target: "2.2.1.2.1.1:h")#", er geldt "#claim($⊥$)#" "#name("f", label: "2.2.1.2.1.1.1:f")#"."], (
                              steps((
                                step("2.2.1.2.1.1.1.1", [#"Volgens "#just("i", target: "2.2.1.2.1:i")#" er geldt "#formula($¬ P\(t\)$)#", dat wil zeggen "#claim($P\(t\) → ⊥$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"Uit het ongerijmde ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), uit "#just("f", target: "2.2.1.2.1.1.1:f")#" kunnen we afleiden "#claim($∀ z ∈ A , P\(z\)$)#"."],
                        ), status: "ok"),
                        step("2.2.1.2.1.2", [#"We hebben bewezen "#claim($P\(t\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"Volgens de definitie van "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") met getuige "#formula($t$)#", er geldt "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"Er geldt "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Er geldt "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" in alle gevallen."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

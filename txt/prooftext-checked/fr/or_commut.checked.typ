// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soient "#var($A , B : "Prop"$)#". Supposons "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". Montrons "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"Montrons "#formula($B ∨ A$)#" par analyse de cas sur "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Cas 1: montrons "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Supposons "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". Par définition de "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), à partir de "#just("i", target: "1.1.1:i")#" nous en déduisons "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Cas 2: montrons "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Supposons "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". Par définition de "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), à partir de "#just("j", target: "1.2.1:j")#" nous en déduisons "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Nous avons "#claim($B ∨ A$)#" dans tous les cas."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

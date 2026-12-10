// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Seien "#var($A , B : "Prop"$)#". Angenommen "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". Wir zeigen "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"Wir zeigen "#formula($B ∨ A$)#" durch Fallunterscheidung über "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Fall 1: wir zeigen "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Angenommen "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". Nach Definition von "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), aus "#just("i", target: "1.1.1:i")#" daraus folgt "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Fall 2: wir zeigen "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Angenommen "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". Nach Definition von "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), aus "#just("j", target: "1.2.1:j")#" daraus folgt "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Es gilt "#claim($B ∨ A$)#" in allen Fällen."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

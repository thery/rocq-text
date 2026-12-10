// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sint "#var($A , B : "Prop"$)#". Ponamus "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". Ostendamus "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"Ostendamus "#formula($B ∨ A$)#" per casus in "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Casus 1: ostendamus "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Ponamus "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". Ex definitione "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), ex "#just("i", target: "1.1.1:i")#" unde sequitur "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Casus 2: ostendamus "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Ponamus "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". Ex definitione "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), ex "#just("j", target: "1.2.1:j")#" unde sequitur "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Habemus "#claim($B ∨ A$)#" in omnibus casibus."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($A , B : "Prop"$)#". Stel "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". We bewijzen "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"We bewijzen "#formula($B ∨ A$)#" met gevalsonderscheiding naar "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Geval 1: we bewijzen "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Stel "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". Volgens de definitie van "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), uit "#just("i", target: "1.1.1:i")#" hieruit volgt "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Geval 2: we bewijzen "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Stel "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". Volgens de definitie van "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), uit "#just("j", target: "1.2.1:j")#" hieruit volgt "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Er geldt "#claim($B ∨ A$)#" in alle gevallen."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

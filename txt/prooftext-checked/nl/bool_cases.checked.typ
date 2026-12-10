// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($b ∈ 𝔹$)#". We bewijzen "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"We bewijzen "#formula($b = "true" ∨ b = "false"$)#" met gevalsonderscheiding naar "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Geval 1: we bewijzen "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"Volgens de definitie van "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), er geldt "#claim($"true" = "true"$)#"."], (), status: "ok"),
            step("1.1.2", [#"Volgens de definitie van "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), er geldt "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Geval 2: we bewijzen "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"Volgens de definitie van "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), er geldt "#claim($"false" = "false"$)#"."], (), status: "ok"),
            step("1.2.2", [#"Volgens de definitie van "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), er geldt "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Deze gevallen zijn uitputtend, hieruit volgt "#claim($b = "true" ∨ b = "false"$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

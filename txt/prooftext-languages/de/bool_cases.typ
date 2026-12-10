// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: false)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sei "#var($b ∈ 𝔹$)#". Wir zeigen "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"Wir zeigen "#formula($b = "true" ∨ b = "false"$)#" durch Fallunterscheidung über "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Fall 1: wir zeigen "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($"true" = "true"$)#"."], ()),
            step("1.1.2", [#"Nach Definition von "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), es gilt "#claim($"true" = "true" ∨ "true" = "false"$)#"."], ()),
          )),
        )),
        step("1.2", [#"Fall 2: wir zeigen "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"Nach Definition von "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), es gilt "#claim($"false" = "false"$)#"."], ()),
            step("1.2.2", [#"Nach Definition von "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), es gilt "#claim($"false" = "true" ∨ "false" = "false"$)#"."], ()),
          )),
        )),
      )),
      paragraph[#"Da diese Fälle vollständig sind, daraus folgt "#claim($b = "true" ∨ b = "false"$)#"."],
    )),
  )),
))

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),))

// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: false)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sit "#var($b ∈ 𝔹$)#". Ostendamus "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"Ostendamus "#formula($b = "true" ∨ b = "false"$)#" per casus in "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Casus 1: ostendamus "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"Ex definitione "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), habemus "#claim($"true" = "true"$)#"."], ()),
            step("1.1.2", [#"Ex definitione "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), habemus "#claim($"true" = "true" ∨ "true" = "false"$)#"."], ()),
          )),
        )),
        step("1.2", [#"Casus 2: ostendamus "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"Ex definitione "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), habemus "#claim($"false" = "false"$)#"."], ()),
            step("1.2.2", [#"Ex definitione "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), habemus "#claim($"false" = "true" ∨ "false" = "false"$)#"."], ()),
          )),
        )),
      )),
      paragraph[#"His casibus exhaustis, unde sequitur "#claim($b = "true" ∨ b = "false"$)#"."],
    )),
  )),
))

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),))

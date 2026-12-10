// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: false)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($b ∈ 𝔹$)#". Докажем, что "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"Докажем, что "#formula($b = "true" ∨ b = "false"$)#" разбором случаев по "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Случай 1: докажем, что "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"По определению "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), имеем "#claim($"true" = "true"$)#"."], ()),
            step("1.1.2", [#"По определению "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), имеем "#claim($"true" = "true" ∨ "true" = "false"$)#"."], ()),
          )),
        )),
        step("1.2", [#"Случай 2: докажем, что "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"По определению "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), имеем "#claim($"false" = "false"$)#"."], ()),
            step("1.2.2", [#"По определению "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), имеем "#claim($"false" = "true" ∨ "false" = "false"$)#"."], ()),
          )),
        )),
      )),
      paragraph[#"Эти случаи исчерпывают все возможности, следовательно "#claim($b = "true" ∨ b = "false"$)#"."],
    )),
  )),
))

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),))

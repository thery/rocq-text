// The proof text or_commut, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("or_commut", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($A , B : "Prop"$)#". Предположим, что "#hyp($A ∨ B$)#" "#name("h", label: "statement:h")#". Докажем, что "#claim($B ∨ A$)#"."], (
  steps((
    step("1", [#"Докажем, что "#formula($B ∨ A$)#" разбором случаев по "#just("h", target: "statement:h")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Случай 1: докажем, что "#claim($A → B ∨ A$)#"."], (
          steps((
            step("1.1.1", [#"Предположим, что "#hyp($A$)#" "#name("i", label: "1.1.1:i")#". По определению "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), из "#just("i", target: "1.1.1:i")#" следовательно "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Случай 2: докажем, что "#claim($B → B ∨ A$)#"."], (
          steps((
            step("1.2.1", [#"Предположим, что "#hyp($B$)#" "#name("j", label: "1.2.1:j")#". По определению "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), из "#just("j", target: "1.2.1:j")#" следовательно "#claim($B ∨ A$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Имеем "#claim($B ∨ A$)#" во всех случаях."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

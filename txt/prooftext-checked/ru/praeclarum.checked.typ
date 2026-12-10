// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($x , y , z , t : "Prop"$)#". Предположим, что "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" и "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". Докажем, что "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Возвращаясь к определению "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") в "#just("h1", target: "statement:h1")#", докажем, что "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Предположим, что "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" и "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". Возвращаясь к определению "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") в "#just("h2", target: "statement:h2")#", докажем, что "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Предположим, что "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" и "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"Применяя "#just("i", target: "1.1:i")#" к "#just("k", target: "1.1.1:k")#", имеем "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"Применяя "#just("j", target: "1.1:j")#" к "#just("l", target: "1.1.1:l")#", имеем "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"Тогда по определению "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), имеем "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

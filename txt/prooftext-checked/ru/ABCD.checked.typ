// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($A , B , C , D : "Prop"$)#". Предположим, что "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" и "#hyp($A$)#" "#name("h4", label: "statement:h4")#". Докажем, что "#claim($D$)#"."], (
  steps((
    step("1", [#"По "#just("h4", target: "statement:h4")#" имеем "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Применяя "#just("h2", target: "statement:h2")#", имеем "#claim($B$)#"."], (
      steps((
        step("2.1", [#"По "#just("h4", target: "statement:h4")#" имеем "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"Применяя "#just("h3", target: "statement:h3")#" к "#just("h4", target: "statement:h4")#", имеем "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Применяя "#just("h3", target: "statement:h3")#" к "#just("h4", target: "statement:h4")#", имеем "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"Применяя "#just("h1", target: "statement:h1")#", имеем "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ru", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ru"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Пусть "#var($A , B , C : "Prop"$)#". Предположим, что "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" и "#hyp($A$)#" "#name("h1", label: "statement:h1")#". Докажем, что "#claim($C$)#"."], (
  steps((
    step("1", [#"По "#just("h1", target: "statement:h1")#" имеем "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Применяя "#just("h0", target: "statement:h0")#" к "#just("h1", target: "statement:h1")#", имеем "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"Применяя "#just("h", target: "statement:h")#", имеем "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "переменная"), ("hyp", "гипотеза"), ("claim", "утверждение"), ("fact", "факт"), ("just", "обоснование"),), statuses: (("ok", "доказано"), ("ko", "не доказано"), ("todo", "оставлено блоку Proof"), ("none", "нечего проверять"),))

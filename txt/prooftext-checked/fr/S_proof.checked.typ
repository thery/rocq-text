// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soient "#var($A , B , C : "Prop"$)#". Supposons "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" et "#hyp($A$)#" "#name("h1", label: "statement:h1")#". Montrons "#claim($C$)#"."], (
  steps((
    step("1", [#"Par "#just("h1", target: "statement:h1")#" nous avons "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"En appliquant "#just("h0", target: "statement:h0")#" à "#just("h1", target: "statement:h1")#", nous avons "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"En appliquant "#just("h", target: "statement:h")#", nous avons "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

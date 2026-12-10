// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soient "#var($A , B , C , D : "Prop"$)#". Supposons "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" et "#hyp($A$)#" "#name("h4", label: "statement:h4")#". Montrons "#claim($D$)#"."], (
  steps((
    step("1", [#"Par "#just("h4", target: "statement:h4")#" nous avons "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"En appliquant "#just("h2", target: "statement:h2")#", nous avons "#claim($B$)#"."], (
      steps((
        step("2.1", [#"Par "#just("h4", target: "statement:h4")#" nous avons "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"En appliquant "#just("h3", target: "statement:h3")#" à "#just("h4", target: "statement:h4")#", nous avons "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"En appliquant "#just("h3", target: "statement:h3")#" à "#just("h4", target: "statement:h4")#", nous avons "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"En appliquant "#just("h1", target: "statement:h1")#", nous avons "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

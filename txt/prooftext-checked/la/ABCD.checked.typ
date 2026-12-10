// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sint "#var($A , B , C , D : "Prop"$)#". Ponamus "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" et "#hyp($A$)#" "#name("h4", label: "statement:h4")#". Ostendamus "#claim($D$)#"."], (
  steps((
    step("1", [#"Per "#just("h4", target: "statement:h4")#" habemus "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Applicando "#just("h2", target: "statement:h2")#", habemus "#claim($B$)#"."], (
      steps((
        step("2.1", [#"Per "#just("h4", target: "statement:h4")#" habemus "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"Applicando "#just("h3", target: "statement:h3")#" ad "#just("h4", target: "statement:h4")#", habemus "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Applicando "#just("h3", target: "statement:h3")#" ad "#just("h4", target: "statement:h4")#", habemus "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"Applicando "#just("h1", target: "statement:h1")#", habemus "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

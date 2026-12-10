// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Seien "#var($A , B , C , D : "Prop"$)#". Angenommen "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" und "#hyp($A$)#" "#name("h4", label: "statement:h4")#". Wir zeigen "#claim($D$)#"."], (
  steps((
    step("1", [#"Nach "#just("h4", target: "statement:h4")#" es gilt "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Durch Anwendung von "#just("h2", target: "statement:h2")#", es gilt "#claim($B$)#"."], (
      steps((
        step("2.1", [#"Nach "#just("h4", target: "statement:h4")#" es gilt "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"Durch Anwendung von "#just("h3", target: "statement:h3")#" auf "#just("h4", target: "statement:h4")#", es gilt "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Durch Anwendung von "#just("h3", target: "statement:h3")#" auf "#just("h4", target: "statement:h4")#", es gilt "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"Durch Anwendung von "#just("h1", target: "statement:h1")#", es gilt "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

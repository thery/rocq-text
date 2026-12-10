// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Seien "#var($A , B , C : "Prop"$)#". Angenommen "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" und "#hyp($A$)#" "#name("h1", label: "statement:h1")#". Wir zeigen "#claim($C$)#"."], (
  steps((
    step("1", [#"Nach "#just("h1", target: "statement:h1")#" es gilt "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"Durch Anwendung von "#just("h0", target: "statement:h0")#" auf "#just("h1", target: "statement:h1")#", es gilt "#claim($B$)#"."], (), status: "ok"),
    step("3", [#"Durch Anwendung von "#just("h", target: "statement:h")#", es gilt "#claim($C$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

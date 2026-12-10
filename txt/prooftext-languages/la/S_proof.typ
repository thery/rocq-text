// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: false)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sint "#var($A , B , C : "Prop"$)#". Ponamus "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" et "#hyp($A$)#" "#name("h1", label: "statement:h1")#". Ostendamus "#claim($C$)#"."], (
  steps((
    step("1", [#"Per "#just("h1", target: "statement:h1")#" habemus "#claim($A$)#"."], ()),
    step("2", [#"Applicando "#just("h0", target: "statement:h0")#" ad "#just("h1", target: "statement:h1")#", habemus "#claim($B$)#"."], ()),
    step("3", [#"Applicando "#just("h", target: "statement:h")#", habemus "#claim($C$)#"."], ()),
  )),
))

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),))

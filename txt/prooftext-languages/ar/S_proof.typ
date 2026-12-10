// The proof text S_proof, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: false)

#title-block("S_proof", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"لتكن "#var($A , B , C : "Prop"$)#". لنفرض أن "#hyp($A → B → C$)#" "#name("h", label: "statement:h")#", "#hyp($A → B$)#" "#name("h0", label: "statement:h0")#" و "#hyp($A$)#" "#name("h1", label: "statement:h1")#". سنثبت أن "#claim($C$)#"."], (
  steps((
    step("1", [#"حسب "#just("h1", target: "statement:h1")#" لدينا "#claim($A$)#"."], ()),
    step("2", [#"بتطبيق "#just("h0", target: "statement:h0")#" على "#just("h1", target: "statement:h1")#", لدينا "#claim($B$)#"."], ()),
    step("3", [#"بتطبيق "#just("h", target: "statement:h")#", لدينا "#claim($C$)#"."], ()),
  )),
))

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),))

// The proof text ABCD, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: true)

#title-block("ABCD", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"لتكن "#var($A , B , C , D : "Prop"$)#". لنفرض أن "#hyp($A → B → C → D$)#" "#name("h1", label: "statement:h1")#", "#hyp($A → C → B$)#" "#name("h2", label: "statement:h2")#", "#hyp($A → C$)#" "#name("h3", label: "statement:h3")#" و "#hyp($A$)#" "#name("h4", label: "statement:h4")#". سنثبت أن "#claim($D$)#"."], (
  steps((
    step("1", [#"حسب "#just("h4", target: "statement:h4")#" لدينا "#claim($A$)#"."], (), status: "ok"),
    step("2", [#"بتطبيق "#just("h2", target: "statement:h2")#", لدينا "#claim($B$)#"."], (
      steps((
        step("2.1", [#"حسب "#just("h4", target: "statement:h4")#" لدينا "#claim($A$)#"."], (), status: "ok"),
        step("2.2", [#"بتطبيق "#just("h3", target: "statement:h3")#" على "#just("h4", target: "statement:h4")#", لدينا "#claim($C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"بتطبيق "#just("h3", target: "statement:h3")#" على "#just("h4", target: "statement:h4")#", لدينا "#claim($C$)#"."], (), status: "ok"),
    step("4", [#"بتطبيق "#just("h1", target: "statement:h1")#", لدينا "#claim($D$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),), statuses: (("ok", "مثبت"), ("ko", "غير مثبت"), ("todo", "متروك لكتلة Proof"), ("none", "لا شيء للتحقق"),))

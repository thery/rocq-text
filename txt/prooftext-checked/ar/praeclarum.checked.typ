// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"لتكن "#var($x , y , z , t : "Prop"$)#". لنفرض أن "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" و "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". سنثبت أن "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"بالعودة إلى تعريف "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") في "#just("h1", target: "statement:h1")#", سنثبت أن "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"لنفرض أن "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" و "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". بالعودة إلى تعريف "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") في "#just("h2", target: "statement:h2")#", سنثبت أن "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"لنفرض أن "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" و "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"بتطبيق "#just("i", target: "1.1:i")#" على "#just("k", target: "1.1.1:k")#", لدينا "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"بتطبيق "#just("j", target: "1.1:j")#" على "#just("l", target: "1.1.1:l")#", لدينا "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"إذن حسب تعريف "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), لدينا "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),), statuses: (("ok", "مثبت"), ("ko", "غير مثبت"), ("todo", "متروك لكتلة Proof"), ("none", "لا شيء للتحقق"),))

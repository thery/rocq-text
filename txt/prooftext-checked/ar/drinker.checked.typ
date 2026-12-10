// The proof text drinker, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: true)

#title-block("drinker", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"ليكن "#var($A : "Set"$)#". ليكن "#var($P : A → "Prop"$)#". ليكن "#var($y ∈ A$)#". سنثبت أن "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (
  steps((
    step("1", [#"بتطبيق "#just("Classical_Prop.classic", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Prop.html#classic")#", لدينا "#claim($\(∀ z ∈ A , P\(z\)\) ∨ ¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("o", label: "1:o")#"."], (
      steps((
        step("1.1", [#"العنصر "#formula($∀ z ∈ A , P\(z\)$)#" ينتمي إلى "#formula($"Prop"$)#"."], (), status: "none"),
      )),
    ), status: "ok"),
    step("2", [#"سنثبت أن "#formula($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" بدراسة الحالات على "#just("o", target: "1:o")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
      steps((
        step("2.1", [#"الحالة 1: سنثبت أن "#claim($\(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.1.1", [#"لنفرض أن "#hyp($∀ z ∈ A , P\(z\)$)#" "#name("H", label: "2.1.1:H")#"."], (
              steps((
                step("2.1.1.1", [#"لنفرض أن "#hyp($P\(y\)$)#" "#name("_H", label: "2.1.1.1:_H")#". حسب "#just("H", target: "2.1.1:H")#" لدينا "#claim($∀ z ∈ A , P\(z\)$)#"."], (), status: "ok"),
                step("2.1.1.2", [#"لقد أثبتنا أن "#claim($P\(y\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"حسب تعريف "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") مع الشاهد "#formula($y$)#", لدينا "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("2.2", [#"الحالة 2: سنثبت أن "#claim($¬ \(∀ z ∈ A , P\(z\)\) → \(∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)\)$)#"."], (
          steps((
            step("2.2.1", [#"لنفرض أن "#hyp($¬ \(∀ z ∈ A , P\(z\)\)$)#" "#name("H", label: "2.2.1:H")#"."], (
              steps((
                step("2.2.1.1", [#"بتطبيق "#just("Classical_Pred_Type.not_all_ex_not", url: "https://rocq-prover.org/stdlib/Stdlib.Logic.Classical_Pred_Type.html#not_all_ex_not")#" على A, P و "#just("H", target: "2.2.1:H")#", لدينا "#claim($∃ n ∈ A , ¬ P\(n\)$)#" "#name("e", label: "2.2.1.1:e")#"."], (), status: "ok"),
                step("2.2.1.2", [#"بالعودة إلى تعريف "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") في "#just("e", target: "2.2.1.1:e")#", سنثبت أن "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#":"], (
                  steps((
                    step("2.2.1.2.1", [#"لنختر اختياريا "#var($t ∈ A$)#"; لنفرض أن "#hyp($¬ P\(t\)$)#" "#name("i", label: "2.2.1.2.1:i")#"."], (
                      steps((
                        step("2.2.1.2.1.1", [#"لنفرض أن "#hyp($P\(t\)$)#" "#name("h", label: "2.2.1.2.1.1:h")#"."], (
                          steps((
                            step("2.2.1.2.1.1.1", [#"بالتطبيق, مع "#just("h", target: "2.2.1.2.1.1:h")#", لدينا "#claim($⊥$)#" "#name("f", label: "2.2.1.2.1.1.1:f")#"."], (
                              steps((
                                step("2.2.1.2.1.1.1.1", [#"حسب "#just("i", target: "2.2.1.2.1:i")#" لدينا "#formula($¬ P\(t\)$)#", أي "#claim($P\(t\) → ⊥$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"بالتناقض ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), من "#just("f", target: "2.2.1.2.1.1.1:f")#" يمكننا أن نستنتج أن "#claim($∀ z ∈ A , P\(z\)$)#"."],
                        ), status: "ok"),
                        step("2.2.1.2.1.2", [#"لقد أثبتنا أن "#claim($P\(t\) → \(∀ z ∈ A , P\(z\)\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"حسب تعريف "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") مع الشاهد "#formula($t$)#", لدينا "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"لدينا "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"لدينا "#claim($∃ x ∈ A , P\(x\) → \(∀ z ∈ A , P\(z\)\)$)#" في جميع الحالات."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),), statuses: (("ok", "مثبت"), ("ko", "غير مثبت"), ("todo", "متروك لكتلة Proof"), ("none", "لا شيء للتحقق"),))

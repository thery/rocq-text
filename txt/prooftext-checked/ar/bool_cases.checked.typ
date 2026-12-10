// The proof text bool_cases, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: true)

#title-block("bool_cases", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"ليكن "#var($b ∈ 𝔹$)#". سنثبت أن "#claim($b = "true" ∨ b = "false"$)#"."], (
  steps((
    step("1", [#"سنثبت أن "#formula($b = "true" ∨ b = "false"$)#" بدراسة الحالات على "#just("b")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"الحالة 1: سنثبت أن "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (
          steps((
            step("1.1.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($"true" = "true"$)#"."], (), status: "ok"),
            step("1.1.2", [#"حسب تعريف "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), لدينا "#claim($"true" = "true" ∨ "true" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"الحالة 2: سنثبت أن "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (
          steps((
            step("1.2.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($"false" = "false"$)#"."], (), status: "ok"),
            step("1.2.2", [#"حسب تعريف "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), لدينا "#claim($"false" = "true" ∨ "false" = "false"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"هذه الحالات شاملة, نستنتج أن "#claim($b = "true" ∨ b = "false"$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),), statuses: (("ok", "مثبت"), ("ko", "غير مثبت"), ("todo", "متروك لكتلة Proof"), ("none", "لا شيء للتحقق"),))

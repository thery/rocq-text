// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"ليكن "#var($m ∈ ℕ$)#". سنثبت أن "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"سنثبت أن "#formula($m + 0 = m$)#" بالاستقراء على "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"الحالة 1 (الأساس): سنثبت أن "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"الحالة 2 (الاستقرائية): سنثبت أن "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"لنختر اختياريا "#var($m_(0) ∈ ℕ$)#"; لنفرض أن حسب فرضية الاستقراء "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"العنصر "#formula($ℕ$)#" ينتمي إلى "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"العنصر "#formula($ℕ$)#" ينتمي إلى "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"العنصر "#formula($"S"$)#" ينتمي إلى "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"العنصر "#formula($m_(0) + 0$)#" ينتمي إلى "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"حسب "#just("IH", target: "1.2.1:IH")#" لدينا "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"بتطبيق "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", لدينا "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"هذه الحالات شاملة, نستنتج أن "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),), statuses: (("ok", "مثبت"), ("ko", "غير مثبت"), ("todo", "متروك لكتلة Proof"), ("none", "لا شيء للتحقق"),))

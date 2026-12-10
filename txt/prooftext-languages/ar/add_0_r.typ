// The proof text add_0_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: false)

#title-block("add_0_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"ليكن "#var($n ∈ ℕ$)#". سنثبت أن "#claim($n + 0 = n$)#"."], (
  steps((
    step("1", [#"سنثبت أن "#formula($n + 0 = n$)#" بالاستقراء على "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"الحالة 1 (الأساس): سنثبت أن "#claim($0 = 0$)#"."], (
          steps((
            step("1.1.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($0 = 0$)#"."], ()),
          )),
        )),
        step("1.2", [#"الحالة 2 (الاستقرائية): سنثبت أن "#claim($∀ m ∈ ℕ , m + 0 = m → "S"\(m\) + 0 = "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"لنختر اختياريا "#var($m ∈ ℕ$)#"; لنفرض أن حسب فرضية الاستقراء "#hyp($m + 0 = m$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($"S"\(m\) = "S"\(m\)$)#"."], ()),
                step("1.2.1.2", [#"حسب "#just("IH", target: "1.2.1:IH")#" لدينا "#claim($m + 0 = m$)#"."], ()),
              )),
              paragraph[#"بإعادة الكتابة باستخدام "#fact($m + 0 = m$)#" من اليمين إلى اليسار ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), نحصل على "#claim($"S"\(m + 0\) = "S"\(m\)$)#"."],
            )),
          )),
        )),
      )),
      paragraph[#"هذه الحالات شاملة, نستنتج أن "#claim($n + 0 = n$)#"."],
    )),
  )),
))

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),))

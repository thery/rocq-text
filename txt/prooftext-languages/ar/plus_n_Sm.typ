// The proof text plus_n_Sm', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: false)

#title-block("plus_n_Sm'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"لتكن "#var($n , m ∈ ℕ$)#". سنثبت أن "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."], (
  steps((
    step("1", [#"سنثبت أن "#formula($"S"\(n + m\) = n + "S"\(m\)$)#" بالاستقراء على "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"الحالة 1 (الأساس): سنثبت أن "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], (
          steps((
            step("1.1.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($0 + "S"\(m\) = 0 + "S"\(m\)$)#"."], ()),
          )),
        )),
        step("1.2", [#"الحالة 2 (الاستقرائية): سنثبت أن "#claim($∀ n_(0) ∈ ℕ , "S"\(n_(0) + m\) = n_(0) + "S"\(m\) → "S"\("S"\(n_(0)\) + m\) = "S"\(n_(0)\) + "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"لنختر اختياريا "#var($n_(0) ∈ ℕ$)#"; لنفرض أن حسب فرضية الاستقراء "#hyp($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"حسب تعريف "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), لدينا "#claim($"S"\(n_(0) + "S"\(m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."], ()),
                step("1.2.1.2", [#"حسب "#just("IH", target: "1.2.1:IH")#" لدينا "#claim($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#"."], ()),
              )),
              paragraph[#"بإعادة الكتابة باستخدام "#fact($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" من اليمين إلى اليسار ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), نحصل على "#claim($"S"\("S"\(n_(0) + m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."],
            )),
          )),
        )),
      )),
      paragraph[#"هذه الحالات شاملة, نستنتج أن "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."],
    )),
  )),
))

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),))

// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "ar", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "ar"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"ليكن "#var($E : "Set"$)#". ليكن "#var($R ∈ "Rel"\(E\)$)#". لنفرض أن "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". سنثبت أن "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"لنختر اختياريا "#var($x , y , z ∈ E$)#"; لنفرض أن "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" و "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"حسب "#just("h", target: "statement:h")#" لدينا "#formula($"Trans"\(E\, R\)$)#", أي "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"حسب "#just("h2", target: "1:h2")#" لدينا "#formula($"Inv"\(E\, R\, y\, z\)$)#", أي "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"حسب "#just("h1", target: "1:h1")#" لدينا "#formula($"Inv"\(E\, R\, x\, y\)$)#", أي "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"بالتطبيق, لدينا "#formula($R\(z\, x\)$)#", أي "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"لقد أثبتنا أن "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", أي "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "متغير"), ("hyp", "فرضية"), ("claim", "ادعاء"), ("fact", "حقيقة"), ("just", "تبرير"),), statuses: (("ok", "مثبت"), ("ko", "غير مثبت"), ("todo", "متروك لكتلة Proof"), ("none", "لا شيء للتحقق"),))

// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sit "#var($E : "Set"$)#". Sit "#var($R ∈ "Rel"\(E\)$)#". Ponamus "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". Ostendamus "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"Eligamus quaelibet "#var($x , y , z ∈ E$)#"; ponamus "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" et "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"Per "#just("h", target: "statement:h")#" habemus "#formula($"Trans"\(E\, R\)$)#", id est "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"Per "#just("h2", target: "1:h2")#" habemus "#formula($"Inv"\(E\, R\, y\, z\)$)#", id est "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"Per "#just("h1", target: "1:h1")#" habemus "#formula($"Inv"\(E\, R\, x\, y\)$)#", id est "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"Per applicationem, habemus "#formula($R\(z\, x\)$)#", id est "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"Ostendimus "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", id est "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

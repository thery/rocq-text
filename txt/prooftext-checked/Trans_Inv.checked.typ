// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($E : "Set"$)#". Let "#var($R ∈ "Rel"\(E\)$)#". Assume "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". We prove "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"Let us choose arbitrarily "#var($x , y , z ∈ E$)#"; assume "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" and "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"By "#just("h", target: "statement:h")#" we have "#formula($"Trans"\(E\, R\)$)#", that is "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"By "#just("h2", target: "1:h2")#" we have "#formula($"Inv"\(E\, R\, y\, z\)$)#", that is "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"By "#just("h1", target: "1:h1")#" we have "#formula($"Inv"\(E\, R\, x\, y\)$)#", that is "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"By application, we have "#formula($R\(z\, x\)$)#", that is "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"We have proved "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", that is "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

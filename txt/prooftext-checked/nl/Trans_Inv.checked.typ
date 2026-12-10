// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($E : "Set"$)#". Laat "#var($R ∈ "Rel"\(E\)$)#". Stel "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". We bewijzen "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"Kies willekeurig "#var($x , y , z ∈ E$)#"; stel "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" en "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"Volgens "#just("h", target: "statement:h")#" er geldt "#formula($"Trans"\(E\, R\)$)#", dat wil zeggen "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"Volgens "#just("h2", target: "1:h2")#" er geldt "#formula($"Inv"\(E\, R\, y\, z\)$)#", dat wil zeggen "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"Volgens "#just("h1", target: "1:h1")#" er geldt "#formula($"Inv"\(E\, R\, x\, y\)$)#", dat wil zeggen "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"Door toepassing, er geldt "#formula($R\(z\, x\)$)#", dat wil zeggen "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"We hebben bewezen "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", dat wil zeggen "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

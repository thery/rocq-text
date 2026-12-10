// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soit "#var($E : "Set"$)#". Soit "#var($R ∈ "Rel"\(E\)$)#". Supposons "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". Montrons "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"Choisissons arbitrairement "#var($x , y , z ∈ E$)#"; supposons "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" et "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"Par "#just("h", target: "statement:h")#" nous avons "#formula($"Trans"\(E\, R\)$)#", c'est-à-dire "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"Par "#just("h2", target: "1:h2")#" nous avons "#formula($"Inv"\(E\, R\, y\, z\)$)#", c'est-à-dire "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"Par "#just("h1", target: "1:h1")#" nous avons "#formula($"Inv"\(E\, R\, x\, y\)$)#", c'est-à-dire "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"Par application, nous avons "#formula($R\(z\, x\)$)#", c'est-à-dire "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"Nous avons prouvé "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", c'est-à-dire "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

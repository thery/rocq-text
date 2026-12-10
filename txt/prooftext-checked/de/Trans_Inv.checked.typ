// The proof text Trans_Inv, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("Trans_Inv", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sei "#var($E : "Set"$)#". Sei "#var($R ∈ "Rel"\(E\)$)#". Angenommen "#hyp($"Trans"\(E\, R\)$)#" "#name("h", label: "statement:h")#". Wir zeigen "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (
  steps((
    step("1", [#"Seien beliebig "#var($x , y , z ∈ E$)#"; angenommen "#hyp($"Inv"\(E\, R\, x\, y\)$)#" "#name("h1", label: "1:h1")#" und "#hyp($"Inv"\(E\, R\, y\, z\)$)#" "#name("h2", label: "1:h2")#"."], (
      steps((
        step("1.1", [#"Nach "#just("h", target: "statement:h")#" es gilt "#formula($"Trans"\(E\, R\)$)#", das heißt "#claim($∀ x_(0) , y_(0) , z_(0) ∈ E , R\(x_(0)\, y_(0)\) → R\(y_(0)\, z_(0)\) → R\(x_(0)\, z_(0)\)$)#"."], (), status: "ok"),
        step("1.2", [#"Nach "#just("h2", target: "1:h2")#" es gilt "#formula($"Inv"\(E\, R\, y\, z\)$)#", das heißt "#claim($R\(z\, y\)$)#"."], (), status: "ok"),
        step("1.3", [#"Nach "#just("h1", target: "1:h1")#" es gilt "#formula($"Inv"\(E\, R\, x\, y\)$)#", das heißt "#claim($R\(y\, x\)$)#"."], (), status: "ok"),
      )),
      paragraph[#"Durch Anwendung, es gilt "#formula($R\(z\, x\)$)#", das heißt "#claim($"Inv"\(E\, R\, x\, z\)$)#"."],
    ), status: "ok"),
    step("2", [#"Wir haben gezeigt "#formula($∀ x_(0) , y_(0) , z_(0) ∈ E , "Inv"\(E\, R\, x_(0)\, y_(0)\) → "Inv"\(E\, R\, y_(0)\, z_(0)\) → "Inv"\(E\, R\, x_(0)\, z_(0)\)$)#", das heißt "#claim($"Trans"\(E\, "Inv"\(E\, R\)\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

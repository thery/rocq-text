// The proof text length_app', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("length_app'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"We bewijzen "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."], (
  steps((
    step("1", [#"We bewijzen "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" met recursie naar "#formula("l1")#" (fix length_app'):"], (
      steps((
        step("1.1", [#"Laat "#var($A : "Type"$)#" en "#var($l_(1) , l_(2) ∈ "list"\(A\)$)#". We bewijzen "#formula($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" met inductie naar "#just("l1")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
          steps((
            step("1.1.1", [#"Geval 1 (basis): we bewijzen "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (
              steps((
                step("1.1.1.1", [#"Volgens de definitie van "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), er geldt "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"Geval 2 (inductief): we bewijzen "#claim($A → \(∀ l ∈ "list"\(A\) , "S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)\)$)#"."], (
              steps((
                step("1.1.2.1", [#"Laat "#var($x ∈ A$)#" en "#var($l ∈ "list"\(A\)$)#"."], (
                  steps((
                    step("1.1.2.1.1", [#"Het element "#formula($ℕ$)#" behoort tot "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.2", [#"Het element "#formula($ℕ$)#" behoort tot "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.3", [#"Het element "#formula($"S"$)#" behoort tot "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.4", [#"Het element "#formula($"length"\(l class("binary", "++") l_(2)\)$)#" behoort tot "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.5", [#"Het element "#formula($"length"\(l\) + "length"\(l_(2)\)$)#" behoort tot "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.6", [#"In het bijzonder "#claim($"length"\(l class("binary", "++") l_(2)\) = "length"\(l\) + "length"\(l_(2)\)$)#"."], (
                      steps((
                        step("1.1.2.1.6.1", [#"Volgens de inductiehypothese (de recursieve aanroep length_app') er geldt "#claim($∀ A_(0) : "Type" , ∀ l_(10) , l_(20) ∈ "list"\(A_(0)\) , "length"\(l_(10) class("binary", "++") l_(20)\) = "length"\(l_(10)\) + "length"\(l_(20)\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"Door toepassing van "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", er geldt "#claim($"S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"Deze gevallen zijn uitputtend, hieruit volgt "#claim($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

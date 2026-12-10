// The proof text length_app', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("length_app'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Montrons "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."], (
  steps((
    step("1", [#"Montrons "#claim($∀ A : "Type" , ∀ l_(1) , l_(2) ∈ "list"\(A\) , "length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" par récursion sur "#formula("l1")#" (fix length_app'):"], (
      steps((
        step("1.1", [#"Soit "#var($A : "Type"$)#" et "#var($l_(1) , l_(2) ∈ "list"\(A\)$)#". Montrons "#formula($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#" par récurrence sur "#just("l1")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
          steps((
            step("1.1.1", [#"Cas 1 (base): montrons "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (
              steps((
                step("1.1.1.1", [#"Par définition de "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), nous avons "#claim($"length"\("[]" class("binary", "++") l_(2)\) = "length"\("[]" class("binary", "++") l_(2)\)$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"Cas 2 (inductif): montrons "#claim($A → \(∀ l ∈ "list"\(A\) , "S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)\)$)#"."], (
              steps((
                step("1.1.2.1", [#"Soit "#var($x ∈ A$)#" et "#var($l ∈ "list"\(A\)$)#"."], (
                  steps((
                    step("1.1.2.1.1", [#"L'élément "#formula($ℕ$)#" appartient à "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.2", [#"L'élément "#formula($ℕ$)#" appartient à "#formula($"Type"$)#"."], (), status: "none"),
                    step("1.1.2.1.3", [#"L'élément "#formula($"S"$)#" appartient à "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.4", [#"L'élément "#formula($"length"\(l class("binary", "++") l_(2)\)$)#" appartient à "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.5", [#"L'élément "#formula($"length"\(l\) + "length"\(l_(2)\)$)#" appartient à "#formula($ℕ$)#"."], (), status: "none"),
                    step("1.1.2.1.6", [#"En particulier "#claim($"length"\(l class("binary", "++") l_(2)\) = "length"\(l\) + "length"\(l_(2)\)$)#"."], (
                      steps((
                        step("1.1.2.1.6.1", [#"Par hypothèse de récurrence (l'appel récursif length_app') nous avons "#claim($∀ A_(0) : "Type" , ∀ l_(10) , l_(20) ∈ "list"\(A_(0)\) , "length"\(l_(10) class("binary", "++") l_(20)\) = "length"\(l_(10)\) + "length"\(l_(20)\)$)#"."], (), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"En appliquant "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", nous avons "#claim($"S"\("length"\(l class("binary", "++") l_(2)\)\) = "S"\("length"\(l\) + "length"\(l_(2)\)\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"Ces cas étant exhaustifs, nous en déduisons "#claim($"length"\(l_(1) class("binary", "++") l_(2)\) = "length"\(l_(1)\) + "length"\(l_(2)\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

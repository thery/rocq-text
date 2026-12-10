// The proof text length_app, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("length_app", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($∀ l' ∈ "list"\(A\) , "length"\(l class("binary", "++") l'\) = "length"\(l\) + "length"\(l'\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($∀ l' ∈ "list"\(A\) , "length"\(l class("binary", "++") l'\) = "length"\(l\) + "length"\(l'\)$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($∀ l' ∈ "list"\(A\) , "length"\("[]" class("binary", "++") l'\) = "length"\("[]"\) + "length"\(l'\)$)#"."], (
          steps((
            step("1.1.1", [#"Let "#var($l' ∈ "list"\(A\)$)#". By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"length"\(l'\) = "length"\(l'\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , \(∀ l' ∈ "list"\(A\) , "length"\(l_(0) class("binary", "++") l'\) = "length"\(l_(0)\) + "length"\(l'\)\) → \(∀ l' ∈ "list"\(A\) , "length"\(\(a class("binary", "::") l_(0)\) class("binary", "++") l'\) = "length"\(a class("binary", "::") l_(0)\) + "length"\(l'\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($∀ l' ∈ "list"\(A\) , "length"\(l_(0) class("binary", "++") l'\) = "length"\(l_(0)\) + "length"\(l'\)$)#" "#name("IHl", label: "1.2.1:IHl")#". Let "#var($l' ∈ "list"\(A\)$)#"."], (
              steps((
                step("1.2.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"The element "#formula($"S"$)#" belongs to "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.3", [#"The element "#formula($"length"\(l_(0) class("binary", "++") l'\)$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"The element "#formula($"length"\(l_(0)\) + "length"\(l'\)$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"Applying "#just("IHl", target: "1.2.1:IHl")#" to l', we have "#claim($"length"\(l_(0) class("binary", "++") l'\) = "length"\(l_(0)\) + "length"\(l'\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Applying "#just("f_equal_nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#f_equal_nat")#", we have "#claim($"S"\("length"\(l_(0) class("binary", "++") l'\)\) = "S"\("length"\(l_(0)\) + "length"\(l'\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($∀ l' ∈ "list"\(A\) , "length"\(l class("binary", "++") l'\) = "length"\(l\) + "length"\(l'\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

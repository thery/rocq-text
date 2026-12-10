// The proof text map_app, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("map_app", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B : "Type"$)#". Let "#var($f : A → B$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($∀ l' ∈ "list"\(A\) , "map"\(f\, l class("binary", "++") l'\) = "map"\(f\, l\) class("binary", "++") "map"\(f\, l'\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($∀ l' ∈ "list"\(A\) , "map"\(f\, l class("binary", "++") l'\) = "map"\(f\, l\) class("binary", "++") "map"\(f\, l'\)$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($∀ l' ∈ "list"\(A\) , "map"\(f\, "[]" class("binary", "++") l'\) = "map"\(f\, "[]"\) class("binary", "++") "map"\(f\, l'\)$)#"."], (
          steps((
            step("1.1.1", [#"Let "#var($l' ∈ "list"\(A\)$)#". By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"map"\(f\, l'\) = "map"\(f\, l'\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , \(∀ l' ∈ "list"\(A\) , "map"\(f\, l_(0) class("binary", "++") l'\) = "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\)\) → \(∀ l' ∈ "list"\(A\) , "map"\(f\, \(a class("binary", "::") l_(0)\) class("binary", "++") l'\) = "map"\(f\, a class("binary", "::") l_(0)\) class("binary", "++") "map"\(f\, l'\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($∀ l' ∈ "list"\(A\) , "map"\(f\, l_(0) class("binary", "++") l'\) = "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\)$)#" "#name("IHl", label: "1.2.1:IHl")#". Let "#var($l' ∈ "list"\(A\)$)#"."], (
              steps((
                step("1.2.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($f\(a\) class("binary", "::") "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\) = f\(a\) class("binary", "::") "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Applying "#just("IHl", target: "1.2.1:IHl")#" to l', we have "#claim($"map"\(f\, l_(0) class("binary", "++") l'\) = "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($"map"\(f\, l_(0) class("binary", "++") l'\) = "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($f\(a\) class("binary", "::") "map"\(f\, l_(0) class("binary", "++") l'\) = f\(a\) class("binary", "::") "map"\(f\, l_(0)\) class("binary", "++") "map"\(f\, l'\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($∀ l' ∈ "list"\(A\) , "map"\(f\, l class("binary", "++") l'\) = "map"\(f\, l\) class("binary", "++") "map"\(f\, l'\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

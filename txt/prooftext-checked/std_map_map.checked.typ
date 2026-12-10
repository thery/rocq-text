// The proof text map_map, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("map_map", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B , C : "Type"$)#". Let "#var($f : A → B$)#". Let "#var($g : B → C$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($"map"\(g\, "map"\(f\, l\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($"map"\(g\, "map"\(f\, l\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l\)$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"map"\(g\, "map"\(f\, "[]"\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, "[]"\)$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"[]" = "[]"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , "map"\(g\, "map"\(f\, l_(0)\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\) → "map"\(g\, "map"\(f\, a class("binary", "::") l_(0)\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, a class("binary", "::") l_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($"map"\(g\, "map"\(f\, l_(0)\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\)$)#" "#name("IHl", label: "1.2.1:IHl")#"."], (
              steps((
                step("1.2.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($g\(f\(a\)\) class("binary", "::") "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\) = g\(f\(a\)\) class("binary", "::") "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"By "#just("IHl", target: "1.2.1:IHl")#" we have "#claim($"map"\(g\, "map"\(f\, l_(0)\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($"map"\(g\, "map"\(f\, l_(0)\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($g\(f\(a\)\) class("binary", "::") "map"\(g\, "map"\(f\, l_(0)\)\) = g\(f\(a\)\) class("binary", "::") "map"\(\(x ↦ g\(f\(x\)\)\)\, l_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($"map"\(g\, "map"\(f\, l\)\) = "map"\(\(x ↦ g\(f\(x\)\)\)\, l\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

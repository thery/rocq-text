// The proof text length_rev, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("length_rev", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($"length"\("rev"\(l\)\) = "length"\(l\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($"length"\("rev"\(l\)\) = "length"\(l\)$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"length"\("rev"\("[]"\)\) = "length"\("[]"\)$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($0 = 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , "length"\("rev"\(l_(0)\)\) = "length"\(l_(0)\) → "length"\("rev"\(a class("binary", "::") l_(0)\)\) = "length"\(a class("binary", "::") l_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($"length"\("rev"\(l_(0)\)\) = "length"\(l_(0)\)$)#" "#name("IHl", label: "1.2.1:IHl")#"."], (
              steps((
                step("1.2.1.1", [#"Rewriting with "#fact($"length"\("rev"\(l_(0)\)\) = "length"\(l_(0)\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"length"\("rev"\(l_(0)\)\) + "length"\(a class("binary", "::") "[]"\) = "S"\("length"\(l_(0)\)\)$)#"."], (
                  steps((
                    step("1.2.1.1.1", [#"Rewriting with "#fact($"length"\(l_(0)\) + "length"\(a class("binary", "::") "[]"\) = "length"\(a class("binary", "::") "[]"\) + "length"\(l_(0)\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"length"\(l_(0)\) + "length"\(a class("binary", "::") "[]"\) = "S"\("length"\(l_(0)\)\)$)#"."], (
                      steps((
                        step("1.2.1.1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"S"\("length"\(l_(0)\)\) = "S"\("length"\(l_(0)\)\)$)#"."], (), status: "ok"),
                        step("1.2.1.1.1.2", [#"Applying "#just("PeanoNat.Nat.add_comm", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.add_comm")#", we have "#claim($"length"\(l_(0)\) + "length"\(a class("binary", "::") "[]"\) = "length"\(a class("binary", "::") "[]"\) + "length"\(l_(0)\)$)#"."], (
                          steps((
                            step("1.2.1.1.1.2.1", [#"The element "#formula($"length"\(l_(0)\)$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                            step("1.2.1.1.1.2.2", [#"The element "#formula($"length"\(a class("binary", "::") "[]"\)$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                          )),
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("1.2.1.1.2", [#"By "#just("IHl", target: "1.2.1:IHl")#" we have "#claim($"length"\("rev"\(l_(0)\)\) = "length"\(l_(0)\)$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.2.1.2", [#"Applying "#just("List.length_app", url: "https://rocq-prover.org/stdlib/Stdlib.Lists.List.html#length_app")#", we have "#claim($"length"\("rev"\(l_(0)\) class("binary", "++") a class("binary", "::") "[]"\) = "length"\("rev"\(l_(0)\)\) + "length"\(a class("binary", "::") "[]"\)$)#"."], (
                  steps((
                    step("1.2.1.2.1", [#"The element "#formula($"rev"\(l_(0)\)$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
                    step("1.2.1.2.2", [#"The element "#formula($a class("binary", "::") "[]"$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($"length"\("rev"\(l_(0)\) class("binary", "++") a class("binary", "::") "[]"\) = "length"\("rev"\(l_(0)\)\) + "length"\(a class("binary", "::") "[]"\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"length"\("rev"\(l_(0)\) class("binary", "++") a class("binary", "::") "[]"\) = "S"\("length"\(l_(0)\)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($"length"\("rev"\(l\)\) = "length"\(l\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

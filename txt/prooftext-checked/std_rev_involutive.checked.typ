// The proof text rev_involutive, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("rev_involutive", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($"rev"\("rev"\(l\)\) = l$)#"."], (
  steps((
    step("1", [#"We prove "#formula($"rev"\("rev"\(l\)\) = l$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"[]" = "[]"$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"[]" = "[]"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , "rev"\("rev"\(l_(0)\)\) = l_(0) → "rev"\("rev"\(a class("binary", "::") l_(0)\)\) = a class("binary", "::") l_(0)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($"rev"\("rev"\(l_(0)\)\) = l_(0)$)#" "#name("IHl", label: "1.2.1:IHl")#"."], (
              steps((
                step("1.2.1.1", [#"Rewriting with "#fact($"rev"\("rev"\(l_(0)\)\) = l_(0)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($a class("binary", "::") "rev"\("rev"\(l_(0)\)\) = a class("binary", "::") l_(0)$)#"."], (
                  steps((
                    step("1.2.1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($a class("binary", "::") l_(0) = a class("binary", "::") l_(0)$)#"."], (), status: "ok"),
                    step("1.2.1.1.2", [#"By "#just("IHl", target: "1.2.1:IHl")#" we have "#claim($"rev"\("rev"\(l_(0)\)\) = l_(0)$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.2.1.2", [#"Applying "#just("List.rev_unit", url: "https://rocq-prover.org/stdlib/Stdlib.Lists.List.html#rev_unit")#", we have "#claim($"rev"\("rev"\(l_(0)\) class("binary", "++") a class("binary", "::") "[]"\) = a class("binary", "::") "rev"\("rev"\(l_(0)\)\)$)#"."], (
                  steps((
                    step("1.2.1.2.1", [#"The element "#formula($"rev"\(l_(0)\)$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($"rev"\("rev"\(l_(0)\) class("binary", "++") a class("binary", "::") "[]"\) = a class("binary", "::") "rev"\("rev"\(l_(0)\)\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"rev"\("rev"\(l_(0)\) class("binary", "++") a class("binary", "::") "[]"\) = a class("binary", "::") l_(0)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($"rev"\("rev"\(l\)\) = l$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text rev_app_distr, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("rev_app_distr", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($x , y ∈ "list"\(A\)$)#". We prove "#claim($"rev"\(x class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(x\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($"rev"\(x class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(x\)$)#" by induction on "#just("x")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"rev"\("[]" class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\("[]"\)$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"rev"\(y\) = "rev"\(y\)$)#"."], (), status: "ok"),
            step("1.1.2", [#"Applying "#just("List.app_nil_r", url: "https://rocq-prover.org/stdlib/Stdlib.Lists.List.html#app_nil_r")#", we have "#claim($"rev"\(y\) class("binary", "++") "[]" = "rev"\(y\)$)#"."], (
              steps((
                step("1.1.2.1", [#"The element "#formula($"rev"\(y\)$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
              )),
            ), status: "ok"),
            step("1.1.3", [#"Rewriting with "#fact($"rev"\(y\) class("binary", "++") "[]" = "rev"\(y\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"rev"\(y\) = "rev"\(y\) class("binary", "++") "[]"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l ∈ "list"\(A\) , "rev"\(l class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(l\) → "rev"\(\(a class("binary", "::") l\) class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(a class("binary", "::") l\)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($"rev"\(l class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(l\)$)#" "#name("IHl", label: "1.2.1:IHl")#"."], (
              steps((
                step("1.2.1.1", [#"Rewriting with "#fact($"rev"\(y\) class("binary", "++") "rev"\(l\) class("binary", "++") a class("binary", "::") "[]" = \("rev"\(y\) class("binary", "++") "rev"\(l\)\) class("binary", "++") a class("binary", "::") "[]"$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($\("rev"\(y\) class("binary", "++") "rev"\(l\)\) class("binary", "++") a class("binary", "::") "[]" = "rev"\(y\) class("binary", "++") "rev"\(l\) class("binary", "++") a class("binary", "::") "[]"$)#"."], (
                  steps((
                    step("1.2.1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($\("rev"\(y\) class("binary", "++") "rev"\(l\)\) class("binary", "++") a class("binary", "::") "[]" = \("rev"\(y\) class("binary", "++") "rev"\(l\)\) class("binary", "++") a class("binary", "::") "[]"$)#"."], (), status: "ok"),
                    step("1.2.1.1.2", [#"Applying "#just("List.app_assoc", url: "https://rocq-prover.org/stdlib/Stdlib.Lists.List.html#app_assoc")#", we have "#claim($"rev"\(y\) class("binary", "++") "rev"\(l\) class("binary", "++") a class("binary", "::") "[]" = \("rev"\(y\) class("binary", "++") "rev"\(l\)\) class("binary", "++") a class("binary", "::") "[]"$)#"."], (
                      steps((
                        step("1.2.1.1.2.1", [#"The element "#formula($"rev"\(y\)$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
                        step("1.2.1.1.2.2", [#"The element "#formula($"rev"\(l\)$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
                        step("1.2.1.1.2.3", [#"The element "#formula($a class("binary", "::") "[]"$)#" belongs to "#formula($"list"\(A\)$)#"."], (), status: "none"),
                      )),
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.2.1.2", [#"By "#just("IHl", target: "1.2.1:IHl")#" we have "#claim($"rev"\(l class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(l\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($"rev"\(l class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(l\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($"rev"\(l class("binary", "++") y\) class("binary", "++") a class("binary", "::") "[]" = "rev"\(y\) class("binary", "++") "rev"\(l\) class("binary", "++") a class("binary", "::") "[]"$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($"rev"\(x class("binary", "++") y\) = "rev"\(y\) class("binary", "++") "rev"\(x\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

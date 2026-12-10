// The proof text app_nil_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("app_nil_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($l class("binary", "++") "[]" = l$)#"."], (
  steps((
    step("1", [#"We prove "#formula($l class("binary", "++") "[]" = l$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"[]" = "[]"$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"[]" = "[]"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ x ∈ A , ∀ l_(0) ∈ "list"\(A\) , l_(0) class("binary", "++") "[]" = l_(0) → \(x class("binary", "::") l_(0)\) class("binary", "++") "[]" = x class("binary", "::") l_(0)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($x ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($l_(0) class("binary", "++") "[]" = l_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($x class("binary", "::") l_(0) = x class("binary", "::") l_(0)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"By "#just("IH", target: "1.2.1:IH")#" we have "#claim($l_(0) class("binary", "++") "[]" = l_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($l_(0) class("binary", "++") "[]" = l_(0)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($x class("binary", "::") l_(0) class("binary", "++") "[]" = x class("binary", "::") l_(0)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($l class("binary", "++") "[]" = l$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

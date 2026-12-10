// The proof text list_P, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("list_P", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.implicit_motive."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($E : "Set"$)#". Let "#var($P : "list"\(E\) → "Prop"$)#". Assume "#hyp($P\("[]"\)$)#" "#name("h0", label: "statement:h0")#" and "#hyp($∀ x ∈ E , ∀ l ∈ "list"\(E\) , P\(l\) → P\(x class("binary", "::") l\)$)#" "#name("h1", label: "statement:h1")#". Let "#var($l_(0) ∈ "list"\(E\)$)#". We prove "#claim($P\(l_(0)\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($P\(l_(0)\)$)#" by induction on "#just("l0")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($P\("[]"\)$)#"."], (
          steps((
            step("1.1.1", [#"By "#just("h0", target: "statement:h0")#" we have "#claim($P\("[]"\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ x ∈ E , ∀ l ∈ "list"\(E\) , P\(l\) → P\(x class("binary", "::") l\)$)#"."], (
          steps((
            step("1.2.1", [#"By "#just("h1", target: "statement:h1")#" we have "#claim($∀ x ∈ E , ∀ l ∈ "list"\(E\) , P\(l\) → P\(x class("binary", "::") l\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($P\(l_(0)\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

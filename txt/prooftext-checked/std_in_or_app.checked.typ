// The proof text in_or_app, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("in_or_app", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l , m ∈ "list"\(A\)$)#". Let "#var($a ∈ A$)#". We prove "#claim($a ∈ l ∨ a ∈ m → a ∈ l class("binary", "++") m$)#"."], (
  steps((
    step("1", [#"We prove "#formula($a ∈ l ∨ a ∈ m → a ∈ l class("binary", "++") m$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($a ∈ "[]" ∨ a ∈ m → a ∈ "[]" class("binary", "++") m$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($⊥ ∨ a ∈ m$)#" "#name("H", label: "1.1.1:H")#". We prove "#formula($a ∈ m$)#" by case analysis on "#just("H", target: "1.1.1:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
              steps((
                step("1.1.1.1", [#"Case 1.1: we prove "#claim($⊥ → a ∈ m$)#"."], (
                  steps((
                    step("1.1.1.1.1", [#"Assume "#hyp($⊥$)#" "#name("H0", label: "1.1.1.1.1:H0")#". By contradiction ("#just("False", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#False")#", "#just("match")#"), from "#just("H0", target: "1.1.1.1.1:H0")#" we can deduce "#claim($a ∈ m$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.1.1.2", [#"Case 1.2: we prove "#claim($a ∈ m → a ∈ m$)#"."], (
                  steps((
                    step("1.1.1.2.1", [#"Assume "#hyp($a ∈ m$)#" "#name("H0", label: "1.1.1.2.1:H0")#". By "#just("H0", target: "1.1.1.2.1:H0")#" we have "#claim($a ∈ m$)#"."], (), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"We have "#claim($a ∈ m$)#" in all cases."],
            ), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a_(0) ∈ A , ∀ l_(0) ∈ "list"\(A\) , \(a ∈ l_(0) ∨ a ∈ m → a ∈ l_(0) class("binary", "++") m\) → a ∈ a_(0) class("binary", "::") l_(0) ∨ a ∈ m → a ∈ \(a_(0) class("binary", "::") l_(0)\) class("binary", "++") m$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a_(0) ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($a ∈ l_(0) ∨ a ∈ m → a ∈ l_(0) class("binary", "++") m$)#" "#name("IHl", label: "1.2.1:IHl")#". By "#just("tauto", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L428")#" we have "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m → a_(0) = a ∨ a ∈ l_(0) class("binary", "++") m$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($a ∈ l ∨ a ∈ m → a ∈ l class("binary", "++") m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

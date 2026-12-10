// The proof text in_app_or, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("in_app_or", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l , m ∈ "list"\(A\)$)#". Let "#var($a ∈ A$)#". We prove "#claim($a ∈ l class("binary", "++") m → a ∈ l ∨ a ∈ m$)#"."], (
  steps((
    step("1", [#"We prove "#formula($a ∈ l class("binary", "++") m → a ∈ l ∨ a ∈ m$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($a ∈ "[]" class("binary", "++") m → a ∈ "[]" ∨ a ∈ m$)#"."], (
          steps((
            step("1.1.1", [#"Assume "#hyp($a ∈ m$)#" "#name("H", label: "1.1.1:H")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H", target: "1.1.1:H")#" we deduce "#claim($⊥ ∨ a ∈ m$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a_(0) ∈ A , ∀ l_(0) ∈ "list"\(A\) , \(a ∈ l_(0) class("binary", "++") m → a ∈ l_(0) ∨ a ∈ m\) → a ∈ \(a_(0) class("binary", "::") l_(0)\) class("binary", "++") m → a ∈ a_(0) class("binary", "::") l_(0) ∨ a ∈ m$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a_(0) ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($a ∈ l_(0) class("binary", "++") m → a ∈ l_(0) ∨ a ∈ m$)#" "#name("IHl", label: "1.2.1:IHl")#". Assume "#hyp($a_(0) = a ∨ a ∈ l_(0) class("binary", "++") m$)#" "#name("H", label: "1.2.1:H")#". We prove "#formula($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#" by case analysis on "#just("H", target: "1.2.1:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
              steps((
                step("1.2.1.1", [#"Case 2.1: we prove "#claim($a_(0) = a → \(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."], (
                  steps((
                    step("1.2.1.1.1", [#"Assume "#hyp($a_(0) = a$)#" "#name("H0", label: "1.2.1.1.1:H0")#"."], (
                      steps((
                        step("1.2.1.1.1.1", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), from "#just("H0", target: "1.2.1.1.1:H0")#" we deduce "#claim($a_(0) = a ∨ a ∈ l_(0)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), we have "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.2.1.2", [#"Case 2.2: we prove "#claim($a ∈ l_(0) class("binary", "++") m → \(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."], (
                  steps((
                    step("1.2.1.2.1", [#"Assume "#hyp($a ∈ l_(0) class("binary", "++") m$)#" "#name("H0", label: "1.2.1.2.1:H0")#"."], (
                      steps((
                        step("1.2.1.2.1.1", [#"Applying "#just("IHl", target: "1.2.1:IHl")#" to "#just("H0", target: "1.2.1.2.1:H0")#", we have "#claim($a ∈ l_(0) ∨ a ∈ m$)#" "#name("H1", label: "1.2.1.2.1.1:H1")#"."], (), status: "ok"),
                        step("1.2.1.2.1.2", [#"We prove "#formula($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#" by case analysis on "#just("H1", target: "1.2.1.2.1.1:H1")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
                          steps((
                            step("1.2.1.2.1.2.1", [#"Case 2.2.1: we prove "#claim($a ∈ l_(0) → \(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."], (
                              steps((
                                step("1.2.1.2.1.2.1.1", [#"Assume "#hyp($a ∈ l_(0)$)#" "#name("H10", label: "1.2.1.2.1.2.1.1:H10")#"."], (
                                  steps((
                                    step("1.2.1.2.1.2.1.1.1", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H10", target: "1.2.1.2.1.2.1.1:H10")#" we deduce "#claim($a_(0) = a ∨ a ∈ l_(0)$)#"."], (), status: "ok"),
                                  )),
                                  paragraph[#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), we have "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."],
                                ), status: "ok"),
                              )),
                            ), status: "ok"),
                            step("1.2.1.2.1.2.2", [#"Case 2.2.2: we prove "#claim($a ∈ m → \(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."], (
                              steps((
                                step("1.2.1.2.1.2.2.1", [#"Assume "#hyp($a ∈ m$)#" "#name("H10", label: "1.2.1.2.1.2.2.1:H10")#". By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), from "#just("H10", target: "1.2.1.2.1.2.2.1:H10")#" we deduce "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."], (), status: "ok"),
                              )),
                            ), status: "ok"),
                          )),
                          paragraph[#"We have "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#" in all cases."],
                        ), status: "ok"),
                      )),
                      paragraph[#"We have "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"We have "#claim($\(a_(0) = a ∨ a ∈ l_(0)\) ∨ a ∈ m$)#" in all cases."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($a ∈ l class("binary", "++") m → a ∈ l ∨ a ∈ m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

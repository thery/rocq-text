// The proof text in_map, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("in_map", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A , B : "Type"$)#". Let "#var($f : A → B$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($∀ x ∈ A , x ∈ l → f\(x\) ∈ "map"\(f\, l\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($∀ x ∈ A , x ∈ l → f\(x\) ∈ "map"\(f\, l\)$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($∀ x ∈ A , x ∈ "[]" → x ∈ "[]"$)#"."], (
          steps((
            step("1.1.1", [#"Let "#var($x ∈ A$)#"; assume "#hyp($x ∈ "[]"$)#" "#name("H", label: "1.1.1:H")#". By "#just("H", target: "1.1.1:H")#" we have "#claim($x ∈ "[]"$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , \(∀ x ∈ A , x ∈ l_(0) → f\(x\) ∈ "map"\(f\, l_(0)\)\) → \(∀ x ∈ A , x ∈ a class("binary", "::") l_(0) → f\(x\) ∈ "map"\(f\, a class("binary", "::") l_(0)\)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($∀ x ∈ A , x ∈ l_(0) → f\(x\) ∈ "map"\(f\, l_(0)\)$)#" "#name("IHl", label: "1.2.1:IHl")#"; let "#var($x ∈ A$)#"; assume "#hyp($x ∈ a class("binary", "::") l_(0)$)#" "#name("H", label: "1.2.1:H")#". We prove "#formula($f\(x\) ∈ "map"\(f\, a class("binary", "::") l_(0)\)$)#" by case analysis on "#just("H", target: "1.2.1:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
              steps((
                step("1.2.1.1", [#"Case 2.1: we prove "#claim($a = x → f\(a\) = f\(x\) ∨ f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (
                  steps((
                    step("1.2.1.1.1", [#"Assume "#hyp($a = x$)#" "#name("H0", label: "1.2.1.1.1:H0")#"."], (
                      steps((
                        step("1.2.1.1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($f\(x\) = f\(x\)$)#"."], (), status: "ok"),
                        step("1.2.1.1.1.2", [#"By "#just("H0", target: "1.2.1.1.1:H0")#" we have "#claim($a = x$)#"."], (), status: "ok"),
                        step("1.2.1.1.1.3", [#"Rewriting with "#fact($a = x$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($f\(a\) = f\(x\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), we have "#claim($f\(a\) = f\(x\) ∨ f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
                step("1.2.1.2", [#"Case 2.2: we prove "#claim($x ∈ l_(0) → f\(a\) = f\(x\) ∨ f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (
                  steps((
                    step("1.2.1.2.1", [#"Assume "#hyp($x ∈ l_(0)$)#" "#name("H0", label: "1.2.1.2.1:H0")#"."], (
                      steps((
                        step("1.2.1.2.1.1", [#"We have proved "#claim($\(x ∈ l_(0) → f\(x\) ∈ "map"\(f\, l_(0)\)\) → f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (
                          steps((
                            step("1.2.1.2.1.1.1", [#"Assume "#hyp($x ∈ l_(0) → f\(x\) ∈ "map"\(f\, l_(0)\)$)#" "#name("H00", label: "1.2.1.2.1.1.1:H00")#"."], (
                              steps((
                                step("1.2.1.2.1.1.1.1", [#"We have proved "#claim($f\(x\) ∈ "map"\(f\, l_(0)\) → f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (
                                  steps((
                                    step("1.2.1.2.1.1.1.1.1", [#"Assume "#hyp($f\(x\) ∈ "map"\(f\, l_(0)\)$)#" "#name("H01", label: "1.2.1.2.1.1.1.1.1:H01")#". By "#just("H01", target: "1.2.1.2.1.1.1.1.1:H01")#" we have "#claim($f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (), status: "ok"),
                                  )),
                                ), status: "ok"),
                                step("1.2.1.2.1.1.1.2", [#"Applying "#just("H00", target: "1.2.1.2.1.1.1:H00")#" to "#just("H0", target: "1.2.1.2.1:H0")#", we have "#claim($f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (), status: "ok"),
                              )),
                              paragraph[#"By application, we have "#claim($f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."],
                            ), status: "ok"),
                          )),
                        ), status: "ok"),
                        step("1.2.1.2.1.2", [#"Applying "#just("IHl", target: "1.2.1:IHl")#" to x, we have "#claim($x ∈ l_(0) → f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (), status: "ok"),
                        step("1.2.1.2.1.3", [#"By application, we have "#claim($f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."], (), status: "ok"),
                      )),
                      paragraph[#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), we have "#claim($f\(a\) = f\(x\) ∨ f\(x\) ∈ "map"\(f\, l_(0)\)$)#"."],
                    ), status: "ok"),
                  )),
                ), status: "ok"),
              )),
              paragraph[#"We have "#claim($f\(x\) ∈ "map"\(f\, a class("binary", "::") l_(0)\)$)#" in all cases."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($∀ x ∈ A , x ∈ l → f\(x\) ∈ "map"\(f\, l\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

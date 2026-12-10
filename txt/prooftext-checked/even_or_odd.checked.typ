// The proof text even_or_odd, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("even_or_odd", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.elim_type."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n ∈ ℕ$)#". We prove "#claim($∃ k ∈ ℕ , n = 2 ⋅ k ∨ n = 2 ⋅ k + 1$)#"."], (
  steps((
    step("1", [#"We prove "#formula($∃ k ∈ ℕ , n = 2 ⋅ k ∨ n = 2 ⋅ k + 1$)#" by induction on "#formula($n$)#" ("#cited("nat", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("two_step")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($∃ k ∈ ℕ , 0 = 2 ⋅ k ∨ 0 = 2 ⋅ k + 1$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#formula($2 ⋅ 0 = 2 ⋅ 0$)#", that is "#claim($0 = 2 ⋅ 0$)#"."], (), status: "ok"),
            step("1.1.2", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_introl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_introl")#"), we have "#claim($0 = 2 ⋅ 0 ∨ 0 = 2 ⋅ 0 + 1$)#"."], (), status: "ok"),
            step("1.1.3", [#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($0$)#", we have "#claim($∃ k ∈ ℕ , 0 = 2 ⋅ k ∨ 0 = 2 ⋅ k + 1$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (base): we prove "#claim($∃ k ∈ ℕ , 1 = 2 ⋅ k ∨ 1 = 2 ⋅ k + 1$)#"."], (
          steps((
            step("1.2.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#formula($2 ⋅ 0 + 1 = 2 ⋅ 0 + 1$)#", that is "#claim($1 = 2 ⋅ 0 + 1$)#"."], (), status: "ok"),
            step("1.2.2", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), we have "#claim($1 = 2 ⋅ 0 ∨ 1 = 2 ⋅ 0 + 1$)#"."], (), status: "ok"),
            step("1.2.3", [#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($0$)#", we have "#claim($∃ k ∈ ℕ , 1 = 2 ⋅ k ∨ 1 = 2 ⋅ k + 1$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.3", [#"Case 3 (inductive): we prove "#claim($∀ n_(0) ∈ ℕ , \(∃ k ∈ ℕ , n_(0) = 2 ⋅ k ∨ n_(0) = 2 ⋅ k + 1\) → \(∃ k ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k + 1\)$)#"."], (
          steps((
            step("1.3.1", [#"Let us choose arbitrarily "#var($n_(0) ∈ ℕ$)#"; assume by induction hypothesis "#hyp($∃ k ∈ ℕ , n_(0) = 2 ⋅ k ∨ n_(0) = 2 ⋅ k + 1$)#" "#name("IH", label: "1.3.1:IH")#". Going back to the definition of "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") in "#just("IH", target: "1.3.1:IH")#", we prove "#claim($∃ k ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k + 1$)#":"], (
              steps((
                step("1.3.1.1", [#"Let us choose arbitrarily "#var($k ∈ ℕ$)#"; assume "#hyp($n_(0) = 2 ⋅ k ∨ n_(0) = 2 ⋅ k + 1$)#" "#name("H", label: "1.3.1.1:H")#". We prove "#formula($∃ k_(0) ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) + 1$)#" by case analysis on "#just("H", target: "1.3.1.1:H")#" ("#just("or", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#", "#just("match")#"):"], (
                  steps((
                    step("1.3.1.1.1", [#"Case 3.1: we prove "#claim($n_(0) = 2 ⋅ k → \(∃ k_(0) ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) + 1\)$)#"."], (
                      steps((
                        step("1.3.1.1.1.1", [#"Assume "#hyp($n_(0) = 2 ⋅ k$)#" "#name("Hk", label: "1.3.1.1.1.1:Hk")#"."], (
                          steps((
                            step("1.3.1.1.1.1.1", [#"By "#just("lia", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L422")#" we have "#claim($"S"\("S"\(n_(0)\)\) = 2 ⋅ "S"\(k\) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ "S"\(k\) + 1$)#"."], (), status: "ok"),
                          )),
                          paragraph[#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($"S"\(k\)$)#", we have "#claim($∃ k_(0) ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) + 1$)#"."],
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                    step("1.3.1.1.2", [#"Case 3.2: we prove "#claim($n_(0) = 2 ⋅ k + 1 → \(∃ k_(0) ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) + 1\)$)#"."], (
                      steps((
                        step("1.3.1.1.2.1", [#"Assume "#hyp($n_(0) = 2 ⋅ k + 1$)#" "#name("Hk", label: "1.3.1.1.2.1:Hk")#"."], (
                          steps((
                            step("1.3.1.1.2.1.1", [#"By "#just("lia", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L422")#" we have "#claim($"S"\("S"\(n_(0)\)\) = 2 ⋅ "S"\(k\) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ "S"\(k\) + 1$)#"."], (), status: "ok"),
                          )),
                          paragraph[#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($"S"\(k\)$)#", we have "#claim($∃ k_(0) ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) + 1$)#"."],
                        ), status: "ok"),
                      )),
                    ), status: "ok"),
                  )),
                  paragraph[#"We have "#claim($∃ k_(0) ∈ ℕ , "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) ∨ "S"\("S"\(n_(0)\)\) = 2 ⋅ k_(0) + 1$)#" in all cases."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($∃ k ∈ ℕ , n = 2 ⋅ k ∨ n = 2 ⋅ k + 1$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

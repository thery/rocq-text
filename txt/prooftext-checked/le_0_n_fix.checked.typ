// The proof text le_0_n', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("le_0_n'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.inductive."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"We prove "#claim($∀ n ∈ ℕ , 0 ≤ n$)#"."], (
  steps((
    step("1", [#"We prove "#claim($∀ n ∈ ℕ , 0 ≤ n$)#" by recursion on "#formula("n")#" (fix le_0_n'):"], (
      steps((
        step("1.1", [#"Let us choose arbitrarily "#var($n ∈ ℕ$)#". We prove "#formula($0 ≤ n$)#" by induction on "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
          steps((
            step("1.1.1", [#"Case 1 (base): we prove "#claim($0 ≤ 0$)#"."], (
              steps((
                step("1.1.1.1", [#"By definition of "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), we have "#claim($0 ≤ 0$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
            step("1.1.2", [#"Case 2 (inductive): we prove "#claim($∀ m ∈ ℕ , 0 ≤ "S"\(m\)$)#"."], (
              steps((
                step("1.1.2.1", [#"Let us choose arbitrarily "#var($m ∈ ℕ$)#"."], (
                  steps((
                    step("1.1.2.1.1", [#"By induction hypothesis (the recursive call le_0_n') we have "#claim($∀ n_(0) ∈ ℕ , 0 ≤ n_(0)$)#"."], (), status: "ok"),
                    step("1.1.2.1.2", [#"In particular "#claim($0 ≤ m$)#"."], (), status: "ok"),
                  )),
                  paragraph[#"By definition of "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") with witness "#formula($m$)#", we have "#claim($0 ≤ "S"\(m\)$)#"."],
                ), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"These cases being exhaustive, we deduce "#claim($0 ≤ n$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

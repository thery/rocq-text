// The proof text le_0_m, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("le_0_m", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"We prove "#claim($∀ m ∈ ℕ , 0 ≤ m$)#"."], (
  steps((
    step("1", [#"We prove "#formula($∀ n ∈ ℕ , 0 ≤ n$)#" by induction ("#cited("nat", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("nat_ind", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat_ind")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($0 ≤ 0$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), we have "#claim($0 ≤ 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ m ∈ ℕ , 0 ≤ m → 0 ≤ "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Let us choose arbitrarily "#var($m ∈ ℕ$)#"; assume by induction hypothesis "#hyp($0 ≤ m$)#" "#name("h", label: "1.2.1:h")#". By definition of "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") with witness "#formula($m$)#", from "#just("h", target: "1.2.1:h")#" we deduce "#claim($0 ≤ "S"\(m\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($∀ n ∈ ℕ , 0 ≤ n$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

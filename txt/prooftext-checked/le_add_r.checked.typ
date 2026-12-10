// The proof text le_add_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("le_add_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n , m ∈ ℕ$)#". We prove "#claim($n ≤ n + m$)#"."], (
  steps((
    step("1", [#"We prove "#formula($n ≤ n + m$)#" by induction on "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($n ≤ n + 0$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_n", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_n")#"), we have "#claim($n ≤ n$)#"."], (), status: "ok"),
            step("1.1.2", [#"Applying "#just("PeanoNat.Nat.add_0_r", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.add_0_r")#" to n, we have "#claim($n + 0 = n$)#"."], (), status: "ok"),
            step("1.1.3", [#"Rewriting with "#fact($n + 0 = n$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($n ≤ n + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ m_(0) ∈ ℕ , n ≤ n + m_(0) → n ≤ n + "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let us choose arbitrarily "#var($m_(0) ∈ ℕ$)#"; assume by induction hypothesis "#hyp($n ≤ n + m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"By definition of "#cited("le", "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le")#" ("#just("le_S", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#le_S")#") with witness "#formula($n + m_(0)$)#", from "#just("IH", target: "1.2.1:IH")#" we deduce "#claim($n ≤ "S"\(n + m_(0)\)$)#"."], (), status: "ok"),
                step("1.2.1.2", [#"Applying "#just("PeanoNat.Nat.add_succ_r", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.add_succ_r")#" to n and m0, we have "#claim($n + "S"\(m_(0)\) = "S"\(n + m_(0)\)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Rewriting with "#fact($n + "S"\(m_(0)\) = "S"\(n + m_(0)\)$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($n ≤ n + "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($n ≤ n + m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

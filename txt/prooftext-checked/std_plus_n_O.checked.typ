// The proof text plus_n_O, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("plus_n_O", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n ∈ ℕ$)#". We prove "#claim($n = n + 0$)#"."], (
  steps((
    step("1", [#"We prove "#formula($n = n + 0$)#" by induction on "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($0 = 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ n_(0) ∈ ℕ , n_(0) = n_(0) + 0 → "S"\(n_(0)\) = "S"\(n_(0)\) + 0$)#"."], (
          steps((
            step("1.2.1", [#"Let us choose arbitrarily "#var($n_(0) ∈ ℕ$)#"; assume by induction hypothesis "#hyp($n_(0) = n_(0) + 0$)#" "#name("IHn", label: "1.2.1:IHn")#"."], (
              steps((
                step("1.2.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"The element "#formula($"S"$)#" belongs to "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.3", [#"The element "#formula($n_(0) + 0$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"By "#just("IHn", target: "1.2.1:IHn")#" we have "#claim($n_(0) = n_(0) + 0$)#"."], (), status: "ok"),
              )),
              paragraph[#"Applying "#just("f_equal_nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#f_equal_nat")#", we have "#claim($"S"\(n_(0)\) = "S"\(n_(0) + 0\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($n = n + 0$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

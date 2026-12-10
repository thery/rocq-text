// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($m ∈ ℕ$)#". We prove "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"We prove "#formula($m + 0 = m$)#" by induction on "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Let us choose arbitrarily "#var($m_(0) ∈ ℕ$)#"; assume by induction hypothesis "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"The element "#formula($"S"$)#" belongs to "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"The element "#formula($m_(0) + 0$)#" belongs to "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"By "#just("IH", target: "1.2.1:IH")#" we have "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Applying "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", we have "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

// The proof text Nat.le_refl, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Nat.le_refl", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n ∈ ℕ$)#". We prove "#claim($n ≤ n$)#"."], (
  steps((
    step("1", [#"We have proved "#claim($∀ n_(1) , m_(0) ∈ ℕ , n_(1) < m_(0) ∨ n_(1) = m_(0) → n_(1) ≤ m_(0)$)#" "#name("H", label: "1:H")#"."], (
      steps((
        step("1.1", [#"Let us choose arbitrarily "#var($n_(0) , m ∈ ℕ$)#"."], (
          steps((
            step("1.1.1", [#"Applying "#just("PeanoNat.Nat.lt_eq_cases", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.lt_eq_cases")#" to n0 and m, we have "#claim($n_(0) ≤ m ↔ n_(0) < m ∨ n_(0) = m$)#"."], (), status: "ok"),
            step("1.1.2", [#"Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#fact($n_(0) ≤ m ↔ n_(0) < m ∨ n_(0) = m$)#", we prove "#claim($n_(0) < m ∨ n_(0) = m → n_(0) ≤ m$)#":"], (
              steps((
                step("1.1.2.1", [#"Assume "#hyp($n_(0) ≤ m → n_(0) < m ∨ n_(0) = m$)#" "#name("h", label: "1.1.2.1:h")#" and "#hyp($n_(0) < m ∨ n_(0) = m → n_(0) ≤ m$)#" "#name("h0", label: "1.1.2.1:h0")#". By "#just("h0", target: "1.1.2.1:h0")#" we have "#claim($n_(0) < m ∨ n_(0) = m → n_(0) ≤ m$)#"."], (), status: "ok"),
              )),
            ), status: "ok"),
          )),
          paragraph[#"We have "#claim($n_(0) < m ∨ n_(0) = m → n_(0) ≤ m$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"By definition of "#cited("or", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or")#" ("#just("or_intror", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#or_intror")#"), we have "#claim($n < n ∨ n = n$)#"."], (
      steps((
        step("2.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
        step("2.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
        step("2.3", [#"Applying "#just("RelationClasses.Equivalence_Reflexive", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#Equivalence_Reflexive")#", we have "#claim($"Reflexive"\("eq"\)$)#"."], (
          steps((
            step("2.3.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], (), status: "none"),
            step("2.3.2", [#"The element "#formula($"eq"$)#" belongs to "#formula($"relation"\(ℕ\)$)#"."], (), status: "none"),
            step("2.3.3", [#"By "#just("PeanoNat.Nat.eq_equiv", url: "https://rocq-prover.org/stdlib/Stdlib.Arith.PeanoNat.html#Nat.eq_equiv")#" we have "#claim($"Equivalence"\("eq"\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("2.4", [#"Applying "#just("RelationClasses.reflexivity", url: "https://rocq-prover.org/corelib/Corelib.Classes.RelationClasses.html#reflexivity")#", we have "#formula($n = n$)#", that is "#claim($n = n$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"Applying "#just("H", target: "1:H")#", we have "#claim($n ≤ n$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

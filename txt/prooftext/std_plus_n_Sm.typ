// The proof text plus_n_Sm, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: false)

#title-block("plus_n_Sm", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n , m ∈ ℕ$)#". We prove "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($"S"\(n + m\) = n + "S"\(m\)$)#" by induction on "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"S"\(0 + m\) = 0 + "S"\(m\)$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"S"\(m\) = "S"\(m\)$)#"."], ()),
          )),
        )),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ n_(0) ∈ ℕ , "S"\(n_(0) + m\) = n_(0) + "S"\(m\) → "S"\("S"\(n_(0)\) + m\) = "S"\(n_(0)\) + "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Let us choose arbitrarily "#var($n_(0) ∈ ℕ$)#"; assume by induction hypothesis "#hyp($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#" "#name("IHn", label: "1.2.1:IHn")#"."], (
              steps((
                step("1.2.1.1", [#"The element "#formula($ℕ$)#" belongs to "#formula($"Type"$)#"."], ()),
                step("1.2.1.2", [#"The element "#formula($"S"$)#" belongs to "#formula($ℕ → ℕ$)#"."], ()),
                step("1.2.1.3", [#"The element "#formula($"S"\(n_(0) + m\)$)#" belongs to "#formula($ℕ$)#"."], ()),
                step("1.2.1.4", [#"The element "#formula($n_(0) + "S"\(m\)$)#" belongs to "#formula($ℕ$)#"."], ()),
                step("1.2.1.5", [#"By "#just("IHn", target: "1.2.1:IHn")#" we have "#claim($"S"\(n_(0) + m\) = n_(0) + "S"\(m\)$)#"."], ()),
              )),
              paragraph[#"Applying "#just("f_equal_nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Peano.html#f_equal_nat")#", we have "#claim($"S"\("S"\(n_(0) + m\)\) = "S"\(n_(0) + "S"\(m\)\)$)#"."],
            )),
          )),
        )),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($"S"\(n + m\) = n + "S"\(m\)$)#"."],
    )),
  )),
))

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),))

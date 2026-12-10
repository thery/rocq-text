// The proof text ex_forall, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("ex_forall", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($P : ℕ → ℕ → "Prop"$)#". Assume "#hyp($∃ x ∈ ℕ , ∀ y ∈ ℕ , P\(x\, y\)$)#" "#name("H0", label: "statement:H0")#". We prove "#claim($∀ y ∈ ℕ , ∃ x ∈ ℕ , P\(x\, y\)$)#"."], (
  steps((
    step("1", [#"Going back to the definition of "#just("ex", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("match")#") in "#just("H0", target: "statement:H0")#", we prove "#claim($∀ y ∈ ℕ , ∃ x ∈ ℕ , P\(x\, y\)$)#":"], (
      steps((
        step("1.1", [#"Let us choose arbitrarily "#var($x ∈ ℕ$)#"; assume "#hyp($∀ y ∈ ℕ , P\(x\, y\)$)#" "#name("H", label: "1.1:H")#"; let us choose arbitrarily "#var($y ∈ ℕ$)#"."], (
          steps((
            step("1.1.1", [#"Applying "#just("H", target: "1.1:H")#" to y, we have "#claim($P\(x\, y\)$)#"."], (), status: "ok"),
          )),
          paragraph[#"By definition of "#cited("ex", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex")#" ("#just("ex_intro", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#ex_intro")#") with witness "#formula($x$)#", we have "#claim($∃ x_(0) ∈ ℕ , P\(x_(0)\, y\)$)#"."],
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

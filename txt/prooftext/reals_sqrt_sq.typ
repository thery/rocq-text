// The proof text reals_sqrt_sq, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: false)

#title-block("reals_sqrt_sq", (
  ("require", "From Stdlib Require Import Reals. Open Scope R_scope. Require Import ProofText.reals."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($x , y ∈ ℝ$)#". Assume "#hyp($0 ≤ x$)#" "#name("H", label: "statement:H")#". We prove "#claim($frac(sqrt(x^(2)), lr(| y |) + 1) = frac(x, lr(| y |) + 1)$)#"."], (
  steps((
    step("1", [#"Rewriting with "#fact($sqrt(x^(2)) = x$)#" from right to left ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), we get "#claim($frac(sqrt(x^(2)), lr(| y |) + 1) = frac(x, lr(| y |) + 1)$)#"."], (
      steps((
        step("1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($frac(x, lr(| y |) + 1) = frac(x, lr(| y |) + 1)$)#"."], ()),
        step("1.2", [#"Applying "#just("R_sqrt.sqrt_Rsqr", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.R_sqrt.html#sqrt_Rsqr")#" to x and "#just("H", target: "statement:H")#", we have "#claim($sqrt(x^(2)) = x$)#"."], ()),
      )),
    )),
    step("2", [#"Applying "#just("Rfunctions.Rsqr_pow2", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.Rfunctions.html#Rsqr_pow2")#" to x, we have "#claim($x^(2) = x^(2)$)#"."], ()),
    step("3", [#"Rewriting with "#fact($x^(2) = x^(2)$)#" from left to right ("#cited("eq_ind", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind")#"), we get "#claim($frac(sqrt(x^(2)), lr(| y |) + 1) = frac(x, lr(| y |) + 1)$)#"."], ()),
  )),
))

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),))

// The proof text reals_exp_div, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: false)

#title-block("reals_exp_div", (
  ("require", "From Stdlib Require Import Reals. Open Scope R_scope. Require Import ProofText.reals."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($x ∈ ℝ$)#". We prove "#claim($0 < frac("exp"\(x\), 1 + x^(2))$)#"."], (
  steps((
    step("1", [#"The element "#formula($"exp"\(x\)$)#" belongs to "#formula($ℝ$)#"."], ()),
    step("2", [#"The element "#formula($1 + x^(2)$)#" belongs to "#formula($ℝ$)#"."], ()),
    step("3", [#"Applying "#just("Exp_prop.exp_pos", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.Exp_prop.html#exp_pos")#" to x, we have "#claim($0 < "exp"\(x\)$)#"."], ()),
    step("4", [#"Applying "#just("RIneq.Rplus_lt_le_0_compat", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.RIneq.html#Rplus_lt_le_0_compat")#", we have "#claim($0 < 1 + x^(2)$)#"."], (
      steps((
        step("4.1", [#"The element "#formula($1$)#" belongs to "#formula($ℝ$)#"."], ()),
        step("4.2", [#"The element "#formula($x^(2)$)#" belongs to "#formula($ℝ$)#"."], ()),
        step("4.3", [#"By "#just("RIneq.Rlt_0_1", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.RIneq.html#Rlt_0_1")#" we have "#claim($0 < 1$)#"."], ()),
        step("4.4", [#"Applying "#just("Ratan.pow2_ge_0", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.Ratan.html#pow2_ge_0")#" to x, we have "#claim($0 ≤ x^(2)$)#"."], ()),
      )),
    )),
    step("5", [#"Applying "#just("RIneq.Rdiv_lt_0_compat", url: "https://rocq-prover.org/stdlib/Stdlib.Reals.RIneq.html#Rdiv_lt_0_compat")#", we have "#claim($0 < frac("exp"\(x\), 1 + x^(2))$)#"."], ()),
  )),
))

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),))

// The proof text bool_P, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("bool_P", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.implicit_motive."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($P : 𝔹 → "Prop"$)#". Assume "#hyp($P\("true"\)$)#" "#name("ht", label: "statement:ht")#" and "#hyp($P\("false"\)$)#" "#name("hf", label: "statement:hf")#". Let "#var($b_(0) ∈ 𝔹$)#". We prove "#claim($P\(b_(0)\)$)#"."], (
  steps((
    step("1", [#"We prove "#formula($P\(b_(0)\)$)#" by case analysis on "#just("b0")#" ("#just("bool", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#bool")#", "#just("match")#"):"], (
      steps((
        step("1.1", [#"Case 1: we prove "#claim($P\("true"\)$)#"."], (
          steps((
            step("1.1.1", [#"By "#just("ht", target: "statement:ht")#" we have "#claim($P\("true"\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Case 2: we prove "#claim($P\("false"\)$)#"."], (
          steps((
            step("1.2.1", [#"By "#just("hf", target: "statement:hf")#" we have "#claim($P\("false"\)$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($P\(b_(0)\)$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

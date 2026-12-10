// The proof text Nat.add_succ_r, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Nat.add_succ_r", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n , m ∈ ℕ$)#". We prove "#claim($n + "S"\(m\) = "S"\(n + m\)$)#"."], (
  steps((
    step("1", [#"By "#just("arith", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L435")#" we have "#claim($n + "S"\(m\) = "S"\(n + m\)$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

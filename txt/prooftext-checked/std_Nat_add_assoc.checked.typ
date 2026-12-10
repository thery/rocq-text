// The proof text Nat.add_assoc, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("Nat.add_assoc", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($n , m , p ∈ ℕ$)#". We prove "#claim($n + \(m + p\) = n + m + p$)#"."], (
  steps((
    step("1", [#"By "#just("arith", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L435")#" we have "#claim($n + \(m + p\) = n + m + p$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

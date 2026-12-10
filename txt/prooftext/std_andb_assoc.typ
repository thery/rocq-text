// The proof text andb_assoc, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: false)

#title-block("andb_assoc", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($b_(1) , b_(2) , b_(3) ∈ 𝔹$)#". We prove "#claim($\(b_(1) ∧ b_(2) ∧ b_(3)\) = \(\(b_(1) ∧ b_(2)\) ∧ b_(3)\)$)#"."], (
  steps((
    step("1", [#"By "#just("tauto")#" we have "#claim($\(b_(1) ∧ b_(2) ∧ b_(3)\) = \(\(b_(1) ∧ b_(2)\) ∧ b_(3)\)$)#"."], ()),
  )),
))

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),))

// The proof text unnamed_hyps, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("unnamed_hyps", (
  ("by", "tauto"),
))

#proof([#"Let "#var($A , B , C : "Prop"$)#". Assume "#hyp($C$)#". We prove "#claim($A → B → A ∧ B ∧ C$)#"."], (
  steps((
    step("1", [#"Assume "#hyp($A$)#"; we prove "#claim($B → A ∧ B ∧ C$)#"."], (
      steps((
        step("1.1", [#"Assume "#hyp($B$)#"; we have "#claim($A ∧ B ∧ C$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

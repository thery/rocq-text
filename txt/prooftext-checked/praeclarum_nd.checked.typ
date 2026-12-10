// The proof text praeclarum_nd, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("praeclarum_nd", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($x , y , z , t : "Prop"$)#". Assume "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("H1", label: "statement:H1")#" and "#hyp($x ∧ y$)#" "#name("H2", label: "statement:H2")#". We prove "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Applying "#just("proj1", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#proj1")#", we have "#claim($z$)#"."], (
      steps((
        step("1.1", [#"The element "#formula($x → z$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
        step("1.2", [#"The element "#formula($y → t$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
        step("1.3", [#"By "#just("H1", target: "statement:H1")#" we have "#claim($\(x → z\) ∧ \(y → t\)$)#"."], (), status: "ok"),
        step("1.4", [#"Applying "#just("proj1", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#proj1")#" to x, y and "#just("H2", target: "statement:H2")#", we have "#claim($x$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("2", [#"Applying "#just("proj2", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#proj2")#", we have "#claim($t$)#"."], (
      steps((
        step("2.1", [#"The element "#formula($x → z$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
        step("2.2", [#"The element "#formula($y → t$)#" belongs to "#formula($"Prop"$)#"."], (), status: "none"),
        step("2.3", [#"By "#just("H1", target: "statement:H1")#" we have "#claim($\(x → z\) ∧ \(y → t\)$)#"."], (), status: "ok"),
        step("2.4", [#"Applying "#just("proj2", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#proj2")#" to x, y and "#just("H2", target: "statement:H2")#", we have "#claim($y$)#"."], (), status: "ok"),
      )),
    ), status: "ok"),
    step("3", [#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($z ∧ t$)#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

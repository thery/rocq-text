// The proof text praeclarum_partial1 (proof in progress), written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("praeclarum_partial1 (proof in progress)", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.partial."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($x , y , z , t : "Prop"$)#". Assume "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("H", label: "statement:H")#". We prove "#claim($x ∧ y → z ∧ t$)#"."], (
  steps((
    step("1", [#"Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H", target: "statement:H")#", we prove "#claim($x ∧ y → z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Assume "#hyp($x → z$)#" "#name("Hxz", label: "1.1:Hxz")#", "#hyp($y → t$)#" "#name("Hyt", label: "1.1:Hyt")#" and "#hyp($x ∧ y$)#" "#name("H0", label: "1.1:H0")#". Going back to the definition of "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("H0", target: "1.1:H0")#", we prove "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Assume "#hyp($x$)#" "#name("Hx", label: "1.1.1:Hx")#" and "#hyp($y$)#" "#name("Hy", label: "1.1.1:Hy")#"."], (
              steps((
                step("1.1.1.1", [#"Prove "#goal($z$)#"."], (
                  message("todo", "open goal of the text, not tried: condition 1.1.1.1, to prove in the Proof block: z"),
                ), status: "todo", conditions: "1.1.1.1"),
                step("1.1.1.2", [#"Prove "#goal($t$)#"."], (
                  message("todo", "open goal of the text, not tried: condition 1.1.1.2, to prove in the Proof block: t"),
                ), status: "todo", conditions: "1.1.1.2"),
              )),
              paragraph[#"So by definition of and ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), we have "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("goal", "open goal"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

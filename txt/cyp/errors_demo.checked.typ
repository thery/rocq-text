// The proof text errors_demo, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("errors_demo", (
  ("require", "From Stdlib Require Import Arith Lia."),
  ("by", "lia"),
))

#proof([#"Let "#var($n ∈ ℕ$)#". Assume "#hyp($n ≤ 3$)#" "#name("h", label: "statement:h")#". We prove "#claim($n ≤ 5$)#"."], (
  steps((
    step("1", [#"A remark: nothing here is tagged, "#formula($n$)#" included; it is shown, not checked."], (), status: "none"),
    step("2", [#"From "#fact($n ≤ 4$)#" we have "#claim($n ≤ 6$)#"."], (
      message("ko", "the fact n <= 4 is no hypothesis or conclusion visible here"),
    ), status: "ko"),
    step("3", [#"By "#just("no_such_lemma")#" we have "#claim($n ≤ 7$)#"."], (
      message("ko", "no_such_lemma names nothing known: no hypothesis, node, lemma or declared justification word (declare it: CypJustification \"no_such_lemma\" := tactic. or := rules.)"),
    ), status: "ko"),
    step("4", [#"Assume "#hyp($n = 0$)#" "#name("k", label: "4:k")#"."], (
      message("ko", "line 13: a node with no conclusion: it has tags, but no {.claim}"),
      steps((
        step("4.1", [#"We have "#claim($n ≤ 1$)#" by "#just("k", target: "4:k")#" and "#just("lia", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L424")#"."], (), status: "ok"),
      )),
    ), status: "ko"),
    step("5", [#"By "#just("k")#" we have "#claim($n ≤ 8$)#"."], (
      message("ko", "line 15: k is out of scope here"),
    ), status: "ko"),
    step("6", [#"Hence "#claim($n ≤ 5$)#", by "#just("h", target: "statement:h")#" and "#just("lia", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L424")#"."], (), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

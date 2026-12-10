// The proof text length_snoc, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: true)

#title-block("length_snoc", (
  ("require", "From Stdlib Require Import List Lia. Import ListNotations."),
  ("by", "easy | auto | lia"),
))

#proof([#"Let "#var($A : "Type"$)#", "#var($a ∈ A$)#" and "#var($l ∈ "list"\(A\)$)#". We prove "#claim($"length"\(l class("binary", "++") a class("binary", "::") "[]"\) = "S"\("length"\(l\)\)$)#"."], (
  steps((
    step("1", [#"By "#just("induction")#" on "#just("l")#", of type "#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", we prove "#claim($"length"\(l class("binary", "++") a class("binary", "::") "[]"\) = "S"\("length"\(l\)\)$)#":"], (
      steps((
        step("1.1", [#"For the empty "#cited("list", "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#claim($"length"\("[]" class("binary", "++") a class("binary", "::") "[]"\) = "S"\("length"\("[]"\)\)$)#", by computation ("#just("easy", url: "https://github.com/thery/rocq-text/blob/main/cyp/vernac/Cyp.v#L432")#")."], (), status: "ok"),
        step("1.2", [#"Let "#var($x ∈ A$)#" and "#var($l' ∈ "list"\(A\)$)#"; assume "#hyp($"length"\(l' class("binary", "++") a class("binary", "::") "[]"\) = "S"\("length"\(l'\)\)$)#" "#name("IH", label: "1.2:IH")#". We prove "#claim($"length"\(\(x class("binary", "::") l'\) class("binary", "++") a class("binary", "::") "[]"\) = "S"\("length"\(x class("binary", "::") l'\)\)$)#":"], (
          steps((
            step("1.2.1", [#"It is "#claim($"S"\("length"\(l' class("binary", "++") a class("binary", "::") "[]"\)\) = "S"\("S"\("length"\(l'\)\)\)$)#", by "#just("IH", target: "1.2:IH")#"."], (), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),), statuses: (("ok", "proved"), ("ko", "not proved"), ("todo", "left to a Proof block"), ("none", "nothing to check"),))

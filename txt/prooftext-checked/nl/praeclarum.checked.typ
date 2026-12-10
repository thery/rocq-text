// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($x , y , z , t : "Prop"$)#". Stel "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" en "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". We bewijzen "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Terug naar de definitie van "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h1", target: "statement:h1")#", we bewijzen "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Stel "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" en "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". Terug naar de definitie van "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h2", target: "statement:h2")#", we bewijzen "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Stel "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" en "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"Door toepassing van "#just("i", target: "1.1:i")#" op "#just("k", target: "1.1.1:k")#", er geldt "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"Door toepassing van "#just("j", target: "1.1:j")#" op "#just("l", target: "1.1.1:l")#", er geldt "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"Dus volgens de definitie van "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), er geldt "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

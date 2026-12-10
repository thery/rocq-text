// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sint "#var($x , y , z , t : "Prop"$)#". Ponamus "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" et "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". Ostendamus "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Redeuntes ad definitionem "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h1", target: "statement:h1")#", ostendamus "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Ponamus "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" et "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". Redeuntes ad definitionem "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h2", target: "statement:h2")#", ostendamus "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Ponamus "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" et "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"Applicando "#just("i", target: "1.1:i")#" ad "#just("k", target: "1.1.1:k")#", habemus "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"Applicando "#just("j", target: "1.1:j")#" ad "#just("l", target: "1.1.1:l")#", habemus "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"Ergo ex definitione "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), habemus "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),), statuses: (("ok", "probatum"), ("ko", "non probatum"), ("todo", "bloco Proof relictum"), ("none", "nihil probandum"),))

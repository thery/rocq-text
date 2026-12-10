// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "de", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "de"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Seien "#var($x , y , z , t : "Prop"$)#". Angenommen "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" und "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". Wir zeigen "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Zurück zur Definition von "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h1", target: "statement:h1")#", wir zeigen "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Angenommen "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" und "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". Zurück zur Definition von "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h2", target: "statement:h2")#", wir zeigen "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Angenommen "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" und "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"Durch Anwendung von "#just("i", target: "1.1:i")#" auf "#just("k", target: "1.1.1:k")#", es gilt "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"Durch Anwendung von "#just("j", target: "1.1:j")#" auf "#just("l", target: "1.1.1:l")#", es gilt "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"Also nach Definition von "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), es gilt "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "Variable"), ("hyp", "Annahme"), ("claim", "Behauptung"), ("fact", "Tatsache"), ("just", "Begründung"),), statuses: (("ok", "bewiesen"), ("ko", "nicht bewiesen"), ("todo", "einem Proof-Block überlassen"), ("none", "nichts zu prüfen"),))

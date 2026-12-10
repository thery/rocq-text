// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "fr", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "fr"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Soient "#var($x , y , z , t : "Prop"$)#". Supposons "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" et "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". Montrons "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"En revenant à la définition de "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") dans "#just("h1", target: "statement:h1")#", montrons "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Supposons "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" et "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". En revenant à la définition de "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") dans "#just("h2", target: "statement:h2")#", montrons "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Supposons "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" et "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"En appliquant "#just("i", target: "1.1:i")#" à "#just("k", target: "1.1.1:k")#", nous avons "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"En appliquant "#just("j", target: "1.1:j")#" à "#just("l", target: "1.1.1:l")#", nous avons "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"Donc par définition de "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), nous avons "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variable"), ("hyp", "hypothèse"), ("claim", "affirmation"), ("fact", "fait"), ("just", "justification"),), statuses: (("ok", "prouvé"), ("ko", "non prouvé"), ("todo", "laissé à un bloc Proof"), ("none", "rien à vérifier"),))

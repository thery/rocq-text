// The proof text praeclarum, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "it", numbers: true)

#title-block("praeclarum", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.paper."),
  ("lang", "it"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Siano "#var($x , y , z , t : "Prop"$)#". Supponiamo "#hyp($\(x → z\) ∧ \(y → t\)$)#" "#name("h1", label: "statement:h1")#" e "#hyp($x ∧ y$)#" "#name("h2", label: "statement:h2")#". Dimostriamo "#claim($z ∧ t$)#"."], (
  steps((
    step("1", [#"Tornando alla definizione di "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h1", target: "statement:h1")#", dimostriamo "#claim($z ∧ t$)#":"], (
      steps((
        step("1.1", [#"Supponiamo "#hyp($x → z$)#" "#name("i", label: "1.1:i")#" e "#hyp($y → t$)#" "#name("j", label: "1.1:j")#". Tornando alla definizione di "#just("and", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("match")#") in "#just("h2", target: "statement:h2")#", dimostriamo "#claim($z ∧ t$)#":"], (
          steps((
            step("1.1.1", [#"Supponiamo "#hyp($x$)#" "#name("k", label: "1.1.1:k")#" e "#hyp($y$)#" "#name("l", label: "1.1.1:l")#"."], (
              steps((
                step("1.1.1.1", [#"Applicando "#just("i", target: "1.1:i")#" a "#just("k", target: "1.1.1:k")#", abbiamo "#claim($z$)#"."], (), status: "ok"),
                step("1.1.1.2", [#"Applicando "#just("j", target: "1.1:j")#" a "#just("l", target: "1.1.1:l")#", abbiamo "#claim($t$)#"."], (), status: "ok"),
              )),
              paragraph[#"Dunque per definizione di "#cited("and", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#and")#" ("#just("conj", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#conj")#"), abbiamo "#claim($z ∧ t$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabile"), ("hyp", "ipotesi"), ("claim", "affermazione"), ("fact", "fatto"), ("just", "giustificazione"),), statuses: (("ok", "dimostrato"), ("ko", "non dimostrato"), ("todo", "lasciato a un blocco Proof"), ("none", "niente da verificare"),))

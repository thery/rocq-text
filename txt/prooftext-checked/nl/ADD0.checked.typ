// The proof text ADD0, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "nl", numbers: true)

#title-block("ADD0", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.thesis."),
  ("lang", "nl"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Laat "#var($m ∈ ℕ$)#". We bewijzen "#claim($m + 0 = m$)#"."], (
  steps((
    step("1", [#"We bewijzen "#formula($m + 0 = m$)#" met inductie naar "#just("m")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Geval 1 (basis): we bewijzen "#claim($0 + 0 = 0 + 0$)#"."], (
          steps((
            step("1.1.1", [#"Volgens de definitie van "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), er geldt "#claim($0 + 0 = 0 + 0$)#"."], (), status: "ok"),
          )),
        ), status: "ok"),
        step("1.2", [#"Geval 2 (inductief): we bewijzen "#claim($∀ m_(0) ∈ ℕ , m_(0) + 0 = m_(0) → "S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."], (
          steps((
            step("1.2.1", [#"Kies willekeurig "#var($m_(0) ∈ ℕ$)#"; stel volgens de inductiehypothese "#hyp($m_(0) + 0 = m_(0)$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Het element "#formula($ℕ$)#" behoort tot "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.2", [#"Het element "#formula($ℕ$)#" behoort tot "#formula($"Type"$)#"."], (), status: "none"),
                step("1.2.1.3", [#"Het element "#formula($"S"$)#" behoort tot "#formula($ℕ → ℕ$)#"."], (), status: "none"),
                step("1.2.1.4", [#"Het element "#formula($m_(0) + 0$)#" behoort tot "#formula($ℕ$)#"."], (), status: "none"),
                step("1.2.1.5", [#"Volgens "#just("IH", target: "1.2.1:IH")#" er geldt "#claim($m_(0) + 0 = m_(0)$)#"."], (), status: "ok"),
              )),
              paragraph[#"Door toepassing van "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", er geldt "#claim($"S"\(m_(0) + 0\) = "S"\(m_(0)\)$)#"."],
            ), status: "ok"),
          )),
        ), status: "ok"),
      )),
      paragraph[#"Deze gevallen zijn uitputtend, hieruit volgt "#claim($m + 0 = m$)#"."],
    ), status: "ok"),
  )),
), status: "ok")

#legend((("var", "variabele"), ("hyp", "hypothese"), ("claim", "bewering"), ("fact", "feit"), ("just", "rechtvaardiging"),), statuses: (("ok", "bewezen"), ("ko", "niet bewezen"), ("todo", "overgelaten aan een Proof-blok"), ("none", "niets te controleren"),))

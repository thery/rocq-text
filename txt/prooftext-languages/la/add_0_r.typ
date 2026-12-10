// The proof text add_0_r', written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "la", numbers: false)

#title-block("add_0_r'", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations. Require Import ProofText.lemmas."),
  ("lang", "la"),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Sit "#var($n ∈ ℕ$)#". Ostendamus "#claim($n + 0 = n$)#"."], (
  steps((
    step("1", [#"Ostendamus "#formula($n + 0 = n$)#" per inductionem in "#just("n")#" ("#just("nat", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#nat")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Casus 1 (basis): ostendamus "#claim($0 = 0$)#"."], (
          steps((
            step("1.1.1", [#"Ex definitione "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), habemus "#claim($0 = 0$)#"."], ()),
          )),
        )),
        step("1.2", [#"Casus 2 (gradus): ostendamus "#claim($∀ m ∈ ℕ , m + 0 = m → "S"\(m\) + 0 = "S"\(m\)$)#"."], (
          steps((
            step("1.2.1", [#"Eligamus quaelibet "#var($m ∈ ℕ$)#"; ponamus per hypothesim inductionis "#hyp($m + 0 = m$)#" "#name("IH", label: "1.2.1:IH")#"."], (
              steps((
                step("1.2.1.1", [#"Ex definitione "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), habemus "#claim($"S"\(m\) = "S"\(m\)$)#"."], ()),
                step("1.2.1.2", [#"Per "#just("IH", target: "1.2.1:IH")#" habemus "#claim($m + 0 = m$)#"."], ()),
              )),
              paragraph[#"Rescribentes per "#fact($m + 0 = m$)#" a dextra ad sinistram ("#cited("eq_ind_r", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_ind_r")#"), obtinemus "#claim($"S"\(m + 0\) = "S"\(m\)$)#"."],
            )),
          )),
        )),
      )),
      paragraph[#"His casibus exhaustis, unde sequitur "#claim($n + 0 = n$)#"."],
    )),
  )),
))

#legend((("var", "variabilis"), ("hyp", "hypothesis"), ("claim", "propositio"), ("fact", "factum"), ("just", "ratio"),))

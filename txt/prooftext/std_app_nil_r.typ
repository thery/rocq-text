// The proof text app_nil_r, written by textformat (write-typst).
// Its PDF: textformat/pdf.sh, or typst compile --package-path textformat/typst.
#import "@local/textformat:0.1.0": *
#show: proof-text.with(lang: "en", numbers: false)

#title-block("app_nil_r", (
  ("require", "From Stdlib Require Import Arith Lia List Bool. Import ListNotations."),
  ("by", "tauto | congruence | lia | firstorder | auto"),
))

#proof([#"Let "#var($A : "Type"$)#". Let "#var($l ∈ "list"\(A\)$)#". We prove "#claim($l class("binary", "++") "[]" = l$)#"."], (
  steps((
    step("1", [#"We prove "#formula($l class("binary", "++") "[]" = l$)#" by induction on "#just("l")#" ("#just("list", url: "https://rocq-prover.org/corelib/Corelib.Init.Datatypes.html#list")#", "#just("induction")#"):"], (
      steps((
        step("1.1", [#"Case 1 (base): we prove "#claim($"[]" class("binary", "++") "[]" = "[]"$)#"."], (
          steps((
            step("1.1.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($A = A$)#" "#name("H", label: "1.1.1:H")#"."], ()),
            step("1.1.2", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"[]" = "[]"$)#"."], ()),
          )),
        )),
        step("1.2", [#"Case 2 (inductive): we prove "#claim($∀ a ∈ A , ∀ l_(0) ∈ "list"\(A\) , l_(0) class("binary", "++") "[]" = l_(0) → \(a class("binary", "::") l_(0)\) class("binary", "++") "[]" = a class("binary", "::") l_(0)$)#"."], (
          steps((
            step("1.2.1", [#"Let "#var($a ∈ A$)#" and "#var($l_(0) ∈ "list"\(A\)$)#"; assume by induction hypothesis "#hyp($l_(0) class("binary", "++") "[]" = l_(0)$)#" "#name("IHl", label: "1.2.1:IHl")#"."], (
              steps((
                step("1.2.1.1", [#"By "#just("IHl", target: "1.2.1:IHl")#" we have "#claim($l_(0) class("binary", "++") "[]" = l_(0)$)#" "#name("H", label: "1.2.1.1:H")#"."], ()),
                step("1.2.1.2", [#"By application, with "#just("H0", target: "1.2.1.2.1:H0")#", we have "#claim($l_(0) class("binary", "++") "[]" = l_(0) → a class("binary", "::") l_(0) class("binary", "++") "[]" = a class("binary", "::") l_(0)$)#"."], (
                  steps((
                    step("1.2.1.2.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($a = a$)#" "#name("H0", label: "1.2.1.2.1:H0")#"."], ()),
                    step("1.2.1.2.2", [#"We have proved "#claim($a = a → l_(0) class("binary", "++") "[]" = l_(0) → a class("binary", "::") l_(0) class("binary", "++") "[]" = a class("binary", "::") l_(0)$)#"."], (
                      steps((
                        step("1.2.1.2.2.1", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($A = A$)#" "#name("H1", label: "1.2.1.2.2.1:H1")#"."], ()),
                        step("1.2.1.2.2.2", [#"Assume "#hyp($a = a$)#" "#name("H00", label: "1.2.1.2.2.2:H00")#" and "#hyp($l_(0) class("binary", "++") "[]" = l_(0)$)#" "#name("H10", label: "1.2.1.2.2.2:H10")#"."], (
                          steps((
                            step("1.2.1.2.2.2.1", [#"The element "#formula($"list"\(A\)$)#" belongs to "#formula($"Type"$)#"."], ()),
                            step("1.2.1.2.2.2.2", [#"The element "#formula($a class("binary", "::") l_(0) class("binary", "++") "[]"$)#" belongs to "#formula($"list"\(A\)$)#"."], ()),
                            step("1.2.1.2.2.2.3", [#"The element "#formula($a class("binary", "::") l_(0) class("binary", "++") "[]"$)#" belongs to "#formula($"list"\(A\)$)#"."], ()),
                            step("1.2.1.2.2.2.4", [#"The element "#formula($a class("binary", "::") l_(0)$)#" belongs to "#formula($"list"\(A\)$)#"."], ()),
                            step("1.2.1.2.2.2.5", [#"Applying "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", we have "#claim($a class("binary", "::") l_(0) class("binary", "++") "[]" = a class("binary", "::") l_(0) class("binary", "++") "[]"$)#"."], (
                              steps((
                                step("1.2.1.2.2.2.5.1", [#"The element "#formula($"list"\(A\) → "list"\(A\)$)#" belongs to "#formula($"Type"$)#"."], ()),
                                step("1.2.1.2.2.2.5.2", [#"The element "#formula($"list"\(A\)$)#" belongs to "#formula($"Type"$)#"."], ()),
                                step("1.2.1.2.2.2.5.3", [#"The element "#formula($f ↦ f\(l_(0) class("binary", "++") "[]"\)$)#" belongs to "#formula($\("list"\(A\) → "list"\(A\)\) → "list"\(A\)$)#"."], ()),
                                step("1.2.1.2.2.2.5.4", [#"The element "#formula($"cons"\(a\)$)#" belongs to "#formula($"list"\(A\) → "list"\(A\)$)#"."], ()),
                                step("1.2.1.2.2.2.5.5", [#"The element "#formula($"cons"\(a\)$)#" belongs to "#formula($"list"\(A\) → "list"\(A\)$)#"."], ()),
                                step("1.2.1.2.2.2.5.6", [#"By definition of "#cited("eq", "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq")#" ("#just("eq_refl", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_refl")#"), we have "#claim($"cons"\(a\) = "cons"\(a\)$)#"."], ()),
                              )),
                            )),
                            step("1.2.1.2.2.2.6", [#"Applying "#just("f_equal", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#f_equal")#", we have "#claim($a class("binary", "::") l_(0) class("binary", "++") "[]" = a class("binary", "::") l_(0)$)#"."], (
                              steps((
                                step("1.2.1.2.2.2.6.1", [#"The element "#formula($"list"\(A\)$)#" belongs to "#formula($"Type"$)#"."], ()),
                                step("1.2.1.2.2.2.6.2", [#"The element "#formula($"list"\(A\)$)#" belongs to "#formula($"Type"$)#"."], ()),
                                step("1.2.1.2.2.2.6.3", [#"The element "#formula($"cons"\(a\)$)#" belongs to "#formula($"list"\(A\) → "list"\(A\)$)#"."], ()),
                                step("1.2.1.2.2.2.6.4", [#"The element "#formula($l_(0) class("binary", "++") "[]"$)#" belongs to "#formula($"list"\(A\)$)#"."], ()),
                                step("1.2.1.2.2.2.6.5", [#"By "#just("H10", target: "1.2.1.2.2.2:H10")#" we have "#claim($l_(0) class("binary", "++") "[]" = l_(0)$)#"."], ()),
                              )),
                            )),
                          )),
                          paragraph[#"Applying "#just("eq_trans", url: "https://rocq-prover.org/corelib/Corelib.Init.Logic.html#eq_trans")#", we have "#claim($a class("binary", "::") l_(0) class("binary", "++") "[]" = a class("binary", "::") l_(0)$)#"."],
                        )),
                      )),
                    )),
                  )),
                )),
              )),
              paragraph[#"By application, with "#just("H", target: "1.2.1.1:H")#", we have "#claim($a class("binary", "::") l_(0) class("binary", "++") "[]" = a class("binary", "::") l_(0)$)#"."],
            )),
          )),
        )),
      )),
      paragraph[#"These cases being exhaustive, we deduce "#claim($l class("binary", "++") "[]" = l$)#"."],
    )),
  )),
))

#legend((("var", "variable"), ("hyp", "hypothesis"), ("claim", "claim"), ("fact", "fact"), ("just", "justification"),))

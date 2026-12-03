(* The words and the tactic names that the writer puts in a text.
   - The vocabulary (the lexicon, ../lexicon/lang_*.elpi, write-role and
     write-word): each language has a phrase for every use, and the
     phrases of roles are in lower case.
   - The tactics: every name written after *by* or in the header's by
     field (the texts of prooftext-tactic, prooftext-guard-tactic and prooftext-arith-tactic, ExtractText.v) is
     a tactic a proof text may name (../textformat/tactics.elpi), so that
     cyp can run it. *)
From ProofText Require Import ExtractText.

Elpi Query ExtractText lp:{{
  switch-values "lang" Langs,
  std.forall Langs (l\ sigma Bad\ vocab-check l Bad,
    if (Bad = []) (coq.say "vocabulary" l ": ok")
       (coq.error "vocabulary" l ":" Bad))
}}.

Elpi Query ExtractText lp:{{
  std.findall (prooftext-tactic _ _) Ts, std.findall (prooftext-guard-tactic _ _) Gs,
  std.map Ts (t\ n\ sigma L\ t = prooftext-tactic L n) Ns1,
  std.map Gs (g\ n\ sigma L\ g = prooftext-guard-tactic L n) Ns2,
  std.findall (prooftext-arith-tactic _ _) As,
  std.map As (a\ n\ sigma L\ a = prooftext-arith-tactic L n) Ns3,
  std.flatten [Ns1, Ns2, Ns3] Names,
  textformat.unknown-tactics Names Unknown,
  if (Unknown = []) (coq.say "tactic names: ok")
     (coq.error "prooftext names tactics that a proof text may not name:" Unknown)
}}.

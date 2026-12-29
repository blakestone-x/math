# Lean verification of the full two-chain nonnested theorem

[Proof](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](root.log).

24 declarations / 48 standard-only reports. Literal coordinatewise comparability on [3]×[n], finite row closure exact prefix/suffix model, all lower cases and explicit optimal witnesses attaining min(n+2t,2n+ceil(t/2)) for every 1≤t≤n, exact strict/tie threshold, forced extreme row and impossibility of nested minimizing row triples for n≥6. Actual full two-chain theorem, not solely scalar bound. The three-chain [2]²×[n] companion remains prose. No admissions or fresh axioms. Root proof and separate importer exit0 with pinned Lean4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, CHAINCLOSURE_DEPS and LEAN_BIN. Full SHA-256 96d39ee26f9cb36952a0f7333cf7f4f523f22e36bead9a8d9f5f42716762c120.

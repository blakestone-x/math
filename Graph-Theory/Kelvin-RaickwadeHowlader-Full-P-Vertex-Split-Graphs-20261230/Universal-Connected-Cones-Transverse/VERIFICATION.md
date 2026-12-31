# Verification

Two independent nonauthor analytical reviews passed the full theorem, not merely the seed or the forward direction. Neither review relied on finite enumeration. External review and formalization remain pending.

## Independent audit receipts
- Prior-recovery reviewer: verified the ordinary saddle incl. nonzero edge couplings, the incidence-cut diagonal correction, even-arm pruning, contracted-tree compression, prior determinant identity, IFT, and both directions of both universal-vertex criteria. Full analytical PASS.
- Near-term independent reviewer: independently reconstructed the block inverse and diagonal equations, checked every parity and attachment sign, exact compression, determinant, IFT, and ordinary/transverse reverse Schur blocks. Full analytical PASS. No numerical replay claimed by either reviewer.

## Author diagnostic
`checker.js` is a V8-executed BigInt rational checker of the saddle formula and inverse, with an independent exact Gauss–Jordan inverse computation within the checker. It uses deterministic Prüfer trees n=2..20. Results: 228 ordinary tree-cone fixtures; 114 pruned nonpath residual trees checked for full Hadamard-square invertibility; 862 pruned vertices; 25,826 support-pair checks; 55,664 exact matrix-product entries; 873 zero vertices in all constructions. No failed tests. The original cone after adding back edges is justified by the prior analytical IFT, not by those finite inverse computations. Run `node checker.js` for reproduction.

## Prior and scope
- Schubr, edition 2, DOI10.5281/zenodo.25609153, Theorem 2 diagonal IFT and Lemma 5 ordinary single-vertex gluing are prior, explicitly credited.
- Bapat–Sivasubramanian, LAA491 (2016)328–342, Lemma 10 states determinant of the edge-orientation matrix and its relationship with squared tree distance compression, citing their 2013 paper. This is direct prior of the contracted-tree matrix lemma; new contribution is its reduction from saddle inverse squares and pruning that ensures the contracted tree has no degree-two vertices.
- Current exact canonical/source/archive and rolling-90-day plus older checks have located no identical universal-cone result. Priority remains provisional.
- The all-connected-cone theorem is unrestricted in order, nonempty connected graph and tree choice. It does not assert all graphs having ordinary property (P) are transverse or stable under arbitrary edge additions. The universal-vertex decomposition is an equivalence in terms of corresponding component properties, not a classification of all graphs without a universal vertex.

- Arunkumar–Pahari–Samanta, arXiv:2608.10661v1, Theorems 3.2 and 4.2, establish ordinary join and H-join preservation for affirmative factors of order at least three; no overlap with arbitrary connected factor joined to a singleton. Raickwade source revised December 20 (v2), Definition 1.1, EP/weak EP scope and Proposition 1.2(i) are acknowledged.
- Tree-component criterion ordinary P iff perfect matching is prior; no novelty claimed. Rational ordinary saddle explicitly separate from real transverse extension.


Publisher replayed the included exact diagnostic(s) and compiled the six-page manuscript twice; all pages rendered and visually inspected. No new independent mathematical proof is claimed by these replays.

# Verification

- Proof independently reconstructed by two nonauthor reviewers. The exact term-order orientation transitivity, source cap criterion, combinatorial grouping, odd balanced-color triple selection, interval-swap decomposition, forced matchings, sharpness and rank-two matroid scope all passed analytic review.
- Direct source: Higashitani–Saito arXiv:2612.47739v1, submitted 30 December 2026. Lemmas 2.1 and 3.1, Theorem 3.3 and Example 3.2 checked. The membership proof extends to the bipartite case without invoking later full-dimensionality statements. Earlier Higashitani 2411.07812 Theorems 1.1 and 1.2 and Lin–Shen 2508.20364 Theorem 4.4 checked. The result is a constructive sharpening, not a claim to the source monoid or its normality.
- Author exact Python check: 272 color partitions, 3,291,387 interval multisets, 939,186 distinct admissible exponent vectors, degrees 1–5. Atom counts by degree: 2705, 718, 1, 0, 0. For each exponent vector, decomposition is tested by subtracting every admissible lower-degree vector in degrees through half the total; predicted atoms independently constructed from the interval criterion. All passed.
- Independent JavaScript exact check: same 272 partitions, 3,291,387 multisets, 939,186 vectors, 2,960,414 decomposition comparisons, identical atom counts. All passed.
- Second independent analytic review passed; arbitrary-term-order universal degree bound and worst-order sharpness were checked separately. No claim of proof-assistant verification.
- Rolling 90-day and older primary-literature searches did not locate the exact arbitrary-order atom classification. This is provisional priority, not an exhaustive literature certificate. No external reviewer acceptance claimed.


Stitch exact final fidelity PASS; root independent proof and source checks. Root replayed Python checker PASS 272 partitions, 939186 vectors, 3291387 multisets, atom counts 2705/718/1/0/0. Independent JS display adapted from tool text() to console.log for Node; exact replay same counts and 2960414 decomposition comparisons. Compiled and visually inspected five pages. No algorithm change.

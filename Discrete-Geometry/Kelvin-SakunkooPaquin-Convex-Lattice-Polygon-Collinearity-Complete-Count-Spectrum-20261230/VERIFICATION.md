# Verification

Two independent nonauthor analytical reviews passed the complete theorem, including all small cases, both exceptional high-boundary pairs, the width-two and width-three constructions, lattice content under degenerate or collinear endpoints, and the explicit primitive four-to-five vertex augmentation. The proofs use classical results only where explicitly cited.

Exact finite corroboration:

- Author checker `node verify.js` enumerates every (I=3,…,200), (B=6,…,I+8): 20,691 constructed polygons; 41,382 exact gcd/shoelace/Pick comparisons, zero mismatches.
- One independent reviewer separately enumerated the entire bounding rectangular lattice grid of 4,025 collinear and 2,119 noncollinear construction fixtures (6,144 total), 689,065 grid-point tests, using signed-edge membership and determinant tests rather than Pick or gcd to count interior/boundary points. Zero mismatches. Primitive (B=3) noncollinear cases relied on the cited Li–Paquin theorem, not this finite enumeration. These are separate verification methods; neither finite diagnostic is used in the analytic proof.

Primary sources checked directly and credited:

- [Sakunkoo–Sakunkoo–Paquin, arXiv:2608.00889v1, §6](https://arxiv.org/html/2608.00889v1): broader polygon boundary question, of which we answer the numerical collinearity part.
- [Sakunkoo–Sakunkoo–Paquin, arXiv:2612.47070v1, Theorem 1](https://arxiv.org/html/2612.47070v1): current triangle-only classification.
- [Haase–Schicho, arXiv:math/0406224v3](https://arxiv.org/html/math/0406224v3), Lemma 11 and §4.1: exact upper/equality and feasibility; Scott's inequality prior.
- [Li–Paquin, arXiv:2501.15009v1](https://arxiv.org/html/2501.15009v1), Theorems 3.5/4.3: primitive (B=3) exceptions.
- [Paquin–Sumera–Tran, arXiv:2501.18003v1](https://arxiv.org/html/2501.18003v1), Theorem 9: primitive (B=4,5,6) constructions for (I ≥ 3).
- [TruReTuring, December 2026](https://www.trureturing.org/research/sakunkoo-sakunkoo-paquin-2026-b6-collinear/): six-boundary-point triangle case only.

Rolling recent-literature and older equivalent-terminology checks found related polygon classification by Koelman/Castryck, Scott/Haase–Schicho bounds, tropical-curve moduli families, and rational polygon enumeration, without recovering this complete explicit numerical unrestricted spectrum. OEIS A401110 indexed summary cites upper-diagonal enumerations from the older bounds; full entry was not accessible in the search pass. Priority is provisional, expert review pending. No claim of comprehensive database coverage, priority for the source triangle cases, or new Scott/Haase bound.

# Verification

Two nonauthor independent analytical reviews on December 30, 2026 passed all scopes: rank-two ratio construction, all-length chain lower bound, arbitrarily specified local completion threshold, incompatibility with a general nonstationary covariance field, exact rank-one sufficiency, strictly positive variant (without finite/two-prime support), the coprime-multiplicative criterion and Möbius threshold, and the moment and Følner equivalences.

The finite explicit instance uses a Sylvester Hadamard matrix of order 16 and ε = 12/25. The exponents of the 256 distinct ratios range from 0 to 255 in one prime coordinate and from 255 to 0 in the other. Exactly 136 have positive covariance. Every strict chain has lower eigenvalue at least 1/25; the Gram pairing needs 1632/25, exceeding the universal bound 64 by 32/25. The algebraic proof certifies all parameters; no numerical search or computational verification is needed or asserted.

## Source and prior

- The source is MathOverflow 516934, November 16, 2026, directly checked; the source asks the chain implication and concrete Möbius case, with no posted answers at the time of review.
- Grone–Johnson–Sá–Wolkowicz (1984), DOI 10.1016/0024-3795(84)90207-6, is explicit classical prior for chordal matrix completion, not a ratio-consistent prescription on the positive integers.
- Rank-one positive definiteness, Schur products, Bochner's theorem, the positive moment-functional criterion via Hahn–Banach/Riesz, compactness and Følner averaging are classical tools. No novelty claim is made for those mechanisms or for general nonchordal completion failures.
- Rolling recent (October 1–December 30, 2026) and older primary and registry checks did not locate the same ratio-consistent rank-two arbitrary-local-size obstruction. Priority remains provisional.
- No Lean compilation, numerical replay, or external peer review is asserted.


Root independently compiled the final manuscript twice using pdfLaTeX without warnings or overflows and inspected the page renders.

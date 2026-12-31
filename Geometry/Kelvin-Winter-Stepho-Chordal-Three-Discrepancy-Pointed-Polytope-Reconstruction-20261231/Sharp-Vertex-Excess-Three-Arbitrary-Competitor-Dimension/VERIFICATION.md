# Verification

**Scope:** At least one polytope has n≤d+3, where d is its affine dimension; the competing polytope can have any affine dimension. All vertices are labeled in the given graph correspondence and each reference is strictly interior relative to its polytope's affine hull. The theorem forces equal dimensions and equal full Grams. Sharp n=d+4 examples for d≥5 are credited entirely to Stepho. No dimension-four sharpness assertion.

**Proof dependencies:** Winter Thm. 4.7, precisely the interior same labeled face-lattice case. The preceding three-discrepancy result, immutable commit 3752974ea7d33ab66177b7d2b81d567917066d81. Wotzlaw §7.4 Thm. 7.4.2, its E4 join characterization, and the classical d+2 Gale classification. Whitney's planar embedding and Balinski connectivity in dimension three.

**Independent analytic checks:** Three nonauthor reviews independently reconstructed the main case proof, including rank reduction and hemisphere connectivity for the five-label path obstruction, the residual angular branches, Wotzlaw's exact list, Gale support and cross-kernel identities, E1+P3 and both cycles. The stronger arbitrary-competitor extension separately received three independent analytic passes, covering the E4 positive-kernel sign argument and rank-d measured simplex facets with degree-d vertices in the remaining cases. The proof is fully analytic and does not rely on numerical testing.

**Prior scope:** Winter's general conjecture is false by Stepho, 31 Dec 2026, but his explicit counterexample is n=d+4. The Wotzlaw combinatorial classification and Stepho's sharpness examples are not novel here. The new result is the metric consequence, including automatic dimension equality in this range, not a claim of absolute priority, external peer review, or formal proof-assistant verification.

**Reproduction:** Compile paper.tex with a standard pdfLaTeX installation (two passes recommended). Follow the exact case partition and identities; no external numerical certificate is required.


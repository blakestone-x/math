# Verification

Independent nonauthor cold-verification and near-term analytic/computational audits passed the source lock criterion, strict safe cone under perturbations, lower convex hull subdivision with all cluster cells, simplicial-boundary gluing of arbitrary local full triangulations, global flip locking, padding and open general-position claim. Both independently reconstructed the exact Cramer certificate using fraction-free Bareiss elimination.

All three executable checkers were rerun: 36 unique protected simplices, 180 nonzero directional Cramer numerators with minimum absolute numerator 40, and 72 positive/negative support containment certificates. The near-term checker also counts 36 size-two and 36 size-three supports. Run `node checker.js`, `node checker-cold.js`, and `node checker-near-term.js`. These exact small certificates support the general analytical cluster/locking theorem, not finite enumeration of arbitrarily large flip graphs.

Seven-page final source compiled twice and all pages visually inspected. No formalization, external peer review or claim of optimality.

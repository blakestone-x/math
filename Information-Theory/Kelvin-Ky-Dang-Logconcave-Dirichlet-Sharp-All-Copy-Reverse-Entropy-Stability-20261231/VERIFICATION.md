# Verification and scope

**Analytical audit:** PASS. Two independent nonauthor reviewers reconstructed the all-order gamma/KL comparator, strict gamma-decrement concavity and secant bound, sharp corner limit, all-extremizer sequence classification and linear parameter/TV stability. Independent alternate proofs of the two-copy and all-order special-function estimates were obtained.

The manuscript uses the shorter Stirling-free comparison: for all real m>1,S>1, the derivative of Ψ(m,S) in m is (m−1)/m² times the difference of a strictly decreasing trigamma-derived function at m and mS. The same derivative is increasing in S, giving Ψ(m,S)≥Ψ(2,2)>0 for m,S≥2 and c*=log3+γ−5/3. This replaces a separately reviewed signed Stirling/digamma bound of 0.0069 with an exact positive constant. No numerical test or approximation is used to certify the sign.

Checked:
- all gamma shapes at least one, d≥1 and all integer m≥2;
- both coordinate and total normalizations, finite log moments, bounded compact densities, and scale/translation cancellation;
- trigamma integrations by parts, strict concavity, secant inequalities, and endpoint cases S=n or a_i=1;
- sharpness and converse for all extremizing sequences, including varying subordinate concentrations, via dominated convergence of both density and density-log-density;
- linear parameter estimates for sufficiently small deficit, product-gamma L1 shape derivatives and total variation of the scaled Dirichlet density.

Source/prior: direct Ky–Dang arXiv:2612.48466v1 (30 December 2026), Introduction §1.1, scalar Theorem 1.1, affine product Corollary 3.11 and explicitly unresolved multivariate dependence issue. Earlier Abbe/Li attribution, Huang–Slomka–Tkocz–Vritsiou, Bobkov–Madiman, Cover–Zhang, Fu–Li and classical gamma/Dirichlet/KL/trigamma identities are credited. Targeted current and older literature/registry checks located no exact all-parameter/all-order Dirichlet theorem; this is not exhaustive priority certification. The canonical repository was checked for source and semantic overlap.

No computer-assisted proof, Lean compilation, peer review, external acceptance, or unrestricted log-concave conjecture solution is claimed. Optional first-order actual entropy corner expansion is intentionally excluded from this release, pending its own separate review.


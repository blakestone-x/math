# All local bifurcation exponents for centrally symmetric p-torsion

For bounded convex domains in dimensions n≥3 with p-torsion function u and M=max u, we study the condition that (M−u)^((p−1)/p) is convex. The complete set of nonquadratic ball-accumulation exponents is p_j=j(j+n−2)/n, j≥3, in the unrestricted class (allowing constant exponent sequences), and exactly p_{2m}, m≥2, in the centrally symmetric class. Nonballs occur on both sides of every even resonance. The complete local weak/Hausdorff fixed axial and orthogonal two-block symmetry branch classification is proved.

For each p near but unequal to p_{2m}, there are at least floor((n−1)/2) plus one if n and m are both even mutually nonsimilar centrally symmetric nonballs, all smooth and uniformly convex. Their transcritical parameter derivative is exact; Jacobi strict product linearization supplies its sign and a quadratic covariance invariant separates splits.

Credit: [Enache, arXiv:2612.50018v1](https://arxiv.org/abs/2612.50018v1), already establishes spherical reduction, rigidity near p=2, planar classification, and cubic branches; Gasper–Kähler Jacobi linearization, classical recurrences and simple-eigenvalue bifurcation are prior. Gao–Wan's recent all-degree axial method concerns the distinct Gauss-curvature-flow equation. The new target is the local torsion spectrum, symmetric transcritical multiplicity and weak fixed-group classification.

Scope is local around balls, n≥3. Exact uniqueness is within each specified fixed-group profile class, not all centrally symmetric domains; the total count is a lower bound. No uniform side assertion for odd axial branches or balanced odd-m branches, no global rigidity claim.

Diagnostic: run `node checker.js` (Node.js, no packages) to reproduce 720 exact rational Jacobi coefficient checks, 688 positive and 32 parity-zero cubic moments, 4320 orthogonality checks, and 720 recurrence and covariance checks. Finite tests supplement the proof only.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)

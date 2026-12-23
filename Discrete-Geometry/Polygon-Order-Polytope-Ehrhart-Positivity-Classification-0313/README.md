# Complete Ehrhart-positivity classification of polygon face-lattice order polytopes

**Full negative answer to Lundström–Saud Maia Leite Question 6.5, with complete classification. Independent internal audits PASS.** Exactly the polygons with 3–12 sides have strictly positive coefficients. Every n≥13 fails: the linear coefficient is negative for all odd n≥13, and the quadratic coefficient is negative for all even n≥14. The first counterexample has 13 sides, linear coefficient −298495711/35302608. Two exact factorial asymptotics show the scale of the failure. The proof combines an elementary transfer determinant, Bernoulli polynomials and independently reproduced exact arithmetic. It does not give a finite-n sign classification for every higher coefficient. The companion establishes signed factorial asymptotics at every fixed coefficient index and proves that counts of both positive and negative coefficients tend to infinity.

- [Full family classification (PDF)](proof.pdf) · [LaTeX](proof.tex) · [audit](audit-signs.md) · [exact sign checker](checker-signs.js)
- [Minimum n=13 proof (PDF)](minimal-counterexample.pdf) · [LaTeX](minimal-counterexample.tex) · [audit](audit-minimal.md) · [checker](checker-minimal.js) · [replay](replay-minimal.txt)
- [Every fixed coefficient asymptotic (PDF)](all-fixed-indices.pdf) · [LaTeX](all-fixed-indices.tex) · [audit](audit-all-fixed-indices.md)
- [Source Question 6.5, v5](https://arxiv.org/abs/2504.05123v5), European Journal of Combinatorics 133 (2026), 104304.

Priority provisional; no external review or full Lean verification claimed.

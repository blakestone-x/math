# Complete Ehrhart-positivity classification of polygon face-lattice order polytopes

> **Priority correction (December 25, 2026):** the [Omega Institute December 1 public result](https://github.com/the-omega-institute/trureturing/issues/37408#issuecomment-7307293075) already contains the same 13-gon witness −298495711/35302608, minimum-size verification over 3–13 and transfer trace / determinant–Newton computation. Those parts are independent rediscoveries. The distinct candidate extensions are the all-sizes coefficient sign law and fixed-index asymptotics; their priority remains provisional. The mathematical arguments are unchanged. [Earlier public proof](https://the-omega-institute.github.io/trureturing-mdbook/Library/Combinatorics/lundstrom2025crown.html).

> **Follow-up:** [Complete sign classification at every coefficient index](../Polygon-Ehrhart-Full-Coefficient-Signs-0401/README.md) proves the full mod-4 and degree-gap rule suggested by Blake Stone from Claude's experiments. Exactly max(0,n−12) coefficients are negative, all others positive. The earlier results below are retained for their original scope and asymptotics.

**All-size positivity classification and factorial asymptotics. Independent internal audits PASS; the original counterexample was already public.** Exactly the polygons with 3–12 sides have strictly positive coefficients. Every n≥13 fails: the linear coefficient is negative for all odd n≥13, and the quadratic coefficient is negative for all even n≥14. The first counterexample has 13 sides, linear coefficient −298495711/35302608. Two exact factorial asymptotics show the scale of the failure. The proof combines an elementary transfer determinant, Bernoulli polynomials and independently reproduced exact arithmetic. It does not give a finite-n sign classification for every higher coefficient. The companion establishes signed factorial asymptotics at every fixed coefficient index and proves that counts of both positive and negative coefficients tend to infinity.

- [Full family classification (PDF)](proof.pdf) · [LaTeX](proof.tex) · [audit](audit-signs.md) · [exact sign checker](checker-signs.js)
- [Minimum n=13 proof (PDF)](minimal-counterexample.pdf) · [LaTeX](minimal-counterexample.tex) · [audit](audit-minimal.md) · [checker](checker-minimal.js) · [replay](replay-minimal.txt)
- [Every fixed coefficient asymptotic (PDF)](all-fixed-indices.pdf) · [LaTeX](all-fixed-indices.tex) · [audit](audit-all-fixed-indices.md)
- [Source Question 6.5, v5](https://arxiv.org/abs/2504.05123v5), European Journal of Combinatorics 133 (2026), 104304.

Priority provisional; no external review or full Lean verification claimed.

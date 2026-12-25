# Polygon face-lattice order polytopes: full coefficient sign classification

> **Priority correction (December 25, 2026):** the [Omega Institute December 1 public result](https://github.com/the-omega-institute/trureturing/issues/37408#issuecomment-7307293075) already contains the same 13-gon witness −298495711/35302608, minimum-size verification over 3–13 and transfer trace / determinant–Newton computation. Those parts are independent rediscoveries. The distinct candidate extensions are the all-sizes coefficient sign law and fixed-index asymptotics; their priority remains provisional. The mathematical arguments are unchanged. [Earlier public proof](https://the-omega-institute.github.io/trureturing-mdbook/Library/Combinatorics/lundstrom2025crown.html).

For every polygon with \(n\ge3\) sides, its full face-lattice order-polytope Ehrhart polynomial has degree \(2n+2\). No coefficient in that degree range vanishes. A coefficient of positive index \(i\) is negative exactly when \(i\le2n-25\) and:

- \(n\) even: \(i\equiv2,3\pmod4\);
- \(n\) odd: \(i\equiv0,1\pmod4\).

Exactly \(\max(0,n-12)\) coefficients are negative. This is the complete sign pattern suggested by Blake Stone, reporting Claude's experiments for 13–30 sides, and proved uniformly here by a transfer-determinant and Bernoulli gap argument for all sizes. Exact integer arithmetic covers every coefficient from 3 through 120 sides, and a strict analytic domination bound covers all remaining sizes.

- [Proof PDF](proof.pdf) · [LaTeX](proof.tex) · [Exact checker](check.py) · [Replay](replay.txt) · [Independent audit](audit.md) · [Second independent audit](audit-referee.md) · [Independent checker](independent-check.py)
- [Earlier positivity classification and fixed-index asymptotics](../Polygon-Order-Polytope-Ehrhart-Positivity-Classification-0313/README.md)
- [Original paper, Lundström–Saud Maia Leite, Question 6.5](https://arxiv.org/abs/2504.05123v5)

Run `python check.py 120` from this directory, with Python 3 and no extra dependencies. The finite comparisons, small Bernoulli signs and all dominance constants are exact. No external peer review or Lean formalization is claimed; priority remains provisional.

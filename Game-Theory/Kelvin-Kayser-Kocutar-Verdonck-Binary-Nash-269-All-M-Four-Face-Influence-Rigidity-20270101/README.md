# Improved upper bounds on generic binary Nash equilibria by four-face influence rigidity

We prove **μ₅ ≤ 269** for generic five-player binary games, improving the best documented upper bound 271. For every m≥6, the equilibrium count with at most three mixing players satisfies
**L_m ≤ 2^(m−4)[1+(4/3)m(m−1)+4·binom(m,3)].**
Adding the established fully mixed equilibrium bounds on each higher-dimensional face and rounding to odd totals improves the prior all-dimensional upper bound for every m≥6.

New upper bounds for m=5,6,7,8,9,10: **269, 1817, 13355, 108763, 984393, 9859301**. These are upper bounds only; the exact maxima remain unresolved.

The proof credits the three-player configurations and weighted four-player technique of Kayser–Kocutar–Verdonck (arXiv:2612.50105v1), and Bešević's prior 193≤μ₅≤271 and all-m results (Hexagon2612.00508v1). The new ingredients are two incompatibilities on facets of a four-cube: all exact B facets force a C₄ sign-influence graph and unique pure equilibrium; another extremal pattern would require adjacent pure equilibria. Weighted incidence across higher-dimensional four-faces gives the uniform improvement. No game-theoretic applied or exact optimum claim.

- `paper.tex`: complete analytical proof and finite incidence table.
- `checker.js`, `checker-output.txt`: exact finite enumeration of 165 type assignments, two exceptional cases, and 25 comparison checks. Run `node checker.js`.
- `VERIFICATION.md`: verification and prior scope.

No external referee acceptance or guaranteed priority is claimed.
- `paper.pdf`: six-page typeset manuscript.

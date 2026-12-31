# Sharp reverse entropy increments for all log-concave Dirichlet laws

For any d-dimensional simplex Dirichlet law with concentration parameters at least 1 and every fixed integer m≥2, the entropy increment of the sum of m independent identical copies is strictly less than d times the entropy increment of an exponential variable summed m times. The exact supremum is d[h(Gamma(m,1))−1], not attained by finite parameters. In particular m=2 gives dγ, the constant of the Abbe conjecture discussed by Ky–Dang, within this nonproduct family.

Every extremizing sequence is characterized: after permuting coordinates, exactly one concentration tends to infinity and the other d tend to one. The deficit linearly controls inverse dominant concentration, the excess of all other concentrations and total-variation distance from the product exponential in the normalized corner coordinates.

The proof is analytic, combining classical gamma normalization and conditional Jensen/KL with elementary trigamma integral monotonicity. It includes a positive explicit comparator gap using c*=log3+γ−5/3. No computer search is required.

Primary source: [Ky–Dang, arXiv:2612.48466v1](https://arxiv.org/abs/2612.48466), introduction, Theorem 1.1, Corollary 3.11. See paper for the earlier Abbe attribution and reverse entropy literature.

Scope: this is a sharp theorem for the Dirichlet family, not a resolution of the unrestricted multivariate log-concave conjecture, nor a statement for unequal summand weights. Stability constants are not claimed optimal. The proof was independently reconstructed twice; no Lean/formal verification or external acceptance is claimed.


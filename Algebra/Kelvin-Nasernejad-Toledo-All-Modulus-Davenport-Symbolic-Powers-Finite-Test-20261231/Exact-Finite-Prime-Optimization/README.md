# Exact finite-prime optimization of the full-group Davenport bound

For an integer matrix B of rank r≥1, define G_m as its column image modulo m and N_m=ceil((D(G_m)−1)/m), where D denotes the Davenport constant. The minimum across all m≥2 is attained at a prime; it suffices to test 2 and the prime divisors of the largest nonzero Smith invariant.

This is a short structural refinement of the full-group all-modulus normally torsion-free criterion related to [Nasernejad–Toledo, arXiv:2612.01060v1](https://arxiv.org/abs/2612.01060). The original augmented rank-modulo-two criterion, [Montaño–Núñez-Betancourt splitting criterion](https://arxiv.org/abs/1809.02308v2) (Theorem 4.5), and ordinary Smith/Davenport theory including [Olson's p-group formula](https://doi.org/10.1016/0022-314X(69)90021-3) are prior.

At prime moduli the restricted-column zero-sum-free length reaches the full-group bound via basis columns. At composite moduli that argument does not apply; this note does **not** claim the prime reduction for the restricted-column bound. No factorization/ideal-testing polynomial-complexity or absolute-priority claim.

- `main.tex`: complete standalone proof.
- `VERIFICATION.md`: audit and precise scope.

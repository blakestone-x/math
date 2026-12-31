# Compatible strong complete mappings for signed involution pairs on homocyclic two-groups

For H=(Z/2^a)^r and any prescribed involution α, there exists one permutation φ for which φ, φ±id, id±αφ are all bijections exactly if r=0 or r≥2, except elementary rank two with nonidentity involution.

The new case is rank two with exponent ≥4 and nonidentity reduction of α modulo two. Such an involution is conjugate to the coordinate swap. Two explicit binary-digit maps on C4² and C8², and compatible quotient lifting, give a nonlinear construction uniformly for all exponents. No group-linear map can solve this boundary case.

**Sharp contrast:** C4² has a commuting family of eight involutions for which no simultaneous map exists, even though every prescribed signed pair is compatible. Likewise elementary binary groups in every rank d≥2 have an explicit obstructing commuting family (d≥3 has positive individual cases). This distinguishes the binary paired-involution result from the odd abelian all-commuting-involution theorem.

## Verification

- `paper.tex`: exact criterion, nonlinear masks, quotient lift and both contrast theorems.
- Author exact checker: 80 inputs and all 400 output values for both nonlinear masks, including minus swap.
- Independent conjugacy/recursive-lift checker: 820 cases and 2,584,400 output values, all involutions mod4/8/16 and swap lifts through exponent parameter 9.
- C4² analytic obstruction independently audited; direct orbit checker and normalized 180-node exhaustive complementary check.
- Dual nonauthor internal PASS. No Lean formalization, external expert acceptance or absolute priority.

Earlier elementary P2 and linear matrix cases explicitly credited and not counted as new. No arbitrary P4, general nonhomocyclic two-group criterion, or classification of all commuting families is claimed.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)

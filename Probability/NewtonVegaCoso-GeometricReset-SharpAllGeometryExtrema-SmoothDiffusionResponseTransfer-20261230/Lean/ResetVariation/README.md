# Lean: finite tail sign variation and sharp spectral root constructions

Companion to the [manuscript](../../manuscript.pdf).

- `midpoint_spectral_bound` and `off_midpoint_spectral_bound`: exact alternating-sign budgets for finite actual tail functions of the unordered pole sets.
- `off_midpoint_stationary_roots`: for positive arm size m and M ≥ m−1, with a<0, actual finite positive pole sets of these cardinalities yield m ordered distinct roots of the literal response on (0,1).
- `midpoint_stationary_roots`: equal arm size m yields m−1 ordered distinct roots; construction uses a simpler alternating pair at scales 1:2.

- `ResetOdds.off_midpoint_strict_extrema` and `ResetOdds.midpoint_strict_extrema`: the literal finite log-odds response has m or m−1 ordered distinct strict local extrema, respectively, using analytic isolated zeros and Rolle.

This package checks finite sign variation, the literal spectral response roots, and the strict log-odds lower witness. The total-positivity integral variation-diminishing transform and Jacobi/stochastic realization remain in prose.

## Reproduce

Lean 4.30.0-rc1 (714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

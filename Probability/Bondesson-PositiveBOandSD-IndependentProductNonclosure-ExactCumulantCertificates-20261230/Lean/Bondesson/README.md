# Lean: Bondesson positive-product moment obstructions

Companion to the [manuscript](../../manuscript.pdf) and exact rational certificate.

- Finite moment and cumulant recurrences, original asymptotic rational tests, and explicit intensity theta = 1/1,000,000.
- Exact asymptotic Schur-complement pivots and finite-parameter pivot signs.
- Actual nonnegative polynomial and Gram-kernel identities, explicit negative rational quadratic forms, and positive-measure moment obstructions for the BO and SD tests.

The distributional Lévy characterization linking these moment obstructions to the named probability classes, and the smooth-factor approximation, remain prose.

## Reproduce

Lean 4.30.0-rc1 (714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

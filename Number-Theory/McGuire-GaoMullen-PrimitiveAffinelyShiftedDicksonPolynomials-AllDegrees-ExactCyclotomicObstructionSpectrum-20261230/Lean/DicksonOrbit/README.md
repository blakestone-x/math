# Lean: affine Frobenius-cycle arithmetic

Companion to the [primitive affine Dickson polynomial theorem](../../manuscript.pdf).

The package formalizes signed integer geometric sums, elementary prime-power divisibility and odd-prime / 2-adic cases, the gcd identity under admissibility, literal modular affine iteration and return period, residue-system bijectivity, and full Hull–Dobell necessity and sufficiency. It includes uniqueness of the admissible sign for n>2.

The finite-field Dickson polynomial parametrization, character sums, and primitive asymptotic theorem remain prose.

## Reproduce

Lean 4.30.0-rc1 (714601b), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies.

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

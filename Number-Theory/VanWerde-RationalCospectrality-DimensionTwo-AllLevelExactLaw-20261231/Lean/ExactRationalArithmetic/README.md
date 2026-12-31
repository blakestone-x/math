# Van Werde dimension-two rational cospectrality: exact arithmetic

This package proves the literal 2×2 rational orthogonal conjugation
arithmetic in Section 1 of the parent, including the integrality and
parity step. It also checks the exact Gaussian square lattice arithmetic
in Section 2 and the finite exponent-window counting formulas.

* `orthogonal_exact` classifies every orthogonal rational 2×2 matrix
  into the explicit rotation or reflection parameterizations.
* `conjugation` gives the actual symmetric matrix entries, trace and
  transformed real/imaginary traceless coordinates.
* `level_denom`, `level_min` and `rational_unit_level` establish
  existence, minimality and oddness of the least positive common
  denominator. `level_split_prime` proves each prime divisor of the
  level is congruent to 1 mod 4, using the classical finite-field
  nonsquare theorem for −1. `level_one_iff` characterizes the four
  unit-circle rotations of denominator one.
* `actual_integrality_iff` and `exact_all_orthogonal` give an exact
  integer divisibility test by the squared level for the original
  conjugate matrix. The parity of the trace produces no further
  restriction; reflections have the same test via the signed flip.
* `valuation_bounds`, `options_card`, `all_admissible_iff`,
  `eightfold_count` and `eightfold_total` prove the exact signed
  exponent interval and cardinal product formulas for finite exponents.
  `actual_count_with_factorization` and
  `actual_total_with_factorization` explicitly require a bijection
  supplying the classical Gaussian prime-factorization parameterization;
  that bijection is **not** proved here.
* `even_imag_lattice` gives exactly the even-imaginary sublattice in
  integer coordinates for every Gaussian square of odd norm,
  `even_basis_image` gives its integer basis image,
  `even_basis_det` gives determinant 2h², and
  `gaussian_square_minimum` gives squared length ≥h² for every
  nonzero preimage, where h=u²+v².

This does not formalize Gaussian unique factorization, the actual
factorization-to-rotation bijection, geometric lattice error estimates,
the probability/total-variation asymptotics or the n≥3 conjecture.
The source theorem remains scoped to dimension two.

Parent exact pin: blakestone-x/math commit
`ca7e434d802059611cfd5dc8b1e04ff9c3d78680`,
`Number-Theory/VanWerde-RationalCospectrality-DimensionTwo-AllLevelExactLaw-20261231/freeze.md`,
Git blob `0e937ba36582940d7f716f7e7a656b2f1ae6f94e`,
SHA-256 `4c53495afd60fc25bcd4a65c36a5bb054b28db0b8345b6fbbef2cabf12b91aa6`.
The identical source is included in `parent-freeze.md`.

Build using Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2,
and its built package dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks exact source hashes, recompiles every local module
into an empty temporary directory, reproduces the 42 theorem-axiom
reports by a fresh import, and requires only standard Lean axioms.

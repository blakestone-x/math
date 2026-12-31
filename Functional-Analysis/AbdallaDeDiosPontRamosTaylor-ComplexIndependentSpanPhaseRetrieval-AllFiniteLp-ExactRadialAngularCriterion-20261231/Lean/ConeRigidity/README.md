# Complex independent-span phase retrieval: cone rigidity

The actual finite independent-product support theorem
`SPR.source_head_rigidity` in Rigidity.lean takes complex coefficient
pairs z_i, scalar support sets S_i and the literal quad-null condition
for all support selections. Assume the heads are nonzero, each scalar
support contains a nonzero element, each head lies in the real span of
its support differences (the centered-support condition), and at least
one head in every distinct pair has both z_i and I*z_i in that real span.
Then either every coefficient sum lies on one common unit-phase line,
or there are exactly two heads, both nonisotropic, and each scalar
support is contained in a circle of positive fixed radius.
`source_pair_hermitian` proves the mixed-difference/real span argument
upgrades to Hermitian pairwise orthogonality.
`source_two_head_opposite` proves their two quadratic coefficients have
opposite signs. `source_centered_from_zero_barycenter` verifies the
centered-support condition directly for a zero finite affine barycenter.

The tail cone component `source_square_root_tail` proves that support
sets whose independent double sums (plus fixed remainder) lie in the
null cone have a totally isotropic real difference span of dimension at
most two. `source_complex_tail_phase` proves that if this span contains
a nonzero complex line, all real-B-orthogonal vectors lie on the same
unit-phase line. `source_tail_complex_line_with_remainder` applies this
to any centered second support satisfying the mixed null-cone condition.

This is the algebraic support/head rigidity and isotropic-span part of
the parent manuscript. The infinite-dimensional Lp limiting-profile,
measure-theoretic transfer, infinite-divisibility and exclusion of
the no-complex-line tail, and escaped-moment arguments are not formalized.
The theorem does not claim a complete Lean proof of the all-Lp criterion.

Run with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
using MATHLIB_ROOT and LEAN_BIN as described in build.sh. The source
and fresh-import theorem reports must agree and use only standard axioms.

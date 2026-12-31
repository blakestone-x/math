# Hamilton numerical semigroup: exact counterexample arithmetic and polynomial obstruction

Parent source: blakestone-x/math immutable commit
`0869c129db88bf0af8775944a1d92f5f58e4e373`,
`Algebra/Hamilton-Montgomery-NumericalSemigroupEmbeddingDimension-NonprincipalStratum-Counterexample-EffectiveRecognition-20261231/freeze.md`.
Git blob `e87f38d8d952b41d7c58965fe63127c3cbd9b973`;
SHA-256 `37f0f37a52665e27aa4440b3cac134e28051bcb95012adfb02a586795ab38956`.
The identical source is included in parent-freeze.md.

The Lean package proves the explicit semigroup membership and polynomial
obstruction ingredients of Sections 1–3.

* `exact_membership` proves the literal numerical semigroup generated
  by 18,22,99,199 has membership iff n is at least the listed Apéry
  entry in its residue class. Each entry has an explicit nonnegative
  generator representation. The 72 transition inequalities are finite
  kernel decisions, followed by structural induction over all four
  exponents. `exact_conductor` proves c=214. Gap rows and counts check
  203,213, 106/103/42/2, and 253 total. The distinguished normal-form
  coefficient indices in the manuscript are actual gaps.
* `exact_collision` proves the only nonunique monomial weight below
  214 is 198, with exactly the three vectors in
  `exact_198_triples`. The proof uses modular divisibility and
  inequalities rather than a pair-enumeration oracle.
* `monomial_below`, `monomial_leading` and `monomial_next` prove
  literal polynomial coefficients for the first three canonical
  generators with arbitrary higher tails over any field.
  `D1_coeff`, `D2_coeff`, `D1_below`, `D2_below` check the
  exact degree-199 leading-coefficient identities.
* `exact_order199_iff` establishes that some finite linear combination
  of arbitrary monomials in the first three actual canonical
  polynomials has exact order 199 iff L1=11a−2z or L2=9b−2z is
  nonzero. Its proof uses strong induction and the unique collision
  structure to rule out every such combination when both vanish.
* `independentCoordinates` is an explicit invertible linear change
  of the three free coefficients over any characteristic-zero field.
  `stratum_product` and `forbidden_product` identify the proposed
  249-coordinate rank locus and its complement respectively with
  K^247 × (K² minus the origin) and K^247 by explicit inverse maps.
  This is a statement about the **coordinate locus**, not a formal
  identification with the moduli space of subalgebras.
* `origin_not_principal` proves directly that over every algebraically
  closed field no bivariate polynomial has the origin as its entire
  zero locus. The proof uses univariate existence of roots and
  infinitude of roots of all positive-degree coefficient polynomials.
* `canonical_offset` establishes the exact arbitrary-offset
  perturbation formula for a canonical generator power:
  changing its normalized tail by X^ell Q preserves all coefficients
  below w*n+ell, and changes that coefficient by n Q(0).
  `reduction_stability` proves the source's triangular
  lower-offset invariance for an arbitrary finite elimination list
  of lower leading orders and equal subtractor coefficients through
  the target degree.

The full t-adic subalgebra moduli parameterization, the simultaneous
four solved coordinate equations and dimension 249 of that actual
moduli space, Nakayama and analytic generation, and the topological
nonisomorphism are not formalized here. Neither are the general
algorithmic recognition and rank-strata theorems in Sections 4–5.
The finite polynomial order-199 statement and independent-coordinate
nonprincipal obstruction are fully kernel checked.

Build using Lean 4.30.0-rc1 and Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2 with dependencies built:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks exact source hashes, compiles all seven modules into
an empty temporary directory, and independently imports them to replay
57 declaration-axiom reports, allowing only standard Lean axioms.

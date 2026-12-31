# Ramirez–Bennink: power-of-two circuit lattice and exact Möbius generation

Exact parent source: blakestone-x/math immutable commit
`a5563f906d69f1b1c1050f4486ef406e97e340a5`,
`Quantum-Information/RamirezBennink-PauliCircuitLattice-PowerTwo-Mobius-UniversalCorrection-20261231/proof.md`.
Git blob `e23310d3be83e5ae4b361e7b2c4edaa284a444aa`,
SHA-256 `d0e667447b41d42e67ca22f86b9f71cc07bc7c595aef96bf6e705eedf18f0212`.
The exact source is included as parent-proof.md.

This formalization covers the literal integer lattice theorem in
Sections 1–2 of the parent. A binary vector is represented by its finite
support, and the feature vector B has an integer 0 or 1 at each
intersection-parity coordinate. For a finite indexed family of
distinct nonempty supports, with cardinalities at most d:

* `parity_expansion` proves the actual integer powerset expansion
  B(U)=Σ_{T⊆U} row(T), with the empty row zero and each nonempty row
  (-2)^(|T|−1) times the indicator of T⊆S_a.
  `boolean_mobius` is a generic additive-group Boolean-lattice
  inversion proved by powerset insertion induction, and
  `exact_mobius_generator` proves the precise signed inclusion–exclusion
  formula for the actual feature vectors.
* `exact_span` proves equality between the actual integral span of
  all B(U) and the integral span of the positive weighted indicator
  rows 2^(|T|−1)e_T, for exactly the nonempty T contained in some
  support. `supportRows_mem` identifies the finite enumerated rows
  and `supportRows_card_bound` proves the r(2^d−1) row bound.
* `zetaEquiv` is the actual invertible integral incidence transform
  (unimodular basis), proven by ascending/descending support-size
  induction without assuming an integer determinant oracle.
  `scaled_full_lattice` proves every integer vector multiplied by
  2^(d−1) lies in the feature lattice.
* `period_index_dvd` computes the actual additive subgroup-index
  divisibility by 2^((d−1)r), through the surjective coordinate residue
  map to ZMod(2^(d−1))^r. `period_index_power_two` and
  `period_index_positive` prove the exact power-of-two statement and
  finiteness. `quotient_annihilated` establishes the quotient exponent
  bound; `cyclic_factor_divides` and `cyclic_factor_power_two`
  prove every cyclic factor in any product decomposition has order
  dividing 2^(d−1), hence is a power of two. The classical existence
  of Smith normal form is not re-proved; it supplies such a decomposition.
* `downward_diagonal` proves the explicit diagonal normal-form
  presentation for any downward-closed family.
  `downwardQuotientEquiv` is a literal additive equivalence between
  the actual lattice quotient and the product of cyclic groups of
  orders 2^(|S_a|−1), and `downward_index_exact` gives the exact
  power-of-two exponent sum. `allWeights_card` and
  `allWeights_index` specialize to all nonempty subsets of [n] of
  size ≤k for k≤n, proving the binomial cardinal and exponent formulas.
* `sign_character` checks the actual sign eigenvalue coordinates
  (-1)^parity; `difference_eq_double` proves the integral span of
  all differences of sign-eigenvalue vectors is exactly the image of
  the feature lattice under multiplication by 2.
  `difference_index_exact` proves its index is 2^r times the feature
  index and `normalized_index` gives the exact normalized lattice
  index of the conjecture.

The lattice conjecture is checked as an actual subgroup/index
statement, not a finite numerical proxy. The usual identification of
integer lattice covolume with its subgroup index is not separately
formalized. Algorithmic bit complexity, quantum circuit semantics,
Gaussian local limit/Edgeworth analysis and the universal first
probabilistic correction are outside this package's formal scope.

Build using Lean 4.30.0-rc1, Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2 and built dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks exact source hashes, builds all nine modules in an
empty temporary directory and fresh imports them to reproduce
61 declaration-axiom reports, allowing only standard Lean axioms.

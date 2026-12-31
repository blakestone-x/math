# Pure quantum random access codes: actual POVM lower bound, cube packing and coherent omission lemma

## Mathematical scope

The following statements from the integrated source manuscript are
formalized on literal finite types, matrices and complex vectors.

**Universal simultaneous lower bound (source Section 6, Lemma
“Simultaneous lower bound”).** For any finite nonempty bit index type and
finite complex coordinate type, let E_i,F_i be genuine complementary
binary effects: Hermitian, positive semidefinite in the quadratic-form
sense, and E_i+F_i=I. Define separate bias by the expectation of
E_i−F_i, signed by the input bit. If that bias is at least b at every
input and bit, there exists a genuine word POVM on the same space with
every input–bit bias at least b/√n. The precise declarations are
`source_binary_pure_lower` and `source_binary_mixed_lower`. The latter
uses finite probability mixtures of pure vectors (arbitrary finite
ensemble size); positivity and exact normalization of their probabilities
are proved separately in `mixed_probability` and
`mixed_total_probability` when the ensemble weights are nonnegative,
sum to one, and the vectors are unit vectors. No spectral decomposition
theorem identifying all density matrices with such ensembles is invoked.

The source's exact squared Hermitian-unitary measurement and its signed
marginal are independently proved in `source_unitary_squared_exact` and
`source_unitary_povm`. For general complementary effects we use a direct
positive-slack variant, avoiding matrix square roots and any spectral
calculus assumption:

  B_i = E_i−F_i,
  S_y = Σ_i y_i B_i,
  Q_y = [(I+tS_y)^2+t²Σ_i(I−B_i²)]/[2^n(1+nt²)].

The denominator, exact sum of Q_y, and exact signed marginals are proved
in a general noncommutative real algebra. Complex-matrix Hermiticity
and positivity follow from actual quadratic forms. In particular,
I−(E−F)²=4(FEF+EFE) when E+F=I; both terms are positive congruences.
Thus there is no hidden assumption about a contraction or unitary
dilation. The equivalent Euclidean norm-contraction formulation is
proved in `binary_observable_contraction` and
`pure_lower_for_contractions`. The parameter t=1/√n produces the claimed
coefficient. The source credits Rødgaard's prior mixed-state bias-region
result; this lower bound is not represented as a new general theorem.

**Packed main cube (source Section 3).** `source_packed_edges` proves
that 4mk≤2^k suffices for m mutually disjoint edges in each of k coordinate
directions, also disjoint across directions. `source_indexed_main`
gives for every k≥7 an actual injective set of designated words indexed by
(direction, basis label in Fin(2^(⌊k/2⌋−1)), sign), and the two words of
each labelled pair differ in exactly that coordinate.

**Coherent omission (source Section 2, Lemma “Parity cancellation”).**
`source_omission_vector_zero` proves every coefficient in the coherent
normalized parity-weighted omission sum is zero, with actual retained-word
types. `source_omission_unit` proves exact unit norm of each omission
vector.

The full Clifford-eigenbasis pure-state encoding, optimal joint upper
bound, fallback/compression, and sharp asymptotic matching of the new
pure-state upper family are not formalized here. The main source
counterexample theorem and its asymptotic theorem should not be called
fully Lean-proved on the basis of these components alone.

## Modules

- Cube: first/second/third sign moments by literal Boolean-word flips.
- Algebra: noncommutative polynomial and exact normalization/marginals.
- Matrix: finite complex Hermitian and quadratic-form PSD, Gram positivity,
  literal POVM and pure-vector probability/bias identities.
- Source: exact norm contraction and exact squared-unitary source formula.
- Binary: actual binary PSD effects, pure and mixed lower bounds, positive
  probability mixtures and normalization.
- Packing: canonical parallel edges, forbidden-vertex counting and greedy
  disjoint-edge induction with indexed labels.
- Omission: exact retained-word coordinate vectors, unit norm and parity
  cancellation.

## Provenance and replay

Byte-identical source at
`Quantum-Information/LinDeWolf-PureStateQRAC-AllSuccessProbabilities-ParityFlagCancellation-20261231/manuscript.tex`
commit `5df904d174ddcf5e7e1fac9f18f460cf1135bd8f`, blob
`270b3931e9c305d8bb69d16248da2966f7f35242`, SHA-256
`e6c7d5e941efef613bd4c878efc207529c2ca3009725e838d2848e3b79ffa830`.

Use Lean 4.30.0-rc1 and Mathlib commit
`a090f46da78e9af11fee348cd7ee47bf8dd219d2` with built dependencies.
Set `LEAN_BIN` and `MATHLIB_ROOT`, then run `bash build.sh`.
The script checks every source hash, compiles all modules to a fresh
temporary directory, imports the theorems in a separate source file,
compares exact axiom reports, and checks the standard axiom whitelist.

# Near-unanimity threshold boxes: all-bipartition finite hard bound

This package formalizes the source manuscript's complete finite
mathematical lower-bound mechanism for the deterministic group-parity
table model with arbitrary finite shared-randomness mixtures, plus the
uniform singleton upper bound. Inputs are literal finite subsets of
zero positions, parties are an arbitrary finite type, and every
partition is a nonempty proper set and its complement.

## Actual rectangle laws and domination

- Rectangle.lean proves the actual four-corner subset construction and
  the XOR parity obstruction, using the true group restrictions.
- Law.lean proves the expectation identity for actual finite
  pushforwards, pointwise domination by a law and the resulting
  mean-to-worst-case bound, including arbitrary finite mixtures.
- HardLaw.lean constructs the exact normalized hard distribution on
  all finite zero-sets by the uniform fixed-cardinality laws U_m with
  binomial normalizers. It proves the pointwise density principle.
- Moments.lean proves the first and second hypergeometric moments
  directly by finite permutation invariance and double-counting, not
  by assuming them. It derives the required small-mu zero and one
  event probability bounds.
- Conditional.lean proves the four exact small-regime conditioned
  uniform marginal density bounds. Coupling.lean constructs a common
  rectangle law by uniform permutation in the subgroup preserving the
  bipartition. That group's action is transitive on sets with fixed
  cardinality and fixed smaller-group count, and its orbit mass is
  exactly the conditional uniform law. Thus the coupled corners have
  all four desired marginals. This is an alternative sampling route
  to the same marginals as the source. The r=1 count overlap is handled
  by the mathematically disjoint supports.
- LargeCoupling.lean constructs the actual law on dependent triples
  consisting of the conditioned base D and one available element from
  each group. It proves normalization, reduces D/X/Y marginals,
  injectively counts the preimages for X/Y/Z, derives the binomial
  ratios and all four pointwise density constants 2,24,8,96.
  LargeBounds.lean establishes the conditioned-good mass and numerical
  inequalities. Both small and large actual hard-law mean-error lower
  bounds are proved, not simply conditional on supplied densities.
- Regimes.lean combines the scaled pointwise densities, including the
  shared count-level cases, into domination by the same hard law.

## All-bipartition result

AllSplits.lean defines the exact dyadic offsets and count set H.
dyadic_exists proves the source's small-expected-count choice for each
partition, and source_all_bipartitions proves the hard-law lower bound
for every nontrivial split. source_finite_strategy_lower_unconditional
proves the same lower bound for arbitrary finite mixtures of splits
and parity tables, including the trivial negative-weight branch.
source_logarithmic_count proves
|H| ≤ 6 + 2(log2 n - log2 z) using integer logarithms, z=d+1.
source_uniform_singleton_strategy proves the actual singleton omission
upper bound z/n for every input.

LogBound.lean proves source_real_finite_bound: for eta=z/n and
32z≤n, every finite mixture of deterministic group parity tables has
an input with error at least

eta * [1 - (800 + 200/log 2) * eta * (1 + log(1/eta))].

The uniform singleton upper bound is eta, and the complementary
threshold identity is source_complement_threshold. Thus the mathematical
finite bound underlying the manuscript's sharp near-endpoint
asymptotic is formalized. The abstract stochastic no-signalling
resource/physical output distribution equivalence and an explicit
topological limit theorem remain outside the formal model; they are
not claimed as Lean-verified.

## Reproduction

Use Lean 4.30.0-rc1 and Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2 with imported dependencies built.
Set LEAN_BIN and MATHLIB_ROOT, run ./build.sh. It verifies source hashes,
compiles all modules into a fresh temporary olean path, and compares
all axiom reports to a separate fresh import. Only standard axioms
propext, Classical.choice and Quot.sound are allowed; no native_decide
or custom axioms.

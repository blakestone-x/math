# Exact finite incidence and structural separation for Erdős 783

Pinned source: [All asymptotic extremizers of Erdős's small-budget coprime sieve](https://github.com/blakestone-x/math/blob/c080485bd01304b3a5595f474220e5bb43e7a17c/Number-Theory/ErdosTaoChojecki-CoprimeSieve-ExactSmallBudgetExtremizerClassification-SharpStability-20270101/paper.md), Git blob 023efa7558d789ebfbabb76924ac87347ef0cb24.

The formal definitions are literal finite sets of natural-number moduli, the uniform sample 1,…,N, actual active divisibility subsets, exact binomial factorial moments and uncovered fraction. All quantities are real-valued exact finite sums rather than floating-point approximations. Pairwise coprimality is explicit.

- `SieveMoments.lean`: exact intersection floor counts, moment expansion, generalized subset-extension identity, Bonferroni and relative third-to-second incidence bound, exact deficit decomposition, and unconditional displayed (6) for every budget C<3.
- `PairMass.lean`: unconditional product-restricted harmonic pair bound (7), finite square identity and concentration (8).
- `FiniteStructure.lean`: literal small moduli, large primes, large composites, their mass partition, selected-anchor overlap bound (10) and finite separation.
- `ExactDichotomy.lean`: concentration of the anchor, existence of an exact positive reciprocal gap, and finite exact structural dichotomy under explicit tail-mass and smallness estimates. If its singleton branch occurs then the modulus set is literally a singleton with reciprocal exactly C; this excludes the branch under strict budget.
- `CompositeCount.lean`: unconditional least-prime-factor injection into primes not exceeding sqrt(N), and exact harmonic composite-mass upper bound by their number divided by sqrt(N).

Scope: the finite theorem core of Sections 2–3 is formalized, including the exact singleton conclusion conditional only on the displayed tail estimates/smallness hypotheses. The analytic Chebyshev/Mertens prime bounds, passage to asymptotic estimates, profile realization and asymptotic sharpness in Sections 4–5 are not asserted as Lean theorems in this package.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The pinned Mathlib commit is a090f46da78e9af11fee348cd7ee47bf8dd219d2 and Lean 4.30.0-rc1. The script compiles modules into a fresh temporary directory, reimports them independently, compares 42 source and 42 fresh-import axiom reports, and permits only standard axioms.

# Erdős 783: the quantitative small-budget classification and exact finite overlap

Pinned primary source: [All asymptotic extremizers of Erdős's small-budget coprime sieve](https://github.com/blakestone-x/math/blob/c080485bd01304b3a5595f474220e5bb43e7a17c/Number-Theory/ErdosTaoChojecki-CoprimeSieve-ExactSmallBudgetExtremizerClassification-SharpStability-20270101/paper.md), Git blob 023efa7558d789ebfbabb76924ac87347ef0cb24.

This package extends the five unchanged exact finite modules. Every original declaration remains byte-identical. Literal `Admissible A N C` means natural-number moduli in [2,N], pairwise coprimality and harmonic sum at most C. `deficit` is the actual uncovered proportion minus 1-C. `primeTail` is the subset of A of primes p with p²>N.

**Unconditional main theorem:** `Erdos783.small_budget_theorem1`, for each 0<C≤log 2, gives K,δ>0 and N₀ uniform over all admissible A and N≥N₀. Either both harmonic mass outside the prime tail and C minus its mass are bounded by K(√D+1/log N), with the latter nonnegative, or D<δ and A={a} exactly, with a≥2 and 1/a=C. `strict_small_budget_theorem1` excludes the singleton branch under strict inequality. This proves the main dichotomy of manuscript Theorem 1, with the stronger exact singleton conclusion and no unproved prime-count hypothesis.

**Unconditional asymptotic classification:** `asymptotic_classification` proves that the actual deficits tend to zero iff `classificationError` tends to zero. This error is zero on the exact reciprocal-budget singleton branch and otherwise C minus the harmonic prime-tail mass. Under the budget, the omitted mass is bounded by this same error; thus this is the exact eventual two-branch criterion in Theorem 2, including alternating branches. The converse uses the literal disjoint large-prime sieve, floor errors and Chebyshev's bound.

The original finite modules verify (5)–(8), (10), distinct least-prime-factor injection and composite mass. `UniformSmallBudget` establishes the analytic reduction using the precise tail bounds required; `ChebyshevInput` proves those bounds unconditionally using Mathlib's `Chebyshev.eventually_primeCounting_le`, with a two-band split at N/√log N for the unbounded anchors and the distinct-minFac injection for all coprime elements. This avoids an additional external partial-summation theorem.

`CriticalOverlap` proves the exact triple-free overlap reduction, explicit floor error, critical pair-mass lower inequality (26) of the [quadratic-stability companion](https://github.com/blakestone-x/math/blob/02dac994fabd092d14e15b6a0922fa83af3e0e8a/Number-Theory/ErdosTaoChojecki-CoprimeSieve-ExactQuadraticStabilityConstant-AllBudgetPhase-20270101/paper.md), and exact isolated-band pair-incidence identity for the sharpness construction.

`CriticalTail` proves the critical budget cannot be the reciprocal of any integer ≥2. Its full-tail symmetric-difference estimate (3) takes only the explicit Mertens upper tail estimate as an input; that classical estimate is not independently formalized here.

Scope boundary: the asymptotic weak-measure profile realization and sharpness constructions still use the classical Mertens estimate and are not claimed as Lean-checked here. Neither the Dickman function local stability coefficient for all budgets nor the literal finite-cutoff optimizer is asserted by this Lean package.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The build checks all 78 declarations directly and again from a fresh independent import, comparing reports and permitting only standard axioms.

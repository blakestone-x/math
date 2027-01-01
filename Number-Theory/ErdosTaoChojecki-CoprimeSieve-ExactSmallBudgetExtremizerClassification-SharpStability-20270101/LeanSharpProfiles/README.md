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


## Sharpness and profile continuation (22 new declarations)

All 78 declarations in the first ten modules are unchanged, with exact source baseline published at [commit 9b361ebbeab03f0a3d55400b228972aedf997139](https://github.com/blakestone-x/math/tree/9b361ebbeab03f0a3d55400b228972aedf997139/Number-Theory/ErdosTaoChojecki-CoprimeSieve-ExactSmallBudgetExtremizerClassification-SharpStability-20270101/LeanCompleteClassification), manifest SHA256 e8ca9357cc96b6cac6228b37d60ff2acebb95a7f98f5287d3e2e8e71da797560.

- `GreedySelection`: actual finite harmonic subset choice with one-atom error, strict budget trim, simultaneous finite profile selection.
- `SharpnessLimit`: exact two-sided factorial-moment floor sandwich, exact deficit squeeze and true limiting deficit under explicit mass convergence and negligible diagonal/cardinality.
- `PrimeBands`: literal prime selections in power intervals, exact product exclusion of all triples and cross-band pairs, Chebyshev counting error tends zero, exact diagonal error tends zero. `sharpness_theorem3_from_mertens` gives a strictly admissible A_N realizing D→s²/2 and harmonic mass outside the prime tail→s for all 0<s<C≤log2 and s<log(3/2), using only fixed-band Mertens convergence `FixedPrimeBandMertens`. This is the actual main sharpness construction and limits of manuscript Theorem 3.
- `Profiles`: every specified **finite** collection of disjoint logarithmic intervals inside [1/2,1] with target masses 0≤t_i≤log(u_i/l_i) and total C>0 is realized by a strictly admissible prime-tail sequence that saturates the budget asymptotically, and each actual interval intersection has harmonic mass converging to t_i. Only fixed-band Mertens convergence is assumed. The final trimming step preserves all cell limits.

These results extend the earlier scope: the profile construction is kernel-checked for any fixed finite collection of cells; the diagonal limit over refining partitions and full weak-measure characterization remain prose. Mertens convergence is an explicit classical hypothesis rather than a new axiom or a claim that it was formalized here. The original Theorem 1 and extremizer classification remain unconditional. Build now checks 100 source declarations and 100 matching fresh-import reports.

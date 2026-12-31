# Carpenter–Samuels Fibonacci exceptional-point LP (Lean)

This module proves the real finite linear-programming conjecture in Carpenter–Samuels arXiv:2111.01002v1, §3 Conjecture 3.1. The proof uses the Fibonacci costs, the exact strict ordering of their crossings, and strict convexity of the normalized dual curve. The source uses indices j=1,...,N; the module shifts j=k+1, so `A k=fib(k+1)`, `B k=fib k`, and the vectors have indices `Fin (n+1)`, where n=N−1.

## Exact formal theorem

`finite_LP_conjecture` states that for every n there is a sequence s(k) of exact zeros of the real Fibonacci differences `delta`, strictly decreasing in k, with the following property. For every k<n and every real t>s(k) with t<s(k−1) when k>0, the nonnegative adjacent vector `adjacent n k` is feasible and is the unique minimizer of the real-power objective on the actual finite real feasible set `feasible n z`. Feasibility is exactly the two Fibonacci-coordinate equalities, with each coefficient nonnegative. The minimizer has coefficients fib(n−k−1) and fib(n−k) at k,k+1 (zero elsewhere). All adjacent vectors indexed by k<n are pairwise distinct. The theorem is stronger than minimization just over the source's finite subset of candidate factorizations.

`crossing_exists_unique` proves each scalar root exists uniquely among all reals, not merely hypothetically. `crossing_sign` proves it is greater than 1 and establishes both strict sign sides; `crossings_strictAnti` proves the strictly decreasing sequence; `interval_choices` constructs simultaneous admissible interior t values.

The actual proof checks every Fibonacci recurrence, both parity gap inequalities for t≥1, and all normalized sample coordinates. `curve_strict_convex` is a calculus-free proof of the strict convexity of x^(−b)(1+ax)^(2b+1) for a,b>0, by a perspective identity and two Jensen inequalities for real powers. `dual_positive` proves the strict residual off the two consecutive supported indices, including both backward and forward directions. `dual_exists`, `adjacent_unique`, and `unique_optimum` establish actual dual existence, coefficient uniqueness, and full finite LP optimality.

The prime-ratio approximation theorem in the source (Theorem 1.4) is the previously established mathematical bridge from this LP conjecture to unbounded exceptional points of metric Mahler measures (Conjecture 1.3). That bridge, the prime-existence conclusion and the broader all-compatible-realizations companion are outside this Lean module; see the accompanying mathematical paper for those statements.

## Clean reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Build Mathlib normally or use its exact official cache.

```sh
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean ./build.sh
```

The builder checks source hashes, compiles the source into a fresh temporary directory, and checks an independent import-only module. It compares all 85 axiom reports and rejects errors and warnings. 

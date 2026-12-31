# Verification

The exact source is Weiss's MathOverflow 519774, a simple unweighted graph collision question. The classical uniform cycle law and first-step difference are credited to Lovász–Winkler (1993) and Buchanan–Horn–Rombach (arXiv:2209.08079v2). Earlier fixed cycle-support reconstruction and local complete-support inverse results are explicitly credited.

Two separate analytical reviews verified the full signed analytic extension at an irreducible sparse cycle, differentiation of the visited-set killed-chain series, exact crossing coefficients and row sums, connectivity and feasible-cone nonnegative contradiction, cycle-support Fourier ramp injectivity, compact cone linear lower bound, weighted moment polynomial filtration and parity, exact integral eigenvalues, and the converse construction of the one-dimensional signed circulant kernel at the exceptional orders.

## Exact diagnostics

- Author crossing checker: n = 4 through 10, primes 1009 and 1013, each 10,640 crossing derivative coefficient comparisons and 598,060 differentiated absorbing-subset contributions. Both PASS.
- Independent polynomial checker: n = 4 through 40, exact rational finite differences, 9,139 checks PASS, exceptional orders 10, 21, 36 in range.

The finite diagnostics supplement the general analytic proofs. No arbitrary signed Jacobian invertibility assertion at other orders, no global uniform uniqueness, no unweighted collision result, no external peer review or proof-assistant formalization.

Root executed both raw diagnostics from the final packet: author modular comparisons PASS for each prime, independent exact checker PASS 37 sizes / 9,139 differences.

Root compiled final LaTeX twice and visually reviewed all 5 pages. PDF SHA256 `f84b5a96e99cd685a758e581fabf6c4144cc930f7c46aa5d38848fbc50e82d30`.

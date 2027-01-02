# Verification record

## Proof gates

- Exact frozen main theorem note: 15,176 bytes, independently reconstructed and passed by Entropic and root. Both checked the concave squared-phase Jensen inequality, its strict zero set, Lévy–Khintchine integrability, sign average cancellation, fixed known-marginal lattice avoidance, Gaussian rank and lower witnesses, and the all-large-dimensional Bernoulli pair-count/Vandermonde proof.
- An explicitly approved refinement added Walsh sign rank completion without new marginal magnitudes and the lower bound on the number of marginal magnitudes for fixed universal lists; the expanded note is 17,295 bytes. Root independently confirmed Walsh completion; the total-value lower uses a separate compound Poisson indistinguishability construction with one coordinate's commensurable phases.
- Separate 3,733-byte covering-array theorem proof received two independent full cold passes (Jordan and Binary), including the Chernoff label count, pairwise binary coverage, GF(2) full-rank matching subsequences, nonzero determinant specialization, covariance rank and exact joint/marginal budget counts. Binary's independent frozen audit is 4,956 bytes. The final integrated paper includes this theorem separately from the r+3 joint-only list: for d≥4096, total count is bounded by r+2d+1 and r+2d+⌈16 ln d⌉, with no claim of exact optimality or efficient query construction.
- Final integrated TeX 30,216 bytes staged for separate fidelity review; no claim here that final review or LaTeX compilation has already run. No Lean formalization.

## Exact arithmetic diagnostic

Run the companion JavaScript checker with a standard ECMAScript runtime (e.g., Node.js). It was executed directly in the available JavaScript runtime and returned:

    {"cases":127,"largeCases":96,"maxTries":1,"exactUnionAt32":true}

This tests integer pair counts and the character-rank formula for d=2,...,128, with a deterministic seeded label selection for d≥33 (96 dimensions), and the exact base inequality at t=32 used in the all-dimensional probabilistic existence argument. It is a finite arithmetic check, not a numerical validation of the trigonometric inequality, infinite-dimensional probability, algebraic transcendence, or an exhaustive search over all label sets. The proof itself is analytic. The diagnostic does not test the additional d≥4096 covering-array existence theorem, whose probability and determinant arguments were checked independently.

## Primary and prior-art checks

- Primary source directly read: Boguslavskaya, arXiv:2612.50788v1, §4 Theorems 4.1, 4.3, 4.4 (six bivariate fixed comparisons, known marginal two comparisons, complete sign-paired and Cartesian designs). Its sign-sum identity and exact scalar minima are not new claims.
- Classical pairwise/mutual independence in the infinitely divisible class is acknowledged: Sclove 1983, DOI 10.1524/strm.1983.1.3.305. The structural diagonal-Gaussian/axial-jump characterization follows directly from classical Lévy–Khintchine uniqueness. General Fourier testing procedures for arbitrary laws differ from the exact finite comparison oracle.
- Targeted rolling 90-day and older searches on this exact source, multivariate infinitely divisible mutual independence finite frequency comparisons, and Hadamard/orthogonal-sign designs did not locate the same theorem. Search is bounded; no certification of priority.
- Repository nonduplication: actual canonical main at 85902d1b3c5aec18f08ebd9cec93631228d6bb5e. The current Kelvin index, archives 001–300 and 301–900, coordination, backlog, general catalog, and complete Probability top directory (1,561 entries) were directly inspected. Existing #1262 is independence of TWO VECTOR BLOCKS, not mutual independence of all scalar coordinates using full-vector comparisons. Its fixed marginal cancellation and rank prior are credited. The recursive Probability query exceeded tool response limits; the exact top directory and relevant known predecessor were read rather than claiming a complete recursive search.
- Fresh main recheck at b6ad629dcf9e3368c73d3cb26cf1cbcd7621b2c0: Probability top directory still 1,561 entries, only existing #1262 matched. Its README was read at this immutable latest pin; nested companions address adaptive scalar/moving-frequency tests, not the new multiway theorem. A final pre-publication current-head gate remains prudent.

Internal mathematical audits establish proof correctness subject to the stated hypotheses. They are not external peer review. No claim of finite-sample performance, numerical precision, exact unrestricted universal optimum for d≥3, exact total-value optimum, efficient covering-array construction or randomized lower bound.

# Verification

**Status:** Complete analytic proof, two independent nonauthor analytic reviews passed. Both checked the even- and odd-order residual-degree constructions, high-low edge bound, strict base and residual cut comparisons (including the square-of-cycle cases), exact singleton shock counts, degree sum and all parity boundaries. No numerical or formal proof-assistant dependence.

Primary source Romero arXiv:2612.20479v1 Sections 2–5, including the source conjecture on almost regularity. Prior exact edge-isoperimetric theorem: Vasilev arXiv:2601.06912v1 Theorem 1 and published DOI10.55630/mem.2026.55.078-084. The graph isoperimetric result is not claimed as new. The source-specific literature and registry checks and exact canonical comparisons found no matching adjacent-shock theorem in the checked material; historical priority remains provisional.

The audited scope is odd floor of average degree at least five, sufficiently near-one pointwise necessity, no uniform-optimum existence and no floor-three claim. No unaudited extension is included.

## Independent exact diagnostics

The flagship reviewer independently rebuilt the constructions for every feasible noncomplete odd-floor case with k≥3, n=7 through 16: 185 graph fixtures and 4,538,552 nonsingleton proper subsets, all exact degree and cross-cap checks passed, minimum strict cut slack 2. A further exact enumeration in k=3 fixtures through n=9 tested 692,663 three-shock subsets over 89 stars; every predicted count matched. This was an actual V8 JavaScript run, not a claimed external Node run. The checker and recorded output are supplementary (`independent-checker.js`, `independent-output.json`); the mathematical proof is independent of them.

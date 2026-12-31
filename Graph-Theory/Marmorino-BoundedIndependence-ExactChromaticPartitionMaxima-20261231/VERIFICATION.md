# Research record

## Mathematical check

Two independent proof reconstructions completed: the maximum-independent-set neighborhood inequality, exact unordered extension count, elementary symmetric smoothing, coefficientwise balancing, all-order induction, and uniqueness for every nontrivial feasible coefficient. The full equality addendum was independently rechecked, including the small-order exceptional cases and strict clique splitting argument preserving a selected pair. No numerical approximations are used.

Source formulation: Phillip Marmorino, 2024 GRWC proposal, pp. 1–2, Conjectures 2.1 and 2.2, direct public PDF fetched 2026-12-31 UTC from the [GRWC problem garden](https://www.combinatoricsworkshop.org/problem-garden). PDF SHA256: 7fe251ee69f84760ce34aaea5f84c20b804353e299ce96d26930d3c7e4513d69. It explicitly reports the independence-two coefficient proof and small-order computational checks; these are credited in the manuscript. The literal unqualified chromatic uniqueness assertion needs the feasibility qualification.

The proof covers independence number at most r, all orders, all partition coefficients and palettes. It does not claim pointwise optimality for each prescribed block-size distribution or unrelated homomorphism targets.

## Exact independent diagnostic

```
python3 check.py
PASS graphs=33868 graph_r_pairs=135131 partition_coefficients=942114 color_counts=1077245
```

Enumerates every labelled finite simple graph of order 0–6 and all integer independence bounds from its actual maximum to its order. The coefficient vectors are computed by subset recursion on the block containing the least vertex, not by the proof's neighborhood argument. Also checks isomorphism to the balanced union by verifying connected cliques and balanced orders, and tests integer palettes through n+1.

## Literature and priority screening (2026-12-31 UTC)

Primary source read in full from public PDF. Targeted searches: exact author/title, Zykov/complement Turan maximizing proper colorings with bounded independence number, chromatic polynomial with prescribed independence number, clique partition extrema, generalized Turan counts/matchings. Checked earlier fixed-chromatic-number extremal colorings work (different constraint), Galvin regular-graph estimates (different scope), Zykov independent counts (different objective), and generalized Turan clique-count statements (different objectives). The source's independence-two proof, Zykov, and Turan are expressly credited.

Current own repository: exact Marmorino query gives unrelated tree-homomorphism files only. WRS raw current catalog 14,045 records: exact author/title/phrase searches no matching resolution. AIRR raw current catalog 5,012 records: one Marmorino hit ARR-2026-53ETY5Z3K68CT8VZ concerns weighted tree colorings/minima, not this bounded-independence theorem. Historical and recent focused source check found no equivalent complete theorem; priority remains subject to further literature and expert assessment.

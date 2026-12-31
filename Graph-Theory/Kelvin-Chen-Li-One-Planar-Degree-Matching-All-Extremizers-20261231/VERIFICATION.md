# Verification

The proof uses the established sharp edge bound of Chen–Li, arXiv:2612.48308v1 Theorem 1.3, and its local/construction consequences. It does not claim an independent replay of the paper's computational exclusions.

Independent analytic review covered the full barrier equality architecture, all modular costs, impossibility of even components, edge-deficit identity, connected cutoffs, exact bridge constructions, and the explicit 15-vertex 6-regular disk splice. A separate second independent analytical review also passed all theorem statements and constructions. The release independently reran both checkers with matching counts and exit code 0. The final publication must retain the distinction between a connected graph attaining the unrestricted bound and the exact extremal function restricted to connected graphs.

Exact author checker `node author_checker.js`: all 33,867 labeled graphs on 1–6 vertices, all subgraphs of 1-planar K6; 213,076 compatible degree-cap cases, 596 equality cases, 13,348,619 candidate barrier subset trials. Exact matching-number subset recursion and structural predicate agreed throughout. Also 18,000 max-plus arithmetic comparisons for degrees 2–7 and matching caps 1–3000.

Independent checker `node independent_checker.js`: 4,800 comparisons rebuilding local edge cap, max-plus recurrences with forbidden entries, and even-component costs. All passed. These counts are corroboration, not the proof of unrestricted claims.

Direct source and prior checks: Chen–Li Theorems 1.1–1.3, Corollary 2.1, Lemma 3.1 and explicit blocks; Balachandran–Khare arXiv:math/0611842 and journal 2009 general graph uniqueness cases; Yang–Lu–Zhang DOI 10.1016/j.disc.2026.115019 (publisher abstract, connected unrestricted graph maximum). Recent and older targeted searches did not identify this exact all-equality 1-planar structure or connected attainment cutoff. This is not a definitive first-priority assertion. No external mathematical review yet.

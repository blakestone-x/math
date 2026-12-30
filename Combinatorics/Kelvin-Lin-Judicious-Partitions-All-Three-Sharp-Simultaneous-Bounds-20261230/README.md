# All three sharp judicious partition bounds can be attained simultaneously

For every finite simple graph with m edges and every integer k ≥ 2, there is one k-partition with largest internal edge count M, total internal edge count S, and Φ = kM+S satisfying
**M ≤ f_k(m), S ≤ b_k(m), Φ ≤ 2m/k.**
Here f_k,b_k are the sharp functions defined in the manuscript. In particular, all three bounds hold for the same partition, including the parity-dependent correction in the total-edge bound.

This answers the explicit concluding question in Section 5.2 of [Yindong Lin's December 2026 preprint](https://arxiv.org/abs/2612.46745). Lin's Theorems 1.1 and 1.2 provide separate witness partitions for the first two bounds and the first and third bounds, respectively. The source already settles Bollobás–Scott Problem 4; this paper establishes their simultaneous attainment and uses Lin's theorems and structural lemmas as essential inputs.

The key refinement selects one of two positive low-degree vertices of a largest maximum-cut part to preserve at least half of the integer boundary slack. A separate strict-capacity deletion estimate retains the sharp total in the other branch, including the clique exception.

- **Proof:** [TeX](manuscript.tex), [compiled proof](manuscript.pdf); analytic, all finite simple graphs and k ≥ 2.
- **Diagnostics:** `checker.py` (Python/SymPy) and `independent-checker.js` (Node.js) check algebra and the new low-degree lemma in exact arithmetic. Neither is needed for the theorem.
- **Review:** `VERIFICATION.md` records three independent analytic audits and exact diagnostic counts.

The individual constants are already sharp in the source; no new individual constant, partition uniqueness, formalization, or external peer-review claim is made.

**Algorithmic follow-on:** [Deterministic polynomial-time construction of all three sharp guarantees](Deterministic-Polynomial-Algorithm/README.md), without globally optimizing Max-Cut. Independent analytic audits; no empirical runtime claim.

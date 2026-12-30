# Verification

## Analytic proof and independent reviews

- Author derives the universal upper bound from arbitrary connected contraction partitions, not just contraction of the original basis. The proof covers pure, mixed and unmarked quotient blocks, with the survivor-repair estimate controlled by exact Boolean-OR fiber counts.
- Cold independent reviewer reconstructed both branches and every equality example, including (k=1), singleton output, complete-minus-edge twin classes and exact feasible ranges. The reviewer independently verified the whole starting graph is already Hernando–Mora–Pelayo–Seara–Wood (2010) at (D=2).
- Flagship independent reviewer reconstructed the upper bound and universal extremizer, independently verified the same primary-source priority, and checked all degenerate cases. Both reviews returned full analytic PASS.

The exact source is [Benakli–Kingan–Martinez arXiv:2612.06504v1](https://arxiv.org/html/2612.06504v1), Sections 4.6 and 5.2–5.5, especially Theorem 5.8. It establishes exponential increase but does not give this exact universal profile. [Hernando–Mora–Pelayo–Seara–Wood, arXiv:0705.0938](https://arxiv.org/pdf/0705.0938), Section 3, Theorem 3.1, Lemma 3.2, provides the exact initial extremizing graph, not merely the classical order bound. Its (D=2) specialization has (A=B=1), (Q=\{1,2\}^k), (P_i) equal to zero at coordinate (i) and one elsewhere; coordinate difference at most one defines adjacency. Its older attribution of the order bound is respected. Current exact and semantic repository overlap checks and targeted recent/older literature searches found no matching contraction profile. Novelty remains provisional.

## Reproduction

Run independently:

```sh
python3 author-checker.py
python3 cold-independent-checker.py
node independent-checker.js
```

The first two scripts were actually run under Python 3. The third was run in V8 (not a separately claimed Node execution); it uses standard JavaScript and logs its complete counter output.

| Diagnostic | Actual result |
|---|---:|
| Author: connected labeled diameter-at-most-two graphs, orders 2–6 | 11,323 |
| Author: connected quotient checks | 1,147,512 |
| Author: both-diameters-two quotient checks | 491,632 |
| Author: sharpness witnesses for dimensions 1–3 | 28 |
| Cold independent: connected labeled diameter-at-most-two graphs, orders 2–6 | 11,323 |
| Cold independent: recursively computed profile comparisons | 67,502 |
| Cold independent: cached states including singleton | 11,324 |
| Cold independent: cache hits | 75,896 |
| Flagship independent: diameter-at-most-two graphs, orders 2–5 | 399 |
| Flagship independent: connected quotient checks | 11,936 |
| Flagship independent: both-diameters-two quotient checks | 4,244 |
| Flagship independent: exact arithmetic tuples, dimensions through 35 | 12,120,423 |

All diagnostics passed. The author and cold checks use the same labeled graph universe for orders 2–6 but different quotient algorithms (connected partitions versus recursive contractions). The flagship labeled graph check overlaps those at orders 2–5; its integer-inequality sweep is a distinct arithmetic diagnostic. Counts must not be added as though they represented disjoint evidence. The theorem itself is analytic and holds at all feasible sizes, not merely the tested finite ranges. No Lean formalization or external peer review is claimed.

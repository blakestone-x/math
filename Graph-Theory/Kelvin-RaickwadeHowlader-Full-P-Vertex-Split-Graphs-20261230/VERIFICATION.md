# Verification record

**Two independent nonauthor analytical reviews: PASS**, December 30, 2026. Reviewed all clique sizes, integer and rational realizability, exact graph patterns, and any-choice pendant deletion decision. One review independently reconstructed the generic Schur complement and gave a different construction for the exceptional clique-size-three case; the author saddle construction was also checked directly. No Lean formalization is claimed.

## Author exact diagnostics

Run `node checker.js` (standard JavaScript BigInt, no external libraries). Expected output:

```json
{"count":4237,"diag":33376,"entry":232956,"branches":[1,19,4217]}
```

The checker constructs each rational matrix, computes its inverse by exact Gauss–Jordan elimination over reduced BigInt fractions, checks every inverse diagonal entry and every ordered off-diagonal support entry. The branch totals are 1 diamond, 19 exceptional clique-size-three saddle fixtures, and 4,217 generic fixtures. Input fixtures consist of every support multiset of up to three independent vertices for clique sizes 2–5 with neighborhood sizes at least two, and 180 seeded supplemental fixtures for clique sizes 2–7 with 4–8 independent vertices. Supplemental masks are bounded by 31 and are not exhaustive for clique sizes 6–7. There were no observed mismatches; no exhaustive general graph or general numerical claim is made. The analytical proof covers the full theorem, including deletion cases not enumerated by this checker.

## Prior and scope

The primary source definitions and pendant reduction are verified in [Raickwade 2612.24884v2](https://arxiv.org/abs/2612.24884v2), Theorem 2.2(i), citing [Howlader–Raickwade–Sivakumar (2025)](https://doi.org/10.1016/j.laa.2025.02.024), Theorem 2.3. [Schubr latest edition 2, December 24, 2026](https://doi.org/10.5281/zenodo.25609153), Example 10 already gives K(1,1,3); Lemma 6 is the pendant reduction. Schubr's cycle-rank-at-most-two classification and edge/triangle cover theorem are prior. Our contribution is the full split-class theorem, not those examples or the general matching theorem. We also credit [Sharma–Panda](https://doi.org/10.1016/j.laa.2025.11.009), [Arunkumar–Jerisha](https://arxiv.org/abs/2608.02107), and [Arunkumar–Pahari–Samanta](https://arxiv.org/abs/2608.10661).

The rolling 90-day and older literature/registry searches, and the actual repository delta through [9482de9d](https://github.com/blakestone-x/math/commit/9482de9d35a675be64dd86c13caa47827ef89d10), found no matching full split-class characterization. This is a bounded priority search, not a claim of exhaustive or externally certified novelty. No general graph, all chordal, or general edge-addition conjecture resolution is claimed.

A separate exact replay reproduced the checker output verbatim: 4,237 fixtures, 33,376 inverse-diagonal checks, 232,956 ordered support checks, branch counts 1/19/4217. This is the same fixture set; counts are not added. Both external-to-author analytical reviews were analytic only, not separate numerical replays. The diamond graph has explicit prior realization in Raickwade Theorem 3.3, theta(3,2,3), in addition to general matching sufficiency. Schubr edition 2 full text was directly checked in one independent review via https://research.luminaryoddities.org/LO-2026-0657/v/2/read; that review confirmed Example 10 and Lemma 6.

Latest-version refresh: Raickwade arXiv:2612.24884v2 (revised December 20, 2026) directly checked; Definition 1.1 remains unchanged, Theorem 2.2(i) is the same pendant-pair equivalence, and Theorem 3.3, Case 2, gives explicit theta(3,2,3) diamond realization. The revised source adds results for bicyclic graphs and renames the edge-one-perturbation conjecture EP; it does not state a split-graph classification. Direct full-text searches for split graph, clique, independent set and minimum degree had no matches. The present proof uses individual leaf-neighbor reduction only, not the distinct simultaneous-removal assertion in v2 Proposition 2.5. Howlader et al. arXiv:2612.45455 remains v1.

# Full P-vertex property of split graphs

**Theorem.** Every split graph of minimum degree at least two admits an invertible symmetric integer matrix whose nonzero off-diagonal pattern is exactly the graph and whose inverse has zero diagonal. More generally, an arbitrary split graph has this property precisely when iteratively removing a leaf and its neighbor never leaves an isolated vertex: stop at an empty graph or a core of minimum degree at least two. The outcome is independent of leaf choice.

The proof supplies a generic rational Schur-complement construction for clique sizes at least four, a separate exact saddle-matrix construction for the exceptional clique-size-three neighborhoods, and a direct rational construction for clique size two. It provides a complete characterization for split graphs, **not** all chordal or general graphs.

## Prior work

- The pendant-pair reduction is prior: [Howlader–Raickwade–Sivakumar, LAA (2025), Theorem 2.3](https://doi.org/10.1016/j.laa.2025.02.024), [Raickwade 2612.24884v2, Theorem 2.2(i)](https://arxiv.org/abs/2612.24884v2), and [Schubr, edition 2, Lemma 6](https://doi.org/10.5281/zenodo.25609153).
- [Schubr, edition 2, December 24, 2026, Example 10](https://doi.org/10.5281/zenodo.25609153) already realizes (K_{1,1,3}), the five-vertex split graph with no fractional perfect matching. We do not claim that example as new. The result here covers all clique sizes and arbitrary independent-vertex neighborhoods, including unbounded cycle rank.
- Perfect-matching cases, including the diamond, are prior: [Arunkumar–Jerisha](https://arxiv.org/abs/2608.02107), [Sharma–Panda](https://doi.org/10.1016/j.laa.2025.11.009). Recent [Howlader et al.](https://arxiv.org/abs/2612.45455v1) focus on base bicyclic graphs; complete joins are treated in [Arunkumar–Pahari–Samanta](https://arxiv.org/abs/2608.10661).

## Verification

Two independent nonauthor analytical reviews passed. The supplementary exact reduced-rational checker evaluates 4,237 fixtures, 33,376 inverse diagonal entries and 232,956 ordered support entries, with no discrepancy. Run `node checker.js`. These diagnostics do not replace the proof. See `manuscript.tex` and `VERIFICATION.md` for the theorem, proofs and scope.

The diamond also has an explicit prior realization in Raickwade Theorem 3.3, theta(3,2,3). A separate exact replay reproduced all checker counts without discrepancy; the counts are not added.

Latest Raickwade v2 (December 20) retains the cited Theorems 2.2(i) and 3.3 (diamond), and adds bicyclic results rather than a split-graph classification. The present procedure uses individual leaf-neighbor deletion.


[Compiled manuscript](manuscript.pdf).

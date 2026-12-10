# Seven diameter pairs in one tree cannot occur at twelve hull vertices

**Theorem.** A 17-point counterexample to the first question of Erdős–Pach #132 with twelve strictly extreme vertices and seven diameter pairs cannot have a single nontrivial diameter-tree component. Diameter-inactive hull or nonextreme sites are permitted. This combines with [batch 937](../../../notes/Fathom-proof-batch-2026-12-10-937utc.md) to leave only the two- and three-tree seven-diameter sectors.

The first-stage proof follows the twelve-hull cap, second-distance spoke, rank propagation and ordered-isometry lemmas pinned in [batch 937](../../../notes/Fathom-proof-batch-2026-12-10-937utc.md), independently of the diameter count. A replay of just the one-tree sector using that public verifier gives 1,277 diameter orbits, 383 after excluding three-site covers, and 122,115 second-distance hull markings. Its 5,614 second-stage inputs yield 5,613 exclusions and one budget residual, not a geometric solution. The separate ordinary-clique-first census in 937 corroborates all 1,277 orbit and 383 cover counts.

The only unresolved diameter/second-distance marking after this run is

- D: (0,5), (0,7), (2,7), (2,9), (3,9), (4,9), (4,10).
- d: (0,4), (0,6), (1,7), (2,8), (3,10), (4,11), (5,10), (5,11).

Recheck this marking with the exhaustive leaf-emitting verifier used in [batch 942](../../../notes/Fathom-proof-batch-2026-12-10-942utc.md). There are ten necessary high-rank sum chambers. The checker applies rank-3 chord restrictions, ordered-anchor SSS, diagonal sum propagation and the circle bound, then branches on remaining integer chord ranks. All ten searches exhaustively finish under a 1,048,576-node budget with 31,413 visits total (maximum 18,643). Crucially, they emit **no** complete rank labelling. Unlike batch 942, this residual does not require a separate Gram rank argument. Thus the one-tree sector is exhausted and impossible under the pinned geometric lemmas.

```sh
SECTOR=f1 node ../h12-m7-m8-sectors-937/verify.cjs 1 0 7
node verify-only-residual.cjs 7
```

The first command reproduces `first-stage.txt` with its one open record. The second reproduces `all-leaves.txt`, which has no LABEL lines. A budget failure aborts rather than emitting the all-true traversal receipt.

# Targeted row-29 score comparison at the two exceptional edges

The [complete circle classification](row-29-circles.md) found only two edges of circular breadth at least five that still have circular three-deletion collisions. We evaluated all **29 distinct cuts at each of those two edges**. This covers every possible linear scoring candidate on either circle, not only the old row-28 winning seam.

| Circular edge | Best score | Zero-based best parent cut / slot | Second score |
|---|---:|---:|---:|
| 0 (old \(17\mid9\)) | 380,196,992 | 8 / 20 | 380,107,069 |
| 11 (old \(3\mid8\)) | 382,856,256 | 0 / 11 | 382,327,803 |

The candidate at parent cut 0, slot 12, on circular edge \(8\mid21\), has score **380,335,212** and circular breadth six. Hence edge 0 is **strictly excluded from being a greedy winner**, even though this computation does not determine the global winner. Edge 11 is not excluded. In particular, 382,856,256 is a verified lower bound on the row-29 optimum.

## Exact replay

The [checker](verify_row29_collision_scores.js) contains both complete 29-score matrices. It recomputes them using the [circular cut-arc identity](row-27.md): assign integer IDs to circular patterns anchored at their minimum, union the sets of cuts that realize each possible starting rank, and count supports on each cut. Consecutive cardinality layers are streamed in increasing subset-mask order; grouping new masks by their greatest value gives sequential predecessor IDs (as in the [row-28 scorer](row-28.md)). This keeps the two-edge search within practical memory bounds without heuristic pruning or probabilistic comparisons. The challenger uses a different exact pattern representation, extending by the rightmost selected position and ranking the distinct keys with a packed bitset.

~~~sh
node verify_row29_collision_scores.js audit
node verify_row29_collision_scores.js challenge
node --expose-gc verify_row29_collision_scores.js edge 0
node --expose-gc verify_row29_collision_scores.js edge 11
~~~

The audit checks 5,039 literal small rotation profiles. The large edge replays each compare all 29 recomputed score triples with the matrix. They are memory-intensive; run them separately and avoid other large searches on the same machine. Cut 0 is indexed by the documented [row-28 orientation](row-28.md); for any cut \(c\) and slot \(g\), the circle's edge is \((c+g)\bmod 28\). None of these calculations decides how other edges compare with edge 11.

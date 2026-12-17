# Every skew nine-dimensional box loses to the ball

For every volume split, the shortest fence in any skew nine-dimensional box has strictly less than 99.9% of the area required in its equal-volume ball. This extends the [dimension-eight comparison](https://github.com/blakestone-x/math/tree/f35cccb2777f6ea40fc721f19367c0633d421042/Square-Partitions/parallelotope-ball-all-share-dim8-3544) by bounding individual eigenvalues of an inverse Gram correlation matrix and reducing the worst feasible spectrum to a finite exact check.

[Proof](theorem.md) · [Independent audit](independent-audit.md) · [Integrity manifest](3546.sha256)

Run `node verify-dim9.js` and `node independent-replay.js`. The author checker verifies 79 rational cap anchors, 77 intervening spectral intervals, and 39,347 feasible cases, including strict comparison bounds and the endpoint reductions. The proof does not identify minimizing cuts or settle dimension ten or the full convex-body conjecture. Internally audited, not externally peer reviewed.

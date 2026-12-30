# Verification

Author exact raw checker SHA-256: `b5ab08d7a719cab25465311fc0373f199c1e897f65f04a25b10eff659513a0a1`.

All three directed interval jobs ran on Node v24.24.0 and finished without unresolved boxes:

| Job | Nodes | Infeasible cuts | Accepted | Strict bound |
|---|---:|---:|---:|---|
| 0, positive signed bridge angle boundary | 10,123 | 5 | 5,057 | minimum lower 0.006000123425364987 > 0.006 |
| 1, sum of chord squares at least one | 649 | 0 | 325 | minimum lower 0.007315781802900002 > 0.00731264 |
| 2, short II edge | 429 | 0 | 215 | maximum upper 0.009989194644014814 < 0.010 |

Total 11,201 nodes across separate jobs, 5 infeasible cuts and 5,597 strict accepts. Each complete binary tree satisfies nodes = 2(leaves) − 1. Repeated replays are not added to these counts. Exact rational root brackets, directed IEEE-754 interval padding, and alternating-series bounds are in the checker. An earlier short-II diagnostic used an insufficient tangent-square bound; it was superseded by the final exact squared-sine bound and its counts are not included.

The exact checker and manuscript depend on the already verified C bare deficit, the origin-interior pair separation derived from the one-point increment and seven-vertex theorem, and the previous alternate non-C flip exclusion. The manuscript gives immutable links to each.

Three nonauthor independent audit receipts passed on 30 December 2026: root, near-term independent, and cold reviewer. They independently checked the oriented reflection geometry, genuine-edge condition, pair-separation prerequisite, signed fixed-chord cap including the mixed-sign endpoint eligibility, critical root signs, cap unimodality and angle-order boundary reduction, all exact outward interval bounds and deficit aggregation. The final raw checker hash is the one given above. All reviews confirm the precise double-signed reflection scope. No external peer review or unrestricted solution is asserted.

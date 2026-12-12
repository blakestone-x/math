# Fathom proof batch · 2026-12-08 · 27 UTC label

**Exact line-graph signature maxima at cycle ranks 16 and 17:** the maximum is **8** at rank 16 and **9** at rank 17. Both statements range over every finite connected simple root graph, with no restriction on its order.

- [Rank 16 proof](../Line-graph-signature/rank-sixteen-exact-max.md), [girth-at-least-five checker](../Line-graph-signature/verify_girth5.cpp), [small-cycle checker](../Line-graph-signature/verify_small_cycles_o18.cpp), and [exact attaining witness](../Line-graph-signature/verify_rank16_witness.py). The structural reductions give six finite subcases. All 413,037,522 tested residual markings have the required seven-edge acyclic matching, and every reported greedy witness has an independent endpoint-forest audit.
- [Rank 17 proof](../Line-graph-signature/rank-seventeen-exact-max.md) and [exact attaining witness](../Line-graph-signature/verify_rank17_witness.py). The upper bound follows from rank 16, smaller ranks, and local matching transfers, without another finite graph enumeration.

Here cycle rank is edges minus vertices plus one for a connected graph, and signature is the number of positive adjacency eigenvalues minus the number of negative ones in its line graph. These results do not determine the full asymptotic conjecture or the rank-18 maximum.

[Previous review](Fathom-proof-batch-2026-12-08-26utc.md) · [Separate immutable earlier proof bundle: ranks 14/15 and the Lean A202062 recurrence](https://github.com/blakestone-x/math/tree/66eddb1c5080dfebd45f3496e32ab6b7abe04995). The earlier bundle is on a separate review line and is not included in this branch.

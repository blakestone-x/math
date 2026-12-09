# Exact line-graph adjacency signature maximum at cyclomatic number 70

**Theorem.** Among finite connected simple graphs of cyclomatic number 70, the maximum adjacency signature of the line graph is **35**. This is the rank-70 case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the general conjecture.

The [structural reduction](rank70-reduction.md) applies with no bound on graph order, and constructs 34 acyclic matching pairs in the bridgeless unit representative. Its ordinary cubic cases are:

| Ordinary order | Proof |
|---|---|
| 36–66 | [Analytic cactus orientation](rank64-o60/README.md) |
| 68 | [Ordinary cotree and split allocation proof](rank70-o68/README.md) |
| 70 | [Global cotree proof](rank70-o70/README.md) |
| 72–82 | [Shore ledger](rank70-o72-o82/README.md) and [strict literal toolkit](rank70-literal-122-125/README.md) |
| 84–104 | [High-order integer ledger](rank70-o84-o104/README.md) |
| 106–138 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

The [lower witness](rank70-witness/README.md) has 315 vertices, 384 edges, and exact inertia \((209,1,174)\), attaining 35.

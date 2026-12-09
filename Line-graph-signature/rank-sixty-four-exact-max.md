# Exact line-graph adjacency signature maximum at cyclomatic number 64

**Theorem.** Among finite connected simple graphs of cyclomatic number 64, the maximum adjacency signature of the line graph is **32**. This proves the rank-64 case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the whole conjecture.

The [structural reduction](rank64-reduction.md) treats graphs of arbitrary order and constructs 31 acyclic matching pairs in the bridgeless unit representative. Its ordinary cubic cases are:

| Ordinary order | Proof |
|---|---|
| 32–60 | [Analytic cactus orientation](rank64-o60/README.md) |
| 62 | [Portable ordinary cotree budget](rank62-o60-o62/README.md) |
| 64, 66 | [Deep-dimer repair and exact zero-excess ledger](rank64-o64-o66/README.md) |
| 68, 70 | [Shore ledger and strict literal factor 111](rank64-o68-o70/README.md) |
| 72, 74 | [Shore ledger and strict literal factors 112–114](rank64-o72-o74/README.md) |
| 76–92 | [High-order integer ledger](rank64-o76-o92/README.md) |
| 94–126 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

The [lower witness](rank64-witness/README.md) has 288 vertices, 351 edges, and exact inertia \((191,1,159)\), attaining 32.

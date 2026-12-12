# Exact line-graph adjacency signature maximum at cyclomatic number 72

**Theorem.** Among finite connected simple graphs of cyclomatic number 72, the maximum adjacency signature of the line graph is **36**. This is the rank-72 case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the general conjecture.

The [structural reduction](rank72-reduction.md) applies with no bound on graph order and constructs 35 acyclic matching pairs in the bridgeless unit representative. Its ordinary cubic cases are:

| Ordinary order | Proof |
|---|---|
| 36–68 | [Analytic cactus orientation](rank64-o60/README.md) |
| 70 | [Global ordinary cotree proof](rank72-o70/README.md) |
| 72–86 | [Shore ledger](rank72-o72-o86/README.md), [strict factors 124–125](rank72-literal-124-125/README.md), [126–129](rank72-literal-126-129/README.md), and [smaller literal factors](rank72-literal-small/README.md) |
| 88–108 | [High-order integer ledger](rank72-o88-o108/README.md) |
| 110–142 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

The [lower witness](rank72-witness/README.md) has 324 vertices, 395 edges, and exact inertia \((215,1,179)\), attaining 36.

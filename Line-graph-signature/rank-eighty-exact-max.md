# Exact line-graph adjacency signature maximum at cyclomatic number 80

**Theorem.** Among finite connected simple graphs of cyclomatic number 80, the maximum adjacency signature of the line graph is **40**, without an order bound. This is a rank case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the unrestricted conjecture.

The [structural reduction](rank80-reduction.md) constructs 39 acyclic matching pairs in the bridgeless unit representative. Its ordinary cubic cases are:

| Ordinary order | Proof |
|---|---|
| 40–70 | [Analytic cactus orientation](rank64-o60/README.md) |
| 72–78 | [Cactus and ordinary cotree repairs](rank80-o72-o78/README.md) |
| 80–96 | [Middle ordinary-order ledger](rank80-o80-o96/README.md), [strict factors 138–142](rank80-literal-138-142/README.md) |
| 98–102 | [Bounded factor compositions and factor 143](rank80-o98-o102/README.md) |
| 104–158 | [Uniform linear high-order matching bound](linear-high-order-bound/README.md) |

The [lower witness](rank80-witness/README.md) has 360 vertices and 439 edges, with exact line-graph adjacency inertia \((239,1,199)\), attaining 40.

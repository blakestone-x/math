# Exact line-graph adjacency signature maximum at cyclomatic number 58

**Theorem.** Among finite connected simple graphs of cyclomatic number 58, the maximum adjacency signature of the line graph is **29**. This proves the rank-58 case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the whole conjecture.

The proof constructs 28 acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank \(1+O/2+R=58\). The [structural reduction](rank58-reduction.md) uses the established [constructive rank-56 theorem](rank-fifty-six-exact-max.md) and covers arbitrary original order, including bridge splits, cycles, long chains, and nonsimple seeds. The remaining lifted matching gives \(58-1-28=29\).

A reduced simple cubic seed has even order between 30 and 114, with \(R=57-O/2\). Order 30 is an all-girth base after the portable short-ring transfers, because its three unmarked links cannot support a sterile triangle. At greater O, sterile triangles absorb ordinaires without changing represented rank.

| Ordinary order | High-girth proof |
|---|---|
| 30–50 | [Marked adjacency and two-cut cactus](rank58-reduction.md) |
| 52, 54 | [Ordinary cotree and deep dimers](rank58-o52-o54/README.md) |
| 56, 58 | [Cotree profiles, projected savings and port deletions](rank58-o56-o58/README.md) |
| 60, 62 | [Ordinary repairs and exact zero-excess ledger](rank58-o60-o62/README.md) |
| 64, 66 | [Zero-excess quotient ledger](rank58-o64-o66/README.md) |
| 68 | [Factor 102 and exact shore allocations](rank58-o68/README.md) |
| 70–80 | [High-order factors 101 and 102](rank58-o70-o80/README.md) |
| 82–114 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

At every ordinary order, the [universal marked-cycle transfer](universal-marked-cycle-transfer.md) supplies 28 pairs in positive reached excess. The intermediate proof packets treat zero excess. In particular no strict general factor-100 bound is needed for this upper proof.

The [lower witness](rank58-witness/README.md) has 261 vertices, 318 edges and exact line-graph adjacency inertia $(173,1,144)$, attaining 29.

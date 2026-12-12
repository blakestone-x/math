# Exact line-graph adjacency signature maximum at cyclomatic number 48

**Theorem.** Among finite connected simple graphs of cyclomatic number 48, the maximum adjacency signature of the line graph is **24**. This proves the rank-48 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the whole conjecture.

The proof also supplies at least twenty-three acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank \(1+O/2+R=48\), where O counts degree-three vertices and R counts units of degree two.

## Upper bound

The [structural reduction](rank48-reduction.md) covers arbitrary order and all bridge patterns using established lower-rank results. Even/even bridge splits use scalar bounds; all-odd bridge trees with a non-loop-leaf bridge use coherent lower-rank loop-completed block matchings. The loop-leaf-only expansion compresses to a simple bridgeless unit graph and lifts a twenty-three-edge acyclic matching to give \(s(L(G))\le48-1-23=24\). Cycle, long-chain, nonsimple-seed, and short-ring cases are covered by that reduction. Rank drops use the [constructive rank-46 theorem](rank-forty-six-exact-max.md), not just its scalar bound.

For simple cubic seeds the even ordinary order lies between 24 and 94, with \(R=47-O/2\). Order 24 has one unmarked link and is handled directly at every girth. Sterile triangles at higher ordinary order absorb two ordinaires at unchanged represented rank. The other short-ring transfers gain a pair from the lower rank. The remaining high-girth rows are:

| Ordinary order | Proof |
|---|---|
| 24, 26 | [Spanning trees and disjoint rooted linkages](rank48-o26/README.md) |
| 28 | [Cotree alternatives and marked cycle swaps](rank48-o28/README.md) |
| 30 | [Protected cuts and ordinary feedback repairs](rank48-o30/README.md) |
| 32, 34 | [Ordinary feedback and bounded exterior stencils](rank48-o32-o34/README.md) |
| 36, 38 | [Marked-branch transfer and zero-excess rows](rank48-o36-o38/README.md) |
| 40, 42 | [Zero-excess rows and bounded four-cut repair](rank48-o40-o42/README.md) |
| 44 | [Marked-branch transfer, two poles and zero excess](rank48-o44/README.md) |
| 46, 48 | [Even cotree, strict virtual factors and dense repairs](rank48-o46-o48/README.md) |
| 50, 52 | [Literal and virtual factors](rank48-o50-o52/README.md) |
| 54–60 | [High-order integer ledger and dense exteriors](rank48-o54-o60/README.md) |
| 62–94 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

The [marked-branch transfer](marked-branch-transfer.md) is also stated separately. It closes all positive-excess rows between orders 36 and 44, including the two-pole exception at order 44. The exact integer replays and analytic arguments in the linked rows give the constructive unit theorem and hence the scalar bound for every connected simple root graph.

## Attainment

The [lower witness](rank48-witness/README.md) has 216 vertices and 263 edges. Independent exact rational congruence and exact characteristic-polynomial counting give line-graph inertia \((143,1,119)\), so its signature is 24.

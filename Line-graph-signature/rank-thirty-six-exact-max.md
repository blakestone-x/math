# Exact line-graph adjacency signature maximum at cyclomatic number 36

**Theorem.** Among finite connected simple graphs with cyclomatic number 36, the maximum adjacency signature of the line graph is **18**. This proves the rank-36 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

## Upper bound

The [cubic-expansion acyclic-matching inequality](forest-bounds.tex) and [rank-36 structural reduction](rank36-reduction/README.md) handle arbitrary simple connected roots. The remaining short cases reduce to simple connected bridgeless cubic seeds of even ordinary order O, with precisely \(35-O/2\) distinct links subdivided once. A 17-edge acyclic matching suffices. The structural reduction handles bridges, long chains and doubled bundles, as well as ordinary orders 18 and 20, large ordinary orders, and the shorter ordinary square, pentagon and bare-hexagon cases. For the latter local reductions the [rank-34 constructive unit theorem](rank-thirty-four-exact-max.md) supplies the sixteen-edge child matching, and restoration gains one.

| Ordinary order | Verified matching certificate |
|:--|:--|
| 18, 20 | [First two ordinary orders](rank36-reduction/README.md#first-two-ordinary-orders-and-lower-girth) |
| 22 | [Exact residual coverage and literal witnesses](rank36-o22/publication.md) |
| 24 | [Analytic deficiency and core proof](rank36-o24/README.md) |
| 26 | [Analytic quotient and feedback proof](rank36-o26/README.md) |
| 28 | [Cycle-rank and exterior proof](rank36-o28/README.md) |
| 30 | [Low- and high-deficiency proof](rank36-o30/README.md) |
| 32 | [Ordinary removals and bounded kernel audit](rank36-o32/README.md) |
| 34 | [Literal quotient and reached-core proof](rank36-o34/README.md) |
| 36 | [Analytic order-36 proof](rank36-high-orders/ordinary-order-36.md) |
| 38–60 (even) | [Analytic high-order proof](rank36-high-orders/README.md) |

The [triangle, repeated-port and spoke rules](rank36-reduction/README.md#first-two-ordinary-orders-and-lower-girth) supply the remaining ordinary girth-three cases. A sterile triangle can be contracted while adding one spoke mark, preserving the quota; a smaller ordinary-order acyclic matching of the same size lifts by spoke absorption. The all-girth order-18 case gives the induction base. This exhausts the reduction. Accordingly \(s(L(G))\le 36-1-17=18\).

## Attainment

The [separately audited lower witness](rank36-witness/README.md) adjoining a square by one bridge to the rank-35 amplifier has 162 vertices, 197 edges and cyclomatic number 36. Exact rational congruence and a separately constructed characteristic-polynomial computation both give line-graph inertia \((107,1,89)\), hence signature 18. The full descending characteristic-polynomial coefficient stream, including the trailing zero coefficient, has SHA-256 `060feb08054ba0aaa8fdadfba512ce8735452d6c170db3d3c19a314f8c380175`.

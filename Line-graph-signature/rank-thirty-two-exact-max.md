# Exact line-graph adjacency signature maximum at cyclomatic number 32

**Theorem.** Among finite connected simple graphs with cyclomatic number 32, the maximum adjacency signature of the line graph is **16**. This verifies the rank-32 case of Paone–Paone Conjecture 5.4, not a general proof of the conjecture.

## Upper bound

Use the [cubic-expansion acyclic-matching inequality](forest-bounds.tex) and [rank-32 structural reduction](rank32-reduction/README.md). Those handle arbitrary input graphs and reduce the remaining case to simple connected bridgeless cubic seeds of even ordinary order $O$ between 16 and 52. There are precisely $R=31-O/2$ distinct marked seed links, each subdivided once. Fifteen acyclic matching edges in each remaining seed suffice.

For triangle-free seeds, ordinary girths four and five follow by the [square and pentagon transfers](rank22-final-transfers/README.md). A decorated six-cycle in ordinary girth at least six is an unmarked ordinary hexagon; the [bare-ring transfer](rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) handles it, even with marked spokes. The child graph in each case has represented rank 30, whose [constructive fourteen-edge theorem](rank-thirty-exact-max.md) supplies the witness and lets the local lift add one edge. The remaining triangle-free higher-girth orders are all covered:

| Ordinary order | Certificate of fifteen edges |
|:--|:--|
| 16 | [Marked rooted spanning tree](rank32-reduction/README.md#ordinary-order-16-closes-directly) |
| 18 | [Exact five-seed literal audit](rank32-o18/README.md) |
| 20 | [Forced clean marked hexagon](rank32-o20/README.md) |
| 22 | [Hexagon transfers and exactly counted residual witnesses](rank32-o22/README.md) |
| 24 | [Complete quotient and reached-shore proof](rank32-o24/README.md) |
| 26 | [Complete quotient and small exterior proof](rank32-o26/README.md) |
| 28 | [Complete deficiency proof](rank32-o28/README.md) |
| 30 | [Complete deficiency and two-shore proof](rank32-o30/README.md) |
| 32–52 (even) | [Analytic high-order proof](rank32-high-orders/README.md) |

For ordinary seeds with triangles, the [portable rank-30 reductions](rank30-reduction/README.md) handle repeated outside neighbors by the four-side cap and handle marked triangles or spokes by the local marked-triangle exchange. Otherwise contract a sterile triangle and mark one spoke of the contracted vertex. This lowers $O$ by two, raises $R$ by one, and maintains $R=31-O/2$. The established [spoke-absorption lift](rank18-sterile-triangle-absorbs-spoke-subdivision.md) restores an acyclic matching of the same size. Order 16 cannot contain a sterile triangle (there is only one unmarked seed link, whereas the sterile triangle and its three spokes are unmarked); indeed it has a proof for every girth. Induct on ordinary order using the completed triangle-free classes. This exhausts the seed problem, so the inequality gives $s(L(G))\le 32-1-15=16$.

## Attainment

The [rank-32 witness and its exact scripts](rank32-reduction/README.md#two-exact-lower-witness-calculations) attach one square by a bridge to the fifteen-module rank-31 amplifier. The resulting simple connected graph has 144 vertices, 175 edges, and cyclomatic number 32. Rational congruence and exact characteristic-polynomial root counting both yield line-graph inertia $(95,1,79)$, giving signature 16. The coefficient stream after removing the sole zero factor has SHA-256 `08828a0cbac2d3734a8caefd123b05135e0336baa2b66391b81c9a26acd8a489`. This attains the upper bound.

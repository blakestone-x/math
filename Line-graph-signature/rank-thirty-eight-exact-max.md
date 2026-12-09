# Exact line-graph adjacency signature maximum at cyclomatic number 38

**Theorem.** Among finite connected simple graphs of cyclomatic number 38, the maximum adjacency signature of the line graph is **19**. This proves the rank-38 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the unrestricted conjecture.

The proof also shows that every simple connected bridgeless graph with degrees two and three and represented unit rank $1+O/2+R=38$ has an acyclic matching of size at least 18. Here $O$ and $R$ count the degree-three and degree-two vertices respectively.

## Upper bound at every graph order

The [arbitrary-root structural proof](rank38-reduction/README.md) applies the cubic expansion and the qualifying-matching inequality $s(L(G))\le c(G)-1-\nu$. Its even/even bridge split needs only the established scalar bounds. If all splits are odd/odd and a non-loop-leaf bridge exists, the loop-completed block-tree construction gives 18 qualifying matches; it uses constructive lower-rank results, not a converse from scalar bounds. Otherwise the loop-only compression lifts an 18-edge acyclic matching of the simple unit graph without choosing a loop or both ends of a double pair.

In the unit graph, the cycle case and orders $O\ge64$ are already covered by the structural proof. Its long-chain and nonsimple-seed transfers drop represented rank by two and lift the constructive rank-36 matching with one gain. The remaining simple connected bridgeless cubic seeds have even ordinary order $20\le O\le62$ and precisely $R=37-O/2$ distinct links subdivided once. Squares, pentagons and bare hexagons are handled by the published local transfers cited there. The marked-triangle and repeated-port cases also use those cited transfers; a sterile triangle reduces ordinary order by two at unchanged represented rank and can never occur at order 20 (only three links are unmarked there). Thus a strong induction on ordinary order covers these triangle cases once the high-girth rows below are available.

The following proofs cover the reduced high-girth rows, including every placement of the allotted marks:

| Ordinary order | Proof |
|---|---|
| 20 | [Hexagon incidence and base](rank38-reduction/README.md#first-ordinary-order-and-lower-girth) |
| 22 | [Complete incidence certificate](rank38-o22/README.md) |
| 24 | [Quotient and cyclic-block argument](rank38-o24/README.md) |
| 26 | [Quotient repairs and eight bounded exterior profiles](rank38-o26/README.md) |
| 28 | [Deficiency, reachability and portable exterior arguments](rank38-o28/README.md) |
| 30 | [Ordinary shore and cycle-exchange arguments](rank38-o30/README.md) |
| 32 | [Feedback ledger and three exchange repairs](rank38-o32/README.md) |
| 34 | [Feedback ledger, cycle packing and rooted exteriors](rank38-o34/README.md) |
| 36 | [Ordinary feedback ledger and dense reached shores](rank38-o36/README.md) |
| 38 | [Deficiency proof and bounded two-cut motif](rank38-o38/README.md) |
| 40–62 | [Uniform high-order argument, valid through 74](rank38-high-orders/README.md) |

There is no order cap on the original simple graph. The compression and structural cases together give $\nu\ge18$ where a matching is needed, hence $s(L(G))\le38-1-18=19$.

## Exact attainment

The [208-edge lower witness](rank38-witness/README.md) has 171 vertices, hence cyclomatic number 38. Its line-graph inertia is $(113,1,94)$ in positive, zero, negative order, giving signature 19. Two separately constructed adjacency matrices were checked by exact rational symmetric congruence and exact characteristic-polynomial root counting. The coefficient-stream SHA-256 is `889744fd2e02befcc8ef375e21cc9f00fe63007a75168c623be67bbbc1d5d6ed`.

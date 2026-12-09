# Exact line-graph adjacency signature maximum at cyclomatic number 40

**Theorem.** Among finite connected simple graphs of cyclomatic number 40, the maximum adjacency signature of the line graph is **20**. This proves that single rank in [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

The proof also supplies at least nineteen acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank $1+O/2+R=40$, with O ordinary vertices of degree three and R units of degree two.

## Upper bound

The [structural reduction](rank40-reduction/README.md) covers arbitrary graph order and every bridge case. An even/even bridge split uses smaller scalar bounds; all-odd bridge trees with a non-loop-leaf bridge use the coherent union of lower-rank loop-completed block matchings. In the remaining loop-only expansion, compressing to a unit graph and lifting a nineteen-edge acyclic matching gives $s(L(G))\le40-1-19=20$. The same reduction deals with the cycle, long-chain and nonsimple-seed cases. All local drops use the constructive rank-38 bound, not a converse from the scalar theorem.

For the remaining simple cubic seeds the number of ordinary vertices is even, between 20 and 78, and exactly $39-O/2$ links are subdivided once. Square, pentagon and bare-hexagon modules use portable rank-drop-two transfers. The marked and repeated-port triangle reductions also use smaller-rank matches, and the sterile-triangle absorption reduces ordinary order by two at unchanged represented rank. Strong induction terminates because the all-girth order-20 base has only one unmarked link, ruling out a sterile triangle there. It remains to link all the high-girth rows:

| Ordinary order | Proof |
|---|---|
| 20, 22 | [Prior incidence inequalities with larger marking quotas](rank40-reduction/README.md#orders-20-and-22) |
| 24 | [Upper embeddability, rooted shores and feedback](rank40-o24/README.md) |
| 26 | [Feedback token bound and marked bypass exchanges](rank40-o26/README.md) |
| 28 | [Quotient and dense-shore proof](rank40-o28/README.md) |
| 30 | [Quotient reductions and bounded reached-core certificates](rank40-o30/README.md) |
| 32 | [Integer feedback ledger and seven exchange repairs](rank40-o32/README.md) |
| 34 | [Integer feedback ledger and five exchange repairs](rank40-o34/README.md) |
| 36 | [Ordinary-geometry and feedback ledger](rank40-o36/README.md) |
| 38 | [Matching quotient and ordinary exteriors](rank40-o38/README.md) |
| 40 | [Strict quotient factors, dense shores and a bounded two-cut motif](rank40-o40/README.md) |
| 42 | [Strict literal potentials and the ordinary-shore ledger](rank40-o42/README.md) |
| 44 | [Reached excess and the ordinary-shore ledger](rank40-o44/README.md) |
| 46–78 | [Uniform high-order quotient proof](rank40-high-orders/README.md) |

These cases give the constructive unit theorem and complete the upper bound for every connected simple root graph.

## Attainment

The [independently checked lower witness](rank40-witness/README.md) has 180 vertices and 219 edges and line-graph inertia $(119,1,99)$ (positive, zero, negative), hence signature 20. Exact rational symmetric congruence and separately built exact characteristic-polynomial root counting agree. The coefficient-stream SHA-256 is `9de84141bfc5a0a32b509b77595dcf9cd5270c8ab77787aa5af7b6bbecefbf36`.

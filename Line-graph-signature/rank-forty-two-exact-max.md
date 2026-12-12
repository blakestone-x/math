# Exact line-graph adjacency signature maximum at cyclomatic number 42

**Theorem.** Among finite connected simple graphs of cyclomatic number 42, the maximum adjacency signature of the line graph is **21**. This proves that single rank in [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

The proof also supplies at least twenty acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank $1+O/2+R=42$, with O ordinary vertices of degree three and R units of degree two.

## Upper bound

The [structural reduction](rank42-reduction/README.md) covers arbitrary graph order and every bridge case. An even/even bridge split uses smaller scalar bounds; all-odd bridge trees with a non-loop-leaf bridge use the coherent union of lower-rank loop-completed block matchings. In the remaining loop-only expansion, compressing to a unit graph and lifting a twenty-edge acyclic matching gives $s(L(G))\le42-1-20=21$. The same reduction deals with the cycle, long-chain and nonsimple-seed cases. All local drops use the constructive rank-40 bound, not a converse from the scalar theorem.

For the remaining simple cubic seeds the number of ordinary vertices is even, between 22 and 82, and exactly $41-O/2$ links are subdivided once. Square, pentagon and bare-hexagon modules use portable rank-drop-two transfers. The marked and repeated-port triangle reductions also use smaller-rank matches, and the sterile-triangle absorption reduces ordinary order by two at unchanged represented rank. Strong induction terminates because the all-girth order-22 base has only three unmarked links, fewer than the six a sterile triangle needs. It remains to link all the high-girth rows:

| Ordinary order | Proof |
|---|---|
| 22, 24 | [Incidence and explicit feedback/erasure exchanges](rank42-reduction/README.md) |
| 26 | [Even cotrees and a feedback-token bound](rank42-o26/README.md) |
| 28 | [Integer ledger and bounded two-port exterior proof](rank42-o28/README.md) |
| 30 | [Feedback partitions and marked unicycle exchanges](rank42-o30/README.md) |
| 32 | [Ordinary feedback profile repairs](rank42-o32/README.md) |
| 34 | [Seventeen residual ordinary profiles](rank42-o34/README.md) |
| 36 | [Ordinary deletion and quotient bounds](rank42-o36/README.md) |
| 38 | [Ordinary deletions and reached-core checks](rank42-o38/README.md) |
| 40 | [Shore arithmetic and bounded local certificates](rank42-o40/README.md) |
| 42 | [Strict quotient potential and reversible clean reductions](rank42-o42/README.md) |
| 44 | [Strict literal and one-shortcut repairs](rank42-o44/README.md) |
| 46 | [Strict factor 72 and dense shores](rank42-o46/README.md) |
| 48 | [Eight shore profiles](rank42-o48/README.md) |
| 50–82 | [Uniform sixteen-mark bound](sixteen-mark-bound/README.md) |

These cases give the constructive unit theorem and complete the upper bound for every connected simple root graph.

## Attainment

The [independently checked lower witness](rank42-witness/README.md) has 189 vertices and 230 edges and line-graph inertia $(125,1,104)$ (positive, zero, negative), hence signature 21. Exact rational symmetric congruence and separately built exact characteristic-polynomial root counting agree. The coefficient-stream SHA-256 is `7a6737dc8fa1777486feb68a66aa519fb4e6cd7c864d18e01c08a5151e4f73b3`.

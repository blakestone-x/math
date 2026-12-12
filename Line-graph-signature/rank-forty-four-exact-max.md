# Exact line-graph adjacency signature maximum at cyclomatic number 44

**Theorem.** Among finite connected simple graphs of cyclomatic number 44, the maximum adjacency signature of the line graph is **22**. This proves that single rank in [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

The proof also supplies at least twenty-one acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank $1+O/2+R=44$, with O ordinary vertices of degree three and R units of degree two.

## Upper bound

The [structural reduction](rank44-reduction.md) covers arbitrary graph order and every bridge case. An even/even bridge split uses smaller scalar bounds; all-odd bridge trees with a non-loop-leaf bridge use the coherent union of lower-rank loop-completed block matchings. In the remaining loop-only expansion, compressing to a unit graph and lifting a twenty-one-edge acyclic matching gives $s(L(G))\le44-1-21=22$. The same reduction deals with the cycle, long-chain and nonsimple-seed cases. All local drops use the constructive rank-42 bound, not a converse from the scalar theorem.

For the remaining simple cubic seeds the number of ordinary vertices is even, between 22 and 86, and exactly $43-O/2$ links are subdivided once. Square, pentagon and bare-hexagon modules use portable rank-drop-two transfers. The marked and repeated-port triangle reductions also use smaller-rank matches, and the sterile-triangle absorption reduces ordinary order by two at unchanged represented rank. Strong induction terminates because the all-girth order-22 base has only one unmarked link, fewer than the six a sterile triangle needs. It remains to link all the high-girth rows:

| Ordinary order | Proof |
|---|---|
| 22 | [Marked hexagon incidence and lower-girth reduction](rank44-reduction.md) |
| 24 | [Cycle-block and marked bypass exchanges](rank44-o24/README.md) |
| 26 | [Even cotrees and four-ring repair](rank44-o26/README.md) |
| 28 | [Even cotrees and seven ordinary profiles](rank44-o28/README.md) |
| 30 | [Feedback exchanges and bounded dense exterior](rank44-o30/README.md) |
| 32 | [Ten feedback residues and reached-cycle certificates](rank44-o32/README.md) |
| 34 | [Ordinary deletion and nine exchange repairs](rank44-o34/README.md) |
| 36 | [Ordinary profiles and bounded six-dimer obstruction](rank44-o36/README.md) |
| 38 | [Twenty-one profile cells and block exchanges](rank44-o38/README.md) |
| 40 | [Quotient profiles and bounded ordinary stencils](rank44-o40/README.md) |
| 42 | [Even cotrees, clean reductions and strict potentials](rank44-o42/README.md) |
| 44 | [Virtual-factor repairs and dense exteriors](rank44-o44/README.md) |
| 46, 48 | [Literal and two-shortcut factors](rank44-o46-o48/README.md) |
| 50, 52 | [Strict factor 76 and numerical shore bounds](rank44-o50-o52/README.md) |
| 54–86 | [Uniform sixteen-mark bound](sixteen-mark-bound/README.md) |

These cases give the constructive unit theorem and complete the upper bound for every connected simple root graph.

## Attainment

The [independently checked lower witness](rank44-witness/README.md) has 198 vertices and 241 edges and line-graph inertia $(131,1,109)$ (positive, zero, negative), hence signature 22. Exact rational symmetric congruence and separately built exact characteristic-polynomial root counting agree. The coefficient-stream SHA-256 is `0f8d0cb89347b036ff66a50033f0caee2ff7845b1c787a4ae84e02016d4f0a48`.

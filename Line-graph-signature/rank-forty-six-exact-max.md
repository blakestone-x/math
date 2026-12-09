# Exact line-graph adjacency signature maximum at cyclomatic number 46

**Theorem.** Among finite connected simple graphs of cyclomatic number 46, the maximum adjacency signature of the line graph is **23**. This proves the rank-46 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the whole conjecture.

The proof also supplies at least twenty-two acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank $1+O/2+R=46$, with $O$ ordinary vertices of degree three and $R$ units of degree two.

## Upper bound

The [structural reduction](rank46-reduction.md) covers arbitrary graph order and every bridge pattern. Even/even bridge splits use smaller scalar upper bounds. All-odd bridge trees with a non-loop-leaf bridge use the coherent union of lower-rank loop-completed block matchings. In the remaining loop-only case, compression to a unit graph and a lifted twenty-two-edge acyclic matching give $s(L(G))\le46-1-22=23$. The same reduction handles cycles, long chains, and nonsimple seeds. All local rank drops use the [constructive rank-44 theorem](rank-forty-four-exact-max.md), not an inference from its scalar upper bound.

The remaining simple cubic seeds have even ordinary order $24\le O\le90$, with exactly $45-O/2$ links subdivided once. Short-ring transfers cover squares, pentagons, and bare hexagons, and handle marked or repeated-port triangles. A sterile triangle absorbs two ordinaires at fixed represented rank; strong induction terminates since order 24 has only three unmarked links, fewer than the six a sterile triangle needs. The high-girth cases are:

| Ordinary order | Proof |
|---|---|
| 24 | [Hexagon and 2-path incidence](rank46-o24/README.md) |
| 26 | [Ordinary order 26](rank46-o26/README.md) |
| 28 | [Even cotrees and feedback](rank46-o28/README.md) |
| 30 | [Feedback ledger](rank46-o30/README.md) |
| 32 | [Reached-size bounds and dense repairs](rank46-o32/README.md) |
| 34 | [Ordinary order 34](rank46-o34/README.md) |
| 36 | [Ordinary profiles, bounded obstruction and dense exterior](rank46-o36/README.md) |
| 38 | [Feedback capacities and ordinary exchanges](rank46-o38/README.md) |
| 40 | [Ordinary order 40](rank46-o40/README.md) |
| 42 | [Clean reductions, literal factors and local certificates](rank46-o42/README.md) |
| 44 | [Deficiency-one reduction and three-shortcut repairs](rank46-o44/README.md) |
| 46, 48 | [Literal factor 78 and portable repairs](rank46-o46-o48/README.md) |
| 50, 52 | [Literal and virtual factors](rank46-o50-o52/README.md) |
| 54, 56 | [Seventeen- and eighteen-mark orders](rank46-o54-o56/README.md) |
| 58–90 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

Together these prove the constructive theorem and finish the upper bound for every connected simple root.

## Attainment

The [lower witness](rank46-witness/README.md) has 207 vertices and 252 edges. Its line-graph adjacency inertia is exactly $(137,1,114)$, so the signature is 23. Independent exact rational congruence and characteristic-polynomial counting agree.

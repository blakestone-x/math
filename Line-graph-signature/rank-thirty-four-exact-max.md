# Exact line-graph adjacency signature maximum at cyclomatic number 34

**Theorem.** Among finite connected simple graphs with cyclomatic number 34, the maximum adjacency signature of the line graph is **17**. This is the rank-34 case of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not a proof of the conjecture for every rank.

## Upper bound

Apply the [cubic-expansion acyclic-matching inequality](forest-bounds.tex) and the [rank-34 structural reduction](rank34-reduction/README.md). These reduce the upper bound to constructing sixteen acyclic matching edges in the remaining simple bridgeless cubic seeds. Such a seed has even ordinary order \(18\le O\le 56\), with \(R=33-O/2\) distinct marked links, each subdivided once.

For ordinary girth four and five, use the [portable square and pentagon transfers](rank22-final-transfers/README.md). At ordinary girth at least six, a decorated six-cycle must be a bare ordinary hexagon; the [portable bare-ring replacement](rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) includes marked spoke and low-cut cases. The child in each case has represented parameter 32, for which the [constructive rank-32 theorem](rank-thirty-two-exact-max.md) supplies fifteen acyclic matching edges. The transfer adds one. The other high-girth cases are covered as follows.

| Ordinary order | Certificate |
|:--|:--|
| 18 | [Three unmarked links and rooted marked trees](rank34-reduction/ordinary-order-18.md) |
| 20 | [Forced pure marked hexagon](rank34-reduction/README.md#first-two-ordinary-orders) |
| 22 | [Exact residual marking certificates with complete coverage](rank34-o22/rank34-publication.md) |
| 24 | [Deficiency and small exterior proof](rank34-o24/README.md) |
| 26 | [Complete deficiency and exterior proof](rank34-o26/README.md) |
| 28 | [Analytic cycle rank and cut-shore proof](rank34-o28/README.md) |
| 30 | [Deficiency and quotient proof](rank34-o30/README.md) |
| 32 | [Deficiency proof with independent literal quotient audit](rank34-o32/README.md) |
| 34 | [Analytic ordinary-order-34 proof](rank34-high-orders/ordinary-order-34.md) |
| 36–56 (even) | [Analytic high-order proof](rank34-high-orders/README.md) |

For ordinary seeds with triangles, the [portable rank-30 reductions](rank30-reduction/README.md) handle repeated exterior neighbors and marked triangles or spokes. In the remaining sterile case, contract the triangle and mark a spoke, preserving \(R=33-O/2\). The [spoke-absorption lift](rank18-sterile-triangle-absorbs-spoke-subdivision.md) then restores the smaller ordinary-order matching without loss. The order-18 base cannot have a sterile triangle, as it has only three unmarked links while a sterile triangle and its spokes need six. The induction closes all triangle cases. The inequality gives \(s(L(G))\le 34-1-16=17\).

## Attainment

The [rank-34 exact witness](rank34-reduction/README.md#exact-lower-witness) attaches one square by a bridge to the sixteen-module rank-33 amplifier. Its 153 vertices and 186 edges give cyclomatic number 34. Rational congruence and independent characteristic-polynomial root counting both give line-graph inertia \((101,1,84)\), hence signature 17. The coefficient stream after removing the zero factor has SHA-256 `0dbfc99178b0d4015178f44fca386b67306cff134fbb1a6c1aa5e40fc3159828`.

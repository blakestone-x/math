# Exact line-graph adjacency signature maximum at cyclomatic number 24

**Theorem.** The maximum adjacency signature of the line graph of a finite connected simple graph of cyclomatic number 24 is **12**. This proves the rank-24 case of Paone–Paone Conjecture 5.4. As in the earlier ranks, the assertion at arbitrary cycle rank is a separate problem.

The [rank-24 reduction](rank24-reduction/README.md) handles arbitrary pendant trees, bridges, long chains and parallel-bundle configurations. It reduces to an eleven-edge acyclic matching in connected simple bridgeless short cubic seeds of ordinary orders $12,14,\ldots,34$, with exactly $23-O/2$ links marked and subdivided once.

- Orders 12, [14](rank24-o14/README.md), and [16](rank24-o16/README.md) are fully proved.
- Order 18 with ordinary girth at least six is [fully verified](rank24-o18-final/README.md): all five types and all 100,291,500 marked instances. Ordinary girths four and five were covered by the portable ring switches, and triangles by the marked-triangle switch or contraction to the complete order 16.
- Every triangle-free seed of the remaining ordinary orders 20 through 34 is covered by the [portable ring transfers and matching quotient bounds](rank24-reduction/README.md). For a triangle-bearing seed, use the four-side transfer for a repeated outside neighbor, the marked triangle switch for any triangle or spoke mark, and otherwise contract a sterile triangle. The contraction stays simple and bridgeless. Add one mark on a spoke at the contracted center to exactly reach the smaller quota. The [absorption lemma](rank18-sterile-triangle-absorbs-spoke-subdivision.md) lifts the eleven-edge matching with forest endpoints. Induction starting from complete order 18 and continuing through even ordinary orders to 34 exhausts these triangle cases.

Thus the [cubic-expansion forest bound](forest-bounds.tex) gives $s(L(G))\le24-1-11=12$ for all roots at the stated rank. The [108-vertex, 131-edge lower witness](rank24-reduction/README.md#exact-lower-witness) has exact inertia $(71,1,59)$, hence signature 12. Exact rational congruence and the independent characteristic-polynomial run agree.

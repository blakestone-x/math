# The eighteen-point case of Erdős–Pach, problem 132

**Theorem.** Every set of exactly eighteen distinct points in the Euclidean plane has two distinct positive distances, each realized by at most eighteen unordered pairs of points.

**Scope.** This is a proof for exactly eighteen points. It is not a proof of the conjecture for arbitrary point counts. The finite enumerations cited below have exact, replayable certificates; the last two saturation calculations use univariate rational polynomials, not sampling.

## Proof

Let H be an eighteen-point counterexample. The Hopf–Pannwitz diameter bound says that the diameter occurs on at most eighteen pairs. Thus every other distinct distance in H occurs on at least nineteen pairs. There are only 153 unordered pairs. Ten or more distances would require at least 1+9·19=172 pairs. The [seven-distance maximum theorem of Amit and Claude](https://hexagonmath.org/pdf/2610.00534v3) rules out seven or fewer distances at eighteen points. Thus H has eight or nine distances.

The [nine-distance proof](../../notes/Fathom-proof-batch-2026-12-11-1009utc.md) rules out nine. In the eight-distance branch, the [small-hull reduction](../n18-eight-lowhull-1009/theorem.md) and the upper-hull exclusions leave nine, ten or eleven strict hull vertices. The [eleven-hull proof](../n18-eight-h11-complete-1011/theorem.md) eliminates eleven. At nine hull vertices the small-hull reduction forces a nine-cycle of diameter edges. At ten hull vertices the [ten-hull proof](../n18-eight-h10-forest-and-reduction-1012/theorem.md) forces a nine-cycle as well. Its ten-hull restriction permits classes 134, 293 and 343.

With a diameter nine-cycle, the [population-free rank enumeration](../n18-eight-c9-rank-1007/theorem.md) produces the regular nonagon and 474 nonregular classes. The regular nonagon has [at most twelve sites](../n18-eight-regular9-1007/theorem.md) in any extension with at most eight distances. The rank enumeration and its exact gap certificates exclude 466 nonregular classes. Batch 1007 excludes class 361 by exact saturation, and the [finite-model proof](../../notes/Fathom-proof-batch-2026-12-11-1008utc.md) excludes classes 59, 291 and 325. Only 134, 293, 343 and 344 remain.

The [first final saturation](../n18-eight-c9-family-a-1013/theorem.md) bounds any eight-distance extension of 134 or 293 by sixteen sites. The [second final saturation](../n18-eight-c9-family-b-1013/theorem.md) bounds any such extension of 343 or 344 by twelve sites. All four bounds are independent of the number of strict hull vertices of the putative full set. Thus no remaining eighteen-point counterexample exists. ∎

## How to review

Start with the two final saturation packets. Both use five selected points on one of the core's forced circles: a new point either has three old distances to these anchors or is their common circumcenter. Each old-distance triple gives a rational candidate on the relevant one-parameter family. The certificates impose the one-new-distance rule on the candidate's distances to the entire core and bound the surviving candidates at every parameter. There is no need to solve the exceptional polynomials over the reals or to prove all surviving candidates can coexist.

Then replay the dependency branches if desired. The earlier proof for exactly seventeen points is in [batch 992](../../notes/Fathom-proof-batch-2026-12-11-992utc.md). The general problem is [Erdős Problem 132](https://www.erdosproblems.com/132).

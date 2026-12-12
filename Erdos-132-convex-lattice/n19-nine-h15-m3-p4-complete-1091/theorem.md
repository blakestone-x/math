# All three-edge diameter paths excluded at fifteen hull vertices

**Theorem.** If nineteen distinct planar points have exactly nine distances, at least twenty occurrences of the second-largest distance d, and fifteen strict extreme vertices, their diameter graph cannot be P4 (a path with three edges), ignoring isolated vertices.

The previous [separated-path proof, batch 1047](../n19-nine-h15-m3-p4-separated-1047/theorem.md) excludes the four types whose active vertices are pairwise nonadjacent. The present proof excludes their entire complement, the seven necessary P4 types with at least one cyclic active adjacency. In the 123-type three-diameter census used here they are U0, U3, U23, U24, U25, U26, and U104. The verifier selects by graph degrees and cyclic adjacency, and cross-matches the independent JavaScript census by actual dihedral equivalence.

## Bound of seven off-hull d-pairs

Label the diameter path A–B–C–E. The second-distance degree of a nonextreme Q is the number of its d-neighbors among these four vertices: for any inactive site, its radius-d disk contains the whole set, and every nonextreme other than the center lies strictly inside it by strict convexity. The diameter pairs only join extreme vertices. The four off-hull sites contribute all off-hull d-pairs, each counted once.

The standard cap restriction implies that diameter endpoints are nonconsecutive in the hull order. By the unique-partner ear argument, a d-contact to A puts Q in the open ear of B, and a d-contact to E puts Q in the open ear of C. Those two ears are disjoint because B and C are nonconsecutive. The ear of B is within the closed d-disk of B (its two hull neighbors are not diameter neighbors), with all nonextreme points strictly inside; hence Q cannot contact A and B simultaneously. Likewise it cannot contact C and E simultaneously.

The only possible double contacts are AC, BC and BE. This graph of allowed pairs is triangle-free, so a nonextreme has at most two contacts. A double AC contact lies in B's ear, strictly on the side of line AC containing B, because neither A nor C is adjacent to B. Equal d-circles about A,C have at most one intersection on that side. The same argument gives at most one BE double in C's ear.

For BC, write B=(0,0), C=(D,0), A=(x,y) with y>0, where D is the diameter and x²+y²=D². If there are intersections of the two d-circles, they are (D/2,±s) with s=√(d²−D²/4). For the candidate X on or below line BC,
```
|X−A|²−d² = D(D−x)+2ys > 0.
```
The positive term follows from x<D. This candidate cannot be a nonextreme point, since no distance involving a nonextreme exceeds d. So BC allows at most one double as well. Four nonextremes, at most three of degree two, give at most 4+3=7 off-hull d-pairs. This is the same population-independent pair classification as in the [earlier hull-fourteen path proof](../n19-nine-h14-m3-p4-long-1036/theorem.md).

## Exhaustive check

At least thirteen whole-hull d-pairs are therefore necessary. The inherited nine-rank geometry and exact bounded-search engine are documented in [batches 1087 and 1088](../../notes/Fathom-proof-batch-2026-12-11-1088utc.md). For each selected diameter type, independently enumerate the complete hull markings in Python and JavaScript. In the grouped engine, apply the necessary conditions to exhaustive fixed chunks, then deduplicate all remaining markings across the ten chambers. There are 149,175 full masks, 69,006 grouped visits, and 102 residual rows reducing to 64 terminal masks. A literal length-nine d-cycle with a disjoint diameter cover excludes one mask via the inherited twelve-site cap. The other 63 masks close in all 630 exact rank chambers, with 4,136 visits and zero cutoffs in each of the two search orders.

Run `python3 verify.py` with Python 3 and Node. The optional reverse order is `python3 verify.py --reverse`. Only the diameter-path family is claimed closed here, not the remaining matching sector or the full nineteen-point case.

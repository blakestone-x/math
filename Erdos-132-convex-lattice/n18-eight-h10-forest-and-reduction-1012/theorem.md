# Ten strict hull sites: reduction and diameter-forest exclusion

**Theorem.** An eighteen-point Erdős–Pach counterexample with exactly eight distances and ten strict hull vertices has a nine-cycle of diameter edges. In the notation of batch 1007, its induced cycle word is one of classes 134, 293, 343. This is a reduction; it does not rule out these classes.

## Rank search and partition

Use the size-generic cap descent, ear/wedge, crossing, ordered-product, cyclic-trapezoid and ordered-anchor rules justified in the [twelve-hull proof](../n18-h12-eight-complete-1003/theorem.md). The [cover-four obstruction](../n18-diameter-cover/eight-distances-cover4-994/theorem.md) forces diameter cover at least five, and all diameter endpoints lie on the strict hull. Therefore the number of diameter edges is between five and ten, inclusive. Here there are eight nonextreme sites. No pair of nonextreme sites can be a second-distance pair, and at most two second-distance neighbors of each nonextreme lie on the strict hull by the ear/wedge profiles. Consequently every search contains at least 19−16=3 marked second-distance edges on the hull.

The independent Python census reconciles all 23 admissible diameter types and 6,550 thresholded rank-seven markings. The complete native first pass uses 127,360 grouped visits. All 209 residual rows are retried exhaustively in ten chambers, using 4,776,657 visits with no cutoffs; there are 711 rowwise-distinct words.

| Diameter graph | Residual rows | Full words |
|---|---:|---:|
| Forest | 183 | 586 |
| Five-cycle | 3 | 23 |
| Seven-cycle | 8 | 0 |
| Nine-cycle | 15 | 102 |

The five-cycle words are covered by the [symmetric six-rank closure of batch 1011](../n18-eight-c5-symmetric-1011/theorem.md) and the [companion chiral closure](../n18-eight-c5-chiral-1012/theorem.md). The 102 nine-cycle words restrict to 46 regular nonagons (already excluded by batch 1007), 37 words in certified impossible classes from batches 1007–1008, and 19 in unresolved classes (13 in class 134, 5 in class 293, 1 in class 343). The restriction is taken on the vertices of the degree-two core in convex order; all rank orders are compressed before canonical dihedral comparison. Class 344 does not occur in this ten-hull census; the absence is not an exclusion from the nine-hull case.

## Exact forest exclusion

An isosceles trapezoid on four strict hull sites forces a circle. Circles sharing at least three sites are the same circle. This forces all ten hull sites to be cocircular in 570 forest words, excluded by [batch 1010](../n18-eight-circular-h10h11-1010/theorem.md). The other 16 occurrences give five distinct dihedral classes. Four have exact rational positive-gap Gram-determinant certificates; these are expanded and checked with rational arithmetic in `verify-cm.py`.

For the remaining word (index 2, starting at zero), the full distance matrix has rotation symmetry i↦i+2 and reflection i↦−i. A permutation preserving all pair distances on three or more noncollinear points extends uniquely to a Euclidean isometry. The order-five isometry is a nontrivial rotation, and the point orbits form concentric regular pentagons. The center lies in the strict hull interior. In cyclic order the two orbits alternate, so the rotation angle advancing two vertices is 72 degrees. Reflection preserves each pentagon, fixes vertex 0, and sends the ray of vertex 1 to that of vertex 9. Thus their alternating rays have relative phase 36 degrees. The even pentagon has smaller radius, since its consecutive edges have rank 2 versus rank 3 in the odd pentagon. With its radius as unit let g be the odd radius. Strict convexity at an even site gives g cos(π/5)<1 by comparing that site with the midpoint of its two odd neighbors. Hence 1<g<2/φ<5/4 for φ=(1+√5)/2.

There are seven old squared distances. A new site in an eight-distance set sees these old distances and at most one new squared distance. Among the five even pentagon anchors at least three distances are all old or at least three are all the same new distance. Up to the dihedral group of the pentagons, the two three-anchor subsets are (0,2,4) and (0,2,6): the omitted pair of even anchors is adjacent or nonadjacent in the even pentagon. In the old case choose the unknown point by subtracting the three anchor-circle equations and solving the resulting linear system, then impose one original anchor equation. In the new case the point is the circumcenter of the three anchors. All chosen anchors are noncollinear. For every remaining old site, its squared distance to the candidate must equal one of the seven old ones or the single designated new distance. In the old-anchor case the designation can be any nonanchor index, or absent. In the equal-new-anchor case use its first anchor to designate the distance. This is exhaustive even if no new length occurs, and allows candidates outside the hull, which only enlarges the set being tested.

The algebra uses Q(√5)[g], storing x and y/sin(π/5), so the norm is x²+sin²(π/5)y². Clear the nonzero linear-system denominator and use products to represent finite disjunctions and polynomial gcd for common zero conditions. Excluding coincidences with an existing site is safe: when the two numerator coordinate differences vanish together the additional vertex is not distinct. For each remaining nonconstant polynomial take the rational norm and an exact real root count in the radius interval.

The common center is permitted in the covering set and its coincidence factors are also removed. The exact checker finds no generic noncenter site and no remaining interval root. Thus the only possible extra site is the center and this last forest model has at most eleven sites in any eight-distance extension.

## Replay

- `python3 verify.py` restores the hash-checked native receipts, checks the forest/cycle partition, reconstructs the five noncircular forest classes, and checks the positive-gap certificates.
- `python3 audit.py` independently reconstructs the marking census. `python3 verify.py --pure-retries` reproduces all terminal retry receipts with the pure JavaScript label engine; `--native` regenerates first pass and terminal retries with the native engine. There are no accepted cutoffs.
- After `verify.py`, run `python3 c9.py` for the C9 restriction tally. Its compact representatives are the relevant zero-based canonical words in batch 1007. Run `python3 c5-match.py ../n18-eight-c5-symmetric-1011/hull-words.json ../n18-eight-c5-chiral-1012/hull-words.json` for exact source matching of the two C5 closures.
- `python3 pentagon.py` (SymPy required) replays the separate algebraic saturation of the forest's final word. Run the companion chiral packet's checker for its own saturation.

# Eleven strict hull sites are impossible at eighteen points with eight distances

**Theorem.** An eighteen-point Erdős–Pach counterexample with exactly eight distinct distances cannot have eleven strict hull vertices.

The counting and input rules are those of the [twelve-hull proof](../n18-h12-eight-complete-1003/theorem.md), with eleven strict hull vertices and seven nonextremes. The [diameter-cover obstruction](../n18-diameter-cover/eight-distances-cover4-994/theorem.md) requires at least five diameter edges and cover number at least five. Hopf–Pannwitz bounds the diameter edge count by eleven, since all diameter endpoints lie on the strict hull. The other seven lengths each occur at least nineteen times.

## Complete rank search

For each diameter type use the same size-generic cap descent, crossing, ear/wedge, ordered-product, cyclic-trapezoid, and ordered-anchor SSS rules as in the twelve-hull proof. For a hull diameter marking let C be the conservative ear/wedge bound on second-distance neighbors of one nonextreme. At least 19−7C second-distance edges lie on the hull, because two nonextremes cannot be at that distance. All admissible forests and cyclic types are covered. In particular this search does not assume an n17 forest, hull population shortcut, or circle exclusion.

The independent Python census reconciles the diameter types and marking counts orbit-by-orbit. The native complete run gives 230 admissible diameter types, 80,288 full markings and 886,450 grouped visits. All 264 residual rows exhaust all ten chambers without cutoff, with 1,535,174 terminal retry visits and 646 rowwise-distinct full words. Partitions by diameter graph are:
 
| Diameter graph | Residual rows | Full words |
|---|---:|---:|
| Forest | 233 | 591 |
| Nine-cycle component | 30 | 35 |
| Eleven-cycle component | 1 | 20 |

No five- or seven-cycle leaves a full word. The global [eleven-cycle exclusion](../n18-eight-c11-1006/theorem.md) rules out the final row of the table.

## Forest words

Circles from isosceles trapezoids merge whenever three distinct strict hull sites are shared. This forces the entire hull to be cocircular in 569 of the 591 forest words, contrary to the [cocircular hull exclusion](../n18-eight-circular-h10h11-1010/theorem.md).

The other 22 occurrences reduce to 21 dihedral classes after compressing unused ranks. In 20 classes, exact rational linear combinations of vanishing four-point Gram determinants give a nonzero polynomial with nonnegative coefficients in the positive squared-distance gaps. The exact multiplication and sign checks are in `verify-cm.py`; a numerical linear-program search is not a proof input.

In the last class (zero-based index 18 of this forest reduction), the same cyclic-trapezoid criterion proves that ten sites lie on one circle and that those ten contain all nine diameter edges. The circle subset argument from batch 1010 applies to a set of ten sites without needing them to be the entire eleven-site hull: Kneser gives one regular grid of order ten through seventeen or two regular pentagon cosets. The exact grid saturation from batch 1010 also needs only the ten circular sites, not that they exhaust the hull, and it precludes eighteen sites. Two distinct pentagon cosets at phase strictly between zero and 36 degrees have exactly five pairs at their maximum chord. Since the nine prescribed diameter pairs are within the ten circle sites, this is a contradiction; the endpoint phase that yields a regular decagon is already a regular grid case.

## Nine-cycle words

Restrict each of the 35 words to the nine cycle vertices and canonically compress the ranks modulo the cyclic and reflection symmetries, as in the [nine-cycle rank reduction](../n18-eight-c9-rank-1007/theorem.md). Twenty-four restrictions are homogeneous in all chord offsets and force a regular nonagon, whose [exact saturation bound](../n18-eight-regular9-1007/theorem.md) rules out eighteen sites. Seven restrictions are class 133 and two class 204; both classes have positive-gap determinant certificates checked here. The final two restrictions are class 134, which is not excluded as a bare nine-cycle: we use the full eleven-hull words.

For these two words relabel the cycle vertices in convex order as T=(2,1,0,9,8,7,5,4,3), using the original hull indices. The induced nine-site matrix is invariant under the rotation i↦i+3 and reflection i↦2−i in the new labels. The corresponding isometries are a 120-degree rotation R and a reflection, and the equal within-orbit chords |T₀T₃|=|T₂T₅| show that the orbits of T₀ and T₂ have the same radius (a 120-degree chord is √3 times its radius). These six sites are therefore cocircular around the rotation center. Use its radius as the unit, and use (x,y/√3) for Cartesian coordinates. After choosing axes and handedness, the first three cycle sites have coordinates (c,−b), (s,0), (c,b); the next two groups are their R and R² images, with R(x,y)=((−x−y)/2,(3x−y)/2).

The original hull site 6 is equidistant to cycle sites 0 and 2, so it lies on their perpendicular bisector, the reflection axis, and can be written (−e,0). No sign of e is needed for the algebra. The full word gives the same distances from original site 10 to the R²-images of each cycle vertex as from site 6 to those original cycle vertices. Three noncollinear anchors determine a point uniquely, so original site 10 is R² applied to original site 6. These statements are checked for both words in `ideal.py` directly from all pair ranks. The original circular order or its reflected version gives the same model after a rigid motion.

Substituting this model into the equal-rank squared-distance equations, together with c²+b²/3=1, gives the same seven quadratic polynomials for both words (up to nonzero constant factors). The standard-library rational checker derives the constant 1 in their ideal using S-polynomial and reduction steps, with fourteen stored basis rows and nine processed pairs. Every such step remains within the ideal; no floating feasibility test or theorem about algorithmic completeness is used to infer contradiction. Hence the two full eleven-hull words are impossible, without asserting impossibility of bare class 134.

## Replay

Run `python3 verify.py` to verify the complete frozen rank receipts, exact positive-gap witnesses, all cycle restrictions, and the final two-word rational contradiction. It restores the large receipts from hash-checked text parts. Run `python3 audit.py` for the independent input census. Optional `--native` or `--pure` regenerates the full search with the indicated engine and checks terminal records against the archive. The proof covers exactly eleven strict hull vertices in the eight-distance branch, not the remaining smaller hulls.

The frozen record was independently checked against an exact Python marking census, and all 264 complete retry records were reproduced by the pure JavaScript label engine, including the 69 nine-diameter retries. See `audit.out` and `pure-retries.out`. The full first pass was run in the native engine. An independent audit also reconstructed the geometric assumptions and the final sign-free polynomial contradiction for both complete class-134 extensions.

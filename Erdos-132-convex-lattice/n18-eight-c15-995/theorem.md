# Eighteen points, eight distances: the fifteen-diameter cycle is excluded

## Scope and result

Suppose X is a hypothetical 18-point Erdős–Pach counterexample with exactly eight distances. The separately verified eight-distance reduction gives diameter vertex-cover number at least five and at most fifteen strict hull vertices. No n17 forest theorem is used here.

**New scoped result.** A fifteen-vertex simple diameter cycle cannot occur. More generally, every planar diameter fifteen-cycle contained in a set with at most eight distances has regular fifteen-gon vertices.

The diameter graph of the hypothetical counterexample is therefore either a forest, or one odd cycle of length 5, 7, 9, 11 or 13 with pendant leaves and isolated vertices. The remaining five cycle lengths are NOT asserted excluded.

## Primary graph inputs and their exact use

Amit–Claude v3, Lemma 8, records strict extremality of diameter endpoints, crossing of disjoint diameter segments, and the odd-cycle property: https://hexagonmath.org/pdf/2610.00534v3 . These are not n17-specific statements. Applied to the vertices of any alleged diameter cycle, Hopf–Pannwitz forbids additional diameter chords, so Lemma 8 applies to that induced cycle and makes it odd.

Here is a direct explanation of the pendant-leaf structure, avoiding any appeal to the unresolved general thrackle conjecture. If an edge had both endpoints outside a fixed odd diameter cycle, it would cross every cycle edge once. Both endpoints lie outside the convex hull of the cycle (they are strict vertices of the full hull), hence in its unbounded face. A path between two such points has even mod-two intersection number with a closed curve, contradicting the odd number of crossings. Multiple concurrent crossings may be split by an arbitrarily small perturbation, preserving their mod-two count. Thus every diameter edge touches the cycle. An outside point cannot have two cycle neighbors: on those cycle vertices and that point there would be k+2 diameter pairs among k+1 points, contrary to Hopf–Pannwitz. There are no additional cycle-to-cycle chords by the same bound. Consequently every other active point is a pendant leaf on the unique cycle, and all remaining points are isolated.

A triangle cycle gives a three-vertex cover and is impossible by the new cover≥5 theorem. The hull bound leaves odd cycle lengths 5 through 15. The following calculation removes 15.

## Fifteen-cycle order and monotone chains

Number the cycle vertices V0,...,V14 in counterclockwise convex order. Every diameter edge crosses every nonincident diameter edge. Removing an edge's endpoints leaves a path whose consecutive vertices alternate sides of its supporting line. The endpoint separation in convex order must therefore be 7 or 8; the cycle is the canonical star with edges Vi Vi+7. This is the elementary diameter-cycle ordering argument also used in Amit–Claude's Lemma 11.

For fixed i, the seven chords Vi Vi+k, k=1,...,7, are strictly increasing. To verify this, take adjacent vertices Vj,Vj+1, with j=i+k and 1≤k≤6. Their common diameter neighbor is Vj+8. The perpendicular bisector of Vj Vj+1 runs from the midpoint of that hull side to Vj+8. Its intersection with the convex hull has precisely those endpoints. Vi lies strictly on the same side as Vj, by cyclic order, so Vi is closer to Vj than to Vj+1. This proves each consecutive strict comparison; no population count is involved.

Encode distances by ascending ranks 1,...,8, allowing an unused rank if the hull has only seven distances, and give the diameter rank 8. Every row of seven increasing chords ending in 8 then puts an offset-k chord in {k,k+1} for k≤6, while every offset 7 chord has rank 8.

## Complete chamber-free finite check

`verify15.py` searches these two-element domains for all 105 hull chords. It uses only two universally necessary geometric rules:

1. In a strictly convex quadrilateral, the sum of the diagonal lengths exceeds the sum of either pair of opposite side lengths. If the sorted pair of diagonal ranks is coordinatewise no larger than the sorted side ranks, that is impossible. The checker removes only combinations failing this necessary test; it does not add ranks as if they were lengths.
2. If two oriented base edges have equal length and points have the same ordered distances to their endpoints, SSS determines a unique point on each prescribed side of the base line. Matching same-side points gives an isometry, and matching opposite-side points gives a reflected isometry. The checker equates all corresponding distances. Duplicate images on the same side or an empty domain produce a contradiction.

Each propagation step removes only impossible values. At a branch every remaining value is tried. There is no search budget, floating-point calculation, gap-chamber assumption, cyclic-population bound, circle cap or nine-core rule. The independent Python implementation visits 167 nodes and ends at exactly seven full rank words. The former native implementation of the same two rules independently produced the same 167-node result.

For every leaf all chords of each fixed cyclic offset have the same rank. The seven offset lists, in order k=1,...,7, are

```
1 2 3 4 5 6 8
1 2 3 4 5 7 8
1 2 3 4 6 7 8
1 2 3 5 6 7 8
1 2 4 5 6 7 8
1 3 4 5 6 7 8
2 3 4 5 6 7 8
```

These are exactly the seven ways to skip a rank below the diameter. The verifier checks offset homogeneity for every full word, rather than inferring it from the seven displayed representatives.

## Why homogeneous offsets force a regular convex polygon

Offset 1 homogeneity gives one common side length s. Offset 2 homogeneity gives one common two-step chord length t. Thus every consecutive triangle Vi−1,Vi,Vi+1 has side lengths s,s,t. Its angle at Vi is fixed by the cosine rule. Strict convexity makes this the polygon's interior angle in (0,π), so all exterior turns are the same positive angle. Their sum is 2π, hence each is 2π/15. Equal sides with these constant turns determine, up to rigid motion and scale, the regular fifteen-gon by summing the successive rotated side vectors. This is an actual Euclidean regularity conclusion, not merely an isomorphism of rank tables.

## Excluding the eighteen-point extension

A regular fifteen-gon has seven distances. Its only additional site that can preserve a total of at most eight distances is its center. This point-level saturation fact was proved in the pinned n17 cover packet (regular15 minus one vertex), and independently replayed for the full polygon in the new n18 eight-distance packet using exact arithmetic in Q(2cos(2π/15)). It enumerates all 3430 old-distance assignments to triples among five fixed vertices. Any noncentral candidate has at most two incidences at the one new distance, so at least three of those five anchors have old distances; this makes the enumeration exhaustive. Only existing vertices result. The center is considered separately.

The full 18-point set would need three distinct extra sites, which is impossible. This completes the fifteen-cycle exclusion only.

## Further restrictions on the surviving short cycles

For a five-cycle, every cycle vertex must carry at least one leaf. Otherwise the other four cycle vertices cover every diameter edge. Conversely, if all five carry leaves, its diameter-cover number is exactly five: those five leaf edges are a matching, and the five cycle vertices are a cover. Hence this surviving branch has at least ten active points.

For a seven-cycle, let T be the set of cycle vertices carrying leaves. A four-vertex cover of its cycle is the complement of an independent three-set. Such a cover also covers all leaves precisely when the complementary three-set misses T. Therefore cover≥5 is equivalent to T meeting every independent three-set of C7. In particular |T|≥3. At equality the three leaf-parent vertices, up to rotation/reflection along the cycle, are either {0,1,2} or {0,1,4}. There must again be at least ten active points. These are combinatorial necessary conditions, not assertions that these branches are geometrically realizable.

The 9-,11- and13-cycle branches are left open, as are the surviving five- and seven-cycle branches. In particular no eighteen-point diameter-forest theorem is claimed.

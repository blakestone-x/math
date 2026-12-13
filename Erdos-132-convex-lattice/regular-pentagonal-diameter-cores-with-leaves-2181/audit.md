# Independent referee: a regular pentagonal diameter core with leaves (2181)

**PASS** for the stated theorem, as an independent nonauthor internal mathematical audit. No formal verification, peer review, priority or full-conjecture claim.

* theorem.md 98b4cc0b04ae43d15cb500210f87cffcddff67e652549f3cefef2a05b5eb39a4
* verify.py c63a077b1e76fc38506c9d7c47b9d314125f220e809255c0bb28136facae5281
* replay.txt 21f1e737e1b72c842c301184f0e8c80ca5d670c05643d840b3761f3a4f97c421
* raw concatenation in this order c59e50bf2512cda3da33a3f09eb1462794ecbb110f04cbf246b8d03eac1a61fa

The core is a regular pentagon with all five diagonals global diameters. Its order here is the star traversal, not boundary order. Isolates are unrestricted. The extra conclusions about number of leaves, unsupported sites and rarity of the minimum use both an outside diameter endpoint and μ(q)>n; without outside endpoints the conclusion of 2168 gives the requisite two rare labels instead. I checked that 2168 is exactly this leafless scope.

## Active vertices and bridges

Every active site is a strict extremum; in particular no third active vertex can lie on a line segment between two others. The disjoint diameter crossing test precludes an edge off the cycle by odd parity. The three successive remaining edges after deleting a core vertex force two of the four remaining vertices on either side of its diameter to a new endpoint. Convex order therefore places it in the gap between that vertex's two mates. Viewed at the vertex its direction is strictly between the mate rays, which span just θ. Both rays make positive dot product with any nonzero site displacement by the unit bound, so strict interior angular comparison proves (1), including when Y is a mate. Every new endpoint is a leaf. The diameter multiplicity is exactly 5+L.

For a q-pair at such a leaf, the larger of the comparison distances in (1) must be a diameter. This allows adjacent-pivot leaf pairs but not pairs with isolates. Across T_i T_{i+1}, the remaining two mates T_{i−1},T_{i+2} are on the same side since both arcs run into the same half-plane. Expanding the coordinates gives loss 2[cos x+cos y−1−cos(x+y)], equal to (2). Its first derivative is 4 sin(y/2) cos(x+y/2)>0, since x+y/2≤3π/10. The second is symmetric. The minimum offsets on either list are unique, independent of any tie between the two offset values. One leaf can contribute on both sides but the resulting pairs are different. In particular the core partners at offsets ±2 are distinct and uniquely identify the relevant bridge. Testing the smaller of a leaf's own complementary offsets against θ proves the q₀ floor; equality forces all midpoints and no occupied adjacency. For a singleton with both neighbors empty, equality of the two tight bridge losses forces identical complementary offsets. There is no converse claim merely from midpoints if some other pair raises q.

## Isolates and multiplicity

A q-pair of isolates would put each core diameter across the line of that pair because both closed half-lenses have diameter ≤q; even a point on the line cannot occur, since its diameter mate would share a closed half. This contradicts the odd cycle. At radius ρ>0 the largest distance to the core is controlled by the nearest vertex to the antipodal ray, and ties are exactly on positive vertex rays. The radius bound follows by substituting R−w in R²+ρ²+2Rρ cos θ, using R sin θ=a and R(1+cos θ)=H. At the center R<q₀, so there is no extra tie. Consequently j is at most five and (5) counts every q-pair once, with j extra incidences beyond the b first ones.

For g occupied pivots and r runs, L+i≤4 leaves at least one empty pivot. The occupied runs have g−r internal and 2r boundary edges, with wrap included. Hence i+L−g<r≤2; if this integer is one then j=5 and all g+r bridges are tight. Two runs require two separating empty pivots, leaving run lengths (1,1) or (1,2). With one unsupported site the singleton gives q=q₀ and excludes the adjacency. With one duplicate a singleton with only one leaf is impossible, so the singleton houses both duplicates and the other two pivots are adjacent and singly occupied. No assumption on the number of singly supported isolates enters this calculation.

## Minimum incidence

The chord to an adjacent core endpoint is u=2 sin(x/2). The corresponding tested bridge gives p≤F(x,θ)≤4aHu, whereas p/w=2H−w>4aH. The other nonmate core distances and adjacent-pivot leaf distances are bounded below by 2a>w. In the nonadjacent-pivot case the common mate has two consecutive core gaps on its sides, with one leaf ray exterior to each core-side ray inside the larger active interior angle. Thus the leaf rays span at least the core interior angle 3π/5 and their mutual distance is greater than w. Only a duplicate pair remains possible.

In the duplicate pattern all four exterior bridge minima agree by strict monotonicity. The duplicate offsets are x and θ−x with x<θ/2, and the internal bridge of the other run uses θ−x twice. Increasing and decreasing sides of the loss equation cross beyond x₀. I checked the signed radical expressions for all three tests at x₀, and p>.269 gives w>.15 while the duplicate separation is below .148. This makes m=w impossible in that pattern. For mixed minimum edges the function (p+t²)/(2t) decreases on (0,w] since w<√p. Any two isolate neighbors of an active site would lie in a cone of aperture θ<π/3, contradicting minimality. At m<w there is no core-isolate minimum by the radius bound.

For the B-graph the three directions lie in a common open semicircle by the core witness of the central site. The angular cell of the middle ray toward the opposite of its own witness is precisely the interval bounded by the two midpoint angles. Its upper endpoint minus λ−π/2 is π/2−(λ−β)/2≤π/3; the other difference is π/2−β/2≤π/3. Hence the two support rays span at least 2π/3. The second support lies at distance ≥q−m from X; even q=.809 and m=.204 give a squared lower bound above one. The contradiction gives degree ≤2 and at most b edges. This rederives the geometry of 2095 §5 without assuming its graph hypothesis.

For i=0 the two m ranges give at most 5+L+b and L+b+1 respectively. When i=1 there is no duplicate and at most six edges incident to the exceptional point, so m<w gives at most L+b+6=n, even allowing overcount at an active neighbor. At m=w the selected junctions have radius r in (.321,.324). Every supported isolate has ρ≥q₀−R>r cos θ, so its squared distance to the nearest junction is at most 4r²a²<w₀². Hence b=5, and 2r sin θ>w₀ gives zero B-internal minimum edges. The bound 5+L+6=n follows. Thus every rich leaf case has the minimum as a second, distinct rare distance.

## Supplemental audit

The rational verifier replayed byte-for-byte. I checked each rational guard, including the two enclosures for sin(θ/4), cos(3θ/4) and the positive square roots in the duplicate test. The independent diagnostic builds the actual star coordinates from their core rays by interpolation on the unit circle. It compares actual active maxima to the bridge list, tests subsets of the five radial junctions with or without a center and includes the non-midpoint duplicate transition. These are floating diagnostics, not an exhaustive Euclidean proof.

Euclidean diagnostics: [('active', 15280), ('dup', 5), ('rich', 45), ('unsupported', 5)]
Duplicate transition: x 0.243061045, p 0.271702634, w 0.155565559, separation 0.142076671

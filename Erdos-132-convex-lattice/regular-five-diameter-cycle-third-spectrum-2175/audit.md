# Independent referee: regular pentagon third spectrum (2175)

**PASS on the mathematical statement and proof for the precise whole-graph and rich-second hypotheses.** This is an internal nonauthor review, not external peer review or formal certification. No claim about arbitrary pentagons, attached leaves, #132 in general or priority.

Frozen SHA-256:
* theorem.md: fc3ac8b1e4f2e4d385299233c1259c9b125791c7904f9f095aa3fe14c476d31e
* verify.py: 156378b44b2bc6056e66174b7776a3daff3f5142cb5ff7000e8541dc02174a29
* replay.txt: fb067c21e038a5db8c154155e2ad6ad8b192ddadda7921e7f66a7c6b4718eddb
* raw concatenation in that order: dc3ca0d48618195b81735c3886a858559fd67b9a6f6708735379d9a104b51400

## Reconstruction

For any isolate all distances are at most q (second length), so an isolate-isolate q-pair puts A in a closed lens. In either closed half of that lens the horizontal coordinate of each point is between the centers; taking the vertically higher point, the opposite horizontal endpoint bounds the horizontal separation and vertical separation is no larger than the height. This proves closed half-diameter ≤q with boundary allowed. Each diameter would therefore have to cross strictly, impossible for the odd cycle (a vertex on the line cannot support a diameter either). The maximum over A on a radial line is attained at the vertex nearest the antipode, or two at a sector seam. Each of the five seams gives at most one q-site by strict radial monotonicity. The central point contributes none at q≥s>1. Thus q>s would give at most f+5 pairs. At q=s, counting the five outer sides and the seam, nonseam and interior sites gives exactly 5+2j+b, hence i<j≤5 and f≥1.

The seam cap radius satisfies R<.22 by 1+.22²+1.6(.22)>1.39>s². Every F–F pair is below .44, every cross pair above .78. Doubles give squared lengths s² twice, P²=1+R²−2cR twice, and (1−R)² once. The strict ordering (1−R)²<P²<1 follows from c<1 and 2c>R. Every other noncentral site has two distances above one by the two nearest outer angles to the antipode, errors at most 2π/5 with positive cosines. Consequently only doubles, optionally plus the unique center, can have d≤1, giving respectively 2j and five hits; with center j≥2. No multiplicity at the third rank is imported from the other two types of pairs.

For d>1, the largest sub-s value at an s-single is the runner-up. Its square has derivative of positive sign on the open sector since the positive contact radius strictly increases with t and cos(2α−t) strictly increases too. At t=0 the equal adjacent runner-ups give two hits, only five available sites; for 0<t<α only one, ten positions per length, and any excess singles may be placed below the hit level at distinct strictly positive angles if d>N. For 1<d<N no single is possible. At fixed d>1, each unsupported site has at most two hits by the intersection of two noncoincident circles. Every disjoint choice of 0,1,2 hits per such site is available: use sufficiently small distinct radii for zero, generic antipode sectors with radius r_d(t) for one and seams at r_d(α) for two, at most four seam sites needed. Their farthest lengths are strictly below s, precluding collisions with s-contacts. The achievable positive sums are exactly the displayed intervals, including b=0 and i=0 endpoints, with an empty sum range correctly discarded.

For f≤5, doubles attain 2f, and the center alternative gives 5≤2f with f≥3; otherwise d>1 gives ≤2(f−j). For 6≤f≤14 and 1<d≤N, the count is bounded by the even integer 2(b+i)≤f+4 because b≤5 and i≤j−1. If d>N then μ3≤min(10+2i,b+2i)≤min(18,f−1). The center alternative survives only through f=6 in this range. Taking j=ceil((f−4)/2), i=j−1 forces b=5 for even f and b=4 for odd; the N-level achieves the even bound. For f≥15 necessarily d>N since b+i+j≤14 otherwise, and j=5,i=4,b=f−9 achieves min(18,f−1), with the change at f=19. The drop from 18 at f=14 to 14 at f=15 is real. Checking the three formulas shows μ3=n only for f=5 and all five doubles; for f=5,d>1 gives ≤8 and a center gives only five. The claim about rarity when μ2≤n needs no third rank.

I inspected the actual 2168 and 1443 theorems including the 1443 attribution to Vesztergombi. Their statements are consistent with the cited context; no estimate or novelty inference from those papers is needed in the analytic argument.

## Diagnostics

I recomputed the three digests, replayed the frozen integer diagnostic under python3 -IB and compared stdout byte-for-byte. I also constructed configurations independently, computing the runner-up by sorting all five cross distances and enumerating all unordered distances of the full configuration. For 1≤f≤23 and f=73, at each population and representative third level I checked all support-count distributions in the attached diagnostic and the full displayed integer intervals. Output:
profiles, coordinate sets, unordered pairs: 300 10487 4503975
first 23 maxima: 2 4 6 8 10 10 10 12 12 14 14 16 16 18 14 15 16 17 18 18 18 18 18
equality: [(5, 0, 0, 'P')] ; M(73): 18

Floating-coordinate checks are only diagnostics; the arbitrary levels and unbounded f range follow from the proof above.

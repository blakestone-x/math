# 2296 independent mathematical review: FINAL PASS

I did not contribute to 2296. Its credited published predecessor
2242 §3 is my prior work; I reconstructed the local geometry here
because the hull and order assumptions differ. Verified theorem
b415574444eee816fe87392a11dc1f77070dc40b2c11db6bcaeaea4915eea0f8,
verify.py af69f548be473ea9b78cea73089f48c34b6edafa67e94ca6bb87de1781df8943,
replay.txt 64e1c3db4a60b3bba2b09361626cf705d9507820fd272861e948434abfaba6bf.
The author's assertion-enabled cold run matches exactly. Read all
five linked theorem files at 86b1e99d09af88319d8597798ea751ee094531b5;
in particular [2291](https://github.com/blakestone-x/math/blob/86b1e99d09af88319d8597798ea751ee094531b5/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md)
is byte-identical to the frozen theorem 385988a6... .

**Scope.** Nineteen sites, one nontrivial diameter tree of graph
diameter t>=4 and a star (edge included), no isolate-isolate unit
pair and m>=w, including equality. No hull assumption. 2291 Theorem 2
under exactly these premises supplies necessary masks, not the
conclusion. 2160 discards delta>=p. The three independent terminal
and star diameters give 3*2 acos(1/D)<=pi; hence D^2<=4/3 and
d^2>2-D^2>=2/3. Intersection and unit witnesses use actual pairs.

**Reduction.** With eps in {0,1}, a=t+3+eps, the active polygon
contains t+2 marks, j=2+eps doubles and no unsupported sites. Thus
there are 14-t-2eps singles: this is exactly the nonnegativity upper
bound t<=14-2eps. The two long-row orientations are the parity rows
of the path, in order, terminated by the star's leaves on one row,
its pivot on the other. Both choices of first parity are retained.
At the next jump it is the reversed first diameter, rather than the
original oriented edge, that supplies the wrap alignment. Of the
four ordinary gaps choose two arbitrarily when eps=0, or both leaf
gaps and either pivot gap for eps=1. The weak compositions per such
mask number C(16-eps,a-1). At the upper endpoint both (or all six)
masks with zero singles are still tested.

**Geometric signs.** On a seam the pivot and junction share their
abscissa; the junction is strictly nearer to every isolate by its
height bound, even for the virtual junction. An ordinary pair of
bases has exchanged D,1 distances, so the upper endpoints have
opposite abscissae and identical positive ordinate h=F(x-y).
For v<=0 their squared-distance average <=1 implies
u^2+v^2< x^2/4. Subtracting the squared junction distance from
the same average gives an affine function on [h-F(y),F(x)].
The two lower bounds stated are strictly positive, since
0<F(x)+F(y)-h<=max(F(x),F(y))<1 and y>0. These comparisons allow an
exterior or side pin. A point outside the polygon can insert at only
one edge: the active vertices remain strictly exposed by their
diameter mates. The two endpoints of that edge fall strictly below d.
Thus the angular far chain flanking rule applies at such a pin too;
no unproved assumption that all isolates lie in the polygon is used.

An active visible witness obtained by interpolation is valid for all
isolates because they are within one of both interpolation endpoints;
the midpoint of two distinct isolates lies strictly within all disks
(in particular at least two isolates are guaranteed by j). The 1899
acute scan applies by the scale above. In the unit rows the two
active extensions are distinguished by D against the appropriate
neighbors. Isolate rays are strictly inside the angle by the exterior
comparison. Distance from the moving ray to the predecessor strictly
decreases, to the successor strictly increases. Unit-row erasure
therefore keeps every true d-tie. For a single isolated target, the
short-arc interpolation against its partner requires at least one
strictly more distant bounding junction. Such a junction must be
unselected. For doubles the junction itself is strictly nearer than
the largest controller distance. This proves the necessary reciprocal
controller tests without a realization hypothesis for virtual points.

**Independent exhaustion.** independent.py uses direct parity orders,
recomputes active units from the strict-diagonal-sum criterion, finds
the opposite ordinary controllers by incidence, and implements
all-pair directed bit masks. It numbers singles by abstract path
labels and doubles separately; reconstructing the boundary order
is therefore a distinct step rather than assuming numeric order.
The outward unit normals turn counterclockwise in center order, and
inside each arc the same rotation traverses the unit list from its
successor direction toward its predecessor. The selected departing
junction follows that arc. All labels belong to the boundary of a
strictly convex body, so four distinct isolates cannot be collinear
or lose an endpoint from their quadrilateral. The independent
cyclic cut test rotates one chord to the initial vertex and locates
the other two endpoints on the same side. Their unordered pairs
then have strictly smaller sum than the diagonals.

All 40 block totals, maxima and terminal counts match the author's
table. Of 795,088 full layouts, 795,048 admit fewer than twenty
pairs, and all 40 with twenty have **exactly one** such disjoint
noncrossing pair of candidate isolate chords. The companion transcript
logs each of these forty layouts and the explicit forbidden pair.
All these putative contacts would have to occur for richness; their
diagonals are at most d, a contradiction. This is a finite implication
on necessary masks, not a classification of realizable placements.

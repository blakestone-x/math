# A six-distance-core obstruction for Erdős–Pach #132 at seventeen points

**Theorem.** Let X be a set of 17 distinct points in the plane with at most one realized distance occurring between 1 and 17 unordered pairs. Then every 13-point subset of X determines at least seven distances. In particular, if the diameter graph of such an X has a vertex cover of size four, its 13-point complement determines exactly the seven non-diameter distances. The argument does not rule out diameter covers of size four or more.

## Counting and classification inputs

The Hopf–Pannwitz diameter bound makes the diameter the unique rare length. (Two diametral segments must meet, hence the diameter graph is a straight-line thrackle with at most n edges; see, for example, [Amit–Claude, Lemma 8 and references](https://hexagonmath.org/pdf/2610.00534v3).) Call all other realized lengths common; each occurs on at least 18 pairs. At most seven common lengths fit into the 136 total pairs. By [Amit–Claude v3, Theorem 1](https://hexagonmath.org/pdf/2610.00534v3), a seven-distance planar set has at most sixteen points. Thus X has exactly eight lengths, including seven common lengths, and the diameter occurs on at most 136−7·18=10 pairs.

By [Amit–Claude v3, Theorem 28](https://hexagonmath.org/pdf/2610.00534v3), a 13-point planar set with at most six distances is, up to similarity, exactly one of the following: the regular 13-gon, the regular 12-gon with its center, and the triangular lattice set H described below. All three have six lengths. Suppose a 13-point subset B of X is one of them. Exactly two lengths are new relative to B. They must include a common length, because at most one length of X is rare.

## The regular 13-gon

An added point different from the center has at most two incidences of any given length to the ring: its circle of that radius intersects the circumcircle in at most two points. If none of the four added points is the center, each new length therefore appears on at most 4·2+6=14 pairs, impossible. If one added point is the center, it is strictly interior and not a diameter endpoint. Every ring length already occurs on 13 ring pairs, hence cannot be the diameter of X, which has at most ten occurrences. Consequently every diameter pair touches one of the other three added points. This contradicts the [previous size-three diameter-cover obstruction, pinned at eb680575](https://github.com/blakestone-x/math/blob/eb68057552a4fb5f533224021a3f27b37f5fde4f/Erdos-132-convex-lattice/n17-diameter-cover/README.md).

## The regular 12-gon and its center

Every added point is different from the old center. Each new length has at most two incidences from this point to the ring, and at most one to the old center. It also has at most five incidences among the four added points, since four distinct points in the plane cannot be pairwise equidistant. Thus each new length occurs on at most 4·3+5=17 pairs, impossible.

## The triangular lattice H

Put ω = exp(iπ/3) and use triangular coordinates (a,b) for a+bω; the squared norm is a²+ab+b². Here H consists of the thirteen lattice points with squared norm 0, 1 or 3. The six squared lengths are
$$\{1,3,4,7,9,12\}.$$
For example these follow directly by subtracting the thirteen integer coordinate pairs of the indicated norms; their multiplicities are respectively (24,18,15,12,6,3). Geometrically H consists of the origin and two concentric regular hexagons of radii 1 and √3, rotated 30 degrees relative to each other. This identifies the lattice representative in the classification: neither of the other two shapes can be similar to H, since a circle other than the two displayed ones contains at most two vertices of each ring and possibly the origin.

Any new common squared length must have at least 13 pairs between H and the four added points: it has no pairs within H and can have at most five pairs within the four added points. So some added point P realizes that squared length to at least four points of H. The point P is not the origin. A circle about P meets each of the two concentric circumcircles in at most two points, so at least one ring supplies an equidistant pair. The perpendicular bisector of that pair passes through the origin and is one of the six reflection axes of H. Up to a symmetry of H, P lies at positive radius t on either an inner-vertex axis or an outer-vertex axis.

For a ring vertex of squared norm r and projection u onto the chosen directed axis, the squared distance to P is t²+r−2tu. The projection lists, with multiplicities in parentheses, are:

| Axis | Inner ring (r=1) | Outer ring (r=3) |
|---|---|---|
| Through an inner vertex | 1 (1), 1/2 (2), −1/2 (2), −1 (1) | 3/2 (2), 0 (2), −3/2 (2) |
| Through an outer vertex | √3/2 (2), 0 (2), −√3/2 (2) | √3 (1), √3/2 (2), −√3/2 (2), −√3 (1) |

If the common circle about P also contains the origin, four incidences would require vertices of both rings; equality with the origin's squared distance imposes t=1/(2u) on the inner and t=3/(2u) on the outer ring, with u positive. On an inner axis these lists intersect only at t=1, the old inner vertex. On an outer axis the inner radius option 1/√3 is neither of the outer options √3/2 and √3. Thus a genuinely new point realizing a new squared length at least four times cannot use the origin.

It must therefore hit two vertices of each ring. If their duplicated projections are a on the inner and b on the outer ring, equality imposes t=1/(b−a), with b>a. On an inner axis the possibilities are t=1 (old), t=2 (squared distance 7, old), or t=1/2 (squared distance 7/4). On an outer axis they are t=1/√3 or 2/√3, both giving squared distance 7/3. In the three remaining cases direct substitution into the two projection lists and the distance t² to the origin gives:

| P in triangular coordinates, up to symmetry | Its entire squared-distance spectrum to H |
|---|---|
| (1/2,0) | {1,3,7,9,13,19}/4 |
| (1/3,1/3) | {1,4,7,13,16}/3 |
| (2/3,2/3) | {1,4,7,13,19,25}/3 |

All listed lengths in each row are new, and each row has more than two. This contradicts the two-new-length budget, proving the H case and therefore the theorem. The result is conditional on the cited classification, but otherwise analytic and involves no host search or modular exclusion.

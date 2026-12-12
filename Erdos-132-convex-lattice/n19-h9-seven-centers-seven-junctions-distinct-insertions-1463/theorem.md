# Two inactive hull vertices must interrupt different supported sides

**Theorem.** In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, suppose the hull has nine vertices, exactly seven are
centers of second-length contacts, all seven junctions are occupied,
and exactly two of the other ten points are unsupported. If the two
noncenter hull vertices are diameter-inactive, they cannot insert into
the same side of the eight-point supported polygon.

There is no assumption on the number of second-length hull pairs.
This is a necessary placement reduction, not exclusion of this occupancy.
The distinct-side case remains open here.

## Setup

Normalize the second length to one and let D,m be diameter and minimum.
Write C for the seven centers, Y for the seven junctions and one single,
T,T' for the inactive hull vertices, and Z,W for the unsupported sites.
All pairs touching off-hull sites are at most one; off-hull pairs are
below one; at least twenty minimum pairs are required.

The full junction occupancy, absorption, center-partner, pivot and strict
cone arguments of
[1455](../n19-h9-seven-centers-seven-junctions-inactive-hull-1455/theorem.md)
apply without an activity assumption on the noncenters. Every center
has a center partner; induced degrees are one or two, with at least one
pivot; a pivot flank h<1 has occupied junction at distance

    w(h)=sqrt(D^2-h^2/4)-sqrt(1-h^2/4).

In particular m<=w(h)<w(1), D^2-1>m^2+sqrt(3)m, and D-1>sqrt(3)m/2.
Mixed pivots use their own junction and have w(h)=m. All supported
mixed minima form a matching with exactly the support restrictions
in 1455. Minima within C are consecutive full-hull pairs with identical
singleton diameter neighborhoods.

The checker enumerates all 144 necessary diameter graphs with exactly
C active. There are 140 graphs with the three-disjoint-diameter
certificate of 1455, hence D<1.19656, and four center seven-cycles,
hence D<5/4 and m<.26. In each graph there is at most one candidate
hull minimum pair, as the checker explicitly verifies. No mark list
is input. As in 1385, there is no active-hull minimum to either insertion:
a pivot's nearest junction is occupied, while a nonpivot's center partner
and occupied arc endpoints contradict a global exposing normal at the
insertion. Here all partners are centers, precisely the 1385 hypothesis.

Assume T,T' insert in one Y-side XY. The ten points Y union {T,T'}
are strictly convex, and their order is the Y-order with the two points
inserted in this side. Minima among them are sides: the supporting-normal
test covers every pair except possibly TT', which is a side in this case.
In particular XY is not a minimum.

## At most seven minima touch Z or W

The same-side unsupported-neighbor result of
[1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md)
applies to either unsupported site separately. It does not use the number
of singles, the total number of unsupported sites, or minimum neighbors
at the other unsupported site. Explicitly, each site has at most three
minimum neighbors in C union Y union {T,T'}.

Recall the argument to make the transfer precise. Among four hypothetical
neighbors, if an active neighbor is present it is unique by mixed
injectivity. Its diameter-partner vector has norm greater than .96.
The other three rays lie within 100 degrees of the opposite vector,
and the middle one's representative lies within 70 degrees of that
opposite vector. A supported representative has angle below 110 degrees
with the partner vector; an inactive representative is its global
exposing normal and has cosine greater than -.26/.96>-1/3. Both
contradict the middle angular cell. This works at D<=5/4,m<.26 by the
scalar estimates in 1455. In the seven-cycle case active mixed neighbors
are impossible, since every active vertex is a pivot.

If no active neighbor is present, use Z-R for each supported neighbor
with support R, and global normals at the inactive neighbors. The first
vectors have norm greater than .74; their pair angles are below 120 degrees
since 3(.74)^2>(5/4)^2. Against an inactive normal the dot product is
greater than -m, so the angle is again below 120 degrees. Finally the
two inactive normals make angle below 60 degrees: the exterior turning
at the two inserted vertices is bounded by the supporting arc angle
of XY, below 60 degrees because XY<1. Their globally exposing normals
belong to these exterior cones. All representatives therefore have pair
angles below 120 degrees. They occupy the four respective angular cells
of minimum-neighbor rays, separated by at least 60 degrees, giving the
same short-sector/four-cell contradiction as 1385/1455.

Thus at most six minima join Z,W to the other seventeen points, and ZW
can add at most one: seven in total. If there were no active-to-off-hull
minimum, the one possible hull hinge plus ten polygon sides plus these
seven would total at most eighteen. Consequently an active mixed minimum
exists, and its diameter partner gives D<=1+m. This justifies every
inherited span estimate that uses this additional upper bound.

## Side losses and exact ledger

Use 1455's notation M for actual hull hinges, L for the supported mixed
matching, and R for minimum Y-sides before the insertions. All its flank
compatibility and support constraints remain necessary. In particular,
if a hinge is a pivot flank, all mixed pivot flanks must be minimum
hinges by monotonicity of w. There are at most three new polygon sides
in the chain X,T,T',Y. Hence

    |M|+|L|+|R| >= 10.                                  (1)

Apply 1455's side losses to the unmodified Y polygon: Loss 1, Loss 2,
and the adjacent-mixed-pivot loss for cycles, and the stronger 1438
regular/one-single tests for noncycles. All their endpoints are occupied;
no condition on inserted hull adjacency is added. Choose each possible
single arc, hinge subset, supported matching and Y-side subset satisfying
(1), and require each charged arc to have a missing Y-side.

The exact census has 1,449 single/hinge layouts and 306,845 minimum
trials. There are 112 surviving ledgers, in all of which the left side
of (1) is exactly ten. Therefore all three inserted-chain edges must
be minima. Try every missing Y-side and both orders of T,T'. There
are 224 extensions. In every extension at least one endpoint of the
insertion side has an active mixed minimum. The following local lemma
excludes them all.

## Three-edge single-capped insertion lemma

Suppose X,Y lie on the unit circle at P, their minor arc has angle alpha,
and an active point A satisfies AP=D and AX=m. Suppose inactive hull
vertices T,T' insert between X,Y, with all three chain lengths equal to m.
Then this is impossible for m<.26 under the strict cone above.

Reflect if needed so the mixed endpoint is X. Put

    P=(0,0), X=(1,0), Y=(cos alpha,sin alpha),
    T=X+m(-sin tau,cos tau), eta=asin(m/2).

Since T is in P's disk and beyond chord XY, eta<=tau<alpha/2.
A normal strictly exposing T globally has angle theta satisfying

    tau<theta<=alpha/2+eta.

This is the 1385 capped-side estimate: projection against X supplies
the lower bound; at theta0=alpha/2+eta, the projection of T-X is
m sin(theta0-tau)<=m sin(alpha/2), the projection of Y-X. Thus
strict exposure has already failed at the upper endpoint. No assertion
that T lies inside the triangle PXY is needed.

The three minimum edges give XY<=3m, so
alpha/2<=asin(3m/2). The following bound is uniform on m<.26:

    asin(3m/2)+(1/2)asin(m/2)<1/2<pi/6.

Indeed asin u<=u/sqrt(1-u^2), sqrt(1-.39^2)>.92,
sqrt(1-.13^2)>.99, and .39/.92+.065/.99<.5, all checked rationally.
It follows that alpha/2<pi/6-eta/2, and hence

    theta<pi/6+tau/2.

The strict cone AP=D, PX=1, AX=m puts A-X within 30 degrees
of X-P. Its angle with the exposing normal is at most theta+pi/6,
no greater than pi/2+tau-theta, the angle between T-X and that
normal. Both vectors have length m. Thus A has projection at least
that of T, contradicting strict exposure. This proves the lemma.
It allows any supported mixed endpoint, not just a pivot endpoint;
the support rule ensures AP=D in all enumerated cases.

## Replay and precise conclusion

Run `python3 verify.py | diff -u receipt.txt -` with assertions enabled.
The standalone Python checker reads no other files and uses rational
scalar arithmetic and exhaustive finite necessary-condition enumeration.

| Stage | Count |
|---|---:|
| Diameter graphs: noncycle / cycle | 140 / 4 |
| Trials: noncycle / cycle | 168,413 / 138,432 |
| Surviving ledgers | 112 |
| Ordered same-side insertions | 224 |
| Three-edge capped exclusions | 224 |
| Unresolved | 0 |

This proves only that the two inactive hull vertices interrupt different
sides of Y in this occupancy. It does not exclude distinct-side insertions,
and it does not settle the nineteen-point theorem.

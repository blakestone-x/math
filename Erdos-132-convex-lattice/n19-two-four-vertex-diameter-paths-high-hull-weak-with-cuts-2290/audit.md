# 2290 independent exact review: PASS

No contribution to this argument. Reviewed exact theorem f1f26da839539eb6b01f6c4985c63769cfe2fabecf59383e096b03bde91c081d,
verifier b8098f088aad656213a2114bec3e168bb21095f83d30c18d92073f3cd7abc2bb,
transcript 980efa3d7335362433f1e76a38f19f101d2e618ef6988875dbcbbcc91d182ed2;
the author's assertion-enabled cold run matches exactly. Read all six linked
inputs at b1938aa83a8485ebd71c83c6ad68e8078ee57016. No held branch needed.

## Scope and forcing

This is n=19, H>=11, two literal four-vertex paths with at least one cut,
m>=w, and the conditional third-rank conclusion once N1>=20. Hull lower
bound is not needed by the argument. 1960 uses every cut participant,
including those simultaneously having active contacts. Each path has
two vertices of each color. The four matching cells are the increasing
diagonal, and the central edge must sit between noninterlaced neighboring
diagonal cells (no intermediate incomparable matched cell). Thus,
regardless of either path's orientation, exactly the four code skeletons
in the theorem suffice. The two switch units and two possible corner
units per vacant jump exhaust active units. Seam width z<1 is strict by
that list, and the inward unit junction has pivot distance strictly
below w even when m=w. The midpoint of two distinct inactives is an
interior point; no disk disappears by 2255 §2 since no diameter fan
contains a strict intermediate mate. A noncut double uses centers on
one side of every cut, distinct slots on the positive arcs of this
boundary. Consequently j<=4-2q, while 20<=17+2q-i-g-u-f+j.
This gives exactly q=g=1, all slots occupied, i=0, j=2. It allows
the whole range 2<=c<=9 including singleton sides, and the full
population of singles is 9-c. A cut graph connected on these sides
is a monotone staircase without any diagonal step.

## Geometry of the finite screen

The 37 and 40 diagonals have all four cross lengths low. Their
squared sum is 2D^2 plus four times squared midpoint separation,
so D^2<=2d^2<1+d^2. The seam junction is an enclosing witness:
in the seam chart every inactive point has height <=h1<hD,
so TJ<TP, even for a point on the axis. Thus all A,C targets are
visible in the sense of 1899. On each seam and on same-list adjacent
cut vertices the equal-radius witness gives the closed opposite
half-disk of norm <=l/2, with equality to a full side length only
at a base endpoint. On 12,56 the witnesses are the matching mates
and both cross legs are unit. At each active-cut side use its
matching mate and the first/last opposite cut endpoint: cross legs
are the actual arms and the two witnesses are at most unit apart.
For active-only ordinary gaps 34,70 the cross legs are both low.
These are exactly the local (1) hypotheses of 1963, not an invocation
of its matching-only global result.

For an exterior pin, all facing or tangent edges lose both endpoints
as length >=d targets. The complementary far chain has angular order:
each nontangent ray has a unique exit, and a tangent through two
vertices loses them by that same exclusion. The acute scan therefore
permits only the two immediate flanks; an active pin starts from D,
the others from 1. An interior pin has the cyclic order directly
and a side pin loses both ends of that side. For a unit list in an
active angle the predecessor distance strictly decreases, the successor
distance strictly increases. The checked neighboring-vertex conditions
put each of the preceding/following extensions in its stated place
even for inactive arms (distance one to the adjacent cut endpoint
versus strictly below one for each E site). Ordinary doubles are the
extremes among E. After deleting high targets the remaining positions
are in the tested closed d-disk, whose intersection with that circle
is a short arc; repeated ties at the two extremes are admitted. For
a single to make an E-E tie the same comparison with its geometric
seam bound and the actual opposite bound forces contact to the pivot.
The actual opposite double/arm is within d of the other E endpoint
even if it coincides with it. No analogous pivot test is imposed on
a double.

## Independent exhaustion and terminal contradiction

independent.py uses binary cut words, multisets of supports, bitsets
of all nonhigh targets, the adjacency of a target to a high neighbor,
and two directed masks before taking their intersection. It never
imports the author's verifier. All 65,536 full layouts have 26 high
pairs. Per-c maxima are 20,19,19,19,19,19,18,17. The sixteen
c=2 codes left at 20 agree individually with replay.txt and each
contains the three necessary pairs 03,47,17-18 (where 17,18 stand
for J12,J56). These are upper bounds, not asserted realizations.

For cyclic B,C,R,S, choose B,C at x-coordinates -x/2,+x/2.
Then R,S have respective abscissae +(D^2-t^2)/(2x) and its negative,
and a common positive height by the two distance equations. Thus
xy=D^2-t^2. This does not assume an orientation of either central
edge; reflection just chooses the positive height. With H0^2=
t^2-(x-y)^2/4>1/4, the outward choices for the junctions are
impossible. Their separation l=F(x)+F(y)-H0 gives
2-t^2-l^2 = xy/2 - 2(F(x)-l)(F(y)-l).
For 3470, t=d,l=1, xy=p+delta, and the correction is positive
and strictly less than xy/18, giving delta/p>4/5. For 1256,
t=1,l=d, xy=p and F(x)-l=x(2y-x)/(4(H0+F(y))); the swapped
analogue and H0+F>sqrt(3) bound the correction absolutely by
xy/6 even at unequal bases or a change of sign. Thus delta/p<2/3.
These incompatible strict inequalities close the last sixteen
upper-bound layouts without a stronger top-gap hypothesis.

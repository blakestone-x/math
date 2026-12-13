# Locality at the junctions of a diameter matching

Let n distinct planar sites have largest distinct lengths
D>1 and 1. Suppose the whole diameter graph consists of
f≥4 disjoint edges and any number of isolated sites. Write
A for the a=2f active endpoints in cyclic order; the mate
of each is f steps away. Let K be the intersection of
closed unit disks centered at A. Use d for the third-largest
distinct length and p=D²−1, δ=1−d².

For consecutive active T,Q let U,V be their respective
mates and Y=J(U,V) the junction on K supported by U,V.
Use pair names for lengths. Write H(X) for the set of active
unit contacts of X in K. By a single we mean an actual site
on an open supporting arc of K.

**Theorem 1 (locality).** Let X be any site outside A.

1. If X is on the boundary of K, every active d-contact of
   X is immediately outside its one or two unit contacts
   in cyclic active order.
2. Suppose H(X) misses both T and Q. Then

       XY < d

   whenever X is on the boundary of K, or Y belongs to
   conv A. The junction Y need not be a site.
3. For sites on the boundary of K, the only pairs at
   distance at least d are among the following candidates:
   * two junctions at offsets f or f±1 in the cyclic
     list of junctions;
   * a single supported by T with a junction on the arc
     at its mate U;
   * two singles with supports at offsets f or f±1.

**Theorem 2 (exterior criterion).** Y is strictly outside
conv A if and only if the segment TQ meets the interior
of K. This is equivalent to simultaneous strict feasibility
for some 0<t<1 of

    (1−t)D²+t·UQ²−t(1−t)TQ² < 1,
    (1−t)TV²+t·D²−t(1−t)TQ² < 1.

In particular, if UQ,TV≤d (both legs missing), then
δ+TQ²/2>p suffices. If both legs are missing and δ≥p,
then the two opposite junctions Y and Z=J(T,Q) are each
strictly exterior, and

    YZ > 1.

Consequently they cannot both be sites.

No jump is assumed to retain a unit leg, and unit pairs
between inactive sites are allowed. The strict comparison
in Theorem 1 does not address an interior X and an exterior Y
together. In particular we do **not** infer diam(K)<1.

## Setup

The [matching circumradius argument](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives the strict active polygon, cyclic mate shift, existence
of d and

    D≤sec(π/8),    d≥D/√2,    D²<1+d².

Active sides and two-step chords have length ≤d. All sites
outside A lie in K. Each unit circle at a center P in A
contributes one positive closed arc C_P; the unit step from
P toward its mate is strictly inside the other disks. These
arcs occur in cyclic active order with exactly two tight
constraints at each junction, as in the same proof. K is
strictly convex and disjoint from A.

## Exterior sides, including an inserted vertex

Here is a comparison that does not require a unit leg.
Take four distinct points B,C,W,Z' with witnesses W,Z' both
in the same open half-plane of BC. Assume

    BW,CZ' ≥ 1,   CW,BZ',WZ' ≤ 1.

For X distinct from B,C in the opposite closed half-plane,
with XW,XZ'≤1, we have

    BX,CX < BC.                                               (1)

Indeed put x=BC, r=BX, α=∠CBW, θ=∠CBX,
γ=∠CBZ'. The angles CBW, WBX and WBZ' are acute or
zero by the distance inequalities. Hence α+θ<π/2:
the sum is less than 3π/2, and its cosine is positive
since the rays BW and BX are on opposite sides of BC
(allowing BX on the line). Now γ≤α+∠WBZ', so γ+θ<π.
If r≥x then

    XZ'² ≥ CZ'² + (r−x)(r+x−2·BZ' cos γ),

by angular monotonicity through γ+θ. The bracket is
positive since 2x·BZ' cos γ=x²+BZ'²−CZ'²≤x².
Equality with XZ'≤1≤CZ' would require both r=x and
θ=0, i.e. X=C. This proves (1), also on interchanging
the labels. In its uses below the witnesses are distinct
from B,C.

Apply (1) to T,Q with witnesses U,V: on the outer closed
side of the active edge, neither endpoint can be a unit
or d-contact of X in K. Moreover the projection of X on
the line lies strictly inside TQ, since it is within
distance strictly less than TQ of both ends.

We record where the junction Y can occur. If Y is outside
conv A it inserts in the strict polygon between T,Q.
In fact the same holds if we retain just a subset of
diameter pairs including TU,QV and Y lies outside their
convex hull. All retained endpoints stay strictly exposed
by the disk about their mates, as Y is in K. The unit
edge YU must cross the diameter QV: otherwise the crossing
diagonals of the four vertices have sum strictly larger
than D+1, impossible since one touches Y. Similarly YV
crosses TU. In order T,Q,…,U,V,… the two crossings force
Y strictly between T and Q, with that side unchanged by
the deletion of other active pairs. In particular Y is
in the open exterior half-plane of TQ.

Thus when Y is exterior to conv A, YT,YQ<TQ by (1).
On either inserted side we may use (1) again:
on YT take B=Y,C=T,W=V,Z'=U, with BW=1, CZ'=D;
on YQ interchange T,Q and U,V. All other lengths in
the hypotheses are ≤1, and the witnesses lie strictly
on the inner side of the inserted edges. Hence for
X in K distinct from Y, neither end of any side of
conv(A∪{Y}) seen from its outer closed half-plane can
be at distance ≥d from X. In particular this remains
true where the witness radius is only one.

## The angular scan

In either polygon, A or A augmented by an exterior Y,
all vertices at distance ≥d from X are therefore in
angular order along the far chain. More explicitly, from
outside a convex polygon the directions meeting it lie
in a sector of width <π. The far endpoints on these
rays run in order along the edges whose open inner
half-planes contain X. A side on a tangent line through
X loses both endpoints by (1). If X is in the interior,
the order is cyclic; on an edge use the inward semicircle,
again excluding its two endpoints. In each case the short
angular interval between two such rays separated by an
acute angle follows a contiguous polygon chain, with
intermediate vertices strictly between the two rays.

The case X=Y gives XY<d immediately. Take X on the
boundary of K. Start at an active unit
contact P of X. Any other active vertex R at d is at
acute deviation from XP by D²<1+d². This also holds
for the inserted Y if XY≥d since PY≤1. When testing
a candidate R (or Y), take the nearest starting contact
in angular deviation, so no active unit contact
intervenes.

An intervening active vertex B cannot occur. It has
XB≤d<1 since X is an actual site. The
[pinned order comparison](../exposed-targets-pinned-distance-degree-1899/theorem.md)
at unit scale implies every later ray in this acute scan
is strictly shorter than XB. Its visibility hypothesis for
B holds even after adding Y: the point W one unit from
B on the segment to its mate witnesses B. Indeed W is
within one of every other active vertex by the radial
step calculation, and of X,Y by convexity since each is
within one of both ends of that segment. Only the acute
scan part of the comparison is needed; there is no upper
bound required on XY here.

Use the original polygon when testing an active target.
This proves assertion 1. Use the enlarged polygon when
testing exterior Y. If H(X) misses T and Q then at least
one of these must intervene, a contradiction.

## Interior or boundary junctions of the active polygon

Suppose Y lies in conv A and H(X) misses T,Q. We show

    Y ∈ conv(A minus H(X)).                                  (2)

This is immediate if H(X) is empty. If it contains U or V,
say U, deleting H(X) removes at most two consecutive vertices.
The portion of conv A outside the retained hull lies in the
triangle or quadrilateral consisting of the deleted vertices
and their two immediate outside neighbors. Every vertex of
this polygon is within two cyclic steps of U, so its entire
convex hull is within d of U, contrary to YU=1 if Y were
removed.

Otherwise delete the complete diameter pairs touching H(X).
The two pairs TU,QV remain. If Y were outside the smaller
convex hull, the two crossing tests above would place it in
the open exterior half-plane of the unchanged edge TQ,
contradicting Y in conv A. This proves (2) in all cases.
Each retained vertex has distance at most d from X. As
Y is not itself active, (2) and strict convexity of the
disk at X give XY<d, including when Y is on a side.
This completes assertion 2.

For assertion 3, index junctions by J_i=J(T_i,T_(i+1)).
Assertion 2 applied to a junction site or single gives
the first two restrictions immediately by intersection
of the two support lists after a mate shift. For a single
X, on any closed arc C_B the maximum distance from X
can occur only at an endpoint: an interior maximum would
be in the antipodal direction from B to X, impossible
since X and all points of K are strictly in the half-plane
from B toward its mate (they are within one of that mate).
Thus a single partner at distance ≥d requires one of its
arc endpoints to be at distance >d, so the arc must be
one of the three incident to the two endpoints of C_U.
This proves assertion 3.

## Detecting and separating exterior junctions

Parametrize TQ by (1−t)T+tQ. On the open segment all
disks other than those at U,V hold strictly by strict
convexity, proving the two-inequality test for meeting
the interior of K. If the segment does so, its ends
are outside K and the line cuts K in precisely a chord
strictly interior to the segment. One end belongs to
C_U, the other to C_V, by the respective cuts excluding
T and Q. The two open boundary paths between these chord
ends are on opposite sides of the line by strict convexity.
The path not passing through Y contains every other center's
arc and in particular a radial witness strictly inside conv A
(a point strictly between opposite vertices). Hence Y is
on the open outer side. Conversely, if Y is exterior,
the polygon with Y added differs from the old one by
the triangle TQY. The segment to a radial witness inside
conv A crosses the actual side TQ and is strictly inside
K except at its endpoints, proving the criterion.

If UQ,TV≤d then at the midpoint M the two squared
distances are at most (D²+d²)/2−TQ²/4<1 whenever
δ+TQ²/2>p. In particular δ≥p makes Y and, by reversal,
Z=J(T,Q) exterior across their respective sides.

Let r=MZ=√(1−TQ²/4). In this last case UM,VM≤r,
so the common unit lens at U,V contains the disk at M
of radius 1−r. We claim the unique farthest point from
Z in the lens is Y. Indeed Z lies strictly across UV
from T,Q, with projection strictly inside UV by (1).
A smooth maximum on the circle at U would have to be
in the direction away from Z, making the unit step
lie outside V's disk by that projection. Similarly
for V. Of the two lens corners the farther is Y:
it is on the same side of UV as T,Q since it lies
strictly beyond the opposite side TQ in the augmented
polygon. Thus YZ≥1 by the disk centered at M. Equality
would put Y on the ray from Z through M at MY=1−r.
Both unit distances UY,VY would then require equality
in the triangle inequalities via M, forcing U and V
to be the same point at distance r from M. This is
impossible, proving Theorem 2.

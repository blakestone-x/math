# One missing junction and two inactive hull vertices: the strict cone is impossible

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, assume nine strict hull vertices, sixteen
spokes at the second length, seven centers, all ten off-hull sites
supported, and two diameter-inactive hull vertices. Normalize the
second length to one and write D for the diameter and m for the
minimum. Then
```
                        D²−1 ≤ m²+sqrt(3)m.
```
In particular every occupied pivot flank has length one. We do not
exclude nonstrict configurations or assume a count of unit hull pairs.

## A saturated minimum count

Use the one-gap setup of
[1388](../n19-h9-sixteen-spoke-seven-center-full-support-strict-cone-excluded-1388/theorem.md)
and the notation of its one-inactive companion, *One missing junction
and one inactive hull vertex: the strict cone is impossible*. Here the
active hull sites are exactly the seven centers C. The other two
hull vertices T,T′ are inactive and lie in the intersection K of the
seven unit disks centered at C. The ten sites I outside the nine hull
vertices consist of six occupied junctions and four singles on open
arcs, leaving one missing junction (the gap, identified by its pair
of consecutive centers). The polygon of I has exactly one gap side,
between the two contacts flanking the gap. All other sides have
both endpoints on one common arc. As before I has diameter below
one, hence m<π/10<.315. The polygon J=I∪{T,T′} is strictly convex
by exposure; the inactive vertices insert in one or two sides of I.

Repeat the cyclic diameter graph enumeration of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md).
Take T,T′ at labels 0,v with 1≤v≤4, require precisely the centers
active, disjoint edges crossing, and no center as an intermediate
diameter neighbor. In all 144 graphs there is no diameter triangle
or four-cycle, there are three disjoint diameters (thus D<1.37),
and no diameter joins consecutive centers. Write N(i) for diameter
partners. Degree-two centers are pivots; their flanks are pairs of
consecutive centers. Let U be the pivots whose flank is not the gap.
For each such pivot with flank length x, the unique nearest point in
the two flank disks is the occupied junction, at distance
```
          w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4) ≥ m.
```
As in 1388, strict increase of w gives the stated consequence of
the theorem.

Assume instead
```
                    D²−1 > m²+sqrt(3)m,    D>1+.86m.             (1)
```
The local minimum arguments of 1377 apply exactly as in the
one-inactive companion. Within C the actual minima M join adjacent
hull vertices with identical singleton diameter neighborhoods; the
checker confirms at most one such pair. Each center has at most
one minimum to J, and centers sharing a diameter partner or at D
from one another cannot share such a neighbor. Each insertion has
at most one active minimum neighbor. All minima within J are sides
except possibly TT′: at a minimum the supporting unit normals of
two I-sites differ by at most D+m<sqrt(3), while a globally exposing
unit normal at an inactive vertex has dot product above −m with
the unit support normal at an I-site at m from it.

Let d indicate that TT′ is a minimum **diagonal** of J. Write L
for the number of J-sides above m and r for the number of centers
without a minimum in J. Counting the required twenty minima gives
```
    20 ≤ |M| + 7−r + 12−L+d,     L+r ≤ |M|−1+d ≤ d.               (2)
```
In fact L≥d. If d=1 the insertions are in different sides of I,
so at least one is in a nongap side. There it cannot have both
incident J-sides at m: the triangle argument in **Insertions of
inactive vertices** of 1377 would put the other inactive vertex
strictly inside the triangle of the side ends and their common
center. This uses only the common minor arc, m<.315, TT′=m and
the fact that TT′ is a diagonal. Thus
```
                   |M|=1,     r=0,     L=d.
```
If d=1 exactly one insertion is in the gap side; the sole lost
J-side is incident to the other insertion. In both cases D≤1+m.

## Assignment and a gap constraint

Repeat the strict assignment ledger to I in the one-inactive
companion, without its side-loss tests. For each graph with M
available and each gap, assign every center i its unique minimum
neighbor in J, first recording only assignments to I. For each
support c of an assigned site require c≠i, ic outside M, and
c in N(i)∪N(v) for every v in N(i). For ic not at D apply the
`near` test of 1388: ic>2−D forces at least one diameter diagonal
against any disjoint noncrossing diameter. Members of U must use
their own occupied junction with w(x)=m. If some U flank is in
M, all U flanks must be in M. Singles are introduced on first
use, allowing repeated centers and testing the sharing conditions.

Every center left unassigned to I must have a minimum to a distinct
insertion. The checker requires a matching to hull-adjacent insertions
and, at each such center, a diameter partner bordering the gap.
Indeed if AT=m then for each P in N(A) the angle ATP exceeds
150 degrees. No hull ray can lie further out past TA away from
TP: its length is at least m, so the distance to P would exceed D.
If A is a pivot it is outside U and its partners are the gap.
Otherwise its sole partner P must border the gap by the local
projection argument of the one-inactive companion: P's two
occupied arc endpoints would contradict global exposure at T.
That argument needs only P's two ends, the bounds on distances
from A to other centers and the absence of diameters to adjacent
centers. It is unaffected by the second insertion.

There are 441 graph-gap pairs with M available. The checker
leaves 40 assignments; each graph at this point has three disjoint
diameters with at most one further diameter among their endpoints.
Thus D<1.2 and m<.23 by the three-line packing estimate of 1388.

In any assignment, if AT=m and both incident J-sides at T are
minima, T must insert in the gap side. Indeed in any nongap
side the tangent bound of 1377 gives total exterior turn below
60 degrees at its insertions, even if both are there. The two
minimum neighbor rays at T are then separated by more than 120
degrees. A third minimum ray must fit between them in the inward
semicircle, at least 60 degrees from either, impossible since TA
makes an angle above 150 degrees with TP.

Measure ray angles θ from TA into the inward semicircle.
Two J-neighbors at m have angles at least 60 degrees and their
larger angle is at least 120 degrees. If a neighbor X at m
with θ_X≥120 degrees is supported by a gap center Q, then
```
      cos(QTX)=(TQ²+m²−1)/(2m·TQ) ≤ m/2,
      θ_Q ≤ 90 degrees+η,           η=asin(m/2)<7 degrees.       (3)
```
Here TQ≤1, and Q must precede X by the angle lower bound
90 degrees−η. In particular Q cannot be a diameter partner of A.

## One active minimum to the insertions (22)

The checker finds that the sole such center A has both gap centers
as partners, the gap pair is M, and U is nonempty with no flank
in M. Both gap centers are assigned to distinct singles X,Y on A's
arc. Thus the linked-minimum argument of 1388 gives consecutive
sites X,Y on that arc with XY>m: equality would require w(m)=m
whereas w(x)=m for some x>m in U. This is a nongap side of I.

Suppose AT=m. If both incident J-sides at T are minima, then T
inserts at the gap, and (3) shows it cannot be there alone since
both gap centers are partners. Thus both insertions are in the gap
and d=L=0, contradicting the uninterrupted side XY. Otherwise
d=L=1 and T is the nongap insertion. It must interrupt XY since
the sole lost side is incident to T. Yet AX=AY=1 and AT=m
give TX,TY≥1−m>m, two lost sides. This also contradicts (2).

## Two active minima to the insertions (18)

Now AT=BT′=m, with A,B having sole diameter partners P,Q
respectively in the gap pair, possibly P=Q. The checker finds
a U flank in M. Thus w(m)=m, giving
```
           D²−1=m²+2m sqrt(1−m²/4),
           D>1+.99m,          θ_P≥180 degrees−η.               (4)
```
The last inequality uses TP≤1 in the cosine law at T. The same
statements hold interchanging the two ends.

For this geometry (3) is **impossible**. Indeed a supporting
gap center R there differs from P, with PR≤1 since consecutive
centers are not diameter partners. But angle PTR is at least
90 degrees−2η, TP≥D−m and TR≥1−m, giving
```
        PR² ≥ 2(1−.14m)(1−m)(1−sin(2η))
             ≥ 2(1−.14m)(1−m)² > 1.
```
If d=1 the insertion in the gap has two minimum sides and gap
contacts as both neighbors, contradicting this observation.
Thus d=L=0. Both insertions must be in the same gap side, forming
a chain X,T,T′,Y with all three steps m. By (3) and its exclusion
the larger angle at T belongs to TT′, so θ_T′≥120 degrees;
likewise with ends exchanged.

### The two possible support orders

Take TT′ horizontal to the right, with X,Y above the line by
convexity of J. Both TX relative to TT′ and T′Y relative to
T′T have angles between 60 and 120 degrees by minimum separation
and the ordering just proved. Thus
```
       (X−Y)_x ≤ 0,      |(X−Y)_y| ≤ (1−sqrt(3)/2)m < .14m.
```
Since XY≥m, in fact (X−Y)_x<−.98m. On the other hand TP and
T′Q each lie within 60 degrees of the respective forward rays
TT′ and T′T, by (4). Therefore
```
                 (P−Q)_x ≥ 1−.14m−m > .73.
```
This first disposes of P=Q (two assignments). Otherwise the gap
centers are exactly P,Q, with PQ≤1.

If XQ=YP=1 then XP,YQ≤1 imply (X−Y)·(P−Q)≥0 by subtracting
squared distances. This is impossible since the horizontal term
is below −.98(.73)m and the vertical term at most .14m.

It remains that XP=YQ=1. Since h=TP≥D−m>1−.01m,
```
      cos(XTP)=(h²+m²−1)/(2hm) > −.01/(1−.01m) > −sin(1 degree).
```
Thus θ_X>180 degrees−η−91 degrees>82 degrees. This forces
θ_T′≥θ_X+60 degrees>142 degrees. Hence TP is within 38 degrees
of TT′, and similarly T′Q of T′T. Now
```
         (P−Q)_x > sqrt(2)(1−.01m)−m > 1
```
using even the weaker 45-degree bound, a final contradiction.

Run `python3 verify.py` with assertions enabled. The counts concern
labeled necessary assignments only. This excludes (1) in the stated
two-inactive branch.

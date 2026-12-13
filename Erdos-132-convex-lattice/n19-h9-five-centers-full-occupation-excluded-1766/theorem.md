# Five centers cannot have all five junctions occupied

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are nine
strict hull vertices. If at most five hull vertices have contacts
to nonvertices at the second-largest length, at most **four**
nonvertices can have two such contacts. In particular there must
then be at least six hull pairs at the second length and at most
one unsupported nonvertex.

This excludes the completely occupied five-center row. It does
not exclude four centers or incomplete occupation at five.

## Setup and incidence census

Let H be the nine strict hull vertices in cyclic order, I the ten
other sites, D the diameter, one the second length, m the
minimum. Every length except D occurs at least twenty times:
the diameter is rare by the planar diameter bound. In particular
the seven lengths below one are at least 1/128 by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Write A for the active sites (diameter endpoints), G for diameter
pairs, N(i) for diameter partners, M for marks (unit hull pairs),
e=|M|. By [1721](../n19-h9-at-least-five-diameter-endpoints-1721/theorem.md),
[1730](../n19-h9-five-diameter-endpoints-excluded-1730/theorem.md),
[1719](../n19-h9-six-diameter-endpoints-excluded-1719/theorem.md)
and [1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md)
we have |A|=8 or 9. Thus e≤7 by
[1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md)
and [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md).

Only sites of A can have unit contacts to I by strict convexity
of squared distance. Let C be the set of these centers, c=|C|≤5.
Each site of I has at most two contacts by
[1030](../second-distance-local-degree2-1030/README.md).
Count doubles (two contacts) by j and unsupported sites by t.
As in [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md),
each double uses a distinct junction in the intersection K of
the closed unit disks at C. These disks contribute positive
short arcs in cyclic center order: a contact with no other
support is interior to an arc, and at a double both circles
are transverse with all other inequalities strict. Hence
```
              10−e+t ≤ j ≤ c.
```
The first inequality counts unit pairs. We need only exclude
j=c=5, so assume this and e=5,6 or 7.

Every active disk contains K: it contains all five junctions
and hence each intervening minor arc. Indeed on a unit circle a
different unit disk cuts out at most a short arc, so containment
of both endpoints suffices. The boundary contains the extrema
of K in every direction.

We give details allowing a census without guessing the centers.
Delete the intermediate diameter partners at each pivot, forming
the reduced list B from A. Here the neighbors at i are ordered
cyclically starting after i. By the fan argument in
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md),
the deleted vertices are leaves, and their disks contain the
intersection of the remaining disks strictly. This uses only
crossing of disjoint diameters and the positive-combination
argument there. Thus C is contained in B and |B|≥5.

Enumerate all crossing diameter graphs covering at least eight
vertices, up to the dihedral group. The checker confirms that
when |B|≥5 either two diameters induce just those two edges
on their four ends, or B induces a five-cycle. In the former
case D≤sqrt(2): add the two diameter vectors oriented at the
smaller line angle, obtaining a vector of length at least
sqrt(2)D but at most two by the opposite sides. In the latter
case take a deleted leaf with its partner and two independent
diameters on the remaining four cycle vertices. Among these
three lines two make smaller angle at most 60 degrees. The
same sum is bounded by D+1 since the four endpoints cannot
contain a diameter four-cycle by crossing. Thus
D≤1/(sqrt(3)−1)<1.37. In either case D(D−1)<1.

Now every reduced disk is essential, by the insertion argument
of 1710, which needs only this last inequality and reduced
degrees one or two. For clarity, for a disk at Z take its
reduced partner P. If Z is P's only reduced partner, P
already violates just Z's disk. If P also has partner R use
q=(1−a)P+aR with a=1−1/D: qR=1, qZ>1 by distinct rays,
qP<1 and qL²≤1−a+a²D²<1 for every other reduced L.
But K lies in every reduced disk. Consequently B=C.

For each graph with |B|=5 enumerate every mark subset of sizes
5–7 up to the graph stabilizer. For disjoint noncrossing pairs,
a mark with a diameter requires both diagonals to be diameters
and two marks require at least one by strict diagonal sum.
At an active i a marked neighbor intermediate among all
diameter and mark rays cannot be in C: project the two bounding
neighbors onto the unit circle at i. Both projections lie in
the unit disk of a putative nonvertex contact of the middle
neighbor, by convexity along the rays. That disk cuts out
a short arc so the middle distance is strictly below one.
Also the one possible inactive hull vertex belongs to K and
cannot touch two centers at unit distance: it would be a
junction already occupied by a nonvertex.

Write F for pivots with two center partners, and f_i for the
distance between those partners at i in F (the flank).
Every other active vertex is a leaf. Write b for the number
of unit flanks, and put
```
     k = sum over P in C of max(0, number of leaf neighbors of P − 1).
```
The checker verifies: no triangles or four-cycles in G, every
open chain between the ends of any diameter contains a center,
no consecutive centers are diameter partners, each flank joins
consecutive centers, and b<|F|. The complete counts are
```
  graph on C          e=5  e=6  e=7      constraints
  five-cycle          178   28   0       k ≤ b+6−e
  five-vertex path     50    0   0       b=1, k≤3
  three-path + edge     6    0   0       k=4
```
These are necessary labeled patterns up to symmetry, not
assertions of realizability. The graph descriptions also
follow from the reduced degrees and the absence of triangles
and four-cycles. Additional checked incidences are noted below.

## Minimum ledger

For i in F, the occupied flank junction X_i is the nearest
point of its two partner disks to i. Indeed, in coordinates
along their bisector the two heights from the flank are
sqrt(D²−f_i²/4) and sqrt(1−f_i²/4); the sum is above one so
only the difference is possible, and the junction uniquely
maximizes axial projection in the two disks. Hence
```
     m ≤ |iX_i| = w(f_i),   w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
As w increases strictly and b<|F|, m<w(1), i.e.
D²−1>m²+sqrt(3)m. If i has a minimum neighbor anywhere
in the inactive set, necessarily w(f_i)=m, so i is not among
the b marked pivots.

Let Y be the supported nonvertices and J=Y union (H minus A).
The unit disks and global exposure of the possible extra
vertex show J is strictly convex, with diameter at most one.
Thus m≤π/|J|. In the path and star cases t=0 so m<.315,
D+m<sqrt(3). In the cycle t≤1 and we have a useful stronger
bound. Let α_i=2 asin(f_i/(2D)) be the tip angles of
the diameter pentagram. They sum to π: in the step-two
traversal of the five centers the turns are π−α_i,
each strictly between 2π/3 and π, and their sum is an
integer multiple of 2π. At the five corners of K the
outward normals turn by 2 asin(f_i/2)≥D α_i by convexity
of asin. The remaining turn equals the perimeter on the
unit arcs, so
```
       9m ≤ perimeter(K) ≤ π(2−D).
```
Here J lies in K, and perimeter is monotone by convexity.
As D>1+sqrt(3)m/2, m<.27; also D<1.37 so D+m<sqrt(3).

Let a count actual minimum pairs within A, r count active
vertices with no minimum in J and L count J-sides longer
than m. The following local estimates are those in
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md);
we detail their use to separate them from its particular graph.

* All minimum pairs in J are sides. At two supported endpoints
  the outward unit normals differ by at most D+m<sqrt(3);
  at a minimum involving the one extra hull vertex a globally
  exposing unit normal has dot product above −m with the
  other's supporting unit normal. The shorter turn is below
  120 degrees; an intervening vertex would see the minimum
  chord under more than 60 degrees, impossible.
* Each active i has at most one minimum in J. Indeed for any
  diameter partner P and such neighbor Z the angle iZP exceeds
  150 degrees by the strict gap and |ZP|≤1, giving angles
  below 30 degrees at i and P.
* A minimum pair inside A must have identical singleton
  partner sets. For endpoints (0,0),(m,0) an exclusive
  partner Q of the first has abscissa at least
  (D²−1+m²)/(2m)>sqrt(D²−1/4), so its ordinate has
  magnitude below 1/2. An opposite exclusive partner would
  be too far since 2 sqrt(D²−1/4)−m>D. A common partner R
  would have abscissa m/2 and QR²≥2D²−Dm−D>1, impossible
  by the triangle exclusion. In the last inequality use
  D>1+sqrt(3)m/2. Two common partners would give a four-cycle.
  Leaves at a fixed P are in one short fan on its D-circle
  so their minimum steps are consecutive. It follows that a≤k.

With no unsupported point let u=0. Otherwise let u count the
minimum neighbors of the unique unsupported point Z. Even
u≤6 by angular separation implies some minimum between A
and J: otherwise a+|J|+u≤4+11+0 when t=0 and
≤2+10+6 when t=1 (for the latter use e=6 and the
five-cycle has only three or four additional leaves, with
k≤2 verified in the census). Thus D≤1+m by the triangle inequality.
In particular D<4/3, and for the cycle D≤1+π/(9+π)<1.26.

In that cycle with t=1 we claim u≤3. Here are the details
extending part 3 of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
Part 2 applies (no triangles or four-cycles, intervening
centers, strict gap and D≤4/3), so at most one active
neighbor is possible. For each supported neighbor W choose
a center R supporting it and use the direction q_R=Z−R,
of length at least 1−m>.73. For a neighboring inactive
hull vertex use its exposing unit normal n. Any two of
these directions make angle below 120 degrees, since
1.26²<3(.73)², and n·q_R>−m. Without an active neighbor,
each direction belongs to its neighbor ray's angular
Voronoi cell among these rays: W is farthest from R
and the normal exposes its vertex. Four such directions
are impossible: pairwise separations below 120 degrees
put all in one arc shorter than 120 degrees (lift about
one direction), but traversing four cells requires two
whole cells of width at least 60 degrees each.

If an active neighbor with partner P is present, use
q_P=Z−P of length d≥D−m>1−.14m>.96. Each other direction
makes angle below 110 degrees with q_P by cosine law
(1.26²<.96²+.73²+2(.96)(.73)/4 and m/.96<sin 20°).
The other three hypothetical neighbors are in P's disk
so their rays are within 100 degrees of −q_P, by cosine
at least (d²+m²−1)/(2dm)>−.14/.96>−sin 10°.
Order the three in that interval. The two angular
midpoints bounding the middle ray's cell are within
70 degrees of −q_P by the 60-degree separations.
Its direction, in that cell among the three, therefore
makes angle above 110 degrees with q_P, a contradiction.

Counting the required twenty minimum pairs now gives
```
       20 ≤ a+|A|−r+|J|−L+u,       r+L ≤ a−1−t+u.       (1)
```
## The cycle and path

One fact used for leaves in both cases is that their
minimum neighbors in J must be on their partner's own
unit arc. For supported neighbors this is part 2 of 1434
with the hypotheses just checked; they have only that one
support. The inactive hull vertex T cannot be such a
neighbor by the projection proof of
[1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md).
Indeed, for a leaf i and partner P its unit projection
along Pi is interior to P's arc as in 1434. Both ends
are occupied, the adjacent centers R have PR≤1 and
iR≤1, so the angular margins are at least
π/3−acos(D/2), of sine at least (D−1)/sqrt(3).
But if iT=m, angle iPT has sine below m/(2D)
and is acute or zero by the strict cone. Thus PT is
angularly inside the arc. The arc span is below
120 degrees as both endpoints are within one of i.
The exposing normal at T makes an angle strictly
between 60 and 90 degrees with T−P (the angle iTP
exceeds 150 degrees). The endpoint on its side would
project farther than T along the normal, impossible.

**Cycle.** By (1) and the incidence counts, r+L≤b+1,
and r≥b. Either three flanks are marked, or b≤2.
If b=2, the same bound alone allows just two pivots
with minima in J. In this case the census gives the
sharper k≤2 when e=5 and k≤1 when e=6, so r≤2.
Thus either three flanks are marked or at least three
pivots have minima in J. These last have equal flanks
by strict monotonicity of w.

Three equal flanks force a regular pentagon. Index the
five edges in diameter-walk order, using subscripts modulo
five. The three equal tip angles include two consecutive
ones, say α_0=α_1=α. The consecutive four vertices
V_4,V_0,V_1,V_2 are reflection-symmetric since each
step has length D and both turns are π−α. The fifth
vertex is equidistant from V_4,V_2, so the reflection
fixes it and α_4=α_2. If the third equal tip is at 2
or 4, we now have four equal and can reindex to give
α_0=α_1=α_3. Thus assume these three equal.
Adding the first three edge vectors from V_4 to V_2
gives magnitude D(2 cos α−1); the closing two give
2D sin(α/2). The unique solution in (0,π/3) is π/5,
and the remaining pair agree and sum to 2π/5.
This proves regularity.

Put a₀=(sqrt(5)−1)/2, so the common flank has length
f=a₀D<1. Thus b=0 and r+L≤1; at least four pivots
have minima in J, so m=w(f). Their five distinct
junctions X_i form an inward concentric regular pentagon
by symmetry and the bisector formula. Its side is
```
                f−2 sin(π/5)m.
```
If D≤1.22 this exceeds 2m. Indeed m/D increases with
D by the formula for w(a₀D), while at D=1.22,
m<.235 by squaring, and .618(1.22)>.235(2+1.18).
Here .618<a₀<.619 and 2 sin(π/5)<1.18 by the standard
pentagon identities. Among the five successive gaps
between the X_i in J, at least two have at most one
intervening site as there are at most six other sites.
Both cost a side longer than m, contradicting L≤1.

Suppose D≥1.22. At least one of the three or more leaves
i has a minimum S in J since r≤1. At its center P, write
E,F for the two outer diameter partners in the cycle.
The ray Pi lies in their 36-degree fan. Its angle θ
from **either** bounding ray is greater than .264 radians.
Indeed at E take its other cycle partner Q. The angle
EPQ is 72 degrees (PE=EQ=D, PQ=f). The ray Pi makes
angle 72°−θ with PQ since it is inside the fan. Using
Qi≤1 gives
```
  θ ≥ acos(a₀/2)−acos((a₀²+1−D^(−2))/(2a₀))
    ≥ (1−D^(−2))/(2a₀) > .264.
```
Each ray from P to a corresponding junction X_E,X_F
turns inward from its diameter ray by
δ=acos(a₀/2)−acos(f/2)≥(D−1)a₀/2>.0679.
This follows from the isosceles triangles at PQ
with sides D,D and 1,1; both apexes lie on the same
side of PQ. Because Pi=D, PS=1 and iS=m=EX_E,
ray PS differs from Pi by exactly δ in one of the
two directions. Thus its angle to the junction on
that side is at most
```
                 π/5−.264−2(.0679)<.23.
```
Here PS is between the two junction rays since it uses
the open P arc. Its distance to that junction is then
below .23, whereas m=w(a₀D)>.23 already at D=1.22.
This contradiction finishes the cycle.

**Path.** Here r+L≤a−1≤2 and at least one pivot is
missing a minimum to J since b=1. At least one of the
three pivots has such a minimum, and its flank f_i
is above m: the checker verifies that at least one of
the two partners is itself a pivot. Thus w(m)<m.

Consider an active minimum pair of leaves sharing P
and both having minima in J, with assigned ends S,T.
These ends lie on the unit circle at P. They are
distinct, and assignments are injective by 1434.
Put β=2 asin(m/2). The angle between the two leaf rays
from P is 2 asin(m/(2D))<β. The two corresponding
turns to S,T have the same magnitude η, with
```
         4D sin²(η/2)=m²−(D−1)²<m²/4.
```
Consequently η<β/2. Since ST≥m both rays must turn
outward, and their separation lies in [β,2β).
Equality at β would put two parallel equal chords of
length m on the two circles with common radial bisector,
giving m=w(m), impossible. So ST>m.

Moreover ST is a side of J. Indeed in the circular
segment beyond ST away from P, each half cut by the
bisector is strictly within m of its nearer endpoint:
this holds on the half-arc since its angle is below
β, and extends to the chord midpoint and the whole
half-segment by convexity (ST/2<m). No other J-site
can lie there. All these lost sides are distinct.
If r_l leaves have no minimum in J, each misses at
most two active minimum steps. Therefore
```
      a≤L+2r_l,    L+r_l≤a−2,    r_l≤a−2≤1,
```
which would require r_l≥2.

## The star with an isolated edge

The remaining six masks have a hub P with five leaf
neighbors, the two extremes B,C being centers. There
is a separate diameter UV. The checker verifies the
marks PU, PV, UC, VB and that every other non-diameter
among these five centers is below one, exchanging B,C
or U,V if required. The rays PB,PC cross UV in the
sense that their diameter segments cross that edge.
Take
```
     s=D/2,  c₀=sqrt(1−s²),  U=(c₀,s),  V=(c₀,−s),  P=(0,0).
```
With α=asin(s), the direction of PB lies between −α
and α, and has angle acos(D/2)=π/2−α from PV by
VB=1. Thus its direction angle is π/2−2α and C
is its reflection. In particular
```
     B=(x,y), C=(x,−y), x=D² c₀, y=D(1−D²/2).
```
The occupied junctions used here are X of BC (the
nearer one to P), R of PU and its reflection W of PV:
```
  X=(x−sqrt(1−y²),0),   R=(c₀/2+s sqrt(3)/2,s/2−c₀ sqrt(3)/2).
```
This selects the clockwise 60-degree rotation of U:
the counterclockwise one has angle 2α+π/3>π/3 from
V and at most π, hence is too far away. The pairs
BC,PU,PV are consecutive in center order by the angular
description (or by the five-center census).

The strict gap and m≥1/128 give D>1.005. Also D<1.2:
otherwise the five leaves on the minor D-arc BC
would need length at least 4m≥4(D−1)≥.8. The chord is
D(2−D²)≤.672, and the arc has length at most π/3 times
the chord since its angle is at most π/3.

The exact one-dimensional part of the checker proves
throughout [1.005,1.2] that
```
       XP < RV < BU < BC < RB < RW < RX < XU.
```
All eight are below one by the checked marks and the
specified distinct double contacts. This exceeds the
seven available low lengths.

## Replay

With Python 3.10+ and assertions on:
```sh
(python3 verify.py && python3 literal.py) | diff -u receipt.txt -
```
The star check uses integers in units of 2^(-40).
Addition and subtraction are exact at interval endpoints;
products take all four endpoints and round outward, halving
uses floor and ceiling, and square roots use integer floor
and the next grid point. It bisects with shared endpoints,
accepting a leaf only when the eight squared-length
intervals are strictly ordered. No approximate trigonometric
calculation is used by the verifier.

The independent bitmask census in literal.py retains all cyclic
labelings without taking any symmetry quotient. It obtains
the reduced centers instead as the union of the first and last
neighbors in each nonempty fan; an intermediate partner cannot
occur as an extreme elsewhere because it is a leaf. Counts
are by number of pivots (1,3,5 correspond respectively to the
star with edge, path, cycle) and mark count.


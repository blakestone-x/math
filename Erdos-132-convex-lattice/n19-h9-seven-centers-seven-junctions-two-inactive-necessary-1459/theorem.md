# Seven centers, seven junctions and two unsupported sites require two inactive hull vertices

**Theorem.** In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, suppose nine points are strict hull vertices, seven are
centers of second-length contacts with the other ten points, all seven
center-disk junctions are occupied, and two of the ten points are
unsupported. Then exactly one diameter-inactive hull vertex is impossible.
Together with [1455](../n19-h9-seven-centers-seven-junctions-inactive-hull-1455/theorem.md),
both noncenters must be diameter-inactive. No mark-count hypothesis is used.
This does not exclude the two-inactive case or the full five-mark branch.

## Setup and inherited geometric inputs

Use 1455's notation and normalization: second length 1, diameter D,
minimum m, nine cyclic hull labels H, seven centers C, eight supported
sites Y (seven junctions and one single), and unsupported sites Z,W.
Let T be the sole inactive hull vertex. The other noncenter is active.
The full junction occupancy puts the center-disk intersection K inside
both noncenter disks. In particular every center has a center diameter
partner, and T belongs to K. The eight supported sites together with T
are in strictly convex position, with T inserted into one side of Y.
Y keeps its exposed disks; T is globally strictly exposed.

All the center-only geometry in 1455 applies: pivots B have exactly two
center partners, these are consecutive centers, their flanks are below
one, and at least one center pivot exists. For flank h put

    w(h)=sqrt(D^2-h^2/4)-sqrt(1-h^2/4).

Every flank junction is occupied, so m<=w(h)<w(1), giving

    D^2-1>m^2+sqrt(3)m,     D-1>sqrt(3)m/2.              (1)

Every mixed pivot uses its own junction, with m=w(h), and mixed minima
from active hull vertices are injective with the exact support restrictions
of 1434. The same crossing/fan enumeration now has 400 graphs: 392 have
three disjoint diameters inducing at most four edges on their six ends,
so D<1.19656; the other eight induce the step-three center seven-cycle,
so D<5/4 and m<.26. The argument and exact rational bounds are precisely
1455's, applied to the new graph census. These statements depend only on
the center graph and occupied junctions, not activity of every hull point.

## No active minimum at T

A pivot cannot attain its off-hull minimum at T, by uniqueness of the
nearest point of its two partner disks: that point is its occupied
junction, distinct from T. For a nonpivot A let P be its unique center
partner. Additional noncenter partners do not affect the following proof.

The radial unit projection of A onto P's circle is in P's open arc.
For another center R, AR<=1 since P is the unique center partner.
If PR<=1 use convexity on PA; if PR=D the squared projection distance
is (D-1)^2+AR^2/D<1. Thus the adjacent centers of P are within one of
both A and P. The two endpoint margins from PA are at least
pi/3-acos(D/2), by the occupied-arc margin lemma (1325/1342).
If AT=m, (1) and PT<=1 imply angle ATP>150 degrees; the acute angle
APT has sine at most m/(2D), smaller than that endpoint margin.
Hence PT is strictly inside P's arc in angular order.

Let n globally strictly expose T. Its angle theta with T-P is less
than 90 degrees since P is in the set, and greater than 60 degrees:
A-T is within 30 degrees of T-P but n dot (A-T)<0. The P arc has
extent below 120 degrees, since it is inside A's disk and PA=D>1.
Take its occupied endpoint on n's side of PT. Its angular offset
lies strictly between 0 and 2theta, so its projection onto n exceeds
cos(theta), at least the projection of T-P. Contradiction. This is
1385's insertion proof, with only uniqueness of the **center** partner
used. Consequently there are no active-hull minima to T.

## Unsupported bound with one inactive neighbor allowed

An unsupported site Z has at most three minimum neighbors in H union Y.
Here the bound includes T, unlike the statement in 1455.
Retain its angular-cell proof. A supported neighbor with support R
has representative q_R=Z-R of norm greater than .74. Representatives
of two supported neighbors make angle below 120 degrees because
3(.74)^2>(5/4)^2. If T is a neighbor, take its global outward unit
normal n as representative. Since n dot(T-Z)>0 and n dot(T-R)>0,

    n dot q_R > -m,

so its angle with q_R is below 120 degrees, using .26/.74<1/2.
It lies in T's angular cell because T strictly maximizes this functional
among the selected neighbors. There is at most one such representative.
Thus when no active neighbor occurs, the pairwise-angle/common-short-arc
and four-cell contradiction of 1455 applies unchanged.

If an active neighbor occurs, it is unique by mixed injectivity. Choose
its diameter partner P. The representative q_P has norm r≥D-m>.96.
All other selected neighbors are in P's disk, including T. Their rays
lie within 100 degrees of -q_P, as in 1455. If four neighbors existed,
the middle of the three other angular cells would lie within 70 degrees
of -q_P. A supported middle representative has angle below 110 degrees
with q_P by 1455's scalar estimate. An inactive middle representative
satisfies n dot q_P>-m, so also has angle below 110 degrees:
.26/.96<1/3<sin(20 degrees). (For the last inequality,
sin x>=x-x^3/6 and pi>3.14 suffice.) Either contradicts the middle cell.

Apply this bound separately to Z and W, and count ZW at most once:
at most seven minima touch Z or W. All minima in Y union {T} are
polygon sides, by the 1385 normal test: supported-supported normals
have distance at most D+m<sqrt(3), while a T-supported minimum uses
the global normal with dot product greater than -m. Thus at most two
minima join T to Y; they would be precisely the ends of its insertion side.

## Ledger and protecting the insertion side

Let M be the actual active-hull minimum pairs, L the matching from active
hull vertices to Y, and R the minimum sides of Y before insertion.
The strict-cone hull rule makes M a subset of consecutive full-hull
pairs with identical singleton diameter neighborhoods. There are at
most three available hinges. The preceding bounds require

    |M|+|L|+|R|>=11.                                   (2)

T inserts in a side not in R: a minimum chord cannot be a diagonal of
Y union {T}. Enumerate the same necessary support and pivot restrictions
as 1455 and its side losses, with the single placed on every center arc.
For noncycle graphs use 1438's strengthened regular and one-single
losses; for cycles use Loss 1, Loss 2 and 1455's adjacent-mixed loss.
The estimates needing D<=1+m apply: otherwise L is empty, so even the
three hinges, eight Y sides, two T sides and seven unsupported minima
give at most twenty, with at least one Y side lost for T's insertion,
hence fewer than twenty. All arc endpoints are occupied.

The checker finds 176 surviving ledgers among 423,692 trials, and in
every survivor the left side of (2) equals 11. Therefore **both** T-Y
sides must be minima. Try every absent Y-side as T's insertion side;
there are 440 extensions. This does not assume T is adjacent to any
specified hull label in the supported polygon.

If either end X of the insertion side XY has an active minimum AX=m,
then its common support P satisfies AP=D, by the exact support rule.
This is the single-capped insertion exclusion from 1385. For clarity,
write P=(0,0), X=(1,0), Y=(cos alpha,sin alpha), and

    T=X+m(-sin tau,cos tau),    eta=asin(m/2),
    eta<=tau<alpha/2.

The inequalities follow from the unit disk and being beyond chord XY.
An outward normal exposing T has angle tau<theta<=alpha/2+eta.
If TX=TY=m, then XY<=2m, hence alpha/2<=asin m<.27 and eta<.14.
In particular alpha/2<pi/6-eta/2, yielding theta<pi/6+tau/2.
But A-X has length m and direction within 30 degrees of X-P, by (1).
The projection of A-X onto the exposing normal is then at least that
of T-X, contradicting strict exposure. This uses only AP=D, AX=m
and the common support, not that A is a pivot. The capped test eliminates
368 of the 440 extensions.

## The final 72 extensions

All remaining extensions are noncycle graphs. In each, the checker
locates a mixed pivot whose two center partners are connected by a
path of two M-edges. Thus its ordinary flank h satisfies h<=2m.
All mixed pivots have this same h by strict monotonicity of w.

In 48 extensions two adjacent center pivots are mixed. The disjoint
outer diameters of their three-edge path imply h^2>=D(D-1), as in
1455. But (1) gives

    h^2<=4m^2<16(D-1)^2/3<D(D-1),

since D<1.19656<16/13. Contradiction.

For the other 24, the short ordinary flank itself gives m<1/5.
Indeed m=w(h) implies

    D^2=1+m^2+2m sqrt(1-h^2/4)
       >=1+m^2+2m sqrt(1-m^2).

The last expression is increasing for 0<m<.26. At m=1/5 it
exceeds 1.04+.4*.9797=1.43188, whereas
D^2<(1.19656)^2=1.4317558336; sqrt(.96)>.9797 is checked rationally.
The checker constructs the actual minimum graph M union L union R
plus both inserted T edges. In each of these 24 cases a center and
one of its actual supported unit contacts are connected by at most
five minimum edges. The triangle inequality gives 1<=5m<1, impossible.
The path can use T; no asserted diameter/minimum for an auxiliary point
is introduced.

## Exact replay and scope

Run `python3 verify.py | diff -u receipt.txt -` with assertions enabled.
The verifier is standalone Python 3, uses rational scalar checks, complete
crossing/fan graph generation, explicit subset/matching enumeration and
breadth-first minimum paths. It reads no prior receipts or mark lists.

| Stage | Count |
|---|---:|
| Graphs, noncycle / cycle | 392 / 8 |
| Single/hinge layouts | 5,586 |
| Minimum ledgers, noncycle / cycle | 275,444 / 148,248 |
| Surviving span ledgers | 176 |
| Candidate insertion sides | 440 |
| Single-capped exclusions | 368 |
| Adjacent mixed-pivot exclusions | 48 |
| Short unit-path exclusions | 24 |
| Unresolved | 0 |

The conclusion is only the exclusion of **exactly one inactive hull
vertex** in the stated seven-junction, one-single, two-unsupported
occupancy. Combining 1455 forces two inactive noncenters. That last
case, and all other occupancies, remain outside this theorem.

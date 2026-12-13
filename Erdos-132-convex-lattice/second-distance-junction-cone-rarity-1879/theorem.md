# A shortest-edge budget for partial double-contact systems

In a finite planar set of n distinct points normalize the second
largest distance to one. Let D>1 be the diameter, m the minimum,
A the set of all diameter endpoints, a=|A|≥4; call the other
sites inactive. Assume

    D+m < √3.

There is no assumption on the number of distinct distances.
Every inactive site lies in every unit disk centered at A.
Read the cyclic list of oriented diameter pairs on A and its
two-coordinate (B) and single-coordinate jumps as in
[the jump deficit](../second-distance-occupancy-defect-1867/theorem.md).
A slot means an active polygon side: two slots at each B jump
and one at each single. Use the actual continued list, swapping
coordinates after a half-period.

Select any g inactive sites under the following rules. Each
occupies a different slot: its only unit neighbors **in A** are
the two ends of that slot, and it is the unit intersection on
the interior side of the oriented polygon edge. These are actual
sites, not arbitrary circle intersections introduced for counting.
For each selected site require one of:

* **Trapezoid.** The slot BP comes from a B jump with disjoint
  successive diameters BF,PQ, so B,P,…,F,Q,… are cyclically
  ordered. Require PF=QB=1 and both bases BP,FQ at most one.
* **Short flank.** The slot BF comes from a single change with
  common diameter mate P. Its own length and all side lengths
  advanced by the immediately preceding and following jumps
  are below 1/4. Each neighboring jump must change the
  coordinate at P (possibly both coordinates).

Let τ be the number of active sides longer than m, **not** counting
the opposite base of each selected trapezoid. Let k=n−a−g count
all unselected inactive sites.

**Theorem.** The multiplicity M of m satisfies

    M ≤ n−τ+5k.

In particular m is rare (at most n pairs) whenever τ≥5k.
This holds for k=0 with no requirement that every slot be
occupied. For instance it covers a perfect diameter matching
with at least three edges when all other sites are double
contacts of the trapezoid type, even with missing slots or
missing marks away from those sites. In that matching example
D≤2/√3 by adding two diameter vectors with smaller line angle
at most 60°; a trapezoid with both bases below one gives m<1/√3
as proved below. In general the displayed D+m assumption is
explicit. Unselected sites may have single contacts or none;
they cost five each in the bound, not automatically zero.

The [matching dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md)
uses a different set of hypotheses, allowing arbitrary long-supported
sites for a matching away from a critical threshold. Here no
threshold is excluded and the entire diameter graph need not
be a matching. This is not an assertion for every matching
or a general solution to Erdős–Pach #132.

## A cone at a trapezoid junction

As in [the saturation case](../second-distance-saturation-rare-length-1868/theorem.md),
reflection in the bisector of BP interchanges F and Q. Set

    x=BP,    y=FQ,    L=√(1−(x−y)²/4),    l=√(1−x²/4).
    B=(−x/2,0),    P=(x/2,0),    F=(y/2,L),    Q=(−y/2,L).

The junction X is (0,l); D²−1=xy. Hence

    FX²=QX²=y²[1/4+(2x−y)²/(16(L+l)²)] < y²/3.

Indeed L,l≥√3/2 and |2x−y|<2. Thus the opposite active
side FQ is longer than m. These opposite sides are distinct
over all selected trapezoid slots, by the slot exchange.

The only possible active minimum neighbors of X are F,Q.
Every other nonsupport is in the open chain PF or QB since
both bases are active sides. A point V of the first chain
lies opposite X across PF, as the determinant at P has sign
(y−x)l+xL>0 (use L>l if y<x). With PF as unit segment from
the origin on a horizontal axis, write X=(cos α,sin α)
above it and V=(v,−z) below. Now cos α=1−FX²/2>5/6. If
v≤0 then VX>FX; otherwise VX²−VF²=2v(1−cos α)+2z sin α>0.
Reflection treats the other side. Call X full if FX=QX=m,
and empty otherwise.

**Cone lemma.** At a full X, if an inactive Y has XY=m, one
of the two supports T of X satisfies

    (T−X)·(Y−X)/m ≥ √3/2.

Indeed use the trapezoid coordinates, reflecting horizontally
if necessary to write (Y−X)/m=(sin θ,−cos θ) with θ∈[0,π].
Write γ=asin(x/2) and

    η=asin((x−y)/2),    σ=(γ+η)/2.

The vectors P−X=(sin γ,−cos γ) and F−P=(−sin η,cos η)
give (F−X)/m=(cos σ,sin σ) by subtraction formulas
(γ>η). Here −π/12≤σ≤γ≤π/6. Both YB,YP are at most one,
so cos(θ+γ)≥m/2 and 0≤θ<π/2−γ. From FY≥m we get

    sin(θ−σ) ≤ 1/2.

Since −π/6≤θ−σ<7π/12, this forces θ−σ≤π/6.
Thus |θ−γ|≤π/6 and T=P works.

Two full sites therefore **cannot** be minimum neighbors,
even with unoccupied slots between them and even if their
supports differ. The two chosen unit vectors toward their
supports would differ by at least √3 in projection on their
joining line, but their difference has norm at most D+m.

## Short flanks

For a selected flank X let f=BF. On the perpendicular bisector
we have

    PX=w=√(D²−f²/4)−√(1−f²/4) ≤ (D²−1)/√3,

since the sum of the two radicals exceeds one. Consider either
neighboring jump, advancing the coordinate at P by length z.
The two choices give the two adjacent active side lengths at P.

If this jump changes both coordinates, the other side length
z′ is also below 1/4. In particular the successive diameters
are disjoint (an end coincidence would make a side a diameter).
Neither cross leg can be a diameter since the oriented list
would contain a pair strictly between the two consecutive
entries. Ptolemy gives D²−1≤zz′<z/4. For an unlike single
jump the three successive diameters form a path on four
distinct vertices: a three-cycle would make the skipped sides
diameters. The two skipped lengths are f and z. The end chord
cannot be a diameter by crossing, which precludes a four-cycle.
Expanding squared lengths along the path gives D²−1≤2fz<z/2
(the difference between D² and the squared end chord is at
most twice the product of the skipped lengths).

Thus 3w<z on either side, with w<1/(8√3).
There is no other active point within 3w of P. Otherwise
outward unit normals there and at P from diameter mates
would differ by at most 1+3w/D<√2. Over the shorter normal
turn the polygon sides then lie in a tangent sector of width
below 90°, so their sum has length at least the first side,
which exceeds 3w. This is impossible.

Consequently X has at most one active minimum neighbor, P.
If X meets a full site minimally, one of that site's two
active minimum neighbors differs from P but is within w+2m
of P, impossible. Two selected flanks cannot meet minimally
either: their pivots P,P′ are distinct, since in a fan only
a single jump isolated from further changes at the same fixed
coordinate can qualify. But then PP′≤w+m+w′≤3 max(w,w′),
contradicting separation at the larger pivot radius.

## Counting

Within either A or the selected sites, minimum pairs are
polygon sides. Both polygons are strictly convex by exposure
from the respective diameter or unit disks. At two ends of
a minimum pair the corresponding outward unit normals differ
by at most (D+m)/D or D+m, both below √3. Over the shorter
turn of width below 120° all directed side vectors and their
partial sums are in a sector of that width. Any intervening
vertex would see the minimum chord at angle above 60°,
impossible. For fewer than three selected sites there is at
most the single edge on a pair.

If g₁ sites are trapezoid contacts, there are at most a−g₁−τ
active minimum pairs. Each selected flank has at most one
active minimum pair and each full site two. Every minimum
edge between selected sites has an empty trapezoid endpoint,
by the two preceding sections; charge it to one such endpoint.
An empty site receives at most two charges, from its polygon
sides. Thus all pairs so far total at most

    (a−g₁−τ)+(g−g₁)+2g₁ = a+g−τ.

At most six minimum pairs meet each remaining site by angular
separation. This proves the inequality.

## A nonmatching example with rich second length

Start with a regular decagon indexed counterclockwise 0 through
9, normalized to second length one. Delete 0 and 5. The retained
active vertices have four diameters and six unit pairs, the
remaining cyclic step-four pairs. For the six consecutive
index pairs among the retained vertices, add the opposite
unit junctions **except** the one for 1,2. They are five of
the inner ring in [the two-ring construction](../simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md),
so are mutually below one and touch exactly their prescribed
two active vertices. Each selected pair and its opposite
pair still consist of consecutive indices.

Add T obtained by rotating vertex 1 through a sufficiently small
positive **clockwise** angle about 6. Its distance to 6 remains
D. The only retained unit neighbor of 1 was 7, with no selected
junction at 1. The ray from 6 to 7 is clockwise from the ray
to 1 by an acute angle (in the isosceles triangle 6,1,7),
so T moves strictly closer to 7. All other distances from T
except to 6 stay below one by continuity, and T is distinct
for every sufficiently small positive angle. In the active
order T lies immediately before 1: on the D-circle of 6 it
is on the side toward 7, and the other cyclic orientations
persist by strict convexity. Equivalently the ray order at
6 is that of the hull chain following 6. The five selected
pairs and their opposites are unchanged, each a B jump since
its four endpoints are still successive in the two coordinates
with neither cross leg a diameter.

We now have n=14, nine active vertices, k=0, and 16 unit
pairs. The diameter graph has a pivot at 6. As T approaches
1 the minimum tends to zero and D=1/cos(π/10)<√3,
so D+m<√3 holds for all sufficiently small angles.
This realizes a nonregular family in the stated scope.

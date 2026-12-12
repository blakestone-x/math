# A matching without center marks forces two opposite slots

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 let the strict hull have
nine vertices. Assume precisely six are centers of spokes
at the second length, the diameter graph induced by these
six is exactly three disjoint edges, and **no** pair of
centers has the second length.

There must be exactly six second-length hull pairs (marks)
and fourteen spokes. All ten sites outside the strict
vertex set are supported. After cyclic relabeling and
reflection, write the hull in order 0,...,8. Then

* The noncenters are 0,1,5. The centers in order are
  2,3,4,6,7,8. The only two junctions not occupied by
  nonvertices are at the sides 46 and 82 of this hexagon.
* With pairs written in **hull** labels the only
  possibilities are
```
       diameter pairs      marks
   I   05 26 37 48         04 06 15 16 25 58
  II      26 37 48         04 05 15 16 25 58.
```
These are necessary patterns only. We exclude neither
one here.

## Setup

Normalize the second length to one. Write H for the hull
vertices, C for the six centers, V=H−C and I for the
remaining ten points outside H. Here H is a vertex set,
not the closed convex hull. A unit pair in H is a mark;
a unit pair meeting I is a spoke. Write D for diameter,
p=D²−1, e for the number of marks. The seven low lengths
(below one) and one each occur on at least twenty pairs.
By the [rich-gap bound](../rich-planar-distance-sharp-gap-1319/theorem.md)
all low lengths are at least 1/128 and successive lengths
through one increase by at most a factor two.

Use the opening geometry of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
All pairs touching I are at most unit, within I low. The
intersection K of closed unit disks centered at C has
positive short boundary arcs in cyclic center order, with
exactly two contacts at each junction. Let j count junctions
occupied by I and n count singles (I-sites with just one
unit contact). There are n+2j spokes. By that result and
[1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md),
j≤4. An inactive hull vertex (no diameter partner) lies in
K and two marks to centers put it at a junction. Write q
for the number of these inactive doubles; call the d=j+q
distinct junctions occupied in these two ways effective.

Here the six junctions include those without actual
occupants. The matching is on cyclically opposite centers
by crossing. Thus p≤1/3 by the direction bound of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md):
two of the three directions modulo π make smaller angle
at most π/3, and the sum of their diameter vectors so
oriented has norm at most two by the two cross lengths.

## Why six effective junctions force a unit pair

Suppose d=6. Then K lies in the **closed** unit disk of
each T in V. All six junctions belong to this disk since
they are I-sites or inactive vertices. On any center circle
the portion in T's disk is a short closed arc, so the
short arc between successive junctions stays in the disk.
The assertion follows by convexity. The interiors of
those arcs are strictly inside T's disk, since the centers
are distinct and a short arc contained in a short closed
arc has its relative interior in the latter's interior.

Every T in V is inactive. If TU=D for U in C, let W be
U's unique matched center. The point P on WU with WP=1
is in K: for any other center L, UL≤1, and if WL≤1
use convexity, while for WL=D interpolation gives
```
             PL²=(D−1)²+UL²/D<1
```
since D(D−1)<1. But TP≥TU−UP=1, with equality only
if T=W by equality in the triangle inequality. This
contradicts containment. Thus all of V is in K and
diameters within V are impossible too.

A mark between members of V must join two effective
junctions: neither a point inside K nor one on the
interior of a center arc could have such a contact.
There are at most 2q+(3−q)=3+q marks to C. But
e+10+j≥20 and j=6−q force e≥4+q. Thus a unit pair X,Y
of effective junctions is required.

Normalize X=(0,0), Y=(1,0). At X the two unit contacts
A,B with centers lie strictly on opposite sides of XY.
Indeed the unit disk at Y contains K, so the ray XY
must be in the closed sector between XA and XB of angle
below 60° (the length AB is low). To see this directly,
every direction with positive dot products against A and
B enters K from the origin for small positive steps, as
all other center constraints are slack. Its dot product
with Y must be nonnegative. This puts Y in the indicated
sector by planar separation; equality on a boundary ray
would identify Y with that radius-one center. The same
argument applies at Y.

Write A above, B below the axis, and the contacts at Y
as F below and Q above. For angles 2a,2b,2f,2q′ measured
from XY at X and YX at Y, respectively,
```
      a,b,f,q′>0,    a+b<30°,    f+q′<30°.
```
There is no common contact since it would require a 60°
angle. The opposite-side squared distance AF² exceeds
one by 8 sin a sin f cos(a−f)>0, and similarly BQ²>1.
The same-side squared distance AQ² is below one by
8 sin a sin q′ cos(a+q′), similarly BF²<1. Thus AF,BQ
are matched diameters. In clockwise center order we
can write
```
                   A, B, M, F, Q, R,
```
with RM the remaining diameter. Indeed A,B are
consecutive with X on the right of the directed side
AB, and F,Q are opposite A,B. The same reasoning shows
any marked pair of effective junctions would be opposite
in index. It would use two vertices in V, so there is
no second such pair as |V|=3. In particular e≤4+q≤7
and n≥20−e−2j≥5, so there is at least one single.

## Four angular parameters with one equation

Put
```
  s=AY=2 sin a,   t=BY=2 sin b,   u=FX=2 sin f,   v=QX=2 sin q′.
```
By swapping X,Y and reflecting, take s minimal among these
four. The two diameters give
```
             p=2su cos(a−f)=2tv cos(b−q′).                 (1)
```
Each expression is strictly increasing in each of its
angles separately: for example the derivative of
sin a cos(a−f) is cos(2a−f)>0. Consequently
```
         s≤t  iff  v≤u,       s≤v  iff  t≤u,
```
with equality paired in both comparisons. Here all four
inequalities hold.

Use x=s/t, t, u in [1/128,1], with s=xt and c(r)=sqrt(1−r²/4).
The remaining angle is recovered without an ambiguity:
```
    m=t/2−p/(2t)=sin(b−2q′),       p/(2t)=xu cos(a−f),
    z=sqrt(1−m²)=cos(b−2q′),
    cos q′=sqrt((1+c(t)z+tm/2)/2),
    v=(tz/2−c(t)m)/cos q′.
```
These follow by expanding (1) and using −60°<b−2q′<30°.
Compute
```
 A=(1−s²/2,s c(s)),    B=(1−t²/2,−t c(t)),
 F=(u²/2,−u c(u)),     Q=(v²/2,v c(v)).
```

Use the initial low list
```
                s,t,u,v,AB,FQ,AQ,BF.
```
Here AB=2 sin(a+b), FQ=2 sin(f+q′). In addition to the
comparisons from (1), impose
```
         t<AB≤FQ,   u<FQ,    v<BF≤AQ,    u<AQ.
```
Indeed AB≤FQ is equality exactly when s=v and t=u.
For BF≤AQ use the same-side squared-distance formula:
sin a sin q′ cos(a+q′) increases strictly in each
angle since cos(2a+q′),cos(a+2q′)>0. Hence equality
here occurs exactly when s=t and v=u.

The same formula gives AQ≥1−v² by increasing s to v,
and BF≥1−u² by increasing t to u. But f+q′<30° gives
v<cos f−sqrt(3) sin f and so
```
      v²<1−u(sqrt(3) cos f−sin f)<1−u
```
as f<30°. Similarly u²<1−v. This proves the strict
comparisons as well.

## Exact extensions

Use the chord rotation
```
   turn(w,r)=(1−r²/2)w+r c(r) rot(w),
```
where rot is positive quarter-turn. For unit w, r in
[0,2] gives a counterclockwise turn up to π with chord
r and negative r reverses the sign. At the junction
of a directed clockwise center side UV with unit
direction E, use
```
       J(U,V)=(U+V)/2−rot(E)c(|UV|).
```
This is the right-side intersection, by clockwise
outward-normal order at the junction. On one center
circle the turn from the junction with its following
center toward that with its preceding center is short
and counterclockwise.

Starting with A,B,F,Q,X,Y, use the following necessary
extensions. At each step append all squared distances
to previous sites as low, omitting only the stipulated
contacts and diameter. All effective junctions are
actual sites, their noncontact distances to C are low,
and their mutual distances are low except XY.

1. Add Z at RA by Z=A+turn(X−A,h), h=XZ.
2. Add R=Z+turn(A−Z,r), r=AR, by the same positive
   turn from the later to the earlier support at Z.
3. Add J=J(Q,R).
4. For G=D(B−R)/|B−R| take M=R+turn(G,−y), y in [0,2],
   y²≤2. Indeed RB turns clockwise to RM by strict
   convex order and the angle is acute since BM<1<RM.
   Here y is the chord on a unit circle of directions,
   not a measured length.
5. Append J(B,M) and J(M,F).
6. Add a single on any one of the six center arcs. Start
   at the junction with the following center and turn
   counterclockwise about that center. Its chord to the
   starting junction and its distances to every other
   site except its one contact are low: the single is
   in I and inactive hull vertices have no spokes.

All chord searches except y use [1/128,1], since the
corresponding distances are low. There are at most 61
low entries, with 64 slots.

## Arithmetic and subdivision

In `ranks.cpp` use interval endpoints in integer units of
2^−34. Outward products and reciprocals of positive
intervals use signed 128-bit intermediates, with C++20
signed right shift rounding down. Square-root seeds are
corrected by integer comparisons, enclosing the square
root of the nonnegative part. Narrowing is checked below
2^61 in magnitude; endpoint sums and differences fit
signed 64 bits.

Impose p≤1/3, s≥1/128, t≤u, s≤v≤u, m in [−1,1],
cos q′ in [sqrt(3)/2,1]. Clip unit direction components
to [−1,1], those of G to [−2,2]. In `bad` use:

* Clip measured low squares to [1/16384,1]. In `ranktest`
  the first low square has upper bound given by the least
  listed upper endpoint. From bound R the next is at most
  4R and at most each upper endpoint of an interval
  starting strictly above R. Require the seventh bound to
  cover all lows, and four times that bound to cover one.
* Also start lower rank bounds at one. Advance by
  one along strictly separated intervals or the proved
  strict comparisons. For the indicated ties propagate in
  the displayed direction with increment zero. Reject on
  reaching eight; incomplete propagation is harmless.

The checker uses zero-based ranks, rejecting on reaching
seven. Bits of values 1 and 2 in `mode` indicate equality s=t
and s=v respectively; unset bits require strict
inequalities. At s=t set x=1,v=u, and at s=v set
t=u,v=s. All ties together give x=1, t=u=v=s.

Bisect the free primary parameters x,t,u simultaneously
to depth sixteen. At primary depth r₀≥5 try Z by binary
chord subdivision to depth r₀+1; at its surviving leaves
for r₀≥8 try R to depth r₀+1. At R leaves compute J and try
M to depth r₀+2. At M leaves add the other junctions and
test all possible single arcs to depth r₀+1. Endpoints
are retained even in strict modes. A surviving extension
permits further subdivision of the primary box; failure
requires exhausting all alternatives. The replay closes
104,427 terminal primary boxes without an unresolved
case. This rules out d=6.

## The remaining labels

* Label H cyclically from 0 to 8 and take V={0,u,v} with
  u≤v−u≤9−v after dihedral symmetry (permuting the three
  spacings). Enumerate diameter sets with disjoint edges
  crossing. Require all centers active and not intermediate
  in a diameter fan by [1198](../n19-h6-diameter-fan-1198/theorem.md).
  Require diameters on C precisely 03,14,25 in C labels,
  the unique matching by crossing.
* A disjoint noncrossing diameter and mark require both
  diagonals to be diameters by strict diagonal sum; two
  such marks require at least one. Consecutive center pairs
  cannot be marked (test 01 against 25). Enumerate mark
  sets with no center marks, e≥6 since j≤4. Count q
  by counting inactives with two center marks. Since
  j≥10−e, discard q+10−e≥6 by the exclusion just proved.
  Among eighteen initial labels the four left have
  e=6 and q=0 or 1. Therefore j=4, n=6, and every
  nonvertex is supported.
* Try every pair of junction slots not occupied by I.
  Any inactive double must touch the two centers of one
  of those slots. If a noncenter T lies on a chain
  between successive centers whose junction **is**
  occupied by I, its open unit disk contains K. This
  is the insertion proof of
  [1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md)
  with two vacancies: each old arc retains positive
  length since it has an actual spoke strictly inside
  T's disk. If K reached distance one or more, perturb
  T slightly outward if needed and intersect with its
  disk. That disk would insert a positive arc in center
  order without disturbing any I-occupied junction,
  impossible in T's slot. Thus T cannot have a mark
  or diameter to any noncenter with no center diameter
  partner, as the latter belongs to K.

This leaves three labels, all with the same center list
and I-vacancies at indices 2,5, indexing C from zero.
Two are related by the hull reflection i→1−i modulo
nine and give row I with d=4. The other gives row II
with d=5 (vertex 5 is the effective junction at 82).

## Replay

Run with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```

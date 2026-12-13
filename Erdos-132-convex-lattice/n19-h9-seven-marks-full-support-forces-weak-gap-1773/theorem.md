# Seven hull marks and full support force the weak gap

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices, exactly seven pairs of them at the
second-largest length, and all ten other sites have a contact
at that length. Normalize the second length to one. With
diameter D and minimum m we have
```
                     D²−1 ≤ m²+sqrt(3)m.
```
No particular number of centers or occupied junctions is needed.
This does not exclude the weak gap or an unsupported site.

## Active minima and their supports

Write A for the active sites (endpoints of diameter pairs),
G for those pairs, M for the seven marks (unit hull pairs),
and J for all sites outside A. We have |A|=8 or 9 by
[1721](../n19-h9-at-least-five-diameter-endpoints-1721/theorem.md),
[1730](../n19-h9-five-diameter-endpoints-excluded-1730/theorem.md),
[1719](../n19-h9-six-diameter-endpoints-excluded-1719/theorem.md)
and [1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md).
Each of the eight lengths through one occurs on at least
twenty pairs, since the planar diameter bound makes D rare.
The seven low lengths (below one) have ratios through one
at most two by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

For contradiction assume D²−1>m²+sqrt(3)m. In particular
D>1+sqrt(3)m/2. Call N(i) the partners of i in G; a leaf
has just one partner, a pivot at least two. At each pivot P
let L(P) be the set of leaf neighbors. Define
```
                 k = sum_P max(0,|L(P)|−1).
```
We specify all the finite incidence checks in masks.py.
Label the hull cyclically and enumerate all simple diameter
sets covering at least eight letters, requiring disjoint
diameters to cross. For disjoint noncrossing pairs, a diameter
and mark require two diameter diagonals and two marks require
at least one diameter diagonal by strict diagonal sum. Take
all seven-mark subsets satisfying these restrictions, keeping
the first G under dihedral symmetry and the first M under
its stabilizer. No slot or support tests are applied. The
counts by k are 467,112,97 at k=0,1,2 respectively, with
no other k. All graphs have three disjoint diameters and
no triangles or four-cycles. Among the three diameter lines
two have smaller angle at most 60°. Add their vectors in
this orientation: their sum has length at least sqrt(3)D
but at most D+1 by the two opposite sides since there is
no four-cycle. Thus D<1.37.

All sites in J are at most one from the entire set. Its
ten nonvertices are exposed in J by their supporting unit
disks, necessarily at members of A by strict convexity of
squared distance. The possible remaining hull vertex is
globally exposed. Thus J is strictly convex of diameter at
most one, and m≤π/|J|<.315 by perimeter. In particular
D+m<sqrt(3).

Write a for the number of minimum pairs in A, r for the
number of active vertices missing a mixed minimum (one
to J), and l for the number of sides of J longer than m.
We recall the local counting details of
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md),
which do not require any particular contacts between disks.

* A minimum in J is a side. The supporting unit normals at
  two supported endpoints differ by at most D+m<sqrt(3).
  A global exposing unit normal at an inactive hull vertex
  has dot product greater than −m with the supporting unit
  normal at a minimum neighbor. In either case the shorter
  normal turn is below 120° and any intervening vertex would
  see the chord at an angle above 60°, impossible.
* Each active i has at most one mixed minimum: for each
  partner P and mixed neighbor Z, angle iZP exceeds 150°
  by the strict gap and PZ≤1, so angle PiZ is below 30°.
* Each minimum in A joins leaves with the same partner.
  For endpoints (0,0),(m,0), an exclusive partner Q of the
  first has abscissa at least (D²−1+m²)/(2m), strictly above
  sqrt(D²−1/4) by squaring. Thus its ordinate is below 1/2
  in magnitude. An opposite exclusive partner would be too
  far since 2 sqrt(D²−1/4)−m>D. A common partner R has
  abscissa m/2 and QR²≥2D²−Dm−D>1 by D>1+sqrt(3)m/2;
  this would give a triangle. Two common partners would
  give a four-cycle. The leaves about P are in a short
  arc on its D-circle, so minimum steps are consecutive
  in their fan. In particular a≤k.

Counting the twenty required minimum pairs gives
```
             20 ≤ a+|A|−r+|J|−l,       r+l ≤ a−1 ≤ 1.       (1)
```
Thus a≥1. There is a mixed minimum, so D≤1+m<4/3.
In all 209 masks with k>0 the checker verifies that the
possible inactive hull vertex has a mark. Hence **all**
members of J lie on the boundary of the intersection K
of the unit disks at A, with at least one supporting disk.
The order agrees with convex order by strict convexity.

We need the following particularly strong incidence property.
If a leaf i with partner P has a mixed neighbor Z and
|L(P)|≥2, its **only** support is P. To prove it, first
suppose for any active i that R supports its mixed neighbor
and is not a diameter partner of i. For every P in N(i)
we then have PR=D. Indeed if PR≤1, use the disk-margin
estimate of [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
section “Partner and support tests”. On the unit circle
at P the ray Pi lies in the disk at R with angular margin
at least π/3−acos(D/2), of sine at least (D−1)/sqrt(3).
But iPZ is acute or zero with sine below m/(2D) by the
sine rule and the angle at Z, so Z would be strictly in
R's disk by convexity from P. This argument uses RZ=1,
iR≤1 and PZ≤1, including when Z is the inactive hull vertex.

Thus for a pivot i every support of Z must be a diameter
partner of i, or there would be a four-cycle. For a leaf
i and the alternative PR=D, we have
```
                         iR > 2−D.
```
Indeed angle RiP is acute, hence RiZ is below 120°, giving
1=RZ²<iR²+m·iR+m². Substitution of iR≤2−D<1−.86m
would make the right side below one for m<.315. Therefore
each disjoint noncrossing diameter with iR requires at
least one diameter diagonal by strict diagonal sum.
Also R cannot be intermediate in any diameter fan: the unit
disk of Z contains both outer partners and their pivot,
so the intermediate **diameter endpoint** is
strictly inside by the positive-combination test of
[1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md):
the flank vectors from their pivot V have dot products with
Z−V at least (D²+VZ²−1)/2>0, and the intermediate vector
is a positive combination with coefficient sum above one.
For every leaf in a group of size at least two the checker
finds that each nonintermediate R in N(P) other than i
fails the required diagonal test. This proves the property.

## When a pair uses two mixed ends

Take leaves i,j with ij=m, common partner P, and mixed
neighbors S,T respectively. They are distinct (from a
shared site the two leaf rays would both be strictly within
30° of the direction opposite P). They use only P as support.
Set
```
        β=2 asin(m/2),     θ=2 asin(m/(2D)).
```
The mixed rays turn from Pi,Pj to PS,PT through angles of
the same magnitude α, where
```
        4D sin²(α/2)=m²−(D−1)²<m²/4,       α<β/2.
```
The turn between Pi,Pj is θ<β. Thus both mixed rays
must turn outward or ST<m. They are separated by θ+2α<2β.
The shorter arc ST belongs to K: any other unit disk
contains this minor arc if it contains its endpoints,
by the short arc cut on P's circle. No J-site can intervene
there since two angular gaps of at least β would be needed.
Thus ST is a side of J. These sides are distinct for
distinct pairs: within one fan the assignment is injective
by the 30° observation, and different fans have distinct
sole supports.

Define w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4). If ST=m, the
two equal chords ij and ST are parallel with the same
radial bisector, so m=iS=w(m).

## The equality m=w(m)

Call a pivot exceptional if it does not have precisely
two partners both leaves. Every exceptional pivot then
lacks a mixed minimum. Indeed, two partners are at some
distance f>m, as a minimum requires two leaves and cannot
skip an intermediate partner. Their unit disks have
distance w(f)>w(m) from the pivot by bisector projection.
So fewer than k pivots can be exceptional by (1).

For all such masks (4 at k=1, 75 at k=2) the checker finds
three disjoint diameters inducing just those three edges,
and verifies that the marks and diameters within A together
are not bipartite. Each of the three pairs of lines makes
smaller angle at least 2 acos(1/D), by adding vectors as
before now with both opposite sides at most one. Hence
D≤2/sqrt(3). Also m<1/6: indeed
```
      1/3 ≥ D²−1 = m²+2m sqrt(1−m²/4),
```
whose right side increases through .315 and exceeds 1/3
at 1/6. In fact D>7m, since otherwise
```
   m+2 sqrt(1−m²/4) = (D²−1)/m ≤ 7(D−1/D) ≤ 7/(2 sqrt(3)),
```
whereas m≥D/7>1/7 makes the left side above 2.13.

If l=0 choose a diameter with both ends assigned mixed
neighbors, possible as r≤1. Its mixed ends are within
five steps on J, so D≤7m, impossible. If l=1, r=0.
Open J at the one long side to a path with indices
0 through at most 10. Record the index of the mixed end
for each active vertex. The ends of each diameter need
index difference at least six by D>7m; those of each
mark within A need difference at least five by 1>6m.
No index can be 5 since every active vertex has a partner.
Thus indices 0–4 versus 6–10 bipartition the active
marks and diameters, again impossible.

## Only a three-leaf fan could remain

Now m differs from w(m). Every active minimum pair with
both ends assigned therefore loses a side of J. With r=0
this contradicts (1). Thus a=2, r=1, l=0; the unique
unassigned vertex must be common to both minimum pairs.
These are three consecutive leaves Q,J₀,R of one P,
with J₀ in the middle. The three-leaf census has 35
masks. In each there are eight active sites. On the four
outside P and these leaves there are two disjoint
diameters, with at most one further diameter there and
at most one diameter from P to that four-set.

Write S,T for the mixed ends of Q,R and X for the mixed
end of P. As before S,T use only P, while X uses one or
more partners of P. The angle QPR is 2θ and QR=2D sin θ.
Because X is in both unit disks at Q,R we have
m≥w(QR). Comparing the triangle with sides D,1,m to
that with sides D,1,w(QR) gives
```
                α ≥ asin(QR/2)−θ.
```
Indeed take Q, P and the nearer intersection of the
two disks. At Q the angle between the sides of lengths
D and one is the difference of their angles to QR,
namely asin(QR/2)−θ. The opposite side is w(QR).

We have β/2<θ<β, the first inequality following from
D<4/3<2 cos(β/4). The shorter P-arc ST lies in K
and is tiled by J-steps of angle β since l=0.
The angular separation is 2θ or 2θ±2α. The equal-turn
case is strictly between β and 2β. Outward turns give
```
        3β > 2θ+2α ≥ 2 asin(QR/2) > 2β,
```
since QR=2m cos(θ/2)>2m cos(β/2)=2 sin β. Hence the
turns are inward and the separation is exactly β. In
particular S,T are symmetric about PJ₀.

### A short direction bound

As all J-sides are minimal, D≤7m from an assigned diameter.
In particular m>.16 by D>1+.866m. We have
```
                2θ + h + 2g ≤ π,
        h=2 acos(1/D),      g=2 acos((D+1)/(2D)).
```
Indeed use line angles modulo π for the fan from P to the
three leaves and the two disjoint outside diameters.
Neither outside line direction is inside the fan interval:
each segment crosses both outer rays and hence intersects
every intermediate ray, so cannot be parallel to one.
Thus the fan costs 2θ and the other three gaps each
cost at least g by the vector-sum bound. At least one
costs h: among the two outside edges and either fan
extreme, only the extra edge on the four-set and the
possible edge from P can spoil an induced pair, and the
latter can spoil the gap to just one of the two outside
lines. There is no further edge to any of the three leaves.

Now 2θ≥2m/D≥2/7. At D=1.21,
cos(h/2)=100/121<.827, cos g=2(221/242)²−1<.669,
sin(h/2)>.562 and sin g>.743 by squaring. Hence
cos(h/2+g)<.136<sin(1/7), using sin t≥t−t³/6.
This violates the bound, so by monotonicity
1.13<D<1.21. The strict gap gives m<1/4.

## Small exact chart

Take P=(0,0), J₀=(D,0), Q obtained by counterclockwise
rotation through θ, R its reflection. Take
```
    S=(sqrt(1−m²/4),m/2),   T=(sqrt(1−m²/4),−m/2).
```
Require QS=m. For a support W of X we have PW=D, PX=m
and WX=1, so the angle between PW and PX has cosine
z=(D²+m²−1)/(2Dm). No support can be J₀ by its
intermediate position.

* If either Q or R supports X, reflect as needed so Q
  does. Rotate PQ by either sign of acos z and scale
  by m/D to get PX (modes 0,1).
* Otherwise W is another partner outside the three leaves.
  Reflect so W comes above Q in this fan. Its angle
  above PJ₀ exceeds θ but is below π/2 since all fan
  angles are at most π/3. Write X=m(sqrt(1−u²),u);
  indeed the angle at P from PJ₀ to PX is below 30°.
  As X is within one of J₀ and Q, the support ray PW
  lies counterclockwise of PX: the chordal distance from
  X on the D-circle is maximal there among these rays.
  Thus rotate PX counterclockwise through acos z and
  scale by D/m to get W (mode 2). Require W_y≥Q_y
  and WQ≥m.

In all modes X is within one of Q,R,J₀. Use as lows
```
          m, QT, QR, J₀S, XJ₀, XS, XT.
```
Indeed the first four are at most 3m by triangle
inequality. XJ₀ is strictly below one by the same fan
argument. The three distinct inactive sites X,S,T
are pairwise low since there is at most one inactive
hull vertex, and a nonvertex cannot be farthest from
an inactive site. Optional XQ,XR and (in mode 2)
W to Q,R,J₀,S,T are used **only** if the interval
upper endpoint certifies the length strictly below one.
There is no inheritance of dynamically indexed distances.

The certificate in fan.cpp names D by d, J₀ by J and
S,T by B,C. Start m in [.16,.25], D in [1.13,1.21]
and, for mode 2, u in [−.5,.5]. All boxes are closed,
endpoints rounded outward on the 2^(−34) grid. Use D≤7m,
1+.866m≤D≤1+m and the strict gap with equality allowed
by the interval test. Clip z to [0,1]. Products use signed
128-bit intermediates, quotients use outward reciprocals
of positive intervals, and square-root endpoints use
integer-corrected floors and the next upper grid point.
Split all parameters jointly with shared boundaries up to
depth twelve.

Clip squared lows to [m²,1] outward. Starting with m²'s
upper end or the least upper end if smaller, bound
successive squared ranks six times: use the minimum of
one, four times the previous bound, and all upper ends
of intervals starting above the previous bound, since
they need a later rank. The seventh bound must reach
every lower endpoint, and four times it must reach one.
All three modes close. This excludes the last alternative
and proves the theorem.

## Replay

Python 3.10+ and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 fan.cpp -o fan
(python3 -B masks.py && ./fan) | diff -u replay.txt -
```


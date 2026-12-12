# Three marks and two missing junctions exclude full nine-center support

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample sector with nine strict hull vertices and exactly
three pairs among them at the second length, the row
`c=9, t=0, j=7` of the [seventeen-spoke reduction](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
is impossible. Thus if all nine hull vertices have spokes, at least
one of the ten remaining sites must be unsupported. This result
does not rule out fewer centers or the case of one unsupported
site.

We also tighten the earlier occupancy ledger. Its t=2 entry was
an over-relaxation: the seventeen spokes are at most 2(10−t),
so t≤1. With j=7+t and the exclusion below the remaining necessary
rows from these tests are
```
        t=0, j=7, c=7 or 8;
        t=1, j=8, c=8 or 9.
```
No realizability is asserted.

Normalize the second length to one and call a unit hull pair a
mark. Let D>1 be the diameter, m the minimum, H the strict hull
vertices, I the other ten sites. Seven distances are low (below
one), all distances other than D occur at least twenty times, and
every pair within I is low. A spoke is a unit pair between H and I.
We have nine positive short contact arcs in cyclic center order on
the intersection of the nine closed unit disks, seven occupied
junctions, and three single contacts on open arcs. All ten I-sites
are strict vertices of their own hull and have this boundary
order. Their perimeter is at most π times their diameter by the
width integral, so m<π/10. We use no turn-sum identity requiring
all junctions occupied.

## Two missing junctions and three singles

We first prove that **no** diameter degree-two vertex has an occupied
junction between its neighbors. As in the
[endpoint test](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md),
every hull vertex has diameter degree one or two, the two neighbors
of a degree-two vertex are consecutive in H, no hull side has length
one or D, and disjoint diameters cross. These facts use all nine
active centers but not the occupancy of particular junctions.

Suppose one such junction is occupied. Its flank h is below one, so
the endpoint test gives
```
     m ≤ sqrt(D²−h²/4)−sqrt(1−h²/4),     D²−1 > m²+sqrt(3)m.
```
We recall precisely the local consequences used here. They follow
from this one strict bound and do not require a second occupied
flank, or one rather than two vacancies.

* Each hull vertex has at most one mixed minimum (a minimum to I)
  by the open 30-degree half-angle cone at a diameter. Each minimum
  in H joins the two ends of an isolated three-vertex diameter path
  by the exclusive-partner projection test. Let k≤3 be the number
  of these minimum pairs.
* If no mixed minimum exists then the endpoint test gives at most
  sixteen inner minima, hence at most nineteen overall. Otherwise
  D≤1+m; every inner minimum is consecutive in I by the supporting
  normal bound D+m<sqrt(3), so at most ten are possible.
* A diameter degree-one vertex with a mixed minimum requires a
  single contact. Its supporting center must be its partner or a
  second diameter neighbor of that partner, by the endpoint disk
  margin argument. Thus the center is in the same diameter component
  and at graph distance at most two from the endpoint.

If k=0 the count 9+10 suffices. Otherwise a three-vertex component
exists, and every remaining component is a path: a diameter cycle
would be odd, but a disjoint diameter would have to separate every
pair of successive cycle vertices.

Call a path counted by k productive when both ends have mixed
minima. As in the endpoint test these would use **two different**
singles supported at the middle vertex. The opposite end cannot
support either, since 2m<1. If they were the same site, it would
form an equilateral triangle of side m with the two ends, and its
unit distance to the middle vertex would imply
D²−1≤m²+sqrt(3)m by the perpendicular bisector calculation.

We need at least k failures among the nine possible mixed minima.
If no path is productive there is one failure per path counted by k.
Otherwise a unique productive path consumes two of the three singles.
If at least two other components remain, one of them receives no
single at all, so **both** its endpoints fail. This adds at least
one failure to the k−1 already forced by nonproductive paths. If
just one component remains, it is a six-vertex path and k=1. Its
two endpoints cannot both use the one remaining single: its center
would be within two graph steps of both, whereas their distance
is five. Thus in every case at most k+(9−k)+10=19 minima occur,
a contradiction.

Distinct degree-two vertices cannot have the same pair of neighbors
(a four-cycle of diameters is impossible). Thus there are at most
two degree-two vertices. Their number is odd by the degree sum,
so there is exactly one. Label it 0 in cyclic order. As in the
[full-mark reduction](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md),
its two arms and three crossing disjoint diameters force
```
                 diameters 04 05 16 27 38.
```
Junction 45 is missing and precisely one of the other eight is
missing as well.

## Fresh incidence test

For this diameter graph use the same necessary triple tests as in
the seventeen-spoke reduction: diagonal sums against the diameters
and between marks, and the angular fan restriction. They depend
only on the graph, the three marks and the set of centers. For each
of the eight second gaps we test all 56 eligible triples. In
particular, an occupied junction required below is checked against
**both** gaps. No single is treated as a double contact.

The receipt gives the second gap, the three marks, then the witness.
There are 388 single-leg witnesses, 28 additional-arm witnesses and
32 full-pair witnesses. These are label counts, not realizations.
The tests below are local and do not assume that an unmarked third
length equals the inner diameter.

Use l(v)=sqrt(1−v²/4) and let R be counterclockwise quarter-turn.
A unit ray rotated by an angle below π with chord v has cosine
1−v²/2 and unsigned sine v l(v).

## Single-leg witness

The word ABPFQ is in counterclockwise order after reflection.
Use exactly the [one-mark wing calculation](../n19-h9-two-second-pair-complete-1358/theorem.md)
through its thirteen primary lengths. Thus BF=PQ=D, BQ=1, with
the other three pairs among B,P,F,Q low. The junctions W at AB,
X at BP, and Y at FQ are occupied. A has low distances to B,P,Q;
**AF may also be marked**. The second word specifies one of:

* PT, the occupied junction from P to its next center T, or
* FT, the occupied junction from the preceding center T to F.

Here T lies outside the five-letter set. All junctions have exactly
their two indicated unit contacts.

The changes to the cited verifier are as follows. In the center
extension, when the AF squared interval contains one we omit that
length (insert a duplicate BP entry without any extra comparison).
If it does not contain one it must be low. With s the chord to the
new junction Z, the PT case uses
```
 Z = X−(s²/2)(X−P)+s l(s) R(X−P).
```
For FT the direction around F is reversed from Y:
```
 Z = Y−(s²/2)(Y−F)−s l(s) R(Y−F).
```
In either case test the seven low distances to the previous eight
sites other than the chosen center. Both choices are tried before
rejecting. The primary depth limit is thirteen; at primary depth
d≥7 the center and final chord are bisected on [1/128,1] to depths
d+2 and twelve respectively. All other formulas and strict edges
are those of the cited proof.

## Additional-arm witness

The word BPFQA denotes the full-mark reduction's **wing** labels:
0,8,4,3,5 or their reflection about 0. Take the cyclic orientation
B,P,A,F,Q clockwise. Within these five vertices the diameters are
BF,PQ,BA, and the marks are BQ,PF. Junctions X at BP and Y at FQ
are occupied. The script checks the exact hull distances at the
level of marks and diameters; the third mark lies outside this
five-vertex subgraph.

In 24 armQ witnesses the second word specifies the occupied next
junction on Q's arc after Y, precisely the original wing test.
The other four armP witnesses use the next junction Z on P's arc
after X instead. Its other supporting center is 7 or its reflection,
outside the five vertices. The new verifier keeps the same three
scale charts, first ten low entries, comparisons and depth fourteen
as the full-mark wing calculation. Only the last point and its
six low lengths change. With w=XZ,
```
 Z = X−(w²/2)(X−P)−w l(w) R(X−P),
        low: XZ, BZ, AZ, FZ, YZ, QZ.
```
No site at the missing junction 45 is used.

## Full pair with a possible vacancy opposite

The remaining word BPFQ specifies four corners in clockwise order
after reflection. BF=PQ=D and BQ=PF=1 are the only non-low corner
distances. Label S immediately before B, C immediately after P,
E immediately before F, T immediately after Q. All eight centers
are distinct. The junctions
```
              Z at SB,     X at BP,     W at PC
```
are occupied. At least one of S,C (printed after the word) has
only low distances to the four corners. **At least two** of the
junctions
```
              U at EF,     Y at FQ,     V at QT
```
are occupied. We do not presume which two.

Write a=BP, b=FQ, L=l(a−b), h=XZ, w=XW. We can take h≤w by
reflecting and interchanging B,P and F,Q, which swaps the roles of
S,C and of E,T. We do **not** sort a,b. Use the full-mark reduction's
joint coordinates
```
 B=(0,0),  P=(a,0),  F=((a+b)/2,−L),  Q=((a−b)/2,−L),
 X=(a/2,−l(a)),     Y=(a/2,−L+l(b)).
```
Even if unoccupied, Y denotes the geometric unit disk junction.
The other circle intersection has vertical coordinate −L−l(b)
below −1 and is outside B's unit disk, so cannot be the junction.
Write
```
 c(v)=l(a)l(v)−av/4,        s(v)=(l(a)v+a l(v))/2,
 W=X+w(−c(w),s(w)),         Z=X+h(c(h),s(h)).
```
These are forward and backward rotations along the P and B arcs.

Use the twelve low lengths of the joint side calculation **excluding
all entries to Y**:
```
 BP FQ FX    XW BW FW QW    XZ PZ FZ QZ    WZ.
```
Here QX=FX. In detail put τ=(2a−b)/(4(L+l(a))). Then
```
 FX²=b²(1/4+τ²),             BW²=1−2aw c(w),
 FW²=FX²+w²+bw( c(w)+2τs(w)),
 QW²=FX²+w²+bw(−c(w)+2τs(w)),
 WZ²=w²+h²+2wh(c(w)c(h)−s(w)s(h)).
```
For Z exchange B,P and F,Q and use h. Keep FX<FQ, QW<FW and
FZ<QZ since |τ|≤1/(2 sqrt(3)) and c(v)>0. Also FW>XW and QZ>XZ: indeed
τ≥−1/(4 sqrt(3)), c(v)≥1/2 and 0≤s(v)≤1, so
c(v)+2τs(v)>0. The differences of squares are FX² **plus**
bv times this positive expression. The checker adds the strict
edge when the expression is certified positive. Its generic reverse
branch for a certified negative expression can therefore never apply
to an actual configuration.

### Extensions

Try each of C and S as the required center. For chord r to its
corner the two formulas are
```
 C=P+(r²/2)(W−P)+r l(r) R(W−P),
 S=B+(r²/2)(Z−B)−r l(r) R(Z−B).
```
They follow by the outward unit normal turns at W,Z in clockwise
boundary order, traversed forward at W and backward at Z. Add the
six low lengths to the previous seven sites other than its own
junction.

For each such interval try the three opposite junctions separately.
If Y is occupied, test its six low distances to the previous eight
sites excluding F,Q. For V and U use chord r from the **geometric**
Y and try the entire interval [0,2], not the actual low range:
```
 V=Y−(r²/2)(Y−Q)−r l(r) R(Y−Q),
 U=Y−(r²/2)(Y−F)+r l(r) R(Y−F).
```
V is forward on Q's arc, U backward on F's. In each case the
seven distances to the previous eight sites except that arc's
center are low. Require two different tests to pass, allowing
independent intervals and no cross-consistency between them.
Only a failed necessary test removes a possibility.

### Perimeter test

In this last extension use M=57/200. If h<1/2, w<4/5, then
```
  h+w+kM > 22/7,    k=8 if w<1/2, else k=7
        implies     m≤M.
```
Indeed suppose m>M and set α=2 asin(M/2). On each of the two
unit arcs from Z to X and from X to W, each inner side between
successive occupied sites subtends more than α. Both arcs are
shorter than a semicircle. Two such sides would force the end
chord to exceed 2 sin α=2M l(M)>1/2, and three would force it
to exceed 2 sin(3α/2)=3M−M³>4/5 (3α<π). Thus the Z-to-X arc
uses just one polygon side, and the X-to-W arc at most two,
or just one when w<1/2. These two chains have no side in common,
by boundary order and full support. Their total length is at
least h+w by the triangle inequality, and at least k of the ten
sides are still uncounted. The perimeter would exceed 22/7, a
contradiction. No arc length has been substituted for a chord.
When certified, append a squared interval [0,M²] enclosing the
actual minimum as one more low entry. In a box with w<4/5
certified but w<1/2 uncertain, use only k=7.

## Arithmetic and replay

As in the linked proofs, all seven low lengths are in [1/128,1]
by the adjacent factor-two bound. Reject absolute range failures
and walks of seven strict comparisons, using the stated extra edges
and disjoint squared intervals. Primary tests also propagate lower
bounds on zero-based ranks: if x<y and 4^k x²<y², the increase is
at least k+1 by the same factor-two bound; any bound reaching
seven excludes a box. All bisections use closed halves; endpoints
are integer multiples of 2^(-34), with outward operations, signed
128-bit products and root seeds corrected by exact comparison.

In the full-pair test start a,b,h,w on [0,1] and bisect simultaneously
through at most depth thirteen. From primary depth d≥7 test the
additional center by bisection on [1/128,1] through depth d+2.
At the last center depth try Y directly and the two opposite arc
tests by bisection through depth twelve, stopping when the two-of-three
condition is decided. An individual passing trial is not an accepted
configuration. The perimeter filter rejects 3,549 last-stage
intervals. All primary boxes close in all three calculations.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
python3 masks.py > actual.txt
for c in single arm full; do
  g++ -std=c++20 -O3 "$c.cpp" -o "$c" && "./$c" >> actual.txt || exit 1
done
diff -u receipt.txt actual.txt
```
The inherited armQ test is the published full-mark wing result, not
a fresh replay here.

# A skew pair of bases with a marked leg

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 suppose the strict
hull H has nine vertices, six of them centers (having a pair
at the second length with a nonvertex). Number the centers
B,P,E,F,Q,A clockwise from 0 to 5. Suppose their induced
diameters are exactly **BE,BF,PQ**, i.e. type 02 03 14.

If the junctions at BP and FQ are both occupied by nonvertices,
**neither PF nor BQ can be at the second length**. In particular
the six-hull-mark case needs both these junctions occupied and
has only 17 candidate labels.

The other one-isolate cyclic type 02 03 15 of
[1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md)
is separate. Even the indicated type is not settled here.

## Witnesses and lengths

Normalize the diameter to one. Write d for the second length,
p=1−d², and call shorter lengths low. A mark is a hull pair
at d. By 1720, all centers are diameter endpoints and H has
at least eight such endpoints. Thus there are at most eight
marks by [1610](../n19-h9-nine-marks-at-most-six-diameter-endpoints-1610/theorem.md).
The direction bound before the gap assumption in
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md)
gives d>5/6. The seven low lengths followed by d have
successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
In particular each tested distance is at least d/128.

Use the disk geometry of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md):
the ten nonvertices I lie in the intersection K of the six
radius-d center disks. The positive short boundary arcs are
in center order, with exactly two contacts at each junction.
Distances within I and from I to noncenter hull vertices
are low. Index each junction by the first of its two consecutive
centers in clockwise order. Occupied means by a member of I.

A has a noncenter diameter partner T. The diameter AT
crosses BE and PQ, so T is on the open PE chain. The
[outside-fan lemma](../n19-h9-matching-outside-fan-1644/theorem.md)
forces junction 1 at PE vacant: A has no diameter partner
among centers, every arc including endpoints has a nonvertex
witness, and 1/d<√2. The same lemma gives vacancies for any
other noncenter diameter partner of a center, except possibly
for a partner of B on the open EF chain. Only B has two
center partners, so only that chain can be inside a sector.

The pairs BP,EF,FQ,EQ are low. Each is disjoint and
noncrossing with AT: a mark there would force both diagonals
to be diameters by strict diagonal sum, impossible since A
has no center diameter partner. Also PE is low by the same
argument against BF, since PF is not a diameter.

Assume X at BP and Y at FQ are occupied. Take an E-contact
U in I. If the EF junction is occupied we take that site,
otherwise U is supported only by E since PE is vacant.
In particular X,Y,U are three different nonvertices.

## Skew chart

Suppose at least one leg PF,BQ is marked. Set
a=BP, b=FQ, c=EF. Use the four parameters a,g,s,c below,
with s fixed at zero for two marked legs. Place
```
 B=(0,0), P=(a,0), F=((a+x)/2,−L₁), Q=((a−y)/2,−L₂),
 L₁=√(1−(a+x)²/4),         L₂=√(1−(a+y)²/4).
```
Indeed F and Q are below BP and BF=PQ=1. Then
```
 PF²=1−ax,      BQ²=1−ay,      p=a min(x,y).
```
Thus x,y>0. Write x=g(1+s), y=g(1−s), where
0<g=(x+y)/2≤b<d and |s|<1. With exactly one marked leg
the other has low square 1−a max(x,y).

We have L₁+L₂>1/2. In fact if a≤1/2 then
a+min(x,y)≤1/2+g<1.5. Otherwise a+min(x,y)≤1+2p<1.62.
Both bounds are below √3. Put
```
 h=s(a+g)/(L₁+L₂),     b²=g²(1+h²),
 l=√(d²−a²/4),         Z=√((d²−b²/4)/(1+h²)).
```
Since L₂−L₁=gh, the vector F−Q is (g,gh). The clockwise
junctions are the right-hand d-intersections on BP and FQ,
by the turns of the outward disk normals as in 1430. Hence
```
 X=(a/2,−l),     Y=(a/2+gs/2−hZ, −(L₁+L₂)/2+Z).
```
In particular
```
 FX²=x²/4+((p−ax/2−x²/4)/(L₁+l))²
```
by rationalizing the height difference; replace x,L₁ by
y,L₂ for QX². This chart uses no division by g and makes
no parallelism assumption in the one-marked-leg case.

With R a positive quarter-turn write
`T(V,r)=(1−r²/2)V+r√(1−r²/4)R(V)`. The ray BE precedes
BF clockwise and both have length one, so E=T(F,c).
Use the low lengths
```
 BP FQ FX QX BY PY XY EF EP EQ EX EY
```
and the unmarked leg when there is one (otherwise duplicate
BP in its slot).

**Mode 0.** U is the occupied EF junction. Use
```
 w=p/(√(1−c²/4)+√(d²−c²/4)),
 U=(E+F)w/(2√(1−c²/4)).
```
This is the nearer intersection on the bisector; the other
is farther than d from B. Append w=BU and UP,UQ,UX,UY as
low. No extra site is needed in this mode.

**Mode 1.** Use U=E+T(d(B−E),r), −1≤r≤1, since
BU²=(1−d)²+d r²<d² implies this range. Append BU,UP,UF,UQ,
UX,UY as low.

## Rank and completion tests

Use the interval rank test of
[1735](../n19-h9-five-center-path-and-isolate-excluded-1735/theorem.md).
Clip each squared low outward to [d²/16384,d²], also using
the weaker floor 1/65536. The smallest listed upper endpoint
bounds the first squared rank above. For each of six steps,
take the minimum of four times the previous bound, the upper
end of d² and the upper ends of all intervals starting strictly
above the previous bound: such an interval must need a
higher rank. Empty clips reject, as does a final bound
below a listed lower end or with four times its value
strictly below d².

At a terminal U interval in mode 1, use also the following
completion test adapted from
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md).
Greedily select disjoint squared low intervals by smallest
upper endpoint, always requiring the next lower endpoint
strictly above the previous upper. If seven are found,
all lows are accounted for, one per interval. Otherwise
make no additional rejection.

Each of the seven remaining nonvertices W has low distances
to X,Y,U. Try all 49 ordered pairs of intervals for
i=WX² and j=WY². With v=XY, e=(Y−X)/v, test both signs:
```
 z=(i−j+v²)/(2v),    W=X+ze±√(i−z²)R(e).
```
Skip this test if v is not bounded away from zero. Discard
strictly negative radicands. Require WU² to meet a selected
interval and each squared distance to B,P,E,F,Q to meet a
selected interval or d². If all surviving boxes have squared
diagonal strictly below the first selected lower endpoint,
each holds at most one W; fewer than seven boxes then reject.
Overlapping candidate boxes cannot invalidate this upper
count. No center A distances are needed.

## Hull ledger

For e marks and j occupied junctions, e+10−t+j≥20 where
t counts unsupported nonvertices. If EF is occupied,
the strict gap of 1725 holds: the minimum m satisfies
```
 m ≤ w < √(1−d²/4)−√3 d/2
```
by c<d and strict increase of w with c. Thus
p>m²+√3 dm, giving t≥1. Consequently at least 10−e
junctions among 0,3,4,5 are occupied whether or not EF
is occupied. In particular 6≤e≤8.

Fix B at hull slot 0 and choose the next five centers
among the other eight slots. Enumerate all extensions of
the three center diameters by pairs touching a noncenter,
requiring disjoint diameters to cross, all centers active,
at least eight active vertices, and no center intermediate
in a diameter fan by
[1532](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md).
Use the vacancies proved above. Choose e marks, requiring
two disjoint noncrossing marks to have a diameter diagonal,
and such a mark and diameter to have both diameter diagonals.

No marked neighbor that is a center can be intermediate
in the combined fan of marks and diameters. Indeed let O
be the pivot and V in I the putative center's contact.
Every high ray from O with length r≥d and unit direction
n has
```
 (V−O)·n ≥ (|V−O|²+r²−d²)/(2r) ≥ |V−O|²/(2d)>0,
```
since |V−O|≤d. An intermediate unit direction is a positive
combination of the outer two with coefficient sum above
one, giving strict inequality, inconsistent with equality
at a marked center supporting V.

Every hull vertex without a center diameter partner lies
in K. If it has at least two center marks, they must be
exactly the two supports of a junction. Require these
junctions distinct and unavailable to I. Choose **just**
10−e occupied junctions among 0,3,4,5 satisfying these
necessary tests. We do not require other junctions vacant
from this choice alone. The count is of labeled selections,
not disjoint classes of configurations.

```
 e    before    after theorem    after with both BP,FQ selected
 6       873         17                     17
 7     1,681        874                      4
 8       656        553                      0
```
For the 17 six-mark labels the center marks are PA alone
(3), EA alone (5), or both (9). The four seven-mark labels
in the last column have both. None is claimed realizable.

## Reproduction

Use assertions, GCC C++20 and Python 3:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```
The checker uses closed integer intervals in units of
2^(−34), signed 128-bit products, outward reciprocals at
positive divisors and integer-corrected square roots of
the nonnegative part. Restrict p≤.31, d²≥.69 (the former
rounded down still exceeds 11/36). Start a,c in [1/256,1],
g in [0,1] and s in [−1,1] or fixed at zero. Bisect all
free primary coordinates together, retaining endpoints,
through depth 18 from zero. For mode 1 use r bisections to
depth i+2 at primary depths i≥7 and the completion test at
their leaves for i≥11. Any unexcluded extension permits
further primary splits. All 10,848,760 primary leaves close.

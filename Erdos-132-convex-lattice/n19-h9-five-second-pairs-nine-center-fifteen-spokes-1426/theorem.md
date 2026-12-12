# At five marks, nine centers force exactly fifteen spokes and a weak gap

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are nine
strict hull vertices, all nine are spoke centers, and exactly five
pairs among them have the second-largest length. Normalize that
length to one; let D be the diameter and m the minimum. Then

* there are exactly fifteen spokes, all ten other sites have
  spokes, and exactly five junctions are occupied;
* `D²−1≤m²+sqrt(3)m`, and every diameter flank is vacant.

This is a necessary reduction. The five occupied junctions with
five singles in the stated weak-gap regime are not excluded.

## Geometry and domains

Write H for the nine strict hull vertices, cyclically labeled
0 through 8. A mark is a unit pair within H, and a spoke joins H
to one of the ten remaining sites at unit distance. Seven
lengths are low (below one); every length other than D must
occur on at least twenty pairs. Use the nine-center geometry of
[1417](../n19-h9-four-second-pairs-six-centers-necessary-1417/theorem.md)
before any mark enumeration. All ten off-hull sites are at
distance at most one from H and at low distances from one another.
If t are unsupported, the remaining y=10−t sites Y are strictly
convex on the nine short positive arcs of the intersection of
the unit disks centered at H, in cyclic center order. Each is a
single on an open arc or an occupied junction of successive arcs,
with precisely those two supports. Thus
```
    spokes s=y+j≥15,     occupied junctions j≤min(y,9),
    singles y−j,         t≤2.
```
The possible j are 5 through 9 if t=0, 6 through 9 if t=1,
and 7 or 8 if t=2.

In the diameter graph G all degrees are one or two, disjoint
edges cross, and the two neighbors of a degree-two vertex (a
pivot) form a consecutive hull pair, its flank. Hull sides have
length below one. Distinct pivots have distinct flanks. Write B
for the pivots, X for those with occupied flanks, N(i) for the
diameter neighbors of i and p=D²−1. As in
[1369](../n19-h9-three-second-pair-nine-center-one-unsupported-excluded-1369/theorem.md)
the graph gives D<1.18. At a pivot with flank length h the
unique nearest point of the two partner disks is at distance
```
            w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4),
```
by projection onto the perpendicular bisector. When the flank
is occupied this is the junction site. Hence if X is nonempty
we have the strict gap
```
      m<w(1)<.21,   equivalently for the first inequality
      p>m²+sqrt(3)m.                                            (1)
```
We will also use (1) as an explicit hypothesis **without**
requiring X nonempty.

## Minimum paths under the strict gap

Assume (1). Write M, L, R for the minimum edges inside H, between
H and Y, and inside Y, respectively. Write E=M union L union R.
We use the following rules from 1417.

* M consists of hull sides whose ends are the leaves of an
  isolated three-vertex diameter path (hinges). Each hull
  vertex has at most one minimum neighbor off H. For a minimum
  from i to Y, each supporting center c must differ from i,
  ic must not be in M, and c belongs to N(i) union N(v) for
  every v in N(i). Thus a diameter leaf can use only a single,
  in its own component: its only two possible supporting centers,
  when both exist, are a diameter apart. A pivot has only its
  two diameter partners as possible supports, since there is
  no diameter four-cycle. In X it must use its own junction
  if it has any minimum off H.
* Two hull vertices i,j sharing an off-hull minimum neighbor
  must be at distance below D, and each member of N(i) must be
  a diameter partner of every member of N(j). In particular
  vertices with a common diameter partner cannot share.
* R consists only of polygon sides, by the supporting normal
  bound D+m<sqrt(3).

These statements need the strict inequality (1), not a particular
number of occupied junctions or marks. A path in E between
endpoints of a diameter requires at least d edges, and one
between spoke endpoints at least d−1, whenever
`D/m>d−1` and `1/m>d−2`. We use d=6 by default as in 1417.
Here are the stronger bounds we use.

**Sparse four, d=8.** If four disjoint diameters induce at most
seven diameter edges on their endpoints, apply the direction
packing of [1414](../n19-h9-four-second-pairs-eight-center-excluded-1414/theorem.md).
For disjoint diameters their smaller line angle is at least
ε=2 acos((D+1)/(2D)) by the vector-sum bound, and at least
δ=2 acos(1/D) in the absence of a joining diameter. The four
gaps modulo π give 3ε+δ≤π, hence D<1.143 and w(1)<.163.
This gives the stated path bounds since D/w(1) decreases.

**Three minimum hinges, d=9, provided L is nonempty and X is
nonempty.** These hinges require three disjoint three-vertex
paths, each with turn 2 asin(m/(2D))≥m/D. The smaller open
direction intervals of the three paths are disjoint: a line
crossing both arms cannot have direction inside their interval,
since a parallel through the pivot would separate the two open
arms. This is the direction observation of 1414. The other
three cyclic gaps are between components. A mixed minimum gives
D≤1+m by the unit bound to its diameter partner, so
```
          π ≥ 3δ+3m/D ≥ 3δ+2(D−1)/D.
```
As in 1414, δ>1 at D=1.14, so D<1.14. Occupancy gives m≤w(m),
hence by rationalizing,
```
     m ≤ (D−1)/sqrt(1−m²/4) < 1.01(D−1) < .142.
```
This gives D/m>8 and 1/m>7.

**Nine pivots, d=8.** The checker verifies that the edges are
all pairs i,i+4 modulo nine. Let β_i be the angle between the
two diameter rays at i. We have
```
                 sum β_i=π,           2π ≥ 9ε.
```
For the first identity orient H counterclockwise. Let θ_i be
the lifted direction of the side from i to i+1, increasing by
less than π each step with θ_(i+9)=θ_i+2π. Lift the direction
φ_i of the diameter from i to i+4 into
`(θ_i, θ_(i−1)+π)`, the interior angle at i. Thus φ_(i+9)
equals φ_i+2π. For k=1,2,3,4 the directed chords from i and i+k
to their respective fourth successors cross with positive cross
product, by the order of their endpoints (for k=4 they meet
and the same sign follows by strict convexity). In particular
each φ_(i+1)−φ_i is in (0,π), since it is between −π and π
by the side bounds. The sum of any four successive differences
is below 2π and has positive sine, so
`φ_(i+4)−φ_i=π−β_(i+4)`. Summing proves the identity.
For two consecutive pivots in diameter-path order the two
outer diameters are disjoint, so the sum of the two turns is
at least ε. Summing again gives the second inequality. Therefore
```
      D ≤ 1/(2 cos(π/9)−1) < 1.138,     m<w(1)<.157.
```
This proves d=8. The checker certifies the decimal bounds by
π<22/7 and the degree-six lower polynomial for cosine.

**Product test.** For a diameter UV and a junction site Z
supported by U,Q with VQ≤1, subtraction gives
```
      p ≤ UV²−UZ²−QV²+QZ² = 2(U−Q)·(Z−V).
```
Thus if paths in E from U to Q and V to Z have lengths a,b,
we must have `p≤2ab m²`. Under (1) and m<.157, **ab≤6 is
impossible**, since 11·.157<sqrt(3). We use this only in the
last two strengthened settings, with their indicated hypotheses.

## All ten supported: strict gap impossible

Here we allow any X, even empty. There are at most five singles.
Put k=|M|. Since |L|≤9 and |R|≤10, we need k≥1. The components
are paths: no outside edge could cross every edge of an odd cycle,
and even cycles of diameters are impossible (disjoint edges must
cross; equivalently inspect the generated graphs).

If k=1 then all nine vertices have mixed minima and all ten
inner sides have length m. In a union of three three-vertex
paths, each of the six leaves would need a distinct single by
the component and sharing rules. Otherwise the remaining six
vertices form a six-vertex path, a four-vertex path and an edge,
or three edges. Choosing disjoint edges of a maximum matching
gives four diameters inducing at most seven diameter edges.
Thus d=8. But any diameter admits a minimum path of at most
seven edges using the two mixed minima and the shorter path on
the inner decagon.

If k≥2 there are three three-vertex paths. All mixed minima
use distinct sites: sharing within or across these components
is impossible by the sharing test. At least seven hull vertices
need mixed minima, since k≤3. At least two use junctions, hence
X is nonempty. If k=2, eight mixed minima are required. At
most five leaves can use singles, so all three pivots must
use junctions, the five singles being used by five leaves.
But now m≤w(m) by either occupied hinge, and the pivot with
longer flank cannot have a mixed minimum, by strict increase
of w.

For k=3 use d=9. If |R|=10, some diameter has both endpoints
using mixed minima (an independent set of the three paths has
size at most six). The decagon again gives a path of at most
seven edges. Otherwise |R|=9 and |L|=8. All three pivots and
five leaves have mixed minima, giving eight distinct sites.
Each must be at least seven steps from some other one on the
ten-site path R, since each serves one end of a diameter whose
other end is also served. Only the first three and last three
sites can have such a distant partner. This is impossible.

## Unsupported sites with an occupied flank

Now X is nonempty. For s≥16 use the occupied-flank ledger
of 1417 unchanged. That part used no mark counts or mark
incidences: it tested all four unsupported occupancies with
s≥16, leaving one contradiction by three hinges. This is an
inherited result, not included in the new replay.

For s=15 we test both possibilities (t,j)=(1,6),(2,7). The
checker generates all diameter graphs with degrees one or two
and crossing disjoint edges, up to rotation and reflection,
then every gap set leaving X nonempty. It uses the same local
rules and upper count as 1417:
```
       20 ≤ |M|+|L|+|R|+3t+t(t−1)/2+b.
```
Here b is the maximum number, capped at t, of disjoint hull
pairs passing the sharing test among vertices outside X unused
by L. The angular lemma used in 1417 bounds each unsupported
site by four minima to H and Y combined, with two hull neighbors
required for four. Hence the stated bound, even counting all
unsupported pairs as minima.

Try every subset M of hinges and every multiset of single
centers with repetition, listing sites Y starting at 9, singles
on each arc in order before that arc's outgoing junction, if
occupied. For L try no edge or one allowed edge per hull vertex,
respecting the support and sharing rules. If any pivot in X has
flank in M, only pivots in X with flanks in M can contribute to
L, since m≤w(m) and equality at any pivot requires the unique
nearest junction. Within Y try every possible subset R of
uncharged sides large enough for the count. The recursion can
prune a branch if the count fails even crediting all remaining
vertices with L options, all uncharged sides and b=t.

We use the **regular-side losses** of 1417. A center is regular
if both ends of its arc are occupied and no single is on that
arc. Those endpoints form a distinct candidate side for R.
Charge a loss at a regular center if it has any diameter partner
outside B, or if it is in X and has a diameter partner in B
using L. These local proofs use both endpoints of that regular
arc, the bounds in (1) and D<1.18; for the second loss they
also need the center's own occupied flank, which is why we
require membership in X.

A row counts a diameter graph and gap set. A layout adds M and
the single positions. A path trial specifies L and R as well.

| t | j | Rows | Layouts | Trials | Passed path lengths | Passed product | Passed end loss |
|---|---|---:|---:|---:|---:|---:|---:|
| 1 | 6 | 1,059 | 430,815 | 25,219 | 0 | 0 | 0 |
| 2 | 7 | 460 | 10,224 | 6,749 | 152 | 104 | 18 |

The shortest-path checks use breadth-first traversal in E with
the stated thresholds. The checker verifies that each trial with
three hinges has L nonempty, and that every path survivor has
either three hinges or nine pivots. Hence the product test is
valid on all 152. It is applied to every ordered diameter and
occupied junction with the required supports and VQ not a diameter.

All 104 remaining trials have three minimum hinges and all three
pivots in X using L, so w(m)=m. The **end loss** now used is the
last local triangle argument of 1369. For a path U,P,V, the two
leaves U,V cannot both be regular with both respective sides
in R. Indeed their junction is at m from P, UV=m, and the two
other flanking centers would have projections on the UV line
separated by more than 1.22>D. The 1369 argument uses only those
three junctions, the two leaf arcs with endpoint chords m,
m<.21, and the fact that the flanking centers are within one
of P because P's only diameter partners are U,V. No occupancy
is needed elsewhere. This leaves 18 trials in nine graph-gap
rows, to which we apply all five-mark possibilities below.

## Five-mark certificates and final scope

If X is empty and j≥6, retain six occupied junctions, ignoring
any others. Every flank is in the three omitted pairs. Enumerate
all graphs up to the same cyclic symmetries as before. For each
choice of three omitted pairs containing all flanks take every
five-mark assignment satisfying the diagonal and fan conditions
of [1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
A disjoint noncrossing diameter and mark require two diameter
diagonals, two such marks require at least one, and in the radial
list of marks and diameters a marked neighbor cannot be intermediate.
For the nine final occupied-flank rows instead retain all seven
actual junctions and apply the same five-mark enumeration.

| Test | Six retained | Final nine rows |
|---|---:|---:|
| single | 1,084 | 6 |
| joint | 204 | 0 |
| armQ | 178 | 24 |
| armP | 38 | 12 |
| wing | 22 | 12 |
| opposed | 88 | 0 |
| side | 44 | 0 |
| flip | 18 | 0 |
| gapQ | 2 | 0 |
| Total | 1,678 | 54 |

Here are the exact inherited tests. Cyclic order may be reflected.
B,P,F,Q are in that order, BF=PQ=D and BQ=1. Only additional
high pairs listed below are allowed among the word's letters.
Each required junction must be retained, and a final continuation
must have its other center outside the measured letters.

* **single, side:** ABPFQ with possible AF mark; AB,BP,FQ plus
  a continuation beyond P or before F (single), or before A or
  beyond Q (side). These are the single test of
  [1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
  and the side extension in 1386.
* **joint:** BPFQAU with A,B,P,U consecutive centers, PF marked,
  and optionally one mark AF or UQ. AB,BP,PU with a continuation
  before A or beyond U. **wing:** BPFQXR with X between P and F,
  BX=D, PF marked and possible RP mark; FQ,QR and the continuation
  beyond R. **armP, armQ:** BPFQX with X between P and F, BX=D
  and PF marked; BP,FQ plus the continuation beyond P or Q
  respectively. Use these local tests as in 1417 and 1386.
* **flip, opposed, gapQ:** use the
  [1399 matching and unrestricted charts](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md).
  Flip has BPUFQ with possible UQ mark; BP,PU,FQ,EF where E
  precedes F outside the word. Opposed has ABPFQ with PF marked
  and possible AF mark; AB,BP,FQ plus a continuation before A,
  beyond P, before F or beyond Q. GapQ has this same full word
  with AB,BP,EF,QR and E,R outside the word; FQ is not retained.
  Its geometric junction is only auxiliary, so it need not be
  proved absent.

For opposed and gapQ the checker verifies four disjoint diameters
inducing just those four edges. This gives p≤3−2√2<43/250 by
packing separated directions modulo π, exactly as in 1399. In
both gapQ calls the corner diameters are among these four:
the graph is 04,05,16,27,38 and the corners use 04,38 or
27,38. Thus the additional 1399 bound on their angle, for p>1/6,
is applicable as well. The flip test has no diameter clip.
All the cited charts require only their selected incidences,
seven low levels and the rich factor-two bound, not a specified
number of singles or ten supported sites.

No case with j≥6 remains. Thus j=5, necessarily s=15 and t=0,
and the strict gap has already been excluded in full support.
This gives the claimed weak inequality and proves the theorem.

Use Python 3.10+ with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > ledger.txt
```
The optional output adds graph, omitted pairs, marks and chart
letters for each incidence certificate (read the edge strings in
pairs of digits), and graph, gaps, single positions, M,L,R for the
last 18 minimum trials. No old interval search is rerun here.

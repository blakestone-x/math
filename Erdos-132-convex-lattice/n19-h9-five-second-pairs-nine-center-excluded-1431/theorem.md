# Five marks exclude nine centers at nine hull vertices

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices
and exactly five second-length hull pairs, at most eight of the
hull vertices can have second-length contacts off the strict hull.

This excludes the remaining nine-center row of
[1426](../n19-h9-five-second-pairs-nine-center-fifteen-spokes-1426/theorem.md).
Smaller center counts are not excluded here.

## From the weak gap to six diameter lists

Normalize the second length to one, denote the diameter by D,
put p=D²−1, and write m for the minimum. The seven lengths below
one are called low. Each length other than D occurs on at least
twenty pairs. A mark is a unit hull pair, a spoke a unit pair
from the hull to the ten other sites.

Suppose all nine hull vertices are centers, i.e. have spokes.
By 1426 all ten other sites are supported, five on open arcs and
five at junctions of the intersection of the nine closed unit disks
about the centers. The arcs are positive, short and in cyclic
center order. Each occupied junction has precisely the two
indicated spokes. All pairs among the ten sites are low.
Moreover
```
           m ≥ sqrt(D²−1/4)−sqrt(3)/2.
```
Each pivot (degree-two diameter vertex) has two consecutive
neighbors. The corresponding junction is unoccupied.

The checker labels the hull cyclically 0 through 8 and enumerates
the simple diameter graphs in increasing edge order, requiring
all degrees one or two and disjoint edges to cross. It retains
the first graph per dihedral orbit. At most four distinct pivot
flanks can be omitted, so choose every four-gap set containing
all flanks. Choose five nondiameter edges as marks with the
diagonal and fan conditions of 1426: disjoint noncrossing mark
and diameter require two diameter diagonals, two such marks
require at least one, and no marked neighbor is intermediate
in a radial list of diameter and mark neighbors. No symmetry
reduction of gaps or marks is made after fixing the graph.

| Diameter list | Assignments |
|---|---:|
| 03 04 15 16 27 28 | 36 |
| 03 04 15 16 27 38 | 126 |
| 04 05 15 16 27 38 | 336 |
| 04 05 15 26 27 38 | 126 |
| 04 05 16 26 37 38 | 36 |
| 04 05 16 27 38 | 3,136 |
| Total | 3,796 |

We distinguish three numerical hypotheses.

* **Sparse four:** four disjoint diameters induce at most five
  diameter edges. For their directions modulo π the successive
  gaps are at least ε=2 acos((D+1)/(2D)), and at least three
  are at least δ=2 acos(1/D). Indeed for the smaller line angle
  γ, orient the two vectors so their sum has length 2D cos(γ/2).
  This is also a sum of two opposite sides of the quadrilateral.
  At most one of them can be a diameter by crossing, and neither
  is a diameter unless there is a further joining edge. Thus
  3δ+ε≤π. At D=1.1 one has δ>.85 and ε>.60, by the degree-six
  lower Taylor bound for cosine checked in the script. Since
  3·.85+.60>22/7 and both bounds increase with D, **p<.21**.
* **Induced four:** four disjoint diameters induce just those
  four edges. Then 4δ≤π, giving **p≤3−2√2<43/250**.
* **Last list only:** the last diameter list has one three-vertex
  path and three isolated edges. The weak gap above gives
  **p<1/6** by the five-direction packing of
  [1391](../n19-h9-four-second-pair-nine-center-complete-1391/theorem.md).
  In detail, the turn between the two arms is at least m/D>p/2
  by rationalizing the weak gap with D≤sec(π/8). The five
  directions have at most one consecutive interval between arms
  of the same path; every other interval is at least δ, itself
  greater than p/2. Thus π>8 atan(sqrt(p))+p/2, impossible at
  p≥1/6 by the arithmetic there. No four-mark count enters.

## Local certificates

All words below specify the **entire** diameter and mark sets
on the given letters; other pairs on those letters are low.
Either orientation of cyclic order is allowed by reflection.
Except in the last two chain tests, B,P,F,Q occur in order with
BF=PQ=D, BQ=1. A full pair additionally has PF=1. Adjacency
and continuation refer to the center cycle, not to the order
after deleting unused centers. A continuation junction has its
other center outside the measured letters. No single is presumed
at an open arc unless explicitly forced.

### Inherited tests

Use the arm, wing and joint calculations as catalogued in 1426
and [1417](../n19-h9-four-second-pairs-six-centers-necessary-1417/theorem.md).
All use a full pair.

* **350 armP and 704 armQ.** BPFQX with X between P and F and
  BX=D. Use BP,FQ and a continuation beyond P or Q respectively.
* **268 wing.** BPFQXR with X between P and F, BX=D and RP
  optionally marked. Use FQ,QR and the continuation beyond R.
* **256 joint.** BPFQAU with A,B,P,U consecutive and either
  no extra mark or one of AF,UQ. Use AB,BP,PU and a continuation
  before A or beyond U.
* **346 opposed.** ABPFQ with optional AF mark, AB,BP,FQ and
  a continuation before A, beyond P, before F or beyond Q.
  The checker requires induced four. Apply the **match-opposed**
  chart of [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md),
  not its gap chart with an extra angular restriction.

### Two available contacts without prescribing junctions

**120 autoQ.** The last diameter list is required. Use ABPFQ
with the full pair, AF optionally marked and AB,BP occupied.
FQ is unoccupied. The center preceding F and that following Q
are outside ABPFQ. The key point is that both F and Q have
spokes. Choose any off-hull contacts H at F and V at Q.
They are distinct: no off-hull site has both contacts. Each has
low distances to all the four other letters since its only
possible additional support is outside the word. Their distances
to the other off-hull sites used here are low as well.

This supplies exactly the **gapQ** test of 1391, with p<1/6,
even though H,V need not themselves be junctions. To see why,
take the clockwise full-pair frame with a=BP, b=FQ,
l(x)=sqrt(1−x²/4), L=l(a−b):
```
  B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
  X=(a/2,−l(a)),    Y=(a/2,−L+l(b)).
```
The full-pair geometry gives p=ab. X is the site at BP, Y the
geometric junction FQ, not a site. On the F arc going backward
from Y, H is reached by counterclockwise rotation about F.
On the Q arc going forward from Y, V is reached by clockwise
rotation about Q. Both chord parameters are in [0,2], the
intervals used in 1391. The gapQ proof tests H and V with
precisely these rotations, low distances except their supporting
contacts, and no low-distance assumption on chords from Y. It
uses no coordinates of their other potential centers. This
transfer does not assume that the arcs carry any particular
number of singles.

### Widened and shortened tests

The following four searches are included in the new replay.

* **1,300 front, 394 flip.** These are the two single-mark
  tests of [1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md).
  PF is low. Front uses ABPFQ with possible AF mark and AB,BP,FQ;
  flip uses BPUFQ with possible UQ mark and BP,PU,FQ. The
  respective additional points are reached by rotating the BP
  junction on B's or P's arc, with the same subsequent recovery
  of A or U. No fourth junction is used. The only numerical
  changes to those searches are the primary depth cap sixteen
  and the widened clip abu≤.21 (sparse four). Here u=p/(ab)
  with a=BP,b=FQ; its range (0,1) follows from Ptolemy
  D²≤ab+PF. The strict comparisons in 1404 use PF<1,
  not the smaller clip.
* **2 leg.** Same clockwise full-pair coordinates as above,
  with AB,BP,EF occupied and FQ missing. The selected words
  ABPFQE are 876213 and 087324. In addition to the full pair
  we require AE=D and allow AF to be marked. The preceding
  center E at H is recovered from F by counterclockwise rotation
  about H. Use the leg test of 1404 with p=ab≤.21 (sparse four)
  and primary depth cap sixteen, imposing the additional check
  that the interval for AE² meets that for 1+ab. As in 1404,
  HB<HP uses HQ<1, not the size of the clip.
* **48 short.** Use ABPFQ with the full pair, optional AF mark,
  AB,BP,FQ occupied. Require the last diameter list and p<1/6.
  Use the opposed primary and center tests of 1391, with the
  fourth junction test **deleted**. Thus for the junctions X
  at BP, Y at FQ and Z at AB the primary low lengths are
  BP,FQ,FX,PY,XY,XZ,PZ,FZ,QZ,YZ with the same four strict
  comparisons. Recover A by rotating B counterclockwise about Z
  and test its distances to B,P,F,Q,X,Y, with the AF exception.
  The primary depth cap is seventeen.

All these tests use only the displayed incidences and seven
low lengths. The bounds on p are checked separately for each
call. In particular the sparse-four tests do not use p<1/6.

## Two consecutive full pairs with an extra diameter

**Chain0 (4) and chain1 (4).** The last diameter list is
required. For a fresh notation local to this section, label seven
hull sites B,P,K,A,F,Q,T counterclockwise. The only diameters
are BF,PQ,KT,BA and the only marks BQ,PF,PT,KQ. The occupied
junctions used are FQ and either BP (chain0) or PK (chain1).
No third junction is needed.

Put
```
    a=BP,    b=FQ,    c=PK,    d=QT.
```
The full pairs BPFQ and PKQT have the common diameter PQ,
giving **ab=cd=p**. Indeed for either pair the points on the
second base are obtained from each other by reflection in the
perpendicular bisector of the first base: the distances to
its ends are interchanged and the points are on the same side
of its line. Thus the two bases are parallel and oppositely
directed around the quadrilateral. Subtracting squared distances
gives the product identity.

Set P=(0,0), Q=(D,0). Use unit vectors
```
  e=((a+b)/(2D),  l(a−b)/D),
  f=((c+d)/(2D), −l(c−d)/D),
  B=P+a e,       F=Q−b e,
  K=P+c f,       T=Q−d f.
```
Indeed B lies above PQ and K below by the cyclic order;
BQ=KQ=1 determines the horizontal components. Let J be the
counterclockwise quarter-turn. The required unit-circle
intersections are
```
  Y = Q−(b/2)e + l(b) J e,                    at FQ,
  X = P+(a/2)e − l(a) J e,                    at BP,
  U = P+(c/2)f + l(c) J f,                    at PK.
```
The other choice at X or U has negative horizontal coordinate
and is outside Q's disk. The other choice at Y has horizontal
coordinate above D and is outside P's disk. In each case the
term from the half base is at most 1/(2D) whereas the magnitude
of the horizontal component contributed by the quarter-turn
is at least 3/(4D).

Use h=max(a,b,c,d) and 0≤u,v≤1. The four assignments for
(a,b,c,d)/h, in order 0 through 3, are
```
       (1,uv,u,v),   (uv,1,u,v),   (u,v,1,uv),   (u,v,uv,1).
```
These exhaust the positive bases by the product identity, even
at ties. With p≤1/6 insert seventeen primary low lengths:
```
      a b c d BK BT FK FT BY PY KY TY
      FX QX KX TX YX          for chain0, or
      BU QU FU TU YU          for chain1 instead of the X row.
```
Finally g=FA determines A. At B the ray BA precedes BF in
counterclockwise order, with angle less than π and equal
radii D. Thus
```
 A=F−(g²/(2D²))(F−B)−(g/D)l(g/D) J(F−B).
```
Append the seven low lengths from A to F,P,Q,K,T,Y and X or U.
In the code K,T are named G,H. This extension uses the new
diameter BA without treating A as an off-hull site.

## Verification

Use Python 3.10+ and GCC C++20 with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
python3 masks.py --ledger > ledger.txt
```
The optional ledger gives diameter pairs, gap pairs, marks,
test, word and any extra junction, reading edges two digits
at a time. Only the incidence enumeration is rerun for the
inherited certificates, including autoQ.

The numerical code uses the outward integer intervals of 1391
in units of 2^(−34) with signed 128-bit products and corrected
integer roots. Low lengths lie in [1/128,1] by the rich
factor-two bound. Disjoint squared intervals and the indicated
strict comparisons are directed edges; eight ordered low
lengths are impossible. On primary entries propagate the
additional rank gaps: if x<y and 4^k x²<y² at least k+1 ranks
are gained. An optional mark is omitted as a low entry or
replaced by a duplicate when its interval permits one.

All bisections are closed. Primary intervals start at [0,1]
except the leg chord from the auxiliary junction in [0,2]
and h in the chain test in [1/128,1]. At depth j≥7 (j≥6 for
short), try the additional center chord in [1/128,1] through
depth j+2. Leg then tries the E chord through depth thirteen.
An extension reaching depth allows more primary subdivision;
only primary termination counts. Each chain receipt line gives
the chain index and maximum-base case, followed by open, bounds,
chain, gap and extension counts.

| New test | Primary depth cap | Terminal boxes |
|---|---:|---:|
| flip | 16 | 829,651 |
| front | 16 | 735,436 |
| leg | 16 | 2,540,626 |
| short | 17 | 42,659 |
| chain0 | 15 | 267,593 |
| chain1 | 15 | 407,894 |

There are 4,823,859 terminal primary boxes with none open.
Every assignment is excluded, proving the theorem.

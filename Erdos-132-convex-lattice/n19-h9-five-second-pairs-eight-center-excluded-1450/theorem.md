# Five second-length hull pairs exclude eight centers at nine hull vertices

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices
and exactly five second-largest pairs among them, **exactly
eight** hull vertices cannot have contacts at that length to
nonvertices.

The proof finishes the full-support case. This does not exclude
other hull sizes, other mark counts or smaller center counts.

## Input and conventions

Normalize the second length to one. A unit hull pair is a mark.
Write D for the diameter, p=D²−1. We use these consequences of
the earlier reductions:

* [1439](../n19-h9-five-second-pairs-eight-center-full-support-necessary-1439/theorem.md)
  gives full support if there are eight centers. The ten
  nonvertices have five sites at occupied junctions and five
  on open arcs. Distances among the ten are low (below one).
* The nine hull vertices are cyclically labeled 0 through 8,
  T=8 having no spoke (unit contact to a nonvertex). The eight
  centers 0 through 7 have positive short arcs in that order
  on the intersection of their unit disks. An occupied junction
  has exactly the two indicated supports. Every distance from
  that site to another hull vertex is low, including to T.
* [1447](../n19-h9-five-second-pairs-eight-center-74-labels-1447/theorem.md)
  leaves exactly 74 necessary labeled assignments and gives
  **0<p<1/6**. The seven low lengths are in [1/128,1).

The script reads just these 74 assignments. It allows reflection
and checks the order, prescribed junctions and **all** high pairs
on each printed hull word. Hence all unlisted hull distances in
a word are low. Ordered centers may straddle T; adjacency of
centers is not assumed to imply adjacency of hull vertices.
The lifts below introduce only letters already included in
the high-pair check. No unoccupied junction is counted as a
site.

Write J for counterclockwise quarter-turn and l(r)=sqrt(1−r²/4).
On a unit circle use
```
 move(O,V,r,σ) = V − (r²/2)(V−O) + σ r l(r) J(V−O),
```
where σ=+1 for counterclockwise and −1 for clockwise. When
turning from one center to the next about a junction the same
rule applies: the normals turn in the traversal direction
through an angle less than π. In particular, for consecutive
centers C,C' in clockwise order, their occupied junction is
```
 junction(C,C') = (C+C')/2 − l(k) J(C'−C)/k,   k=|C'−C|.
```
Indeed at the junction the determinant of the two outward
normals is negative, putting it on the right of CC'.

Except in the last section on single marks, B,P,F,Q occur
clockwise, BF=PQ=D and BQ=PF=1. Write a=BP, b=FQ. As in
1447, reflection in the perpendicular bisector of BP interchanges
F and Q by their distances to B,P. Thus the bases are parallel
and oppositely directed around the quadrilateral, with p=ab.
Unless another frame is specified take
```
 L=l(a−b),      B=(0,0),    P=(a,0),
 F=((a+b)/2,−L),           Q=((a−b)/2,−L),
 X=(a/2,−l(a)),            Y=(a/2,−L+l(b)).
```
X is the site at BP in the next two sections. Y is only a
circle intersection there. A contact H at F low to Q is reached
from Y counterclockwise about F; a contact at Q low to F is
reached clockwise about Q. In fact the former has horizontal
component of H−F below −b/2 by the disk inequality, the latter
horizontal component of H−Q above b/2. This does not require
an arc at a sterile vertex.

In several tests a vertex O of a known diameter OV has a second
diameter OU to a new letter U in the word. In that case use
```
 U = O + (1−2x²)(V−O) + 2x sqrt(1−x²) J(V−O),   −1/2≤x≤1/2.
```
The signed half-angle sine lies in this interval because
VU≤D. Both orientations are tested. Unless explicitly stated
otherwise, all the new distances from U except OU are low.
This includes every measured nonvertex since U is outside
its two supports.

## High outer pair: 16 assignments

**high**, BPFQERU. The centers B,P,E,F,Q,R occur in this
order. Use X at BP, H at EF, K at QR. In contrast with the
opposite test of 1447, ER is **one or D**. Optional further
marks are EB, EQ, RP, RF. There is one additional diameter
from U to F or Q.

Use d=YH, e=YK in [0,2]. Reflecting and exchanging B,P and
F,Q and E,R and H,K allows d≤e, since both placements of
the additional diameter and both reflected mark sets are
permitted. Use the opposite primary formulas of 1447:
```
 C(r)=l(b)l(r)−br/4,       S(r)=(b l(r)+r l(b))/2,
 H=Y+d(−C(d),−S(d)),       K=Y+e(C(e),−S(e)).
```
The twelve low entries are BP,FQ,FX,HQ,BH,PH,XH,KF,BK,PK,XK,HK.
Use FX<FQ as below and BH<PH, PK<BK since HQ,KF<1 force both
C values positive. Recover
```
 E=move(H,F,EF,+1),     R=move(K,Q,QR,−1).
```
Append E's distances to B,P,F,Q,X,K and R's distances to
B,P,F,Q,X,H, respecting optional marks. Require ER² to
meet one or D². Instead of lifting on E, use the additional
diameter formula at F or Q, appending the eight low lengths
from U to all of B,P,F,Q,X,H,K,E,R except its diameter partner.

## A junction beside the full pair: 48 assignments

Use A,B,P consecutive clockwise centers and an occupied junction
Z at AB in addition to X at BP. Let H denote a junction with
support O=F or Q. Write h=XZ, d=YH, and set
```
 c=l(a)l(h)−ah/4,   s=(a l(h)+h l(a))/2,
 Z=move(B,X,h,+1)=X+h(c,s),
 H=Y+d(σC(d),−S(d)),     σ=−1 for F, +1 for Q.
```
The primary formulas are the leg and mirror coordinates of
[1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md),
but the extension incidences and rotations change. To specify
the check, write O' for the other corner in F,Q. The twelve low
entries are BP,FQ,FX,XZ,PZ,FZ,QZ,HO',HB,HP,HX,HZ.
With
```
 t_x=(2a−b)/(4(L+l(a))),     t_y=(2b−a)/(4(L+l(b))),
```
we have FX²=b²(1/4+t_x²), FZ²=FX²+h²+bh(−c+2t_x s),
QZ²=FX²+h²+bh(c+2t_x s). Use FX<FQ, FZ<QZ and XZ<QZ:
|t_x|≤1/(2 sqrt(3)), t_x≥−1/(4 sqrt(3)), c≥1/2, 0≤s≤1.
Use also HB<HP for O=F or HP<HB for O=Q since HO'<1.

Recover A=move(Z,B,AB,+1). Test its distances to B,P,F,Q,X,H,
subject to the following exact exceptions. When E is distinct
from A, it is H's other support and is recovered by
```
 E=move(H,O,EO,τ),       τ=+1 when E precedes O,
                         τ=−1 when E follows O.
```
These signs concern the clockwise **center** order, independently
of the sign σ used to obtain H. Test all distances from E to
B,P,F,Q,X,Z,A as low except for the stated diameter.

| Chart | Count | Word | O | Other support | Extra high pairs |
|---|---:|---|---|---|---|
| leg | 20 | BPFQAE | F | E follows | AF optionally marked |
| reverseF | 2 | BPFQAE | F | E precedes | AP marked |
| reverseQ | 4 | BPFQAE | Q | E precedes | AE=D |
| plus | 4 | BPFQAEU | Q | E follows | AF marked, QU=D |
| tied | 18 | BPFQAU | Q | A follows | AP, AF optionally marked; BU or QU is D |

In **tied** there is no separate E. Require AH=1 instead
of listing AH as low. In **plus** and **tied**, use the
additional diameter formula at the indicated corner and
append U's distances to the other measured sites, all low.
Neither the coordinate formulas nor the arc directions
require F or Q to have any spoke beyond those specified.

## A bridge across two vacant junctions: 2 assignments

**bridge**, BPFQAU. The two printed words are 015672 and
126705. The center order is A,B,P,U,F,Q, with AU=D the only
extra high pair. The occupied junctions used here are Z at
AB and H at QA, and W at either PU or UF. In particular no
site at BP or FQ is used.

Reflect and exchange B,Q and P,F if needed so that r=AB≤g=AQ.
This exchanges the available third junction choices and
preserves the high pairs. Use a new frame B=(0,0), Q=(1,0).
P,U,F lie above BQ and A below it by strict convexity and
order. Since AB and AQ are low, 0<A_x<1. The inequality r≤g
gives A_x≤1/2, and g≥1/2 by the triangle inequality. For
θ the positive angle between BQ and BA, t=sin(θ/2) belongs
to [0,3/4] as θ<π/2. Then
```
 c=1−2t²,        s=2t sqrt(1−t²),       A=r(c,−s),
 g²=1+r²−2rc,   v=((a−b)/2,L),         P=a v,    F=Q+b v.
```
The horizontal component of v follows by expanding PQ²=1+ab;
the vertical sign is positive. The clockwise junction formula gives
```
 Z=(rc/2+s l(r), −rs/2+c l(r)),
 H=((1+A_x)/2+A_y l(g)/g, A_y/2+(1−A_x)l(g)/g).
```
Use thirteen low entries BP,FQ,AB,AQ,PA,FA,PZ,FZ,QZ,BH,PH,FH,ZH.
Here QZ²=2−2Z_x and BH²=2H_x, by BZ=QH=1.

Since U is above BQ and A below it, and UB,UQ<1 imply
0<U_x<1, the entire required diameter placement lies in
```
          U=A+(x,sqrt(D²−x²)),       −1≤x≤1.
```
Append U's low distances to B,P,F,Q,Z,H. For W try **both**
junction(P,U) and junction(U,F), using the low-length interval
for the denominator. For each placement append W's six low
distances to the sites B,P,F,Q,A,Z,H other than its one support
in this list. The other support is U. Either choice suffices to
retain a box, so the reflection imposed no extra incidence.

## Single marks across the corner: 8 assignments

These two words use **counterclockwise** B,P,F,Q and now
BF=PQ=D, BQ=1, PF low. Use the front and flip coordinates of
[1444](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md)
with X,Y the actual BP,FQ sites. The primary variables are
a,b,u=p/(ab),w=XW, where 0<u<1 by Ptolemy. The extra center
K and the third junction W have the following roles.

* **front**, BPFQKU, 4. K precedes B, W at KB. KP=1 and BU=D.
  Use W=move(B,X,w,−1), K=move(W,B,KB,−1).
* **flip**, BPFQKU, 4. K follows P, W at PK. KB=1 and PU=D.
  Use W=move(P,X,w,+1), K=move(W,P,PK,+1).

The thirteen low entries are BP,FQ,QX,FX,BY,PY,PF,XY,QW,FW,XW,YW
and PW in front or BW in flip. Use QX<FX and BY<PY as in 1444;
these use PF low, not the status of K. Append the distances of K
to B,P,F,Q,X,Y, checking the stated mark rather than treating it
as low. Here **neither KF nor KQ may be a mark**.

Take (O,V)=(B,F) for front or (P,Q) for flip. With g=VU,
x=g/D, try both placements
```
       U=V−(x²/2)(V−O) ± x l(x) J(V−O).
```
Append the seven low distances of U to B,P,F,Q,X,Y,W,K except
O. This changes the diameter origin and mark location from
the previous front and flip tests. The arrays before this step
are B,W,P,F,X,Y,Q,K and P,W,B,F,X,Y,Q,K respectively.

## Verification

Run with Python 3.10+, GCC C++20 and assertions enabled:
```sh
python3 masks.py ../n19-h9-five-second-pairs-eight-center-74-labels-1447/receipt.txt > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
For a dependency audit regenerate the input under 1447. The
receipt gives profile, diameter pairs, three vacancy pairs, five
marks, chart and word. Read each edge field two digits at a time.

As in 1447, use closed intervals with outward integer endpoints
in units 2^(−34), signed 128-bit products and integer-corrected
roots. Low entries must meet [1/128,1], required equalities
must have overlapping intervals, and an optional unit length
is omitted when not excluded. A checked unit entry may be
replaced by a duplicate BP for the rank test. A denominator
not certified positive in the single-mark lift allows further
subdivision, not rejection.

Strictly disjoint squared intervals and the stated comparisons
give directed edges; a seven-edge walk is impossible in seven
ordered low ranks. The stronger filter additionally propagates
the factor-two bound: if x<y and 4^k x²<y², then at least
k+1 ranks separate them. For a certified zero-based lower
rank i of x, require 4^(7−i)x²≥1 since there are at most
7−i steps to one. This is valid by richness of each low length,
as in 1447. All primary lists and center reconstructions
use this filter. The high, tied and plus final diameter lifts
need only range and walk tests; the remaining lifts use the
stronger filter as well.

Bisect the four primary variables together. Start them on
[0,1], except for d,e in [0,2] and the bridge ranges
a,b,r in [1/128,1], t in [0,3/4]. Use p=ab in full pairs
and p=abu otherwise. Secondary low chords start in [1/128,1],
diameter parameters in [−1/2,1/2] for the signed half-angle
or [−1,1] for bridge. At primary depth j starting at the
indicated threshold, try the extensions in order. A surviving
extension permits further primary subdivision, never rejection
by itself. The terminal primary counts are:

| Chart | Start j | Extension depths | Primary cap | Leaves | Open |
|---|---:|---|---:|---:|---:|
| high | 8 | j+1, 11, 11 | 14 | 6,597,166 | 0 |
| leg | 7 | j+2, 13 | 16 | 1,914,841 | 0 |
| reverseF | 7 | j+2, 13 | 16 | 1,914,841 | 0 |
| reverseQ | 7 | j+2, 13 | 17 | 2,296,966 | 0 |
| plus | 7 | j+2, 13, 11 | 17 | 2,297,131 | 0 |
| tied | 7 | j+2, 12 | 17 | 2,297,251 | 0 |
| front | 7 | j+2, 14 | 16 | 539,296 | 0 |
| flip | 7 | j+2, 14 | 16 | 585,376 | 0 |
| bridge | 8 | j+2, direct W | 17 | 8,666,131 | 0 |

The high and plus final triples give bounds, chain and depth
counts on their last lifts. For bridge the last triple concerns
the direct W test, with its final count recording placements
not yet rejected. Across **27,108,999** primary leaves none
remain open, excluding all 74 assignments and proving the
stated eight-center theorem.

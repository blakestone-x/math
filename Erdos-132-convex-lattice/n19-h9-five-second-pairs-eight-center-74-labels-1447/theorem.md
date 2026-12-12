# Five marks, eight centers, full support: the sterile vertex must carry a diameter component

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices,
five pairs among them of second-largest length and eight vertices
having contacts at this length to nonvertices. Suppose all ten
nonvertices have such contacts. Let T be the strict hull vertex
with no such contacts. Then:

* The diameter graph on the hull is a three-vertex path and
  three isolated edges. T is the middle of the path or an end
  of one of the isolated edges. In particular, **some center
  has T as its sole diameter partner**.
* With second length one, the diameter D satisfies D²−1<1/6.
* Exactly 74 necessary assignments survive the tests here,
  on five labeled diameter graphs. They are not asserted
  realizable.

## Input and coverage

Use the [208-label reduction](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md).
The hull is cyclically labeled 0 through 8 with T=8. The other
eight vertices are centers, each incident to a diameter. Their
closed unit disks intersect in a region bounded by eight positive
short arcs in cyclic center order. Each occupied junction has a
nonvertex site at unit distance from exactly its two centers.
The ten nonvertices have five such sites and five open-arc
singles. All mutual distances of nonvertices, and all distances
from T to them, are low (below one). There are seven low lengths,
all in [1/128,1). A mark is a unit hull pair.

The input is exactly the 208 open lines of the preceding receipt.
For each line the script uses either cyclic orientation, requiring
the stated order, all junctions used and the **complete** high
pair sets within the measured hull word. All other distances in
the word are low. We use two new extensions of a full pair.

| Profile | Input | Opposite flanks | Short lift | Open |
|---|---:|---:|---:|---:|
| 000 | 64 | 64 | 0 | 0 |
| 001 | 28 | 28 | 0 | 0 |
| 111 | 84 | 20 | 12 | 52 |
| 131 | 6 | 0 | 6 | 0 |
| 212 | 26 | 4 | 0 | 22 |

For each remaining line the script checks the nine diameter
degrees are eight ones and one two, and **every** neighbor of T
has only T as partner. This proves the graph claim. In particular
the only remaining diameter lists, with their counts, are
```
 04 05 16 27 38    22        04 15 16 27 38     4
 05 16 26 37 48     4        05 16 27 37 48    22
 05 16 27 38 48    22
```
The weak gap m≥sqrt(D²−1/4)−sqrt(3)/2 for the minimum m is
part of the input. Thus the path-plus-three-edges bound of
[1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md)
gives p=D²−1<1/6. This is a **conclusion**, not the initial
clip for either test.

## Common geometry

Take centers B,P,F,Q clockwise with BF=PQ=D and BQ=PF=1.
Use the full-pair frame from
[1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md).
For a=BP, b=FQ, l(r)=sqrt(1−r²/4), L=l(a−b),
```
 p=ab,    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)),    Y=(a/2,−L+l(b)),    W=l(a)+l(b)−L,
 t_x=(2a−b)/(4(L+l(a))),   t_y=(2b−a)/(4(L+l(b))).
```
X is the occupied BP junction. Y is the intersection on the
opposite pair, **not** presumed occupied in the first test.
FX²=QX²=b²(1/4+t_x²) and BY²=PY²=a²(1/4+t_y²), giving
FX<FQ and PY<BP since |t_x|,|t_y|≤1/(2 sqrt(3)).
Let J denote counterclockwise quarter-turn and put
```
 move(O,V,r,σ) = V − (r²/2)(V−O) + σ r l(r) J(V−O)
```
for a unit circle about O. This is rotation through chord r
counterclockwise for σ=+1, clockwise for σ=−1. At a junction
the two centers follow the same angular order as the outward
normals; the turn is less than π.

## Opposite flanks (116)

The printed word BPFQER has clockwise center order B,P,E,F,Q,R,
with BP, EF and QR occupied at X, H and K. The only additional
marks permitted are EB and RP, independently. In particular
**ER must be low**; no high-ER extension is included here.
Require four disjoint diameters inducing at most five diameter
edges, giving p<.21 by the sparse-four direction bound of
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md).

Put d=YH, e=YK. The inequalities HQ<1 and KF<1 give
H=move(F,Y,d,+1), K=move(Q,Y,e,−1) by the disk argument of
1404. Both d,e are in [0,2]. Reflecting and exchanging B,P
and F,Q and E,R and H,K preserves the hypotheses, so take
d≤e. Explicitly set
```
 C(r)=l(b)l(r)−br/4,      S(r)=(b l(r)+r l(b))/2,
 H=Y+d(−C(d),−S(d)),      K=Y+e(C(e),−S(e)).
```
Use the twelve primary low entries
```
 BP FQ FX HQ BH PH XH KF BK PK XK HK.
```
For y=a²(1/4+t_y²), their formulas beyond the first three are
```
 HQ²=1−2bd C(d),          XH²=W²+d²−2dW S(d),
 BH²=y+d²+ad(−C(d)+2t_y S(d)),
 PH²=y+d²+ad( C(d)+2t_y S(d)),
 HK²=(d C(d)+e C(e))²+(e S(e)−d S(d))².
```
Exchange d with e, B with P and Q with F for the K entries.
Since HQ,KF<1, C(d),C(e)>0. Thus BH<PH and PK<BK. No
distances to Y itself are entered as low.

Recover E=move(H,F,EF,+1), then R=move(K,Q,QR,−1). Append
distances from E to B,P,F,Q,X,K and from R to B,P,F,Q,X,H,E,
respecting the two optional marks.

**Diameter extension.** The recovered E is a center and
has no diameter to any of these five other hull vertices.
Therefore some hull vertex U outside the word has EU=D.
No assumption on U's cyclic position or on a spoke at U is
needed. With v=B−E and x the signed sine of half the rotation
from v to U−E,
```
 U=E+(D/|v|)((1−2x²)v + 2x sqrt(1−x²) Jv),    −1≤x≤1.
```
This covers the entire circle. In particular it does not
restrict U to a single reflection. If positivity of the
denominator is not certified we allow further subdivision.
Use the three low distances to X,H,K since their six possible
supports are in the word. For each of the other distances to
B,P,F,Q,R reject only if inconsistent with [1/128,D], and
append as low only if certified below one.

## Short lift (18)

The printed word BPFQAL' uses consecutive centers A,B,P with
junction Z at AB and **occupied** Y at FQ. Besides the full
pair the extra diameter is BL'=D, and AP is either D or one.
All other pairs in this word are low. L' is an additional hull
vertex, not a junction. Require three disjoint diameters inducing
only these three edges or four inducing at most seven edges.
This gives p<3341/10000 by the broad bound of 1444.

For h=XZ, set
```
 c=l(a)l(h)−ah/4,  s=(a l(h)+h l(a))/2,
 Z=move(B,X,h,+1)=X+h(c,s).
```
Use the ten primary low entries of the short test of 1431:
BP,FQ,FX,PY,XY,XZ,PZ,FZ,QZ,YZ. In particular
```
 XY=W,      PZ²=1−2ahc,       YZ²=W²+h²−2hWs,
 FZ²=FX²+h²+bh(−c+2t_x s),   QZ²=FX²+h²+bh(c+2t_x s).
```
FZ<QZ and XZ<QZ since c≥1/2, s≤1, t_x≥−1/(4 sqrt(3)).
No smaller p clip enters these inequalities.

Recover A=move(Z,B,AB,+1), require AP² to meet one or D²,
and append distances from A to B,F,Q,X,Y. For g=FL', x=g/D,
the additional diameter through B gives both placements
```
 L'=F−(x²/2)F ± x l(x) JF.
```
Append the seven low distances from L' to P,F,Q,X,Y,Z,A.

## Verification

Run with Python 3.10+, GCC C++20 and assertions enabled:
```sh
python3 masks.py ../n19-h9-five-second-pairs-eight-center-208-labels-1444/receipt.txt > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
For a dependency audit regenerate the input according to 1444.
The output lists each input and its selected word or open
status, then profiles (opposite, short, open), then numerical
receipts. Read the diameter, vacancy and mark fields two digits
at a time.

Use outward intervals in units 2^(−34), signed 128-bit products
and integer corrections of root seeds as in 1444. Low lengths
must meet [1/128,1]. An optional mark is omitted if its interval
permits one. Disjoint squared intervals or the stated strict
comparisons force rank edges; a seven-edge walk is impossible.
For the primary lists and recovered centers E,R or A, also
propagate the factor-two rank gaps: if x<y and 4^k x²<y²,
advance at least k+1 ranks. Whenever the lower rank bounds
change, a length x assigned zero-based lower bound i must
satisfy 4^(7−i)x²≥1: there are at most 7−i successive steps
to the unit length. Both tests use that every length below D
is rich, hence its next length is at most twice as large by
the planar diameter bound. The final diameter extensions need
only the strict-edge walk and interval tests.

Bisect all primary variables together starting at [0,1]
except d,e in [0,2]. Each low chord starts in [1/128,1].
For opposite, from depth j≥7 try EF to depth j+1, QR to depth
13 and x in [−1,1] to depth 11. For short, from j≥6 try AB
to depth j+2 and g to depth 12 for both signs. Reaching a
secondary cap without rejection permits further subdivision of
the preceding box, not rejection. The last three counters on
the opposite final line are bounds, chain, reached depth.

| Chart | Primary cap | Primary leaves | Open leaves |
|---|---:|---:|---:|
| Opposite | 16 | 2,829,211 | 0 |
| Short | 18 | 67,348 | 0 |

This excludes 134 of the 208 assignments. The remaining 74 and
the full nineteen-point question are not settled by this result.

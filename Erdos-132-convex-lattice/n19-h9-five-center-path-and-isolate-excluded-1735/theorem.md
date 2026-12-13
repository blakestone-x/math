# A five-vertex path and an isolate are impossible on the six centers

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances, suppose the strict hull H
has nine vertices and exactly six of them have a contact at
the second-largest distance with a nonvertex. Call these six
vertices the centers. Their induced diameter graph cannot be
a five-vertex path plus one isolate.

Thus [1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md)
leaves at most eight cyclic types: two with one isolate and
six with two. This is not a closure of the six-center case.

## Shared witnesses

Assume the path and isolate. Normalize the diameter to one;
let d be the second length, p=1−d². A hull pair at d is
a mark. Lengths below d are low. Use the conclusions and
notation of [1728](../n19-h9-p5-isolate-two-spoke-patterns-1728/theorem.md).
In particular d>5/6, and the seven low lengths followed by d
have successive ratios at most two. The centers are numbered
0 through 5 clockwise as B,P,E,F,Q,A and have diameters
BE,BF,PF,PQ only. There are eight marks on H. A has a
noncenter diameter partner W on the open chain from P to E.

Both junctions X₄ (QA) and X₅ (AB) are occupied by nonvertices.
There is also a nonvertex U with **only** P or **only** E as
its center. Indeed:

* With just the two occupied junctions, every contact from
  P or E to a nonvertex is single.
* With three, X₁ (PE) is still vacant and at most one of
  X₀ (BP) and X₂ (EF) can be occupied. Hence at least one of
  P,E has no incident occupied junction; being a center it
  still has a contact.

The three chosen nonvertices are distinct. All their mutual
distances are low, as are all distances to hull vertices
except their stated contacts. We do not require witnesses
from any other occupied junction.

## Exact hull ledger

Fix B at hull slot 0 and choose five more center slots among
1,...,8 in order. Require a noncenter in the open PE chain.
Extend the four center diameters by any subset of pairs
involving a noncenter, requiring disjoint diameters to cross.
Keep at least eight active vertices, all centers active, and
no center intermediate among the diameter neighbors of a
vertex in cyclic order starting just after that vertex, by
[1532](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md)
and 1720. Choose eight nondiameter pairs as marks. A disjoint
noncrossing mark and diameter require both diagonals of their
quadrilateral to be diameters; two such marks require at least
one diameter diagonal. These follow by strict diagonal sum
and the absence of a length strictly between d and 1.

The script `masks.py` enumerates these subsets in increasing
edge order, retaining necessary labels, not equivalence classes.
Write 04=BQ, 12=PE, 15=PA, 25=EA. These are the only possible
center marks. Here a list gives the **entire** center mark set.

```
 mode  labels   center mark sets
  0     159     04 12 ; 04 12 15 ; 04 12 25 ; 04 12 15 25
  1      34     04 15 25 ; 12 15 25
  2       8     04 25 ; 12 25
  3       4     15 25
  4       2     15 25
```

For each potential W, WP and WE are low; WB,WF are at most d.
If PA and EA are both low, WB=WQ=d. For modes 2–4 the
following further constraints are checked on every label.
The status words give distances to B,P,E,F,Q,A in order;
D denotes diameter and a dot is low.

```
 mode   W        other noncenter Y   Y status   YW
  2    d...dD    slot 2, P→Y→W→E      ...dDd     .
  3    d...dD    slot 1, B→Y→P        ..dDd.     .
  4    d..dDD    slot 1, B→Y→P        ..dDd.     .
```

The W and Y positions here refer to hull order, not to
membership in the set of ten nonvertices.

## Coordinate certificates

Let R be counterclockwise quarter-turn, l(x)=√(1−x²/4),
and v=BP, u=EF, t=FQ. Use the chart from 1728:
```
 B=(0,0),   F=(1,0),   P=(v²/2,v l(v)),   E=(1−u²/2,u l(u)),
 Q=F−(F−P)t²/2−R(F−P)t l(t).
```
In particular
```
 PE²=f(v,u),  BQ²=f(v,t),  f(x,y)=1−xy(2l(x)l(y)−xy/2).
```
Vertices above BF, including W and any Y used here, lie in
[0,1]²; Q and A lie in [0,1]×[−1,0], by diameter constraints.
Require det(Q,A)≤0. We use three constructions:

1. For a base L,M of length r let e=(M−L)/r. The point
   left (+) or right (−) of the directed base at distances
   a,b from L,M is
   ```
     C±(L,M;a,b) = L + x e ± R(e)√(a²−x²),
     x = (r²+a²−b²)/(2r).
   ```
   For equal distances this also uses midpoint and height.
2. With X₄ and X₅ occupied, use
   `X₄=C−(Q,A;d,d)`, `X₅=C−(A,B;d,d)`.
   The outward disk normals at each junction turn clockwise
   in the clockwise center order, as in the reflected
   [1430 chart](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
   Indeed det(X−L,X−M)=det(M−L,X−L) is negative.
3. If two points S,T on the same side of the line LM
   have distances 1,d and d,1 respectively from L,M,
   reflection in the perpendicular bisector exchanges them.
   By the difference of their projections,
   `S−T=p(M−L)/r²`. In particular when BW=EA=d,
   using BE=AW=1 and E,W on the same side of BA gives
   ```
      E−W=p A/|A|²,   A=p(E−W)/|E−W|²,   AB²=p²/|E−W|².
   ```
   The resulting parallelism and dot product A·(E−W)=p
   may also be tested.

**Modes 0–2.** At least one of PE,BQ is marked; set
d²=max(PE²,BQ²). In mode 0 both are marked. Reflection in
the perpendicular bisector of BP fixes F and exchanges E,Q
(they are on the same side of BP), so t=u. Use v,u and the
two coordinates of A (second taken with reversed sign) as
variables. In modes 1–2 use v,u,t.

In mode 1 use A=C−(P,E;d,d). In mode 2 use
```
 W=C+(B,Q;d,d),     A=C+(E,W;d,1),
 Y=W+p(A−Q)/|A−Q|².
```
The two plus signs follow from the clockwise triples B,W,Q
and E,A,W. The last formula uses construction 3 with Y,W
on the same side of QA, YQ=WA=1, YA=WQ=d.

**Modes 3–4.** Use variables v,u,p. Instead of taking t
as an independent variable first reconstruct
```
 Y=C+(F,E;1,d),     Q=C+(P,Y;1,d),    t=|Q−F|.
```
Indeed F,Y,E and P,Q,Y are clockwise. Use
```
 A=C−(P,E;d,d),     W=C+(B,Q;d,b),
```
where b=d in mode 3 and b=1 in mode 4. Test the identities
of construction 3 in modes 2–4.

**Remaining extensions.** In modes 0–1 test W as in 1728:
```
 W=A+(r l(r),1−r²/2),   −3/2≤r≤3/2,   det(E−P,W−P)≥0.
```
This covers all upward unit vectors. In all five modes test
U with both choices (H,J)=(P,F),(E,B):
```
 U=H+d((J−H)(1−r²/2)+R(J−H) r l(r)),    −1≤r≤1.
```
Since HJ=1, UJ≤d implies cos JHU≥1/(2d)>1/2, so the signed
half-angle parameter r suffices.

## Rejection rules and replay

`ranks.cpp` enforces the coordinate bounds and tests the
seven-rank condition of 1728. Use low squared lengths
BP,EF,FQ,EQ,AB,AF,AQ and nonincident distances from the
chosen X₄,X₅,U to the centers and each other. Permit the
other nondiameter center pairs to be marked, adding certified
lows, also using PA as low in mode 2 and PE,BQ as low
in modes 3–4. For W,Y use the stated status tests and
low distances to X₄,X₅. The W extension in modes 0–1
is checked independently of U; in modes 2–4 also test UW,
and in modes 3–4 UY. An optional length at most d contributes
a low when certified below d, and a distance to W allowed to
be a diameter cannot lie strictly between d and 1.
Only necessary tests are used, not every available constraint.

Clip low squared intervals outward to [d²/16384,d²], also
using the weaker lower bound 1/65536. Start an upper bound
for the first squared rank at the smallest listed upper end
and the upper end of d², taking their minimum. For each of
the next six use the minimum of four times the previous
bound, the upper end of d², and the upper ends of all
intervals starting strictly above the previous bound. Such
an interval must belong to a higher rank. Reject empty
clips, a listed lower end above the final bound, or d²
strictly above four times that bound.

Use closed intervals with endpoints in units of 2^(−34)
and signed 128-bit products, rounding outward. Square-root
seeds are corrected by integer comparisons on the nonnegative
part. Divisors are strictly positive after clips. Unit-vector
components can be restricted to [−1,1] (an empty intersection
there is merely relaxed to the whole component range).
Start each free length v,u,t in [1/256,1], p when free in
[0,.31], and mode 0 coordinates as above. Restrict d² to
[.69,1]. The rounded-down .31 exceeds 11/36. Bisect every
free primary variable together, using depth 13 from zero;
at depths h≥7 the W and U extensions when needed are each
bisected h+2 times. Children overlap at the split. A single
surviving extension permits continued subdivision. No terminal
primary box survives in any of the five modes (10,253,181 leaves in total).

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```

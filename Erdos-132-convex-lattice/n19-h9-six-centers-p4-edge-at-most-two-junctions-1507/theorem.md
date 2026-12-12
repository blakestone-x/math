# A path plus an edge on six centers leaves at most two junctions

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices
and exactly six second-length spoke centers inducing P₄ plus P₂ at
the diameter. At most **two** junctions of the six disks are occupied.
Hence there are at most twelve spokes and at least eight second-length
hull pairs. This does not exclude the graph at fewer junctions.

## Incidences

Use [1494](../n19-h9-six-centers-p4-edge-at-most-three-junctions-1494/theorem.md)
to assume exactly three occupied junctions for contradiction. Normalize
the second length to one, with diameter D, p=D²−1 and minimum m.
Use the center-only bound D<6/5 of 1494, independent of the number of
occupied junctions. By
[1506](../n19-h9-six-centers-p4-edge-three-junctions-weak-gap-1506/theorem.md)
there are only 408 possible labels, and
```
              m ≥ p/(sqrt(D²−1/4)+sqrt(3)/2).
```
There are seven low lengths (below one). As in 1494 we use m in
[1/128,1/2] and the rich factor-two bound through length one.

Number the six centers P₀,...,P₅ counterclockwise with diameter
pairs 02,03,14,25. Write ij for a center pair or its length, X_i
for the unit-disk junction of i and i+1 modulo six. Each label gives
the three marks (unit pairs) among the centers and three occupied
junctions. Reduce by the reflection i↦2−i, which sends junction i
to 1−i and preserves the graph. Take the lexicographically earlier
of the two descriptions (sorted center marks, sorted vacant indices),
using a plane reflection if needed to retain counterclockwise order.
The script obtains the following table; mask is the sum of 2^i over
occupied indices. There are no further label hypotheses in the charts.
```
 mode    marks       mask:rows
   0    04 13 15     11:26  25:82
   1    04 13 24            25:26
   2    04 13 35     11:22  25:72
   3    04 15 35     11:22  25:46  26:22
   4    04 24 35                   26:22
   5    13 15 35     19:22         26:46
```

## Coordinates

Use the [1500](../n19-h9-six-centers-p4-edge-three-junctions-three-marks-1500/theorem.md)
circle conventions. For d=|B−A|, u=(B−A)/d, R a positive quarter-turn,
```
 E_r^+(A,B)=(A+B)/2 + sqrt(r²−d²/4) Ru,
 F^±(A,B)=A+h u ± sqrt(D²−h²) Ru,      h=d/2+p/(2d).
```
These are the left (r,r) and left/right (D,1) intersections. The
signs in the following constructions follow from cyclic order.
Write dir(a)=(1−2a²,2a sqrt(1−a²)) and turn(v,a) for rotation of v
by 2 asin(a), the angle of dir(a).

### Modes 0–2

Here 04=13=1. The distances from P₀,P₁ to P₃,P₄ are (D,1),
(1,D) respectively, with P₀,P₁ on the same side of 34. They
are therefore reflections in the perpendicular bisector of 34.
With free q=01, r=34 in [1/128,1] take
```
 P₀=(−q/2,0),   P₁=(q/2,0),   P₃=(r/2,t),   P₄=(−r/2,t),
 t=sqrt(1−(q−r)²/4),     p=qr ≤ 11/25,    D=sqrt(1+p).
```
P₂,P₅ have ordinates in [0,1] by convexity and 12,05≤1.
The abscissa of P₂ exceeds that of P₃ by the order of the two
diameter rays at 0 above the horizontal. The third variable is a:

* Mode 0: P₂=P₀+D dir(a), with a in [0,.708] since the angle
  102 is acute by 12≤1<D. Take P₅=F^−(P₂,P₁), computing
  d²=(D−q)²+4Dqa².
* Mode 1: P₂=F^−(P₀,P₄). At 2 rotate ray 20 clockwise to 25:
  P₅=P₂+turn(P₀−P₂,−a), a=05/(2D) in [0,1/2].
* Mode 2: take a=23/(2D) in [0,1/2]. Now
  P₂=P₀+turn(P₃−P₀,−a) and P₅=F^+(P₂,P₃). The latter uses
  d=2Da and u=az+sqrt(1−a²)Rz for z=(P₃−P₀)/D, by subtraction
  of the two radius vectors.

### Mode 3

Use D in [1,6/5], y=05 in [1/128,1] and a
in [0,.708]. Put P₅ at the origin and take
```
 P₀=(y,0),   P₂=(y/2,sqrt(D²−y²/4)),
 P₃=(z,sqrt(1−z²)),    z=(y−p/y)/2,     P₁=dir(a).
```
Indeed 02=25=D, 35=15=1 and 03=D. At 5 ray 51 lies between
50 and 52, so angle 051 is acute. Take P₄=F^−(P₁,P₀), written
from P₀ with the same oriented baseline:
```
 d²=(1−y)²+4ya²,   u=(P₀−P₁)/d,   h'=(p−d²)/(2d),
 P₄=P₀+h'u−sqrt(1−h'²)Ru.
```
Here |h'|≤1 since 04=1, and P₄ has nonnegative ordinate and
coordinates of magnitude at most one by 45≤1.

### Mode 4

Use D, a=23/(2D) in [1/512,1/2] and b in [0,1]. Take
```
 P₀=(0,0),   P₂=(D,0),   P₃=D dir(a),   P₅=F^+(P₂,P₃),
 P₄=(D/2,sqrt(1−D²/4)),   P₁=P₄+D(k,−sqrt(1−k²)),   k=b−1/2.
```
Here d=2Da and u=(−a,sqrt(1−a²)) in F. The abscissa of P₁ lies
in [D−1,1] by 01,12≤1, so the k range suffices. P₁ lies below
02, P₄ and P₅ above it. All three have coordinate magnitudes
at most one by distance to 0 and abscissas nonnegative by distance
at most D to 2.

### Mode 5

Use D and b,k in [0,1/2]. Take
```
 P₅=(0,0),   P₂=(D,0),   P₃=dir(b),   P₁=dir(−a),
 a=(sqrt(1−b²)−sqrt(3)b)/2.
```
Indeed 1,3,5 form an equilateral triangle; ray 52 is between
51 and 53, so asin(a)+asin(b)=π/6. Take P₀=E_D^+(P₂,P₃)
using d²=(D−1)²+4Db². At 1 rotate ray 15 clockwise to 14
by angle 2 asin(k), at most 60° by 15=1,14=D and 45≤1:
```
 P₄=P₁−D dir(−(a sqrt(1−k²)+k sqrt(1−a²))).
```
P₀ lies below 52, P₄ above. Both have coordinate magnitudes
at most one by distance to 5 and nonnegative abscissas by
distance at most D to 2.

## Checker

Compute X_i=E_1^+(P_i,P_{i+1}) by disk order. For modes 0–2
use the equivalent X₀=(0,sqrt(1−q²/4)), X₃=(0,t−sqrt(1−r²/4)).
The eight remaining center pairs after diameters and marks are
low. Each occupied triple adds twelve low nonincident junction
to center pairs and three low mutual pairs by the support
conditions and the non-hull pair bound. Test the centers first,
then each triple; a failed junction invalidates only triples
containing it. Pass all surviving masks to each child box.

Require mark squares to contain one and clip low squares to
[m²,1] using the enclosing lower endpoint. Use the 1494 rank
test: initialize with the least upper endpoint of m² and all
listed squares. Six times update by taking the least of one,
four times the bound and all listed upper endpoints whose
intervals begin above the bound. This bounds the next squared
rank since a listed value exceeding the current rank is at
least the next one. Reject if the final bound is below 1/4
or below any listed lower endpoint.

Intervals use step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip baseline lengths to [1/128,1] or the corresponding
squared range, unit components to [−1,1] and F projections h
to [0,D]. Take D in [1,6/5] when free. All parameter endpoints
are rounded out. Bisect all three variables together with
closed children, from depth zero to sixteen.

Replay with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B ../n19-h9-six-centers-p4-edge-three-junctions-noncenter-mark-1503/masks.py --residual | python3 -B ../n19-h9-six-centers-p4-edge-three-junctions-weak-gap-1506/labels.py --residual | python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 3,925,053 leaves close. Thus at most two junctions are
occupied. At most ten non-hull sites have a spoke, and only
an occupied junction contributes a second one, proving the
spoke and mark bounds.

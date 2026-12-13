# Eight diameter endpoints on a strict nonagon: at most seven marks

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, if nine sites
are strict hull vertices and eight sites are diameter
endpoints, there are at most seven pairs of hull vertices
at the second-largest length.

This completes the eight-mark row in this setting only.
The proof neither excludes smaller mark counts nor
requires a prescribed set of centers.

## The last sixteen labels

Scale the second-largest length to one. Its hull pairs
are marks. Denote the diameter by D, set p=D²−1, and
call the lengths below one low. At least nine marks
are impossible by
[1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md).
At eight marks,
[1748](../n19-h9-eight-endpoints-eight-marks-four-disjoint-diameters-1748/theorem.md)
leaves sixteen masks with the entire diameter graph
consisting of four disjoint pairs. Its predecessors
1737, 1739, 1744 supplied the earlier reductions, all
at eight diameter endpoints and exactly eight marks.

Name the eight active sites (diameter endpoints)
clockwise, reflecting when needed, by
```
         0 1 2 3 4 5 6 7
         B P K Y F Q R A .
```
The diameter pairs are BF,PQ,KR,YA. The following
table gives the complete active marks in digit pairs.
The only inactive strict hull vertex T is marked to
i,i+1, entering the opposite gap i+4,i+5, modulo eight.
```
  mode    active marks       i
   0       030514162527      0 3 4 7
   1       030514162536      0 1 2 7
   2       030514162547      0 2 7
   3       030514162736      0 2 3 4 7
```
The scan regenerates the 1748 ledger and checks these
placements. Each line prints mode, original diameter
and mark lists, original letters in chart order
followed by T, then i and the gap index.

Use the following local facts from
[1737](../n19-h9-eight-endpoints-eight-marks-at-most-six-diameter-pairs-1737/theorem.md).
All seven low lengths lie in [1/128,1) with consecutive
ratios through one at most two. At least two nonvertices
have two unit contacts to active sites, since the ten
nonvertices must supply at least twelve contacts, with
at most two apiece. For four matched diameter directions
without connecting diameters we have p≤3−2sqrt(2)<.172
by [1739](../n19-h9-eight-endpoints-eight-marks-sixty-one-masks-1739/theorem.md):
each projective direction gap is at least 2 acos(1/D).
Every active unit disk has a positive arc of the common
intersection by the sole-partner insertion argument
of 1737. Therefore T and the two nonvertex doubles
are three distinct right unit intersections on successive
edges of the active octagon (called junctions). All
their nonsupport distances to active sites are low,
and so are all distances among the three.

## Four coordinates

Write c(t)=sqrt(1−t²/4) and let J be positive quarter-turn.
A quadrilateral with equal diagonals D and two opposite
legs one has parallel bases of lengths a,b with ab=p
and separation c(a−b), as shown by subtracting squared
lengths in 1739. In every mode apply this to BPFQ:
a=BP, b=FQ, p=ab and
```
 B=(0,0), P=(a,0), F=((a+b)/2,−c(a−b)), Q=((a−b)/2,−c(a−b)).
```
The other variables are g,z, with h=p/g and
δ=p/(D+1)=D−1. Their meanings vary by mode below.

### Modes 0, 1, 2: two adjacent trapezoids

Set g=PK,h=QR. The second trapezoid PKQR gives
```
 v=((Q−P)(g+h)/2 + J(Q−P)c(g−h))/(1+p),
 K=P+g v,   R=Q−h v .
```
Indeed v is unit, its dot product with Q−P is (g+h)/2,
and K is left of PQ. As in 1739 the first eight squared
lows are a²,b²,g²,h² and
```
 BK²=a²+g²+2ag v_x,   FR²=b²+h²+2bh v_x,
 BR²=1−p−2ah v_x,     KF²=1−p−2bg v_x.
```

**Mode 0.** Take z=BA. Now KA=BY=1. With f=BK set
```
 e=K/f,   q=(z²+f²−1)/(2fz),   u=q e−sqrt(1−q²) Je,
 A=z u,   t=z/2−p/(2z),        Y=t u+sqrt(1−t²) Ju.
```
A is right of BK, and Y is left of BA with YA=D.
Include squared lows on AB,AP,AF,AQ,AR and
YP,YK,YF,YQ,YR.

**Mode 1.** We have BY=YR=1. With f=BR the left
unit intersection on BR is
```
 Y=R/2 + JR c(f)/f,   W=R−Y=R/2−JR c(f)/f .
```
At Y let β be the clockwise angle from YR to YA,
with z=2 sin(β/2). It is strictly between zero and
the angle γ from YR to YB, since A intervenes in
strict hull order. Both are below π and f=2 sin(γ/2),
so z<f. Rotating W and using YA=D gives
```
 A=R+(δ−Dz²/2)W−Dz c(z) JW,
 AR²=δ²+Dz²,   AB²=δ²+D(f c(z)−z c(f))².
```
The last expression uses the chord of γ−β. In addition
to AR,AB, include lows AP,AK,AF,AQ and YP,YK,YF,YQ.

**Mode 2.** Take z=BA, f=p/z=YF by the third full
trapezoid ABYF. It gives
```
 u=(F(z+f)/2 − JF c(z−f))/(1+p),    A=z u,    Y=F−f u.
```
Indeed A is right of BF with AF=1 and the opposite
bases are parallel. Take lows AB,YF and the four
distances each from A,Y to P,K,Q,R.

### Mode 3: two opposite trapezoids

Here g=KY,h=RA in the full trapezoid KYRA. We may
assume g≥h: relabeling k by 1−k modulo eight reverses
the octagon and preserves active marks and diameters
while interchanging these bases. The chart tries all
eight support positions for T, even after reflection,
with the same opposite-gap rule.

PR=1. Let z be the chord 2 sin(β/2) for the clockwise
angle β at P from PQ to PR. Define
```
 e=(Q−P)/D,    u=(1−z²/2)e−z c(z) Je,    R=P+u .
```
QR²=δ²+Dz² is low, implying z<1. Use also
BR²=1+a²+2a u_x and FR². As in mode 1 get Y and
W from the left intersection on BR. Now set
```
 v=W(h−g)/2 + JW c(g−h),     K=Y−g v,    A=R−h v.
```
Indeed W=R−Y is unit, (R−K)² in squared-norm
notation is 1+p, so W·v=(h−g)/2, and R is right
of KY. The two bases KY and AR are codirected.
Use the four base lengths a,b,g,h as lows, the three
lows QR,BR,FR above, all eight distances from K,A
to B,P,F,Q and the three from Y to P,F,Q.

Thus each mode uses the eighteen low active pairs.
Whenever computing BK or BR for use as a denominator,
the program also intersects the squared interval
with the one obtained directly from the coordinates.

## Junction and rank checks

From depth three require all active consecutive turns
clockwise. For a directed side U,V at length f its
possible junction is
```
       (U+V)/2 − J(V−U)c(f)/f.
```
Try T on every indicated side, requiring T strictly
left of the opposite directed edge. For a full
trapezoid whose supporting base has length x and
opposite base y this implies y>2x: the normal reach
c(x) must exceed the base separation c(x−y).
The program applies this extra test for BP and FQ,
for PK and QR in modes 0–2, and for AB in mode 2.
Try all unordered pairs of other junctions. Include
the six nonsupport lows per junction and the three
mutual lows. In particular compatibility of each
with T separately does not suffice here.

For reproduction keep assertions enabled and run
```
g++ -O3 -std=c++20 matching.cpp -o matching
(python3 -B scan.py && ./matching) | diff -u replay.txt -
```
Start a,b,g in [1/128,1], z in [0,1]. All actual
base lengths are restricted to [1/128,1]. In mode 1
enumerate the larger of PK and QR as the third input
and obtain the smaller by division, trying both
assignments before constructing coordinates. Mode 3
uses only the indicated g≥h. Bisect all inputs
jointly through depth 18, except that at the first
two subdivisions omit z in mode 1 and g in mode 3.
Closed children cover the parent.

Interval scale is 2^34, using widened products,
outward shifts and reciprocals and root guesses
corrected by exact integer squares. Clip components
of unit vectors, direction cosines and projections
of unit vectors to [−1,1]. Clip squared lows to
[1/16384,1]. At every rank check start with the least
upper endpoint, then six times take the minimum of one,
four times the previous bound, and every upper endpoint
of an interval starting strictly above that bound.
Indeed that interval must refer to a higher rank.
The resulting upper bound for squared rank seven
must reach every lower endpoint, and four times
the bound must reach one. All four modes finish
with zero open boxes. This eliminates the last
sixteen masks in the stated eight-mark row.

# Off-diameter junctions in the thirteen-label four-pair reduction

**Theorem.** In the seven-hull four-pair sixteen-spoke all-strict
sector, labels 5 through 13 of the
[thirteen-label reduction](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
are impossible, with numbering starting at one. This includes
all three labels with neither marked instance there, namely
5,6,9. The four labels not tested by this exclusion each have
a one-mark instance.

The point is to use an equal-diagonal trapezoid whose two
junctions are **not** at the inner diameter. Thus even on
labels having a one-mark instance, this is a different test.

## Data

Normalize the second length to 1 and denote the diameter
by D. The seven smaller lengths are called low. Take seven
hull vertices in cyclic order B,P,S,F,Q,A,C up to reversal,
and three distinct inner sites X,Y,O. Require
```
 BF=PQ=CS=D,    PF=BQ=CF=1,    PX=BX=QY=FY=1.
```
Add one of
```
 case 0:   AP=D,   AS=FO=SO=1,
 case 1:   AS=D,   AP=BO=CO=1.
```
All remaining pairs on these ten sites are low. These data
alone, with the global low-rank bounds, are impossible.

The incidence checker verifies the complete top two hull
graphs, using (B,P,S,F,Q,A,C)=(6,0,1,2,3,4,5) for case 0
and (2,1,0,6,5,4,3) for case 1. It checks X,Y,O are distinct
and each has its specified double contact; a third contact is
impossible. It also checks XY is not an inner diameter,
although this strict inequality is not needed. Case 0
captures rows 5–8 and case 1 rows 9–13.

## Coordinates

Write J for counterclockwise rotation by 90 degrees,
L(t)=sqrt(1−t²/4), and
```
 a=BP,  b=FQ,  g=BC,  c=FS,   p=D²−1=ab.
```
Place B=(0,0), F=(D,0) with P above BF. Thus the displayed
cyclic order is clockwise. As in the
[shared-diagonal proof](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md),
reflection in the perpendicular bisector of BP sends Q to F
by the exchanged radii and their common side of BP. This
gives the parallel bases and p=ab. Put
```
 e=((a+b)/(2D), L(a−b)/D),  P=a e,   Q=F−b e,
 tx=(2a−b)/(4(L(a−b)+L(a))),   ty=(2b−a)/(4(L(a−b)+L(b))),
 X₀=e/2−tx J(e),   Y₀=e/2−ty J(e),
 X=F−b X₀,         Y=a Y₀.
```
These are the same rationalized unit-circle intersections:
the other choices put X farther than one from F or Y farther
than one from B. No formula relating XY to the inner diameter
is used.

By Ptolemy on B,S,F,C,
`D²<=gc+BS·FC<gc+1`, so u=p/(gc) is strictly between
zero and one. Write d=p/g=uc and k=p/c=ug, both below one.
Then
```
 v=((g+d)/(2D), −L(g−d)/D),   C=g v,
 U=F−C,    s=((c−k)/2) U − L(c−k) J(U),    S=F−c s.
```
Indeed C is below BF, with CF=1. The unit vector s has
U·s=(c−k)/2 by CS=D, and S is on the right of oriented FC,
which fixes the rotation sign. Writing m=v·s,
```
 δ=1−BS²=2gc(m−u)>0.
```
This follows by substituting F=U+gv into 1−|F−cs|².

For the third junction use
```
 case 0:   t=(2c−k)/(4(L(c−k)+L(c))),
           O=C−k(s/2−t J(s)),
 case 1:   w=(2g−d)/(4(L(g−d)+L(g))),
           O=F−d(v/2+w J(v)).
```
In case 0, S,F are adjacent hull vertices. The junction is
on C's side of FS, hence F−O=(c/2)s+L(c)J(s). Subtract
this from U=((c−k)/2)s+L(c−k)J(s) and rationalize.
In case 1 the adjacent vertices are B,C, and O lies on F's
side of BC. Therefore O=(g/2)v+L(g)J(v), whereas
F=((g+d)/2)v+L(g−d)J(v). Each pair of centers is closer
than one so neither unit intersection is collinear with them.

Finally set M=PS², V=S−P and
```
 case 0:  t=(M+p)/(2M),   r=D²,
 case 1:  t=(M−p)/(2M),   r=1,
 A=P+t V−sqrt(r/M−t²) J(V).
```
These are the two circle equations, with A on the right of
directed PS. The last reconstruction can be omitted when the
earlier sites already force a contradiction.

## Six charts and the distance table

Use four variables x,y,z,h in the unit interval. Set
h=max(a,b,g,c), R₀=max(a,g)/h, S₀=max(b,c)/h. Thus
(R₀,S₀)=(1,z) or (z,1). Write
```
 (a,b,g,c)=h(i R₀,j S₀,l R₀,r S₀).
```
The three charts for each scale choice are
```
 chart mod 3    i    j    l    r    u
    0           x    y    1    1    xy
    1           1    xy   x    1    y
    2           xy   1    1    x    y.
```
Indeed if a<=g and b<=c use the two ratios directly.
For a>g take x=g/a, y=u so b/c=xy. The remaining case
b>c is symmetric. Both larger-base inequalities cannot
hold at once because ab<gc. All actual variables are
positive.

The checker stores the following pairs in order:
```
 block 1    BP BC BY PC CY
 block 2    FQ FS FX QS XS
 block 3    BS XY CQ CX PS YS.
```
For blocks 1 and 2 subtract the near-B coordinates or
the offsets from F, respectively, storing squared lengths
also divided by (h R₀)² or (h S₀)². Block 3 stores
(1−squared length)/(zh²), with reversed sign for ordering.
Use δ as above for BS. For a near-B site T at distance
one from F and a site F−W at distance one from B,
```
 1−|T−(F−W)|²=p−2T·W.
```
This gives XY,CQ,CX. For PS,YS replace p by p+δ and
W by cs. All terms have a common factor zh² canceled
algebraically before interval evaluation.

Next in case 0 add OB,OP,OC,OY to block 1 and OQ,OX to
block 3, using O/(h R₀)=l v−ul(s/2−t J(s)).
In case 1 add OF,OQ,OS,OX to block 2 and OP,OY to
block 3, using (F−O)/(h S₀)=ur(v/2+w J(v)). In each
case the same deficit identity applies. The final seven
low distances from A to B,F,Q,C,X,Y,O are compared as
actual squared lengths only.

## Exact interval and rank proof

The [factor-two ratio lemma](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
gives a low-length interval [1/128,1). Moreover, for low
lengths a'<b' with 4^j (a')²<(b')² the ranks must differ
by at least j+1. The checker uses outward enclosures and
rejects violations of these bounds and of m>u. For every
certified strict comparison, using actual squared intervals
or the common-scale comparisons above, increase the lower
bound on the larger length's zero-based rank to at least
the smaller bound plus one. Increase this step if certified
by powers of four on actual squared lengths. Starting with
all bounds zero, any bound reaching seven is impossible.
Only sufficient comparisons are used; stopping the updates
early cannot create a false rejection.

The first rank test uses the initial sixteen pairs, the
second adds the six junction pairs, and the last includes
the apex. A box unresolved by these tests is bisected in
all four variables. Common faces are included. For the apex
subdivide if the squared PS lower bound is less than 1/16384;
a certified negative radicand excludes the box.

Arithmetic uses checked signed integer endpoints in units
of 2^(-34), outward products and reciprocals with 128-bit
intermediates, and integer square roots whose floating
seeds are corrected by exact comparisons. As in the ratio
lemma checker, all reciprocals require positive lower
bounds. For square-root bounds use nonnegativity at actual
configurations. Through depth eleven the twelve closed
cubes have **830,337** leaves, none unresolved. The receipt
counts low-length range rejections together with the stage
testing those pairs; the bounds column records separate
parameter and radicand rejections.

## Replay

Run Python 3.10+, GCC C++20, assertions enabled:
```sh
python3 ../n19-h7-five-pair-all-strict-fifteen-1310/verify.py --residual > rows.txt
python3 ../n19-h7-strict-shorter-spoke-residuals-1311/verify.py rows.txt --residual > all.txt
python3 ../n19-h7-four-pair-shared-apex-1315/verify.py all.txt --residual > single.txt
python3 ../n19-h7-four-pair-final-full-flanks-1318/verify.py single.txt --residual > thirteen.txt
python3 verify.py thirteen.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks
```
The last two program outputs form the receipt. The incidence
checker pins its thirteen-label input by digest and accepts
`--residual` to include the other four rows.


## Completion of the seven-hull search

**Corollary.** No nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 has exactly seven strict hull vertices.

The previous [seven-hull roll-up](../n19-h7-five-pair-final-two-closed-1317/theorem.md)
reduces all such counterexamples to four hull pairs at the
second-largest distance, sixteen spokes, and twelve strictly convex
inner sites. The [subsequent reduction](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
leaves thirteen ordered necessary incidence labels in its pinned
residual file. The [mixed-wing proof](../n19-h7-four-pair-mixed-wing-1320/theorem.md)
rejects labels 1–4, 7, 8, and 10–13 on the same file. The present
proof rejects 5–13, so the union rejects all thirteen, including
the three not handled by the mixed-wing proof. These dependencies
are computer-assisted. No case with a different hull size or a
different number of distance values is excluded by this corollary.

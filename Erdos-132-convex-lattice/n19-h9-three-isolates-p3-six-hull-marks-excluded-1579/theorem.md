# Three isolates and a P₃: exactly seven marks

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 take nine strict
hull vertices and six second-length spoke centers. If the
induced center diameter graph is a three-vertex path and
three isolates, there must be exactly seven second-length
hull pairs. All 26 six-mark labels from
[1571](../n19-h9-three-isolates-p3-full-support-1571/theorem.md)
are excluded. By [1574](../n19-h9-three-isolates-p3-eight-hull-marks-excluded-1574/theorem.md)
and [1577](../n19-h9-three-isolates-p3-seven-marks-step-four-1577/theorem.md)
there remain 42 necessary labels, each with a diameter of
cyclic step three. This does not exclude those labels.

## Common hypotheses

Normalize the second length to one. Write D for the diameter,
p=D²−1, w=sqrt(p), m for the minimum. By 1571,
```
  1/128≤m,    m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```
Also m<π/10 by the perimeter bound as in 1577, since the ten
nonvertices have diameter below one and each is exposed by
a unit spoke disk.

Repeat the 1571 census for six marks. As in 1577 take the
least triple of sorted diameter, mark and occupied junction
lists under rotations and reversal, reflecting as needed to
ensure counterclockwise order. Each row has multiplicity two.
All have exactly diameters 04,05,16,27,38. Read pairs two
digits at a time.
```
id marks        junctions test
0  030615172628 01122334  A1
1  030615172637 01122334  A2
2  030615172648 01122334  A1
3  030615172837 01122334  A4
4  030615172848 01122334  B
5  030615173748 01122334  B
6  030615173748 08566778  B
7  030615262837 01122334  A4
8  030615263748 01122334  B
9  031517262848 01122334  C5
10 031517262848 08566778  C0
11 031517263748 01122334  C5
12 031517263748 08566778  C0
```
The four diameter vectors for 05,16,27,38 have all cross
distances at most one. Two make an angle at most π/4 modulo
π, so their sum after suitable orientation has norm at least
2D cos(π/8) and at most two. Thus w≤tan(π/8)<.415.

## Geometry reused with new junctions

We use **only coordinate constructions** from previous
four-isolate certificates. The masks and interval checks below
are new; the old numerical exclusions need not apply. In every
selection the listed diameters and marks are exact; all other
measured hull pairs are low (below one), except where a possible
additional mark is explicitly allowed. Retain only actual
junctions of consecutive centers, each with the indicated two
unit contacts and every other distance to measured sites low.
In particular we infer no new junction by forgetting vertices.

Write R for the positive quarter-turn, L(t) for rotation with
cosine 1−2t² and sine 2t sqrt(1−t²). All free turns between a
unit radius and a diameter have endpoints at distance at most
one and thus angle at most 60°. Use t in [0,1/2] for the
positive half-angle sine.

A link from directed diameter AB to A′B′ has crossed unit
pairs AB′, A′B in cyclic order A,A′,B,B′. By the reflection
calculation in 1577 its bases AA′,BB′ have lengths x,y with
xy=p, directions E,−E, and
```
  z=(x−y)/2, f=sqrt(p+z²), g=sqrt(1−z²),
  x=f+z, y=f−z, c=g/D, s=f/D,
  B−A=fE+gRE, B′−A′=−fE+gRE.
```
All linked bases here are low, hence w≥1/128, |z|≤1/2.
For a junction on a directed side UV of length l with unit
direction E use the left intersection
```
     (U+V)/2 + sqrt(1−l²/4) RE
```
by center order as in 1577, using the known link direction
when convenient. All retained junctions are on original hull
sides, directed in the order after any reflection.

### A: adjacent junctions

Select the indicated original vertices, renumber from 0, and
use only junctions 01,12,23 in the new numbering:
```
 mode    selection             diameters    marks
  1      0123567               04 15 26     03 05 14 16 25
  2      01235678              04 15 26 37  03 05 14 16 25 36
  4      01235678 or 32108765  04 15 26 37  03 05 14 16 27 36
```
Use [1552](../n19-h9-four-isolates-two-forced-marks-1552/theorem.md)
with its mode 1 stopped before constructing 7. Put
P₁=(0,0), P₅=(0,D), build backward by link 04 to 15 with
direction (c,−s). In modes 1,2 build forward by link 15 to 26
with direction (c,s), using that link's own parameters.

* In mode 1 the direction of 04 is (2cs,1−2s²) using the first
  link. Turn clockwise by L(−t) at 0 to place 3 at unit radius.
* In mode 4 set P₆=L(t)(0,1) by turning from 15 to 16.
  In both 2 and 4 take P₃ as the right unit intersection on
  06 by hull order. Write U=P₆−P₃.
* In mode 2 set P₇=P₃+D L(t)U by turning from 36 to 37.
  In mode 4 use link 26 to 37. Then U=−zE+gRE, so
  E=−zU−gRU yields P₂=P₃−xE and P₇=P₆−yE.

### B: opposite links

Reflect i↦−i modulo nine if needed. The full marks are
03,06,15,48 together with one each of {17,26} and {28,37}.
Use occupied 01 and 34. Select 0134568 renumbered from 0,
so the diameters are 03,04,15,26, marks 02,05,14,36 and
junctions 01,23.

Use mode 1 of [1554](../n19-h9-four-isolates-twelve-labels-1554/theorem.md)
with the changed junctions. For a=23, b=06 in selected
numbering put
```
  P₀=(0,0), P₂=(1,0), P₁=(t,−u),   p=ab,
  F=((b−a)/2,sqrt(1−(b−a)²/4)),  P₃=P₂+aF, P₆=bF.
```
This is the link 26 to 30. Use a,b in [1/128,1], t,u in
[0,1] by the unit disks at 0 and 2. On 01 use the link 04
to 15, with E=P₁/x for x=01, y=p/x, so
```
   T=P₁/2+sqrt(1−(x−y)²/4) RE,   P₄=T+(y/2)E, P₅=T−(y/2)E.
```
Sites 3 through 6 have ordinates in [0,1] by order and distance
to 0 or 2. Test both junctions on this seven-vertex selection.

For a delayed variable v restore full vertex 7 when 17 is marked
(r=1), or full vertex 2 when 26 is marked (r=5). Its position is
```
        P_r+L(v)((P_{6−r}−P_r)/D)
```
by the positive orientations of the full triples 167 and 612.
Apart from the prescribing mark at r the only possible non-low
distance to the nine measured sites is a mark at selected slot
2 or 6 respectively (full 37 or 28). Require its square at most
one, entering it as low if its interval excludes one.

### C: separated links

Reflect i↦−i modulo nine. The full marks are now 06,15,28,37,48
and exactly one of 17,26. Omit 4. Use the three consecutive
junctions starting at 0 (C0: 01,12,23) or 5 (C5: 56,67,78).
The construction is that of
[1557](../n19-h9-four-isolates-excluded-1557/theorem.md),
with these junction choices. Keep the full numbering.

Use P₁=(0,0), P₆=(0,D), building backward by link 05 to 16
with direction (c,−s). Write A=(cos α,sin α), B=(cos β,sin β)
for the following positive turns with half-angle sines a,b:

* For 17 marked, turn from 16 to 17 by α at 1, then from 71 to
  72 by β at 7.
* For 26 marked, turn from 61 to 62 by α at 6, then from 26 to
  27 by β at 2.

Let E=L(a)B, T=RA−D RE=L(a)(D sin β,1−D cos β). Thus
```
   17 marked: P₇=RA,    P₂=T;
   26 marked: P₂=P₆−RA, P₇=P₆−T.
```
In both P₇−P₂=D RE. With q(t)=(D−1)²+4Dt², squares of 12
and 67 are respectively q(b),q(a) for 17 marked, reversed for
26 marked. The unmarked cross square among 17,26 is
D²(sin β−sin α)²+(1−D(cos α+cos β))² by rotation through
−α. Require the abscissas of 2,7 in [0,1],[−1,0] by order
and unit distance bounds to 1. For 0,5,2,7 and later 3,8 require
ordinates in [D−1,1] by the unit disks at 1 and 6.
Test the first two indicated junctions.

For the delayed link 27 to 38 take W=cE+sRE, so
P₃=P₂+xW, P₈=P₇−yW. Add the final junction on 23 or 78.

## Exact replay

As in 1577 clip low squares to [m²,1] with the available lower
bound on m. Start at the least of 1/10 and the listed upper
endpoints. Six times update to the least of one, four times
the previous bound and each upper endpoint whose lower endpoint
exceeds that bound. These bound successive squared ranks by the
factor-two length ratios through one. Require the final bound
to reach 1/4 and every listed lower endpoint. Apply in stages
with repetitions allowed, including low distances to nonincident
vertices and mutual junction distances.

Use dyadic step 2^(−34), positive divisors, signed 128-bit
products and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or their squared range
and unit components to [−1,1], with tighter signs as above.
A shorter linked base may be evaluated as p divided by the
longer. Use w in [1/128,.415] for A,C; the upper endpoint
rounds down but exceeds sqrt(2)−1. In B impose just p≤1/5.
The rounded-down 1/10 likewise exceeds (π/10)².

Bisect all four primary parameters simultaneously with closed
children: A (w,t and two link z's) and B (a,b,t,u) to depth
14; C (w,a,b and the first link z) to depth 18. At primary
depth q≥9 in B and q≥7 in C require some surviving interval
after up to q+1 bisections of the delayed parameter, restarting
from its full range for each primary box. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
The C++ output gives A modes 1,2,4 followed by B mode 1,
then C by start and mark. All 21,778,463 primary leaves close
with 35,840 additional bisections.

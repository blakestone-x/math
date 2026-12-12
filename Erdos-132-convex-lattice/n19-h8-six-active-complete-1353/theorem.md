# Eight strict hull vertices: exclusion of exactly six diameter-active sites

**Theorem.** A nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 cannot have eight strict
hull vertices with exactly six diameter-active sites.

The [double-trapezoid reduction](../n19-h8-six-active-double-trapezoid-reduction-1352/theorem.md)
left only the four labels of type 1 in the
[matching reduction](../n19-h8-six-active-low-contact-matching-1348/theorem.md).
We exclude all four. This theorem does **not** address eight
diameter-active vertices or settle the nineteen-point case.

## One representative and one necessary double

Normalize the second distance to 1, with diameter D>1. The
four labels have diameters 15,26,37 and unit pairs 03,04,
05,14,47 and exactly three of 16,25,27,36. Starting with
36 missing, the maps i to i, −i, i+4, 4−i modulo eight
make the missing pair respectively 36,25,27,16 while
preserving the fixed sets and unordered inactive pair.
Thus take 36 missing. Use names
```
 label    0 1 2 3 4 5 6 7
 site     U H P B V C Q F.
```
We use the **clockwise** order B,P,H,U,F,Q,C,V, reversing
the orientation convention of 1352. The complete high data
are
```
 BF=PQ=CH=D,   BU=CU=FV=HV=UV=HQ=PC=PF=1.
```
Every other hull pair is low, one of the seven ranks
below 1. In particular BQ is low. U,V are the inactive
hull sites and UV is the only unit pair among inactive sites.

By 1352 there are twenty unit pairs. Eight join hull
vertices. The other twelve go from active centers to the
eleven remaining sites, each of which can have at most
two such contacts. Select a site X with two. Its distances
to the other six hull vertices are low. As in 1348, both
centers are on the same side of UV since a unit contact
to X crosses UV. Thus the possible pairs are BP,PH,BH or
FQ,QC,FC. The last, FC, is **geometrically impossible**:
P is already a common unit contact. Since FC<1, a second
intersection is at distance sqrt(4−FC²)>1 from P,
impossible for the inactive site X. We retain both
choices of intersection for BH. The four other pairs are
globally consecutive and force the intersection on the
right in the indicated clockwise direction.

## Three parameter coordinates

Put U=(0,0), V=(1,0) with F,C above UV and H,B below.
Write J for the positive quarter-turn and use
```
  p=D²−1,    w=FU,   c=CV.
```
Unlike the earlier UV charts, the third parameter is CV,
**not HU**. By Ptolemy
```
       D² <= BP·FQ + PF·BQ < BP·FQ + 1.
```
Thus 0<p<1, and test BP²·FQ²>=p² as a necessary bound.

Write
```
 L(a)=sqrt(1−a²/4),
 M(a,d)=1/4+((2a−d)/(4(L(a)+L(a−d))))².
```
Apply the [common-contact identity](../n19-h8-six-active-fifteen-contacts-excluded-1345/theorem.md)
at two pairs of centers. First U,F have distances 1,D
to B and share the unit contact V. Second V,C have
distances 1,D to H and share the unit contact U. The
two other distances BV,HU are low. Hence
```
 t=p/w,   r=p/c,   y=BV=t sqrt(M(w,t)),   z=HU=r sqrt(M(c,r)),
 1/128 <= t,r <= 2.
```
The coordinates are now
```
 B=V−y(y/2,L(y)),     C=V+c(−c/2,L(c)),
 F=w(w/2,L(w)),       H=z(z/2,−L(z)).
```
Use FH=z L(w)+w L(z) and BC=y L(c)+c L(y) by chord
addition. Compare also the normalized deficits by direct
expansion:
```
 (1−BH²)/p = 2 sqrt(M(w,t)) (z/w) (L(y)L(z)−yz/4),
 (1−CF²)/p = 2 (c/t) (L(c)L(w)−cw/4).
```

Since P is on the right of FC with PF=PC=1,
```
     P=(F+C)/2−(L(FC)/FC) J(C−F).
```
Now put h=HP, s=p/h and e=(P−H)/h. The marked trapezoid
with diagonals HC,PQ and unit legs HQ,PC gives CQ=s by
the [reflection identity](../n19-h8-six-active-three-marks-excluded-1336/theorem.md).
More explicitly, reflection across the perpendicular
bisector of HP takes Q to C, since Q,C lie on the same
side of HP with exchanged distances. Along e the projection
of Q−H is (h²+1−D²)/(2h)=(h−s)/2, and that of C−H is
(h+s)/2. As Q is left of HP, we have both formulas
```
 Q=C−s e=H+((h−s)/2)e+L(h−s) Je.
```
Intersect their component bounds. P and Q are within 1 of
both U and V, so both horizontal coordinates are in [0,1],
with P below and Q above UV. This determines all hull
lengths required for the rank checks.

## Remaining contact capacity

For each ordered pair A,G in
```
    BH  HB  BP  PH  FQ  QC
```
try X=(A+G)/2−(L(AG)/AG) J(G−A), including both signs
for BH by reversing its order. The coordinates of X lie
in [−1,1] by UX<1. Test all six low distances to the
remaining hull vertices. With this X removed, at least
ten more active-to-nonhull contacts are required.

Use the [angular capacity bound](../n19-h8-six-active-six-mark-matching-excluded-1349/theorem.md).
For a further contact Y of center A with diameter partner O
put R=(O−A)/D. The signed chord parameter satisfies
```
 Y=A+(1−τ²/2)R+τ L(τ) JR,     OY²=(D−1)²+Dτ².
```
OY is low since the two partners lie on opposite sides
of UV and cannot both contact Y. Thus |τ|<=1. Test OY
and XY as low, the latter since the sole inactive unit
pair UV is not involved. For each other hull vertex Z
besides A,O require YZ in [1/128,1] and count YZ among
the low ranks only if its interval certifies YZ<1.

Nine bisections of [−1,1] give closed cells of width
1/256. For fixed hull data the angle derivative in τ
is at most 2/sqrt(3), so the diameter of a cell is less
than 1/128, a lower bound on minimum separation. Thus
each surviving cell can contribute at most one contact
at that center. Common endpoints can only overcount,
and contacts at different centers must be counted
separately. Stop early only to retain the current
possibility if the six-center total reaches ten. Reject
a hull box only when all possible double choices fail.

## Exact replay

Run `g++ -std=c++20 -O3 ranks.cpp -o ranks && ./ranks`
with assertions enabled. Use the integer interval method
of 1349, endpoints in units 2^(−34), checked bounds,
128-bit products, outward rounding and exact correction
of square roots. The box starts at [0,1]³ for p,w,c;
clipping uses the stated bounds, unit direction
component bounds and the low range [1/128,1]. By the
[global ratio lemma](../n19-h7-four-pair-final-full-flanks-1318/theorem.md),
a strict squared ratio above 4^j implies an increase
of at least j+1 ranks. Use strict order also from the
two normalized deficits in reverse. A zero-based rank
of seven is impossible.

Bisect all three parameters retaining common faces;
use the angular test after fourteen outer levels, allowing
nineteen outer levels. There are 89,958 terminal hull
boxes, none unresolved. This excludes the last four
labels and proves the theorem.

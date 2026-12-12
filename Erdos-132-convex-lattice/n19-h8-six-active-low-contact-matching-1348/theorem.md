# Six active centers on eight hull vertices force a matching

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of the
[fifteen-contact exclusion](../n19-h8-six-active-fifteen-contacts-excluded-1345/theorem.md),
with eight strict hull vertices and six diameter-active centers,
the diameters are a three-edge matching. There are at most
eleven labeled hull masks, five classes under the equivalences
below. The contact counts satisfy 13<=f<=14. None of these
masks is asserted realizable, and they are not excluded here.

Use D for the diameter, normalize the second distance to 1,
and call the other seven distances low. As before A is the six
active centers, U,V are the inactive hull vertices with u<=v
unit neighbors in A respectively, e counts unit pairs in A,
J is the thirteen inactive sites, and f counts unit contacts
from A to J minus U. Thus UV=1 is the sole unit pair in J.
By 1345, f<=14 and e+u>=5, with f>=19−e−u.

## Strict hull masks

Using cyclic labels from U=0, enumerate every choice of V and
every 3,4,5-edge diameter graph on the other six vertices
covering all six. This is the full range by the
[three-mark cut](../n19-h8-six-active-three-mark-cut-1331/theorem.md):
each diameter crosses UV and the graph is a forest.
Try all sets of at least five unit marks in A union {U} and
every v-set of neighbors of V in A with u<=v<=2. Apply
only the strict diagonal test, also used there: for disjoint
noncrossing high pairs, two diameters are impossible, one
diameter and one unit force two diameter diagonals, and
two units require a diameter diagonal. No fan assumption,
sterile-center restriction or arc enumeration enters.

All seventeen output masks have V=4 and e+u<=6, giving
f>=13. Up to reversal and exchanging the inactive vertices
(the four maps i to ±i+k modulo 8, k=0,4), the full data are:
```
type  number     diameters          units
1       4        15 26 37           03 04 05 14 16 25 27 47
2       2        15 26 37           03 04 14 16 25 27 36
3       2        15 26 37           03 04 16 25 27 36 47
4       2        15 26 37           03 04 14 16 25 27 36 47
5       1        15 26 37           03 04 05 14 16 25 27 36 47
6       4        15 16 26 37        03 04 05 14 25 27 36 47
7       2        15 16 26 27 37     03 04 05 14 17 25 36 47
```
Numbers here are counts with the original convention u<=v;
the group acts for comparison of representatives even if
an individual relabeling reverses that inequality.

## A compulsory extra junction for types 6 and 7

Use the names
```
 label   0 1 2 3 4 5 6 7
 site    U H P B V C Q F.
```
Here e=3 and the unit distance occurs at least twenty times.
Hence at least sixteen unit pairs join A to J, including the
four contacts of U,V. Each of the eleven remaining inactive
sites contacts at most two active centers by the
[local degree bound](../second-distance-local-degree2-1030/README.md).
Some such site X must therefore contact two. Its distances
to the other six hull vertices are all low. Each unit segment
AX with A active crosses UV as in 1331 (both are diameters
of the four-set). Consequently the two centers are on the
same side of UV: one of BP,PH,BH or FQ,QC,FC. This includes
the two nonadjacent pairs; positive arcs for intermediate
centers are **not** assumed.

## A three-parameter chart

Use the UV frame from chart 3 of 1345 but new unit and
diameter data for P,Q. The free parameters are
```
      p=D²−1,   w=FU,    z=HU.
```
Ptolemy gives D²<=BP·FQ+PF·BQ on B,P,F,Q. Thus p<1
in type 6, and in type 7 D²<1+D gives p<2.
The low lengths w,z lie in [1/128,1] by the
[global ratio bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md).

Put U=(0,0), V=(1,0) with F,C above UV and H,B below,
so B,P,H,U,F,Q,C,V is clockwise. Let J₀ denote the positive
quarter-turn. With L and M as in 1345,
```
 L(a)=sqrt(1−a²/4),
 M(a,r)=1/4+((2a−r)/(4(L(a)+L(a−r))))²,
 t=p/w, v'=p/z,
 y=BV=t sqrt(M(w,t)),     c=CV=v' sqrt(M(z,v')).
```
These use exactly BU=CU=UV=VF=VH=1 and BF=CH=D, with
BV,CV low. The common-contact proof there bounds t,v'
in [1/128,2]. Recover
```
 B=V−y(y/2,L(y)),      C=V+c(−c/2,L(c)),
 F=w(w/2,L(w)),        H=z(z/2,−L(z)).
```
So FH=z L(w)+w L(z), BC=y L(c)+c L(y), and
```
 (1−BH²)/p=2(y/v')(L(y)L(z)−yz/4),
 (1−FC²)/p=2(c/t)(L(c)L(w)−cw/4).
```
FH is low in type 6 and unit in type 7; the other three
are low. Compare BH,FC also by their normalized deficits.

For A₀,A₁ separated by k let E=(A₁−A₀)/k and set
```
 T(A₀,A₁,r,σ)=A₀+((k+r)/2) E+σ L(k−r) J₀E.
```
This point has distances sqrt(1+kr),1 from A₀,A₁ by
expansion. A real triangle requires |k−r|<=2 so the
nonnegative r used here is at most 3. In type 6 use
P=T(F,C,0,−1), in the equivalent midpoint form; in type
7 use P=T(F,C,p/FC,−1). In both use Q=T(H,B,p/BH,+1).
The signs are forced by P on the right of FC and Q left
of HB. Since P and Q are within 1 of both U and V, their
horizontal coordinates are in [0,1]; P has vertical
coordinate in [−1,0], Q in [0,1].

Require PQ²=1+p and all other unchecked pairs low. For
type 6 the marked trapezoid B,P,F,Q also has BP·FQ=p
by the reflection identity of the
[three-mark exclusion](../n19-h8-six-active-three-marks-excluded-1336/theorem.md).
Finally test the six possible center pairs for X. For
adjacent pairs in clockwise order use the right-hand
intersection of the unit circles, T(A₀,A₁,0,−1):
all sites are on this side of a hull edge, and collinearity
is impossible as the centers are less than 2 apart. For
BH and FC test both signs. The coordinates of X lie in
[−1,1] by UX<1. Include all six additional squared low
lengths in each trial.

## Exact replay

Run with assertions enabled:
```
python3 -B masks.py
g++ -std=c++20 -O3 ranks.cpp -o ranks && ./ranks
```
The second uses the integer interval machinery of 1345:
units 2^(−34), checked bounds and 128-bit products, exact
square-root correction and outward rounding. Clipping a
component of a unit direction to [−1,1] preserves every
realization. Require squared low lengths in [1/16384,1].
Strict order raises the rank by at least one, a strict
squared ratio above 4^j by at least j+1; reaching zero-based
rank seven is impossible. Start w,z in [0,1] and p in
[0,1] or [0,2] respectively. Bisect all three coordinates
including common faces to depth 14 where necessary. Type 6
has 166,867 terminal boxes and type 7 has 41,161; neither
leaves any unresolved. This excludes exactly the six
nonmatching hull masks of the table.

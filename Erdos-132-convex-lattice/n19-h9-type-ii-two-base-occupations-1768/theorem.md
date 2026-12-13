# Type II: the two base junctions cannot both be occupied

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose there are six centers (hull vertices having a contact
with a nonvertex at the second-largest distance). Number these
clockwise B,P,E,F,A,Q from 0 to 5. Suppose the diameter graph
induced on the centers consists of BE,BF,PQ, i.e. Type II
(02 03 15). Then **QB and PE cannot both have their junctions
occupied by nonvertices**. In particular there are seven or
eight hull pairs at the second-largest distance.

This does not exclude Type II at seven or eight such pairs
without both occupations.

## Counting and contacts

Use [1750](../n19-h9-one-isolate-reversed-skew-leg-excluded-1750/theorem.md)
and [1754](../n19-h9-one-isolate-two-bases-force-vacancy-1754/theorem.md).
Normalize the diameter to one and take d>5/6 the second length,
p=1−d². A mark is a hull pair at d; e is the number of marks.
The seven low lengths (below d), followed by d, have consecutive
ratios at most two; thus the minimum m satisfies m≥d/128.

By 1750, 6≤e≤8, and e=6 forces both occupations. Suppose both
hold. The list of 1754 counts the entire occupied set, not just
a chosen subset, indexing each slot by its first center clockwise:
```
 e=6   1345:80
 e=7   135:5   145:4   1345:3
 e=8   none.
```
At e=6, full support gives the weak inequality of 1754, namely
```
 m ≥ m₀ = p/(√(1−d²/4)+√3 d/2).
```
We impose no such extra inequality at e=7, including its three
possibly unsupported labels. The actual junction of successive
clockwise centers C,H, writing f=|H−C|, is
```
 J(C,H)=(C+H)/2−R(H−C)√(d²−f²/4)/f
```
where R is a positive quarter-turn. These are distinct nonvertices,
each low to every nonsupport center, hull noncenter and all other
nonvertices, by the disk and contact facts in 1750.

**Pivot cut (38 labels at e=6).** In original letters a hull
noncenter W sees both A and N at diameter, N=F or Q. AN is
low and its junction is occupied. With f=AN, the distance from
W to this junction is
```
 √(1−f²/4)−√(d²−f²/4) < √(1−d²/4)−√3 d/2 = m₀.
```
Indeed the other possibility, the sum of the radicals, exceeds
one, and the difference strictly increases in f. This contradicts
the weak inequality.

**Ledger for all other labels.** The checker repeats the Type II
ledger from 1754. In the following table the substitution column
gives, in order, the original letters standing for chart letters
B,P,E,F,A,Q. For modes 0–3 also reflect the figure. The word lists
the selected hull vertices clockwise after any reflection; other
vertices may intervene. W,T are distinct hull noncenters when both
used. All unlisted hull pairs within the word are low. Slots in the
last column are required actual junctions, written in chart order.
```
mode  substitution   word       diameters      marks          slots
0–3   FPEBAQ         BEPWFQA    WA PQ BF FE    WQ PA WB (*)   FQ EP (**)
4     QBEPAF         BPWFEQA    WA PQ BF EP    WQ PA BW       QA AB BP
5     QBPEAF         BPWTEQA    WA PQ TA EB    WQ PA TB EA    QA AB BP
6     BPEFAQ         BWTPEFAQ   WF TA BE BF PQ WE WA TF PA    FA PE AQ QB
7     BPEFAQ         BWTPEFAQ   WF TA BE BF PQ WE WA TF TQ    FA PE AQ QB
8     BPEFAQ         BWTPEFAQ   WF TA BE BF PQ WE WA TQ PA    FA PE AQ QB

(*) Also FA in 2,3.      (**) Also QA in 0,2 or AB in 1,3.

                       pivotF pivotQ  0  1  2  3  4  5  6  7  8
 e=6                     36      2   22  0  6  0  5  2  2  2  3
 e=7                      0      0    5  3  2  2  0  0  0  0  0
```
See [replay.txt](replay.txt) for each assignment with e, original
center positions C, original diameter and mark sets D,M, original
occupied slots J, mode, original W and T positions. These are
necessary labels, not realizations. The cyclic order test sums
positive modular increments (negated direction for reflected
modes) and requires a single turn. The assignment checks the
entire induced pair status of the selected hull word.

## Charts

Write c(t)=√(1−t²/4) and
```
 C(V,t)=(1−t²/2)V−t c(t)R(V),
```
a clockwise turn through a unit-circle chord t; the inverse
turn has a plus sign. At any selected hull pivot the rays to
the other hull sites follow the cyclic order within an angle
less than π. All side choices below likewise use strict convexity.

### Modes 0–5

Each of these modes has diameters WA,PQ, marks WQ,PA and lows QA,WP.
Take W=(0,0), A=(1,0). Write u=QA, v=WP. The equal
diagonals and opposite equal legs force
```
 p=uv,    h=(u+v)/2,   L₁=√(1−h²),    D=(h,−L₁),
 Q=A−uD,    P=vD.
```
Indeed put N=Q−P. From |P−A|=|P+N| and |N|=|A|=1,
P is orthogonal to A+N. So is A−Q. The diagonals cross,
so A+N is nonzero. The bases WP and QA are codirected
by convex order. Now |A−(u+v)D|=1 gives h, the negative
ordinate follows from the side of WA, and |Q|²=1−uv.
The junction Z (when required) is
```
 z=√(d²−u²/4),     Z=J(Q,A)=vD/2+R(D)(p/2−v²/4)/(L₁+z).
```
Indeed the last coefficient equals L₁−z.

For a third positive low b specified in each mode put
```
 y=p/b,    k=(b+y)/2,   L₂=√(1−k²),    G=(k,L₂),
 w=√(d²−b²/4),         c(t)=√(1−t²/4).
```
Here y need not be low in modes 0–4.

**Modes 0–4.** Take b=AB. Since BW=d and B lies below WA,
B=A−bG. For an occupied AB use U=J(A,B)=A−bG/2+wR(G).
As BF=1, with t the unit-circle chord from BW to BF,
```
 F=B+C(−B/d,t),   FW²=(1−d)²+dt².
```
Since FW<d, we have 2d(1−t²/2)>1, so 0<t<1.

For modes 0–3 use Y=J(F,Q), U or Z according to the ledger
and X=J(E,P). Set q=BE, a low chord at F. Then
```
 E=F+C(B−F,q).
```
In modes 2–3 require FA² to overlap d², instead of using it as
low. In mode 4 use Z,U,Y=J(B,P). Here q=QE is low and
```
 E=P+C⁻¹(Q−P,q)
```
because P sees E before Q. In each case use low pairs within
the word and from each indicated junction to the nonsupport
sites and to the other indicated junctions.

**Mode 5.** Here TA=EB=1 and TB=EA=d. Set b=AB, so y=TE by the
same trapezoid calculation. Take t=WT, a low chord of
the unit circle about A, clockwise from AW to AT. Then
```
 T=(t²/2,t c(t)),   H=(1−t²/2)G−t c(t)R(G),
 B=A−bH,            E=T+yH.
```
In fact in coordinates based at T with TA pointing right,
B is below TA and E is above. Also B is below WA, so
H has positive ordinate. Set
```
 U=J(A,B)=T+yH/2+R(H)(y²/4−p/2)/(w+L₂),
 X=J(B,P).
```
The displayed coefficient is w−L₂. Use squared lows
WP,QA,AB,TE,WZ,TU,WT, every pair across
{T,B,E,U} and {W,Q,P,Z}, and X to W,T,A,Q,E,U,Z.

### Modes 6–8

Now choose W=(0,0), F=(1,0), u=FA, v=p/u, a=FE. Use
```
 h=(u+v)/2,   k=(a+p/a)/2,
 G=(h,√(1−h²)),    H=(k,−√(1−k²)),
 A=F−uG,      E=F−aH,     B=F−aH/2−R(H)c(a),
 U=J(F,A)=F−uG/2+R(G)√(d²−u²/4).
```
The first two positions follow from WA=WE=d with A below WF,
E above it. B lies below WF and is the right-hand unit intersection
for E,F. T is above WF. Use the low pairs among the sites selected
below, including junctions to nonsupports and each other.

For modes 6–7, WF=TA=1 and WA=TF=d imply T=vG by the
equal-diagonal calculation above, now with T above WF. In
particular v=WT is low. Add just one of P,Q:
```
 6   P=A+d C(T−A,r),   X=J(P,E);          omit Q,
 7   Q=T+d C(A−T,r),   X=J(A,Q), Y=J(Q,B); omit P.
```
These rotations are clockwise from AT to AP or TA to TQ,
respectively. PT in mode 6 or AQ in mode 7 has square
(1−d)²+dr² and is low, forcing 0<r<1.

In mode 8, TF<d; v need not be a measured length but
```
 2(F−A)·(T−W)=FW²+AT²−FT²−AW²>2p
```
gives v<WT<d. Set T=A+C(−A/d,r) as the turn from AW to
AT is clockwise. Now WT²=(1−d)²+dr² and again 0<r<1.
Set b=AQ, y=p/b=TP using TA=PQ=1 and TQ=PA=d.
Since P is left of TA,
```
 e₀=A−T,     g=(b+y)/2,     D=g e₀+√(1−g²) R(e₀),
 P=T+yD,     Q=A−bD.
```
Use X=J(P,E), Y=J(A,Q), Z=J(Q,B) as well as U.

## Exact elimination

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```

Intervals are closed with endpoints in units of 2^(−34).
Products widen to signed 128 bits; divisions use positive
outward reciprocals. Integer comparisons correct the root
estimate before adding an upper unit. Negative radicand
endpoints are clamped to zero, which cannot lose a true root.
A measured positive length may be clipped below at 1/256.
The bound p≤.31 rounded down holds since p<11/36. Direction
cosines are clipped at one where used. For squared lows use
the outward clip [max(1/65536,d²/16384), d²], adding the
lower bound m₀² in modes 4–8 only. Empty clips reject.

Use the seven-rank test of 1754. Start with the least upper
endpoint among the squared lows as an upper bound for the
first squared rank. Six times, replace this by the least of
four times the preceding bound, the upper bound for d² and
the upper ends of intervals starting strictly above the
preceding bound: each such interval needs a later rank.
The seventh bound must reach all lower ends and four times
it must reach the lower end of d². This argument does not
require that all seven ranks occur among the selected sites.

Bisect the three primary parameters (u,v,b in modes 0–5,
u,v,a otherwise) jointly through depth 17, retaining endpoints,
from [1/256,1] except v starts at zero in mode 8. At primary
depth i also try extensions by bisection as follows:
```
 modes   first variable   start i   depth    second at first terminals
 0–4          t              4       i+2     q from i≥7 through depth i
 5            t              3       i+1     —
 6–7          r              4       i+1     —
 8            r              3       i+1     b from i≥5 through depth i+1
```
The first variable runs over [0,1], except in mode 5 where
it is a measured low and starts at 1/256. The second variables
run over [1/256,1]. Newly dependent junctions may be delayed
until three splits of their variable (four for X in modes
0–3). Finding any surviving extension only permits further
primary splitting; rejection by extensions requires all
subintervals to fail. The nine modes exhaust 1,171,956 primary
leaves with none unresolved. This and the pivot cut exclude
every label under simultaneous occupation and therefore all
of Type II at e=6.

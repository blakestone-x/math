# Type I: the two base junctions cannot both be occupied

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose there are six centers: hull vertices having a contact
with a nonvertex at the second-largest length. Label the centers
clockwise B,P,E,F,Q,A from 0 through 5. Suppose the diameter
graph induced on the centers is exactly BE,BF,PQ (Type I,
02 03 14). Then **BP and FQ cannot both have their junctions
occupied by nonvertices**. In particular there are seven or
eight hull pairs at the second-largest length.

This is not an exclusion of Type I at seven or eight hull
pairs without the stated double occupation. It does not apply
to Type II, with A and Q interchanged.

## Reduction and ledger

Use the notation of [1754](../n19-h9-one-isolate-two-bases-force-vacancy-1754/theorem.md):
diameter one, second length d>5/6, shorter lengths called low,
p=1−d², m the minimum. Pairs of hull vertices at d are marks;
write e for their number. The [1743](../n19-h9-one-isolate-skew-marked-leg-excluded-1743/theorem.md)
ledger gives 6≤e≤8 and forces both occupations when e=6.
Indeed the PE junction is vacant, and occupation of EF
requires an unsupported nonvertex, so at least 10−e of
BP,FQ,QA,AB are occupied. The upper bound follows from
at least eight diameter endpoints and exclusion of ≥9 marks.

Assume both occupations. By 1754 the complete possible
sets J of occupied slots (indexed by the first center in
clockwise order) are 0345 at e=6 and 034 at e=7. There
is no e=8 row under this assumption. All nonvertices are
supported; the weak gap gives
```
 m ≥ m₀ = p/(√(1−d²/4)+√3 d/2).
```
The seven low lengths followed by d have consecutive ratios
at most two; hence m≥d/128. The occupied junction for
centers C,H in clockwise succession, with f=|H−C|, is
```
 J(C,H)=(C+H)/2−R(H−C)√(d²−f²/4)/f,
```
where R is positive quarter-turn. It is low to every
nonsupport center, every hull noncenter, and all other
nonvertices. This uses the same disk and contact arguments
as 1743. Distinct occupied slots have distinct occupants.

The checker regenerates precisely the Type I ledger of 1754
and assigns the following modes. W,T are hull noncenters,
distinct when both used. Words list the selected hull sites
in cyclic clockwise order; other sites may intervene.
```
 mode  e  sign  word       extra junctions besides QA   rows
  0    6   +    BPWEFQA          FQ,AB                    10
  0    6   −    BEPWFQA          FQ,AB                     5
  1    7   +    BPWEFQA          FQ,BP                     1
  2    6   +    BPWTEFQA         AB,BP                     2
  3    7   +    BPWEFQAT         BP,FQ                     3
```
The negative sign means reflect and replace the chart
letters B,P,E,F,Q,A by the respective original letters
Q,E,F,P,B,A. In particular FQ,AB,QA in that chart stand
for original PB,AQ,BA. The original 21 labels with their
mode assignments are in [the replay](replay.txt): e, C
(original six center positions), D and M (all diameter and
marked pairs in sorted digits), J (original slots), mode,
sign, original W and T indices. All assumptions on selected
hull pairs below are checked there by `masks.py`; other
hull data are not needed.

## Common trapezoid

Every mode has diameters WA,PQ, marks WQ,PA and lows QA,WP.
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
The common junction Z is
```
 z=√(d²−u²/4),     Z=J(Q,A)=vD/2+R(D)(p/2−v²/4)/(L₁+z).
```
Indeed the last coefficient equals L₁−z.

For a third positive low b specified in each mode put
```
 y=p/b,    k=(b+y)/2,   L₂=√(1−k²),    G=(k,L₂),
 w=√(d²−b²/4),         c(t)=√(1−t²/4).
```
Here y need not be low in modes 0 and 1.

## Modes 0 and 1: two marks at W

We have BF=1, BW=d. Set b=AB. Then B=A−bG, by BW=d
and B below WA. Use U=J(A,B) in mode 0 or J(B,P) in
mode 1. The clockwise angle from BW to BF at B has
chord t on the unit circle, so with r=1−t²/2,
```
 F=B(d−r)/d+R(B)t c(t)/d,   FW²=(1−d)²+dt².
```
The low FW gives 2dr>1, hence 0<t<1. Take Y=J(F,Q).
Besides WP,QA,AB use lows
```
 BP BQ UW ZW UQ ZB UZ    and UP for mode 0 or UA for mode 1,
 FQ FW FP FA FZ FU,      YB YP YW YA YZ YU.
```

**An extra gap.** In positive-sign rows, BE=BF=1, EA≤d
and the rays BE,BF,BA occur in that order inside an angle
below π. In the reflected rows, QE=QP=1, EF≤d, and the rays
QE,QP,QF occur in that order in the same sense. For two
unit rays from a common pivot separated by angle χ
and followed by a ray of length a at angle φ from the
second, χ+φ<π. The difference of the squared distances
from the last point to the first and second is
```
 2a(cos φ−cos(χ+φ)) ≥ 4a sin²(χ/2) ≥ a m²,
```
since sin(φ+χ/2)≥sin(χ/2). Thus we need
```
 FA²+b m₀² ≤ d²     (+),     or     FP²+FQ m₀² ≤ d²     (−).
```
Mode 0 permits either inequality; mode 1 requires the first.

## Mode 2: two diameter partners of A

Here TA=EB=1 and TB=EA=d. Set b=AB, so y=TE by the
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

## Mode 3: a second trapezoid on the other side

Here ET=EB=BF=1 and WT=EA=FT=d. Set b=AT, so y=WE
and E=yG, T=A−bG by the common calculation, reflected
across WA. Use t=BT. The rays ET,EB are unit and turn
clockwise, giving
```
 o=T−E,    H=o t/2+R(o)c(t),    B=T−tH.
```
Thus H is the unit vector from B to T. As F is left of
BT and BF=1, FT=d,
```
 k'=(t+p/t)/2,     F=B+k'H+√(1−k'²) R(H).
```
Take X=J(B,P), Y=J(F,Q). Use the lows
```
 WP QA AT WE WZ TZ EZ EQ EP TQ TP,
 BT BP BW BA BQ BZ FQ FW FP FA FE FZ,
 XW XT XA XQ XE XF XZ,   YW YT YA YP YE YB YZ YX.
```

## Exact replay

Use assertions, Python 3 and GCC C++20:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```

Use closed dyadic intervals in units of 2^(−34), with
widened products, outward quotients and integer-corrected
roots as in 1754. Restrict p≤.31 (rounding down is safe
since p<11/36). Clip direction cosines to at most one.
Clip squared lows to [max(m₀²,d²/16384,1/65536),d²].
Apply the 1754 squared-rank test: start with the minimum
upper endpoint, and six times take the least of d², four
times the previous bound, and all upper ends whose lower
ends exceed that bound. These intervals need a later rank.
The seventh bound must reach all lower ends and four times
it must reach d², using outward comparisons.

Modes 0 and 1 also use the completion test of 1743 at
terminal t intervals from primary depth eight. Greedily
choose seven disjoint closed low intervals by least upper
end, each starting strictly above the previous end. If
this fails make no further rejection. Otherwise each
contains exactly one squared low rank. Each of the seven
remaining nonvertices is low to W (a noncenter), Y, U, Z,
and low or at d from B,P,A,F,Q. Try every pair of rank
intervals i,j for its squared distances to W,Y. With
r=|Y| and e=Y/r, the two possible sites are
```
 H=e a ± R(e)√(i−a²),      a=(i−j+r²)/(2r).
```
Skip if r is not bounded away from zero. Discard negative
radicands and require the indicated remaining distance
compatibilities. If every compatible box has squared
diagonal strictly below the first rank's lower endpoint,
each holds at most one site, so fewer than seven boxes
reject. Overlap only weakens this test.

Bisect u,v,b jointly from [1/256,1] through depth 17.
From depth i≥4 in modes 0,1 also test t from [0,1] by
bisection through depth i+2. In modes 2,3 start testing
t from [1/256,1] at i≥3 through depth i+1. Add junctions
depending on t after three t splits. A surviving extension
permits further primary splitting. The four modes close
with 348,758 primary leaves, none unresolved. This
excludes every label under simultaneous occupation, hence
in particular the entire six-mark row of Type I.

# Two unit marks sharing an apex with three occupied junctions

In the nineteen-point exactly-nine-distance counterexample sector with
nine strict hull vertices and exactly two hull pairs at the second
length, the [full-mark reduction](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md)
leaves 112 labeled rows. **At most 86 survive.** Of the 33 rows
in which the marks meet, 26 are impossible by the obstruction below.

| Centers | Diameters | Before | Removed | After | Of these, shared |
|---|---|---:|---:|---:|---:|
| 9 | 04 05 16 27 38 | 24 | 6 | 18 | 1 |
| 8 | 04 15 26 37 | 40 | 8 | 32 | 4 |
| 8 | 04 15 26 37 38 | 24 | 6 | 18 | 1 |
| 8 | 04 15 26 37 48 | 24 | 6 | 18 | 1 |

These are necessary labels before identifying reflections, not
realizations. No relative rank of the inner diameter is assumed.

## The obstruction

Normalize the second length to 1, write D>1 for the diameter and call
the seven distances below 1 low. Every low length is at least 1/128
by the [factor-two lemma](../n19-h7-four-pair-final-full-flanks-1318/theorem.md):
every length other than D must occur more than nineteen times.

Take five distinct strictly convex hull vertices in cyclic order
B,P,U,F,Q up to reversal and three distinct inner sites X,Y,Z with
```
             PQ=BF=D,       BQ=UQ=1,
             BX=PX=QY=FY=PZ=UZ=1.
```
All eighteen remaining distances among the eight sites must be low.
We require also BP≤PU. In our application this choice is available
because both assignments of B,U give the stated incidences, with F
reselected as necessary.

Put
```
     a=BP, b=FQ, c=PU, p=D²−1, u=p/(ab), x=a/c.
```
Ptolemy in B,P,F,Q gives D²≤ab+PF<ab+1, so 0<u<1.
All of x,u,c,b are in (0,1].

## A strict asymmetry of a single mark

We first show **QX<FX and BY<PY**, without a width restriction or a
third-length hypothesis. Only B,P,F,Q and their two junctions X,Y
are used here. Use Q as origin and B as unit horizontal vector. Orient
so that P and F are above QB. Put
```
     i=(a−ub)/2,        A=(b−ua)/2,
     g=sqrt(1−i²),      k=sqrt(1−A²).
```
Then P=(1−ai,ag) and F=b(A,k), by the diameter equations.
Both i,A lie strictly between −1/2 and 1/2.

Write δ=asin(a/2)−asin(i), γ=asin(b/2)−asin(A), using principal
branches. Then
```
       X=(1−cos δ,sin δ),           Y=(cos γ,sin γ).
```
Indeed BP has angle acos(i) from BQ on the side containing P,
and BX must make angle acos(a/2) with BP. Taking the sum instead
of the difference would give separation between 120 and 240 degrees
from BQ, impossible since QX<1. The same argument at Q selects Y.

Set α=asin(A). Since |F|=b,
```
 FX²−QX² = b²−2b[sin α(1−cos δ)+cos α sin δ]
          = b[ua−2 sin(δ−α)].
```
At fixed a,u, the function asin(i)+asin(A) increases strictly
with b. Its derivative is (1/k−u/g)/2, positive because
```
 g²−u²k²=(1−u²)(1−((1+u²)a²−2uab)/4)>0.
```
At b=0 the function is asin(a/2)−asin(ua/2). Hence
δ−α<asin(ua/2); also δ−α>−π/2 since δ>0 and α<π/6.
This proves QX<FX. Interchanging B with Q, P with F, X with Y,
and a with b proves BY<PY. The strictness uses PF<1 via u<1.

## Four-parameter coordinates

Use the same orientation, now rotating the frame to Q=0, P=(D,0).
B is below QP and U,F above it by cyclic order. With J denoting a
counterclockwise quarter-turn, QF is obtained in direction from QB
by a positive angle less than π: ray QP lies between them at the
strict vertex Q. Write
```
    l(s)=sqrt(1−s²/4),   j=ub,    d=xj,   p=aj=cd.
```
For parameters (a,j) define
```
    L=l(a−j),   H=(a+j)/(2D),   K=L/D,    w=(2a−j)/(4(L+l(a))),
    e=(H,K),    X₀=e/2+w(K,−H).
```
Then B=P−ae, X=j X₀. Indeed QB=1 fixes H and H²+K²=1.
On the perpendicular bisector the two choices for X are
P−ae/2±l(a)(K,−H); the plus gives projection L+l(a)>1 on
(K,−H), contradicting QX<1. The minus gives the formula by
rationalizing L−l(a). With (c,d) replacing (a,j) and the vertical
coordinates reflected, define f,Z₀ in place of e,X₀. Thus U=P−cf,
Z=d Z₀. In each case the squared norm of the subscripted vector is
1/4+w² using that side's w.

Take i,A,g,k as before. The other sites are
```
    t=(b/2+A)/(k+l(b)),        M=(1+t²)/4,
    T=((l(b)+bt/2)/2) JB − (auM/2)B,
    Y₀=e−uT,       F₀=A B+k JB,
    Y=B+auT=P−aY₀,       F=bF₀.
```
Indeed k−l(b)=aut/2, hence sin γ=(au/2)(l(b)+bt/2) and
2(1−cos γ)=(au)²M by adding the squares of b/2−A and
k−l(b). The preceding expression for Y in the B frame now gives T.

## Low ranks and finite certificate

For clarity the entries used by the checker are listed here. Juxtaposed
point names on the left denote distances. The first block uses squares
divided by c²:
```
 BP: x²,    PU: 1,   BY: (xu)²M,   PY: x²|Y₀|²,
 BU: x²+1−2x e·f,    YU: x²|Y₀|²+1−2x Y₀·f.
```
The second uses squares divided by b²:
```
 QX: u²|X₀|²,   QZ: (xu)²|Z₀|²,   XZ: u²|X₀−xZ₀|²,
 FQ: 1,         FX: |F₀−uX₀|²,     FZ: |F₀−xuZ₀|².
```
The final block uses (1 minus the square) divided by bc:
```
 XU: u(x−2f·X₀),         BZ: xu(1−2x e·Z₀),
 YZ: xu(1−2x Y₀·Z₀),     XY: 2xu² T·X₀,
 PF: 2x(gk−Ai−u),        FU: −xu+2F₀·(xe−f).
```
For example |P−X|=|P−Z|=1 gives 2P·X=p+|X|² and the
analogous identity for Z. Subtracting XY² from BX² uses |Y|=|B|=1.
The PF formula follows directly in the B frame, and FU² is
D²−2F·(U−B).

Start with [0,1] for each variable x,u,c,b. Reject an absolute
squared interval outside [1/16384,1]. Order disjoint intervals
both on the absolute squared scale and within each normalized block,
reversing the third block. Add the two strict comparisons proved
above. A directed walk of seven strict comparisons is impossible
with only seven low lengths. The checker records predecessor sets
as bits, first taking all predecessors and then six further steps.
If unresolved, split each variable at the midpoint, keeping both
closed halves. Positive scales and strict inequalities concern
actual configurations even where a box has a limiting endpoint.

Integer interval endpoints are in units of 2^(-34), with signed
128-bit products, positive denominator intervals and square-root
seeds corrected by exact integer comparison. Depth ten suffices:
53,085 leaves fail the absolute bounds and 82,741 the strict order
test. None remains.

## Mask correspondence and replay

The Python script repeats the exact labeled candidate and full-pair
tests of the linked reduction. The nine-center case has every cyclic
junction except 45; the eight-center case has all cyclic junctions
on 0 through 7. A witness word lists B,P,U,F,Q in order. It checks
the two marks at Q, exact diameters on these five vertices, and
occupied junctions BP, QF, PU. These give X,Y,Z with precisely their
indicated two unit contacts, since no inner site has three. Inner
pairs are low. Each removed row has witnesses with the same P,Q and
both assignments of B,U, as printed; thus one has BP≤PU. No
orientation or order of the two additional singly supported inner
sites is required.

Run Python 3 and GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 fork.cpp -o fork
(python3 masks.py && ./fork) | diff -u receipt.txt -
```
The seven other shared rows are listed in the receipt. No exclusion
of these or of the 79 disjoint-mark rows is inferred here.

# A reversed pair of gap ranks and the equal-width exception

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and fourteen spokes, these
tests reduce the 487 necessary six-mark labels of
[1518](../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/theorem.md)
to 172. No realizability or complete exclusion is claimed.

## Incidence hypotheses

Use 1518's conventions: cyclic strict hull 0 through 8, eight
centers 0 through 7, and no spokes (unit pairs to nonvertices)
at 8. The normalized second length is one. A mark is a unit
pair within the hull. Ten nonvertices have six single supports
and four actual junctions with precisely the indicated supports.
Distances among nonvertices and to 8 from nonvertices are low
(below one). There are seven low lengths in [1/128,1), each
with successor at most twice as large. For diameter D,
p=D²−1 and minimum m, we have

    m ≥ w = sqrt(3/4+p)−sqrt(3/4).

Take hull letters B,P,E,F,Q,R clockwise after reflection as
needed. Use diameters BF,PQ,ER and marks BQ,PF,BE. Require
the junctions X at BP and H at EF. The only further high
pair allowed among the six is RF, subject to the table.
The extra K is another strict hull vertex.

| Mode | Test | RF | Additional diameter | Assigned |
|---|---|---|---|---:|
| 1 | low | low | none required | 248 |
| 2 | fullQ | 1 | QK, with K low to the other five | 46 |
| 3 | fullP | 1 | PK, with K low to the other five | 21 |

These are first-hit counts. No contact is required at Q,R,K,
and no base is assumed to be a side of the strict hull.

## A common diameter bound

The script requires one of two conditions on the entire
diameter graph G. Either gives p<.28. Otherwise D≥sqrt(1.28).
Order the unoriented diameter lines modulo π. Two disjoint
diameters whose endpoints have no other diameter between
them make line angle at least δ=2 acos(1/D)>.97: orient
their length-D vectors at their acute or right angle, then
their sum is the sum of two connecting vectors of lengths
at most one. If there is another diameter among the four
endpoints, at most one of the two connecting vectors can
have length D. Indeed disjoint diameters must cross, so
no other disjoint diameter pairing on the same four is
possible. Thus the angle is still at least
δ'=2 acos((1+1/D)/2)>.67. Here 1/D<.884,
cos(.485)>.884 and cos(.335)>.942 by the alternating
series through the sixth power. These line-angle bounds
also bound the corresponding cyclic gaps below.

* Four disjoint diameters inducing at most six: at most two
  of the four cyclic gaps among them can have an additional
  connecting diameter. Hence π≥2δ+2δ'>3.28.
* At least five diameters, maximum degree two and each edge
  meeting a leaf: the nontrivial components are single edges
  and two-edge paths, at least three components. Between
  components use δ. Within a path, the angle at the shared
  endpoint is at most π/3 by the diameter bound on the path
  ends, so the line angle is at least m/D≥w/D>.13. Indeed
  w/D increases with D, and at sqrt(1.28) one has w>.148,
  D<1.132. There are at least three cyclic gaps between
  components, hence π>3(.97)+2(.13)=3.17.

Both contradict π<22/7.

## Coordinates and the rank split

Write J for counterclockwise quarter-turn, l(x)=sqrt(1−x²/4),
a=BP, b=FQ, g=EF and r=BR. From the full pair BPFQ,
p=ab. Ptolemy in BEFR gives D²≤RF+gr, so t=p/g≤r<1.
In modes 2 and 3, BEFR is itself a full pair and r=t
(by the same parallel-base identity, not equality inferred
from Ptolemy alone). Put L=l(a−b). As in 1518 use

    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
    X=(a/2,−l(a)).

For the other junction use d=t/2, W=l(g−t) and

    v= (−(g/2+d) F + W JF)/(1+p),
    E=F+g v,       ρ=(g−d)/(l(g)+W),
    H=F+(g/2)v+l(g)Jv = −d(v+ρ Jv).

Indeed v is unit, with F·v=−g/2−d from BE=1; the sign is
fixed by the clockwise triangle BEF. As in 1518 both occupied
junctions are on the right of their clockwise center chords,
from the turn of the two outward disk normals. The final
form of H follows from F=−(g/2+d)v−W Jv and
W²−l(g)²=d(g−d).

The primary low lengths in order are

    BP FQ FX EF EP EQ EX HB HP HQ HX.

Here FX²=b²(1/4+u²) with u=(2a−b)/(4(L+l(a))) and
X−F=b(−1/2,u). Use FX<b and HB<t≤r since
|u|≤1/(2 sqrt(3)) and |ρ|≤1/sqrt(3). Also HB<HP
since HF=1 and HQ<1 imply H lies left of the common
perpendicular bisector of BP,FQ in these coordinates.

**Unequal widths.** The two gaps FX and HB are given by
the same strictly decreasing function of a and g respectively
at fixed p. For 0<z≤1, p/z≤1 put

    α(z)=asin(z/2)−asin((z−p/z)/2).

Then FX=2 sin(α(a)/2) and HB=2 sin(α(g)/2).
For FX subtract the angle XPB from FPB: the two rays
are on the same side of PB, with PX=PF=1 and cosines
a/2 and (a−b)/2. For HB use HEF and BEF similarly at E.
Writing y=p/z, the derivative is negative because

    (1+y/z)² l(z)² − l(z−y)² = 2y/z + y²/z² − zy > 0.

Thus a<g forces HB<FX, while g<a forces FX<HB.

**Equal widths.** When a=g there is a reflection exchanging
B,F and P,E. To verify the strict comparisons even near
symmetry, use a second frame with B=(0,0), F=(D,0).
Writing s=a+b and M=l(a), we have

    P=(as/2,aL)/D,   E=(D−Pₓ,Pᵧ),   Q=F−(bs/2,bL)/D,
    X=(as/4+ML,(aL−sM)/2)/D,       H=(D−Xₓ,Xᵧ).

The signs follow by order and the same junction rule.
Now EQ=s/D<1 implies a²+ab+b²<1 and

    EP=D−as/D > D−a > b.

Moreover, substitution in D²(1−a²−2H·(Q−P)) gives

    D²(HQ²−HP²)
       = (1−a²−ab−b²)(2LM+(a²−ab−2)/2) > 0,

since 2LM≥3/2 and a²−ab≥−1/4. Thus HP<HQ.
The checker tries all three alternatives on copies of the
primary order graph. Only failure of all three rejects; no
conditional edge is carried into the subsequent reconstruction.

## Remaining letters and finite-palette test

At B the clockwise fan puts BR after BE. From ER=D, BE=1
we obtain

    k=(r−p/r)/2,    R=r(k E−sqrt(1−k²) JE).

Append RB, RP, RF, RQ, RX, RH as low, except that RF is
checked against one and omitted from the low slots in the
two full modes. Use HB<RB as above. In a full mode write
(S,O)=(Q,P) or (P,Q) according to the table. Then

    K=S+(1−z²/2)(O−S)+z l(z) J(O−S),   −1≤z≤1,

since OK=D|z|<1. Append the seven low distances to every
other measured site except S. Both orientations are tried.

In mode 1 only, apply the finite-palette test of 1518 with
**two** measured nonvertices X,H and **six** hull vertices
B,P,E,F,Q,R. Greedily select strictly disjoint low squared
intervals by upper endpoints. Eight contradict the count.
If seven are found they cover all low squared lengths and
the first contains m². Try all 49 ordered pairs of squared
radii at X,H and both circle-intersection signs. With
c=XH, e=(H−X)/c and squared radii i,j, enclose

    Z=X+u₀ e ± sqrt(i−u₀²) Je,   u₀=(i−j+c²)/(2c).

Discard strictly negative radicands and require each of
the six hull distances to be possibly low or unit. If c
or the first low interval lacks a positive lower bound,
or any surviving placement box lacks a certified diagonal
below m, decline this test. Otherwise each surviving box
contains at most one site. At least **eight** boxes are
necessary for the eight remaining nonvertices.

## Reproduction

With Python 3.10+, GCC C++20 and assertions enabled, use
the input.txt of 1518 (its 928 labels) as follows:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/scan.py --open < input.txt > first.txt
    python3 -B scan.py < first.txt > actual.txt
    g++ -O3 -std=c++20 turn.cpp -o turn
    ./turn >>actual.txt
    diff -u receipt.txt actual.txt

The optional --ledger prints every assignment; --open
prints survivors and totals. The fields are profile,
diameters, vacancies, marks, test and word BPEFQR with
K appended for fullQ and fullP.

Use outward integer endpoints in units 2⁻³⁴, signed
128-bit products and corrected integer roots as in 1518.
Require the low intervals to meet [1/128,1] and the weak
lower bound w. Apply strict-order walks and the factor-two
rank filter of 1518. Slot meanings are fixed throughout
each extension, so comparison edges remain valid for
subintervals. Bisect a,b,g simultaneously in closed halves
of [1/128,1] through depth sixteen. From primary depth
i≥8 extend to R. In mode 1 bisect r from [1/128,1] through
depth i+1, retaining r≥t; try completion at terminal r
intervals from i≥13. In the full modes use r=t directly,
and from i≥10 bisect z through depth i+1. A possible
extension permits further primary subdivision, not rejection.

The numerical receipt lines give mode, open, bounds, chain
(including failed rank splits), rank-gap and extension leaf
counts, followed by completion rejections. Across 1,079,844
primary leaves none are open.

# Opposite flanks and lifts at a third center

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and fourteen spokes, the 115
necessary six-mark labels of
[1525](../n19-h9-eight-centers-fourteen-spokes-shared-pivot-subcases-1525/theorem.md)
reduce to 55. No realizability or complete exclusion is claimed.

## Setup

Use 1525's cyclic hull labels 0 through 8 and unit second
length. A mark is a unit hull pair. Centers 0 through 7
have spokes (unit contacts to nonvertices), while 8 has
none. The ten nonvertices consist of six singly supported
sites and four occupied junctions of successive centers,
each with exactly its two indicated supports. Distances
among nonvertices, or to any hull vertex outside their
supports, are low (below one). The seven low lengths are
in [1/128,1), each having a successor at most twice as
large. For diameter D, p=D²−1 and minimum m we have

    m ≥ sqrt(3/4+p)−sqrt(3/4).

All tests use clockwise B,P,F,Q up to reflection, with
diameters BF,PQ, marks BQ,PF, and junction X at BP.
Use 1525's full-pair frame. Write J for counterclockwise
quarter-turn, l(x)=sqrt(1−x²/4), a=BP, b=FQ and L=l(a−b).

    p=ab,   B=(0,0),   P=(a,0),
    F=((a+b)/2,−L),    Q=((a−b)/2,−L),
    X=(a/2,−l(a)),     FX²=b²(1/4+u²),   u=(2a−b)/(4(L+l(a))).

Thus FX<b. Write T(v,z)=(1−z²/2)v+z l(z) Jv for signed
rotation with unit chord |z| and turn at most π.
No base needs to be a strict hull side.

For the diameter graph G use these clips, tested on all
nine vertices, not inferred from the chosen word:

* Four disjoint diameters inducing exactly four: p≤43/250.
  Indeed as in [1522](../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/theorem.md),
  the four gaps in the directions modulo π are each at
  least δ=2 acos(1/D), giving p≤tan²(π/8)=3−2 sqrt(2)<.172.
* Four disjoint diameters inducing at most five: p<.21.
  At most one of those gaps may need the weaker
  δ'=2 acos((1+1/D)/2) from 1522. If D≥1.1 then
  δ>.858 and δ'>.60 since cos(.429)>10/11 and
  cos(.30)>21/22 by the alternating series through
  degree six. But 3(.858)+.60>π.
* Four disjoint diameters inducing at most six, or at least
  five edges with maximum degree two and each edge meeting
  a leaf: p<.28 by the two packing cases of 1522.

The scanner checks all high pairs of each six-letter word;
unlisted distances within it are low. Additional letters
are required to satisfy only the conditions stated.

## Two junctions at B: lift.cpp

Use clockwise A,B,P,K,F,Q and junction Z at AB, in addition
to X. Require AK=D. The following modes differ from the
spoke extensions of
[1518](../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/theorem.md):
neither uses a spoke at F,Q or K.

| Mode | Extra marks | Clip | Additional condition | Assigned |
|---|---|---|---|---:|
| 0, AP | AP,KQ | .28 | second partner V at A as below | 6 |
| 1, AF | AF | .21 | none | 6 |

Use 1518's primary formulas with A=g v, g=AB and
Z=A/2+l(g) Jv. In AP take z in [0,2], yielding

    v=(1−z²/2,−z l(z)),   g=a vₓ+sqrt(1−a² vᵧ²).

This is the clockwise BP to BA turn and the positive
root from AP=1. In AF take g itself as third parameter.
Since BA follows BF clockwise and AF=1,

    q=(p/g+g)/(2D),       v=(q F−sqrt(1−q²) JF)/D.

The eleven low entries are BP,FQ,FX,AB,AQ,AX,XZ,ZP,ZF,ZQ,
then AF in AP or AP in AF. Extend by

    K=A−D T(v,r),      −3/2≤r≤3/2.

Indeed AK=D, BK<1, so the angle BAK has positive cosine
and its unit chord is less than sqrt(2). Try both signs.
Append low lengths KB,KP,KF,KX,KZ and in AF also KQ.
In AP check KQ² against one and omit it as low. AP requires
a further strict hull vertex V with AV=D, low to K,P,F,Q.
Use

    V=A+T(K−A,y),      −1≤y≤1,

since KV=D|y|. Append the six lows to K,P,F,Q,X,Z; VB
is not tested.

## Outer pair: outer.cpp

Use clockwise B,P,E,F,Q,R with actual junctions H at EF
and K at QR, in addition to X. The letter K in this
section is a nonvertex. The following tests are independent
of the previous two.

| Mode | ER | EQ and RF | Clip | Extra vertex | Assigned |
|---|---|---|---|---|---:|
| 0 | one | both low | .172 | none | 36 |
| 1 | D | each low or one | .172 | U as below | 10 |
| 2 | one | one D, the other low | .28 | none | 2 |

For mode 1 require a further hull vertex U with SU=D at
one of S=F,Q,E,R. Require U low to the other five letters
except that UF is untested for S=E and UQ untested for
S=R. No spoke at U is needed.

Put Y=(a/2,−L+l(b)), only an auxiliary point, not a
site. With d=YH, e=YK use

    C(r)=l(b)l(r)−br/4,           S(r)=(b l(r)+r l(b))/2,
    H=Y−d(C(d),S(d)),             K=Y+e(C(e),−S(e)).

To see this, HQ<1 puts H strictly left of the midline
through Y on the unit circle at F. The arc there starts
at Y counterclockwise and has angle less than π. Rotate
Y−F by positive chord d. The Q circle uses the reflected
rule from KF<1. We may take d≤e by reflection exchanging
B,P and F,Q and E,R and H,K. Both options for the extra
diameter of mode 2, and all four attachments of mode 1,
are tested. The untested distance in mode 1 is exchanged
correctly by the same reflection.

Take the twelve low slots BP,FQ,FX,HQ,BH,PH,XH,KF,BK,
PK,XK,HK, with BH<PH and PK<BK by the midline. The code
uses the expansions from these coordinates, in particular
Yᵧ=−a(2b−a)/(4(L+l(b))). Recover E,R in succession by

    E=H+T(F−H,g),      g=EF,
    R=K+T(Q−K,−h),     h=QR.

These signs are the reverse turn from F to E and the
forward turn from Q to R at the corresponding junctions
in clockwise center order. Indeed the outward normals
at each junction turn clockwise by less than π, and
the directions to the centers are their negatives.

Append E's distances to B,P,F,Q,X,K and R's to B,P,F,Q,X,H.
Check ER against its indicated value. In mode 2 check the
specified diameter instead of counting that slot as low.
For the optional marks in mode 1, if the interval contains
one replace the slot by a duplicate BP; otherwise require
it low. The two child calls for each subdivided parameter
receive the **original** incoming graph, not comparisons
from the parameter being split. Thus a duplicate BP in a
coarser box cannot inject a stale order on a low distance
in a child. When moving on to R the E slots stay fixed.

For mode 1 with attachment S, write O=B,P,R,E respectively
for S=F,Q,E,R. Thus OS=D and

    U=S+T(O−S,z),       −1≤z≤1,

since OU=D|z|. Append the required low distances to the
other letters, and all three distances to X,H,K.

## Verification

Use Python 3.10+ and GCC C++20 with assertions enabled.
Regenerate the 115 labels from the input.txt of 1525:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-shared-pivot-subcases-1525/scan.py --open < input.txt > first.txt
    python3 -B scan.py < first.txt > actual.txt
    g++ -O3 -std=c++20 lift.cpp -o lift
    g++ -O3 -std=c++20 outer.cpp -o outer
    ./lift >> actual.txt
    ./outer >> actual.txt
    diff -u receipt.txt actual.txt

The label scan assigns the first applicable test. Use
--ledger for all labels or --open for survivors. Fields
are profile, diameters, vacancies, marks, test, and word
ABPKFQ (appending V in AP) or BPEFQR (appending U in
outer1).

Use the 1522 outward 2⁻³⁴ arithmetic with signed 128-bit
products and corrected roots. Require low intervals to
meet the low range and weak minimum bound. Use strict
seven-step walks and the factor-two rank filter of 1522.
All subdivisions are closed halves. A possible extension
allows further primary subdivision, never rejection.

* Lift: bisect a,b and the third parameter simultaneously
  through depth nineteen. Use [1/128,1] for a,b,g,
  [0,2] for z. From primary depth i≥7 try r through
  i+2; at terminal r intervals try completion from
  i≥12 and in AP also y through i+1 from i≥11.
* Outer: bisect a,b in [1/128,1] and d,e in [0,2]
  simultaneously through depth fourteen. From primary
  depth i≥8 try g,h in [1/128,1] successively through
  i+1 each. At terminal h intervals try completion from
  i≥11 and in mode 1 also z through i+1 from i≥10.

For completion, use the two-anchor test from 1522.
In lift the anchors X,Z leave eight other nonvertices,
and in outer the anchors H,K and third site X leave
seven. Greedily select strictly disjoint low squared
intervals by upper endpoint. Eight contradict the bound;
seven cover all low lengths squared, the first covering
m². Try all 49 ordered pairs of squared-radius intervals
from the anchors and both circle-intersection signs.
Require possible low or unit distance to all six hull
letters, and in outer low distance to X. If a positive
lower bound on the anchor separation or first low interval
is unavailable, or any surviving placement box lacks a
certified diagonal below m, decline the test. Otherwise
each box holds at most one point and at least eight or
seven surviving boxes respectively are needed.

The receipt gives mode, open, bound, chain, rank-gap and
failed-extension primary leaves, followed by completion
rejections. All five mode searches have zero open leaves.

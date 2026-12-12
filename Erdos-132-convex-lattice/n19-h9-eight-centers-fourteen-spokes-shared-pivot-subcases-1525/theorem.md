# Two occupied junctions at a common center

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and fourteen spokes, these
tests reduce the 172 necessary labels of
[1522](../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/theorem.md)
to 115. No realizability or complete exclusion is claimed.

## Conditions

Use the conventions of 1522. Normalize the second length
to one; a mark is a unit pair within the strict hull. The
hull vertices are 0 through 8 cyclically, with no unit
contacts to nonvertices at 8, and centers 0 through 7.
All ten nonvertices are supported, with four occupied
junctions of two consecutive centers and six single
contacts. Nonvertices are low (distance below one) to
each other and to hull vertices outside their indicated
supports. There are seven low lengths, each in [1/128,1)
with successor at most twice as large. For diameter D,
p=D²−1 and minimum m we have

    m ≥ w = sqrt(3/4+p)−sqrt(3/4).

The script requires the packing test of 1522 on the
diameter graph, giving p<.28. Namely require four disjoint
diameters inducing at most six, or at least five diameters
of maximum degree two with each edge meeting a leaf.

Search clockwise A,B,P,K,F,Q after reflection if needed.
Require successive centers A,B,P, junction Z at AB and X at
BP. Require diameters AK,BF,PQ and marks BQ,PF,BK.
The only additional high pair permitted on the six is a
mark KQ: it is absent in mode 0 (55 labels), present in
mode 1 (two labels). There is no requirement of a spoke
at K,F,Q. Neither AB nor BP needs to be a strict hull side.

## Circle reconstruction

Write J for counterclockwise quarter-turn, l(x)=sqrt(1−x²/4),
a=BP, b=FQ, h=XZ, g=AB and L=l(a−b). As in 1522 the
full pair BPFQ gives

    p=ab,   B=(0,0),   P=(a,0),
    F=((a+b)/2,−L),    Q=((a−b)/2,−L),    X=(a/2,−l(a)).

The short B arc runs clockwise from Z to X since its
neighboring arcs are A and P in that order. Thus

    c=l(a)l(h)−ah/4,   s=(a l(h)+h l(a))/2,
    Z=X+h(c,s).

Indeed rotate X about B counterclockwise by chord h. Set
u=(2a−b)/(4(L+l(a))), so X−F=b(−1/2,u). The primary low
lengths in order are BP,FQ,FX,XZ,PZ,FZ,QZ, with

    FX²=b²(1/4+u²),           PZ²=1−2ahc,
    FZ²=FX²+h²+bh(−c+2us),   QZ²=FX²+h²+bh(c+2us).

Use FX<b, FZ<QZ and h<QZ, since c≥1/2, 0≤s≤1 and
−1/(4 sqrt(3))≤u≤1/(2 sqrt(3)).

By Ptolemy in ABKF, D²≤g KF+AF·BK<g KF+1, so
t=p/g<KF<1. In particular g>p. Write M=l(g), N=l(g−t).
The junction Z is right of AB by the clockwise turn of
the two disk normals; since A,B are both unit from Z,

    A=g((g/2)Z−M JZ).

The B fan has BK before BA in clockwise order. By AK=D,
BK=1, the counterclockwise angle from BA to BK is
acos((g−t)/2), while that from BA to BZ is acos(g/2).
Their positive difference α is the angle from BZ to BK
counterclockwise. Hence

    K=C Z+S JZ,
    C=g(g−t)/4+MN,
    S=(gN−(g−t)M)/2=(t/2)(M+g(2g−t)/(4(M+N))),
    KZ²=t²(1/4+((2g−t)/(4(M+N)))²).

For the last expression use the difference of the unit
vectors (g/2,M) and ((g−t)/2,N). In particular KZ<t<KF.
Also h<KX and KZ<KX: on the unit B circle the turn from
X to K is the sum of the positive turns from X to Z
and Z to K, each below π/3 since h,KZ<1.

As in 1522, FX and KZ are given respectively at a and g
by the strictly decreasing function

    z ↦ 2 sin((asin(z/2)−asin((z−p/z)/2))/2).

This uses only 0<z≤1 and p/z≤1. Thus whenever the two
width intervals strictly separate, impose the reversed
strict comparison on the gaps. Append low slots
AB,KZ,KX,AP,AF,AQ,AX,KP,KF and in mode 0 also KQ.
In mode 1 require KQ² to meet one, omitting it as low.

## Exact replay

Use the first.txt from 1522 (487 labels) to regenerate
the 172 labels. With assertions enabled under Python 3.10+
and GCC C++20:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/scan.py --open < first.txt > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 pivot.cpp -o pivot
    ./pivot >> actual.txt
    diff -u receipt.txt actual.txt

The incidence replay takes the first applicable test for
each input. Use --ledger for all labels or --open for the
survivors. Fields are profile, diameters, vacancies, marks,
test and word ABPKFQ.

Apply the outward 2⁻³⁴ integer arithmetic of 1522, signed
128-bit products and corrected roots. Require the low range
and weak lower bound w. Use seven-step strict walks and
the factor-two rank propagation of 1522 with fixed slots
for inherited comparison edges. Bisect a,b,h simultaneously
in closed halves of [1/128,1] through depth seventeen.
From primary depth i≥5 extend on g, starting on [1/128,1]
with g≥p, through depth i+2. A possible extension allows
further primary subdivision, never rejection.

From i≥12 try the two-anchor completion of 1522 mode 1
at terminal g intervals. Here the anchors are X,Z and
the six hull vertices are A,B,P,K,F,Q. Seven disjoint
low squared intervals, if found greedily by upper endpoint,
cover all low squared lengths, including m² in the first.
Consider all 49 ordered choices of radius intervals at X,Z
and both circle-intersection signs. Require compatibility
with low or unit distances to all six hull letters. When
the positive denominator and first positive lower bound
are available and all surviving boxes have diagonal certified
below m, at least eight boxes must remain for the eight
other nonvertices. Otherwise decline this test.

The receipt lists mode, open, bounds, chain, rank-gap
and failed-extension primary leaves followed by completion
rejections. All 89,483 primary leaves are resolved.

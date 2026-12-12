# Two full pairs sharing a diameter: junction versus hull apex

**Theorem.** For the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and fourteen spokes, the 39
necessary six-mark labels of
[1531](../n19-h9-eight-centers-fourteen-spokes-alternating-path-subcases-1531/theorem.md)
reduce to 21. This is not a complete exclusion or a claim
that any residual label is realizable.

## Hypotheses

Use cyclic strict hull 0 to 8, centers 0 to 7 and no unit
contacts to nonvertices from vertex 8. Normalize the second
length to one and write D for diameter, p=D²−1, m for
minimum. Marks are unit hull pairs. Of the ten nonvertices,
six have one unit contact, four are junctions with exactly
the two indicated consecutive centers at unit distance.
All other distances involving a nonvertex are low (below
one). The seven low lengths are in [1/128,1), each with
a successor at most twice as large, and

    m ≥ sqrt(3/4+p)−sqrt(3/4).

For every assignment we check four disjoint diameters whose
eight endpoints induce only these four diameters. Thus
p≤.172 by the line-angle packing in
[1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md):
the four direction gaps modulo π are each at least
2 acos(1/D), hence p≤tan²(π/8).

Take B,P,K,F,Q,R clockwise after reflection if needed,
with precisely these high pairs among the six:

    BF=PQ=KR=D,          BQ=PF=KQ=PR=1.

Require an actual nonvertex junction X at BP. The three
tests add the following letters. Among all indicated
points, pairs not specified as high are required low.

* Mode 0 (eight labels): actual nonvertex junction Y at
  KF and another hull vertex W with FW=D.
* Mode 1 (six): Y is instead a seventh hull vertex after
  R before B, with KY=FY=1. Require actual nonvertex
  junction Z at RY and another hull vertex W with YW=D.
* Mode 2 (four): Y is a seventh hull vertex after R before
  B with FY=1 but KY low. Require actual nonvertex
  junction Z at RY.

In particular the two measured nonvertices are X,Y only
in mode 0. In both other modes they are X,Z, never X,Y.
The incidence scan verifies all listed hull conditions
and occupied junctions, without using the sterile hull
vertex as an extra nonvertex.

## The chain frame

Write J for counterclockwise quarter-turn,
l(z)=sqrt(1−z²/4) and T(v,z)=(1−z²/2)v+z l(z) Jv.
Set a=BP, b=FQ, g=PK, h=QR. Applying the full-pair
parallel-base identity of 1528 to BPFQ and PKQR gives
p=ab=gh. With L=l(a−b),

    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
    v=((g+h)(Q−P)/2+l(g−h) J(Q−P))/(1+p),
    K=P+g v,   R=Q−h v,    X=(a/2,−l(a)).

Indeed v is the unit PK direction: its scalar product
with Q−P is (g+h)/2 by KQ=1, and K lies left of PQ.
For all clockwise center pairs A,C here, use the junction

    j(A,C)=(A+C)/2−l(z) J(C−A)/z,     z=AC,

on the right, as the two outward unit disk normals in
center order turn clockwise by less than π (1531).
For u=(2a−b)/(4(L+l(a))), the eleven initial low slots
are a,b,g,h and the seven lengths below, entered squared:

    BK²=a²+g²+2ag vₓ,       FR²=b²+h²+2bh vₓ,
    BR²=1−p−2ah vₓ,         KF²=1−p−2bg vₓ,
    FX²=b²(1/4+u²),
    RX²=FX²+h²+bh(vₓ+2u vᵧ),
    KX²=1+g²+g(a vₓ+2l(a)vᵧ).

These follow by expansion using X−F=b(−1/2,u).
Also FX<b since |u|≤1/(2 sqrt(3)).

In modes 0 and 1, take Y=j(K,F). In mode 1 this is by
KY=FY=1 and the clockwise triangle K,F,Y, **not** a
claim that KF is an occupied junction. Append five low
distances from Y to B,P,Q,R,X. In mode 1 also set
Z=j(R,Y), adding its six low distances to B,P,K,F,Q,X.
Complete by

    mode 0: W=F+T(B−F,z),
    mode 1: W=Y+D T(K−Y,z),              −1≤z≤1.

In mode 0, BW=D|z|<1. In mode 1, KY=1, YW=D and KW<1
give cosine of KYW greater than D/2, so its unit chord
is below one. Both signs are included; append all seven
or eight low distances from W respectively.

In mode 2, use f=FR and

    Y=F+T(R−F,−z)/f,      0≤z≤3/2,
    Z=j(R,Y).

The clockwise triangle F,R,Y fixes the sign. Since
FY=1 and RY<1, the cosine at F exceeds f/2, giving a
unit chord below sqrt(2). Append six low distances from
Y to B,P,K,Q,R,X, then six from Z to B,P,K,F,Q,X.

## Verification

Use Python 3.10+ and GCC C++20 with assertions enabled.
From the 55-label input.txt of 1531:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-alternating-path-subcases-1531/scan.py --open < input.txt > first.txt
    python3 -B scan.py < first.txt > actual.txt
    g++ -O3 -std=c++20 chain.cpp -o chain
    ./chain >>actual.txt
    diff -u receipt.txt actual.txt

The scanner assigns the first applicable test. Use
--ledger to print every assignment or --open for survivors.
Fields are profile, diameters, vacancies, marks, test and
word BPKFQR, appending W in mode 0, YW in mode 1 or Y
in mode 2.

The verifier uses the outward 2⁻³⁴ arithmetic of 1531
with signed 128-bit products and corrected integer roots.
Clip h and square-root lengths used as denominators to
[1/128,1]; the second junction coordinate calculation
and palette placements may clip to [−2,2] coordinatewise
since B is the origin and D<2. Check low bounds, strict
order walks and factor-two rank gaps as in 1531.

Simultaneously bisect a,b,g from [1/128,1] through depth
20. At primary depth i≥8 (i≥10 in mode 1), try the
additional turn z by bisection through depth i (i+1 in
mode 2). All halves are closed. Children of a z interval
receive the original graph before extension. Failure of
all z children excludes a primary box; otherwise continue
primary subdivision.

At terminal extension intervals use the two-nonvertex
palette check of 1531 with X and the other actual
nonvertex as anchors. Greedily select strictly disjoint
low squared intervals by upper endpoint. Eight contradict
the palette. Seven cover it, the first covering m². Try
all 49 ordered pairs of squared radii from these intervals
and both circle-intersection signs. Require a possible
low or unit distance to each of B,P,K,F,Q,R. Decline the
check for fewer than seven intervals, missing positive
first lower bound, anchor separation lower bound below
1/256, or a surviving placement box whose diagonal is
not certified below m. Otherwise each surviving box
holds at most one point, so at least eight are necessary.

The receipt gives mode, open, bound, chain, rank-gap
and failed-extension primary leaves. All open counts
are zero.

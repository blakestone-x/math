# Alternating turns on a six-vertex diameter path

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting for Erdős–Pach #132 with nine strict
hull vertices, eight centers and fourteen spokes, the
three configurations below are impossible. They remove sixteen of
the 55 necessary labels of
[1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md), leaving 39 unexcluded by
this test. There is no assertion that they are realizable.

## Local hypotheses

Keep the preceding labeling and normalization: 0 through
8 around the strict hull, centers 0 through 7, second
length one. A mark is a unit hull pair. In particular,
there are ten nonvertices, any two at distance below
one (low). Their only nonlow distances to the hull are
unit supports. An occupied junction has precisely its two
specified supports, successive centers in cyclic order.
There are seven low distances, each in [1/128,1) with
successor at most twice as large. The weak lower bound
on the minimum m and broad diameter bound from
[1518](../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/theorem.md)
give

    m ≥ sqrt(D²−1/4)−sqrt(3/4),    1<D²<1.335.

Use **local** indices and seven strict hull vertices. In
each case the diameters among them are precisely the path
V0,V1,V2,V3,V4,V5. Require marks V0V3,V1V4,V2V5 and
exactly the additional marks shown. Digits denote local
indices. The order is clockwise after reflection if needed.
The last pair of columns specifies actual occupied junctions.

| Mode | Order | Additional marks | X | Y |
|---|---|---|---|---|
| 0 | 0753142 | 47 | 07 | 73 |
| 1 | 0753142 | 47,17 | 07 | 73 |
| 2 | 0531742 | 07,57 | 17 | 74 |

No other junction is required. Local index 6 is deliberately
unused; no diameter at V7 is needed for the argument. Modes
0,1,2 account for 2,2,12 labels respectively.

## The turns repeat

Let eᵢ=(−1)ⁱ(Vᵢ₊₁−Vᵢ)/D for i=0,...,4. Each successive
turn from eᵢ to eᵢ₊₁ is counterclockwise. Indeed in the
clockwise radial fan at Vᵢ₊₁, Vᵢ₊₂ precedes Vᵢ for each
i=0,...,3 by the given cyclic order. Both vectors to these
neighbors are rescaled by the same signed factor to obtain
the corresponding e vectors. Each turn lies in (0,π/3)
because the opposite two-step chord is low.

For successive turns u,v the squared three-step chord
divided by D² is

    f(u,v)=3−2 cos u−2 cos v+2 cos(u+v).

This is symmetric and strictly decreasing in each variable
on that square. Indeed sin(u+v)>sin u since 2u+v<π,
and similarly with u,v exchanged. All three three-step
chords are one. Comparing consecutive f values therefore
forces the turns to be α,β,α,β. In particular there is
no extra sign or unequal-root branch.

## Coordinates and the lift

Put a=2 sin(α/2), b=2 sin(β/2), use J for counterclockwise
quarter-turn and l(x)=sqrt(1−x²/4). The half-angle identity
gives

    f(α,β)=1−2ab(l(a)l(b)−ab/4),     D=1/sqrt(f(α,β)).

Use the positive rotations T(v,x)=(1−x²/2)v+x l(x) Jv
and R(v)=T(T(v,a),b). With V0 at the origin and e₀=(1,0),
the signed edge sums give

    V1=(D,0),        V2=Da(a/2,−l(a)),
    u=Db T((−b/2,l(b)),a),      V3=V1+u,
    V4=V2+R(V2),                V5=V3+R(u).

Indeed V2=D(e₀−e₁), u=D(e₂−e₁), and R advances the
direction index by two. For r=|B−A| write

    j(A,B)=(A+B)/2−l(r) J(B−A)/r.

This selects the unit circle intersection right of AB.
At each specified junction the outward disk normals turn
clockwise by less than π, selecting exactly this side of
the directed center pair in the table. Consecutive centers
need not be consecutive hull vertices.

* Mode 2: by clockwise order, V7 lies right of V0V5. Thus
  V7=j(V0,V5), X=j(V1,V7), Y=j(V7,V4).
* Modes 0 and 1: let r=V1V7 be low or one respectively.
  Put v=V4−V1. The clockwise fan at V4 contains V7 before
  V1, so turn V1−V4 counterclockwise by chord r to get
  V7−V4. Hence V7=V1+(r²/2)v−r l(r) Jv. Use X=j(V0,V7)
  and Y=j(V7,V3).

Code indices 8 and 9 denote X and Y. All base lengths used
in j are low, so their intervals are restricted to [1/128,1].
Reconstructed coordinates may be clipped to [−2,2] since
the origin is a site and the diameter is less than two.

## Certificate and replay

Use all low distances among the nine measured points:
omit from the 36 pairs only the five diameters, four
or five marks and four junction supports. This leaves
23 slots in mode 0 and 22 in each other mode. Apply the
range, weak lower bound, seven-step strict-order walk and
factor-two rank filters of [1522](../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/theorem.md).
Bisect the primary square [0,1]² of a,b in closed halves
on both axes, to depth 12 in modes 0,1 and depth 22 in
mode 2. Require f to meet [1000/1335,1]. Use the path-only
range tests before reconstruction. In modes 0,1 from
primary depth i≥5 lift to V7 as above: in mode 0 bisect r
from [1/128,1] through depth i; in mode 1 try r=1 directly.
A possible lift permits further primary subdivision. The
factor-two filter in these modes is needed only at terminal
lift intervals.

In mode 2 apply the two-anchor finite-palette test of 1522
from depth thirteen with anchors X,Y and **seven** hull
letters. Specifically, seven disjoint low squared intervals, if found by the greedy
upper-endpoint scan, cover all low squared values with m²
in the first. Eight contradict the count. Try all 49 ordered
pairs of squared-radius intervals at X,Y and both circle
intersections:

    c=XY, e=(Y−X)/c, h=(r−s+c²)/(2c),
    W=X+h e ± sqrt(r−h²) Je.

Require the radicand not strictly negative and all seven
hull distances possibly low or unit. If the first interval
or c has no positive lower bound or a surviving box is not
certified to have diagonal below m, make no rejection.
Otherwise each surviving box contains at most one site;
at least eight are needed for the other eight nonvertices.

Run with assertions enabled, Python 3.10+ and GCC C++20:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/scan.py --open < first.txt > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 path.cpp -o path
    ./path >> actual.txt
    diff -u receipt.txt actual.txt

Use first.txt as in 1528. The scanner takes --ledger for
all labels and --open for survivors. Witness words list
V0,...,V5,V7 in that order. The search uses the outward
2⁻³⁴ integer arithmetic, signed 128-bit products and corrected
roots of 1522. The numerical lines give mode, open, bounds,
chain, rank-gap, then failed lift (modes 0,1) or completion
(mode 2) leaf counts. All three modes have zero open leaves.

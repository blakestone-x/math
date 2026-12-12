# A seventh hull letter and a unit anchor on two full pairs

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and thirteen spokes, the 47
necessary labels of
[1562](../n19-h9-eight-centers-thirteen-spokes-equilateral-subcases-1562/theorem.md)
reduce to **14**, with eight of profile 000, two of profile
052 and four of profile 111. No claim of realizability or
of an exclusion of the whole thirteen-spoke row is made.

## Incidence conditions

Keep the labeling 0,…,8 cyclically, centers 0,…,7, and
second length one. A spoke is a unit pair from a center to
a nonvertex; vertex 8 has none. There are seven marks (unit
pairs on the hull). Three nonvertices are junctions with
precisely their two indicated successive center supports;
seven others have one support each. Other pairs involving
a nonvertex are low (below one). The seven low lengths
are in [1/128,1), each having a successor at most twice
as large. With diameter D, p=D²−1 and minimum m,

    m ≥ p/(sqrt(3/4+p)+sqrt(3/4)).

For every test check the packing condition of
[1522](../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/theorem.md):
four disjoint diameters inducing at most six edges, or
at least five diameters with maximum degree two and each
meeting a leaf. Hence p<.28.

Take B,P,K,F,Q,R in clockwise order after reflection, with

    BF=PQ=KR=D,      BQ=PF=PR=KQ=1.

Require the actual nonvertex junction X at BP. A seventh
hull vertex Y has two high distances to A,E, where (A,E)
is (K,F) in mode 0 or (R,B) in mode 1. Require the triple
A,E,Y clockwise. Define sign σ by

    σ=−1: AY=1, EY=D;   σ=0: AY=EY=1;   σ=1: AY=D, EY=1.

All unlisted hull pairs among these seven letters are low.
Call a letter available if it is a center with no occupied
junction joining it to any other of the seven. Any spoke
at that center is thus unshared **within the seven**.

* For σ=−1 no further condition is needed. For σ=1
  require K or F available.
* For σ=0 require an eighth hull vertex W, with WY=D.
  In mode 0 use C=R; in mode 1 use C=K or F. Require
  C,Y,W clockwise for C=K or R and counterclockwise for
  C=F. Set ε=1 for CW=D, ε=0 for CW=1. For C=F require
  ε=1. W is low to the remaining five hull letters.
  * For ε=1 require one of K,F,Q available, still among
    just the seven letters.
  * For ε=0 let (L,H)=(P,K) in mode 0 and (Q,R) in mode 1.
    The ninth hull vertex Z has ZL=ZH=D and is low to all
    the other six hull vertices. Require L,H,Z clockwise.

The scan checks exact high lists, order, supports and
the indicated further conditions. The nine tests are
indexed by mode, σ, C-index and ε, with indices 2,3,5
for K,F,R respectively. Use 2,0 as unused placeholders
in the last two fields for σ≠0. The six-letter setup
does not assume that every letter is a center. No base
is required to be a strict hull side.

## Coordinates

Write J for counterclockwise quarter-turn, l(z)=sqrt(1−z²/4)
and T(v,z)=(1−z²/2)v+z l(z) Jv. Use the chain frame of
[1534](../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/theorem.md).
With a=BP, b=FQ, g=PK, h=QR one has p=ab=gh from the
two full pairs. For L₀=l(a−b),

    B=(0,0), P=(a,0), F=((a+b)/2,−L₀), Q=((a−b)/2,−L₀),
    X=(a/2,−l(a)),
    v=((g+h)(Q−P)/2+l(g−h) J(Q−P))/(1+p),
    K=P+g v,    R=Q−h v.

Indeed K lies left of PQ and v·(Q−P)=(g+h)/2. X is on
the right of BP from the clockwise turn of the disk normals
at a junction. For u=(2a−b)/(4(L₀+l(a))) use the eleven
initial low lengths a,b,g,h and the seven below, squared:

    BK²=a²+g²+2ag vₓ,       FR²=b²+h²+2bh vₓ,
    BR²=1−p−2ah vₓ,         KF²=1−p−2bg vₓ,
    FX²=b²(1/4+u²),
    RX²=FX²+h²+bh(vₓ+2u vᵧ),
    KX²=1+g²+g(a vₓ+2l(a)vᵧ).

Here X−F=b(−1/2,u). In particular FX<b as
|u|≤1/(2 sqrt(3)).

For r=AE use

    y=(r+σp/r)/2,     z=AY²−y²,
    Y=A+(y(E−A)−sqrt(z) J(E−A))/r.

These follow by subtracting squared distances and the
clockwise triple. Add low distances to X and the four
letters other than A,E. If σ=0, put k=CY and compute

    t=(k−(1−ε)p/k)/2,     d=1+εp−t²,
    W=C+(t(Y−C)+s sqrt(d) J(Y−C))/k,

where s=1 if C=F, −1 otherwise. This is the analogous
construction with WY=D. Add WX and the other five lows.
For ε=0, putting q=LH (g or h as appropriate), compute

    Z=(L+H)/2−sqrt(1+p−q²/4) J(H−L)/q.

This is the intersection right of LH; add ZX and the
other six lows, including ZW.

When availability is required, try every allowed letter
S, whether or not itself available. At least one must
work. Use a spoke to U, and diameter partner O=R,B,P for
S=K,F,Q respectively. Take

    U=S+T(O−S,x)/D,    −1≤x≤1,

since OU²=(D−1)²+D x²<1 for the unshared spoke. U differs
from X, since X has exactly the two supports B,P. Include
UX and the six low distances to the seven-letter list
excluding S. No distance UW is tested.

## Completion with a unit anchor

Before adding W,Z or U, select disjoint low squared-length
intervals greedily by increasing upper endpoint. Eight
already contradict the palette. Decline the completion
test with fewer than seven or a nonpositive first lower
bound. With seven, all low squared lengths must lie in
their union, the first interval containing m². Check that
each measured low interval can meet the union.

Use X and B as anchors, distance **one**. For each of the
nine other nonvertices V, the squared radius r=XV² has
seven interval choices and t=BV² has **eight**, allowing
also one. Try both signs in

    d=(r−t+1)/2,
    V=X+d(B−X) ± sqrt(r−d²) J(B−X).

Require that squared distances to P,K,F,Q,R,Y can be
low or one. Decline if any viable box lacks a certified
diagonal strictly below m. Otherwise each viable box
holds at most one point, so at least nine are necessary.
Counting overlapping boxes separately is safe.

## Reproduction

With Python 3.10+, GCC C++20 and assertions enabled, from
the 164-label input.txt used in 1562:

    python3 -B ../n19-h9-eight-centers-thirteen-spokes-equilateral-subcases-1562/scan.py --open < input.txt > first.txt
    python3 -B scan.py < first.txt > actual.txt
    g++ -O3 -std=c++20 apex.cpp -o apex
    ./apex >> actual.txt
    diff -u receipt.txt actual.txt

The optional --ledger prints assignments and --open just
the residual labels plus totals. As in 1562 read diameters,
occupied pairs and marks in digit pairs after the profile.
Witness words give BPKFQRY, appending W and Z when used.

Use the outward 2⁻³⁴ integer intervals, corrected roots,
strict-order walks and factor-two rank gaps of 1534. Bisect
a,b,g from [1/128,1] through depth 21 in closed halves.
Clip h=p/g, r and k to [1/128,1] before using them as
denominators. Enforce the low and weak bounds. Coordinates
can be clipped to [−2,2] as B is the origin and D<2.
Negative upper radicands reject; include zero on a crossing.
From depth 14 try the unit-anchor completion; from depth
13 use any required spoke extension, bisecting x in closed
halves through depth 14. Spoke children receive the original
pre-extension comparison data; only failure for all choices
rejects. Numerical rows give mode, σ, C-index, ε and counts
of open, bound, strict-order, rank-gap, and completion or
failed-spoke primary leaves. Every open count is zero.

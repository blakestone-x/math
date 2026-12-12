# Eight centers exclude thirteen spokes at nine hull vertices

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices and eight centers, there cannot be thirteen
spokes. In particular, with at least six marks there are
at most twelve spokes, by
[1535](../n19-h9-eight-centers-fourteen-spokes-excluded-1535/theorem.md).
This does not exclude lower spoke counts.

## Scope and input

Normalize the second length to one. A mark is a unit hull
pair, a spoke a unit pair from a hull vertex to a nonvertex.
Label the strict hull 0,…,8 cyclically with 0,…,7 the centers
(vertices supplying spokes). Suppose there are thirteen
spokes.

* [1558](../n19-h9-eight-centers-thirteen-spokes-full-support-required-1558/theorem.md)
  excludes the last unsupported cases, so all ten
  nonvertices are supported. Three are junctions of two
  successive center arcs and seven have one support each.
  All other distances involving a nonvertex are low (below
  one). Each occupied pair gives precisely the two
  indicated supports.
* Use [1560](../n19-h9-eight-centers-thirteen-spokes-seven-hull-marks-1560/theorem.md):
  the full-support weak gap holds and there are exactly
  seven marks, with 164 necessary labels. The seven low
  lengths are in [1/128,1) and each has a successor at
  most twice as large, including the step to one. For
  diameter D, minimum m, p=D²−1,

      p<.335,    m ≥ p/(sqrt(3/4+p)+sqrt(3/4)).

* [1562](../n19-h9-eight-centers-thirteen-spokes-equilateral-subcases-1562/theorem.md)
  and [1564](../n19-h9-eight-centers-thirteen-spokes-apex-chain-1564/theorem.md)
  leave 47 then 14 labels. We use all fourteen, without
  adding the sterile vertex 8 to any occupied pair.

In both computations write J for counterclockwise
quarter-turn, l(z)=sqrt(1−z²/4), and

    T(v,z)=(1−z²/2)v+z l(z) Jv.

This rotates through signed half-angle sine z/2. For
a center pair A,C clockwise with real junction, use

    j(A,C)=(A+C)/2−l(r) J(C−A)/r,      r=AC.

As in 1564 this is the unit circle intersection right of
AC, selected by the clockwise turn through less than π
between the outward normals at the junction.

## Path: two labels

Take the original hull labels clockwise. The full high
lists and occupied pairs are

    diameters   04 05 15 26 27 37 38 48
    marks       03 14 28 36 47 58, plus 16 or 25
    junctions   07 12 56.

Use path0 for extra 16, path1 for extra 25. Traverse the
diameters in path order

    V₀,…,V₈ = 1,5,0,4,8,3,7,2,6.

All six three-step chords along this path are unit. Each
signed vector eᵢ=(−1)ⁱ(Vᵢ₊₁−Vᵢ) has length D and turns
counterclockwise to eᵢ₊₁ through an angle in (0,π/3).
Indeed the path advances four hull labels each time; at
the middle vertex the next vertex precedes the previous
one in the clockwise fan. The two rays to the previous
and next vertices have the same common sign adjustment
to give the consecutive e vectors. The opposite chord
is shorter than D.

As in the local turn argument of
[1531](../n19-h9-eight-centers-fourteen-spokes-alternating-path-subcases-1531/theorem.md),
the squared three-step chord divided by D² for turns
u,v equals

    3−2 cos u−2 cos v+2 cos(u+v).

It is symmetric and strictly decreasing in each variable:
sin(u+v)>sin u since 2u+v<π, and similarly with the
roles exchanged. Thus the turns alternate α,β,α,β,α,β,α.
Set a=2 sin(α/2), b=2 sin(β/2). By the same identity,

    f=1−2ab(l(a)l(b)−ab/4),      D=1/sqrt(f).

Start at V₀=(0,0), e₀=(D,0). Add (−1)ⁱeᵢ for each path
step and replace eᵢ by T(eᵢ,a) for even i, T(eᵢ,b)
for odd i. Using hull labels for the arguments, add
j(7,0), j(1,2), j(5,6); the first crosses the gap
containing vertex 8. Require the extra marked squared
length to contain one. The remaining 45 pairs after
omitting eight diameters, seven marks and six supports
from the 66 pairs must all be low. Eight strictly disjoint
low intervals contradict the palette.

## Chain: twelve labels

Choose clockwise order by reflection as needed. The
seven-letter word is B,P,K,Y,F,Q,R. Require junctions
X at BP and U at YF. Among B,P,K,F,Q,R the full high
list is

    BF=PQ=KR=D,      BQ=PF=PR=KQ=1.

* **Chain0 (eight).** YR=1; all other distances from
  Y to the six are low.
* **Chain1 (four).** Append an eighth hull vertex A
  after R before B. Require AK=AF=1, AY=D, and the
  additional junction W at KY. All other hull pairs on
  the word are low unless already specified.

Check in each label that four disjoint diameters induce
only those four among their endpoints. As in
[1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md),
the four direction gaps modulo π are at least
2 acos(1/D), giving p≤tan²(π/8)<.172.

Use the six-letter frame of 1564, **not** the additional
letter assumptions there. For a=BP, b=FQ, g=PK, h=QR,
p=ab=gh by the parallel-base identity. Put L=l(a−b),

    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
    X=(a/2,−l(a)),
    v=((g+h)(Q−P)/2+l(g−h) J(Q−P))/(1+p),
    K=P+g v,    R=Q−h v.

Start with the same eleven low slots a,b,g,h and

    BK FR BR KF FX RX KX.

Use 1564's squared expressions and FX<b. In chain1,
A=j(K,F) by AK=AF=1 and the clockwise triangle K,F,A;
this uses the circle formula only, **not** an assertion
of an occupied KF junction. Add the five lows from A to
B,P,Q,R,X.

Now extend by

    chain0: Y=R+T(F−R,z)/FR,
    chain1: Y=A+D T(K−A,z).

In chain0 the angle FRY has positive cosine since RY=1
and FY<1. Its unsigned unit chord is therefore below
sqrt(2). In chain1 KY²=(D−1)²+D z²<1. In both use
−3/2≤z≤3/2, allowing either sign. Add all low distances
from Y to the earlier points, omitting RY or AY respectively.
Set U=j(Y,F) and in chain1 W=j(K,Y). Append the low
distances from each to the earlier points, omitting its
two supports. This includes UW in chain1. The source
variable T inside extra is the point Y, not the rotation
function turn.

### Completion test

At terminal extension intervals use the two-anchor
completion of [1534](../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/theorem.md) as in 1562. With seven strictly disjoint
squared low intervals the first contains m² and their
union covers the palette. If fewer are found decline.
Use X and U as anchors; each other nonvertex has low
distances to both. Try all 49 squared-radius pairs from
these intervals with both circle-intersection signs.
Require a possible low or unit distance to each of
B,P,K,F,Q,R. Decline without a positive first lower
bound, with an XU lower bound below 1/256 or if any
viable box lacks a certified diagonal below m. Otherwise
at least eight boxes are necessary for the eight other
nonvertices, including W in chain1. Overlapping boxes
may overcount, which is safe.

## Replay

From the 47-label input first.txt used by 1564, with Python
3.10+ and GCC C++20 and assertions enabled:

    python3 -B ../n19-h9-eight-centers-thirteen-spokes-apex-chain-1564/scan.py --open < first.txt > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 path.cpp -o path
    ./path >> actual.txt
    g++ -O3 -std=c++20 chain.cpp -o chain
    ./chain >> actual.txt
    diff -u receipt.txt actual.txt

The scan prints the 14 assignments: profile, diameters,
occupied pairs, marks, test, and path or chain word.
All numbers representing edges are read in digit pairs.
Exact outward arithmetic uses integer units of 2⁻³⁴,
signed 128-bit products and corrected roots as in 1564.
Clip low denominators to [1/128,1]; point and direction
coordinates may be clipped to [−2,2] since D<2. Sort
intervals by upper endpoint for the greedy disjoint
selection, requiring strict separation.

For path, bisect a,b in [0,1] through depth 18, using
1000/1335≤f≤1. The counts give open, initial rejection,
extra mark mismatch, low bound and disjoint palette
leaves. For chain, bisect a,b,g in [1/128,1] through
depth 16. Use 1564's weak and low bounds, strict-order
walks and factor-two rank gaps. From primary depth i≥8
try z to depth i+2, restarting each chord child from
the original primary comparison data. Only failure for
all chords rejects. Counts give open, bounds, strict
order, rank-gap and failed-extension primary leaves.
All subdivisions use closed halves and all four open
counts are zero.

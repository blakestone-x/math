# Two adjacent junctions and an extra mark: 928 labels reduce to 487

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and fourteen spokes, the tests here
leave 487 of the 928 necessary six-mark labels of
[1515](../n19-h9-eight-centers-fourteen-spokes-exactly-six-marks-1515/theorem.md).
The remaining labels are not asserted realizable. The tests
require the specified contacts in addition to the extra mark;
they do **not** eliminate a mark in isolation.

## Hypotheses and assignments

Label the strict hull 0 through 8 in cyclic order. Normalize
the second-largest length to one. The centers 0 through 7
have spokes (unit pairs to nonvertices); 8 has none.
Marks are unit pairs in the hull. The ten nonvertices
are supported as in 1515, with four junctions, each having
precisely its two indicated supports. As there, only real
nonvertex junctions are counted as occupied. Distances
among nonvertices and from them to 8 are low (below one).
There are seven low lengths in [1/128,1) and each has a
successor at most twice as large. With diameter D and
p=D²−1, the minimum m satisfies

    m ≥ w = sqrt(3/4+p)−sqrt(3/4).

Use p≤.335 from D<1.155 for all the diameter graphs as
in 1504. These bounds use no adjacency at the sterile vertex.

Read A,B,P,F,Q clockwise after reflection if needed. Require
diameters BF,PQ, marks BQ,PF and the extra marks in the
table. The code checks the **entire** high pair sets on
these five letters. A,B,P are successive centers, with
junctions Z at AB and X at BP. In all modes F is a center
with no occupied junction linking it to the other four
letters. Thus any F-spoke gives a site U low to those four
and distinct from X,Z.

| Mode | Extra marks | Additional Q requirement | Assigned |
|---|---|---|---:|
| 0 | AP | center with no shared junction within the word | 162 |
| 1 | AF | none; Q may be 8 | 213 |
| 2 | AP, AF | as in mode 0 | 32 |
| 3 | AP | AQ occupied | 34 |

In modes 0 and 2 take any Q-spoke to V. In mode 3 use
the actual AQ junction at V. Then V is distinct from
X,Z,U and low to the other hull letters besides its
one or two supports. In mode 1 no V is used. A label
with several choices receives the first available one.

## Three coordinates for each chart

Write l(x)=sqrt(1−x²/4) and J for counterclockwise
quarter-turn. Put a=BP, b=FQ, g=AB, L=l(a−b). Use
the full-pair coordinates of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md):

    p=ab,    B=(0,0),    P=(a,0),
    F=((a+b)/2,−L),     Q=((a−b)/2,−L),
    X=(a/2,−l(a)).

The opposite base FQ need not be a hull side or even
a center pair. **No** b≤2a clip is imposed. Write A=g v
for a unit vector v. Since AB and BP are clockwise
successive-center chords, their occupied junctions lie
to their right by the clockwise turn of the two outward
disk normals at each junction. Hence

    Z=A/2+l(g) Jv.

If AP=1 take z in [0,2], the chord of the clockwise
turn from BP to BA in B's open radial fan. Set

    v=(1−z²/2,−z l(z)),
    g=a vₓ+sqrt(1−a² vᵧ²).

Indeed |g v−P|²=1 is quadratic in g with constant
term a²−1<0, so the positive root is the only choice.
In mode 2 require additionally AF=1.

In mode 1 take g itself as the third coordinate. From
AF=1 and |F|=D obtain

    u=(p/g+g)/(2D),
    v=(u F−sqrt(1−u²) JF)/D.

Here 0<u≤1 and BA follows BF clockwise in the radial
fan. These formulas cover the full sign choices allowed
by the hull order.

Use the ten primary low lengths

    BP FQ FX AB AQ AX XZ ZP ZF ZQ,

plus AF in modes 0 and 3 or AP in mode 1. Use
FX²=b²(1/4+t²), t=(2a−b)/(4(L+l(a))), and FX<FQ
as in 1512. For U and then V when present, let S be
its defining center F or Q and O the corresponding
diameter partner B or P. The new site is

    S+((1−r²/2)(O−S)+r l(r) J(O−S))/D,     −1≤r≤1.

Its squared distance to O is (D−1)²+D r²<1, proving
the range. Include every distance to earlier sites
except the defining contact and, in mode 3 at V, the
additional contact VA. Require the VA squared interval
to contain one instead of labeling it low.

## Exact replay

With assertions enabled under Python 3.10+ and GCC C++20:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/masks.py --open > first.txt
    python3 -B ../n19-h9-eight-centers-fourteen-spokes-at-most-seven-marks-1513/scan.py --open < first.txt > second.txt
    python3 -B ../n19-h9-eight-centers-fourteen-spokes-exactly-six-marks-1515/scan.py --open < second.txt > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 adjacent.cpp -o adjacent
    ./adjacent >> actual.txt
    diff -u receipt.txt actual.txt

Take a,b and, in mode 1, g in [1/128,1]. Bisect the
three primary axes simultaneously in closed halves to
depth fourteen. From depth i≥7 attempt U by bisection
through depth i+2. From i≥12, in the modes using V,
try V to depth thirteen at the terminal U intervals.
A possible extension permits further subdivision rather
than rejection.

Use 1515's outward integer intervals in units of 2⁻³⁴,
signed 128-bit products, corrected square roots, weak
lower bound, low range and rank propagation by strict
comparison and factor-two gains. Slot meanings are fixed
within stages. From primary depth eleven use also the
finite-palette completion test at terminal U and V
intervals. Use anchors X,Z and the current appended site.
If seven disjoint low intervals are found, all low squared
lengths are covered. Try the 49 pairs of low squared radii
and both intersection signs at X,Z as in 1513. Require
possible low distance to the appended site and low or
unit distances to all **five** hull letters. If all
surviving boxes have diagonal certified below m, at
least seven are needed: seven nonvertices lie outside
the three selected sites. Overlap between boxes never
forces equality of sites.

The incidence scan accepts --ledger for all labels and
--open for the residual labels. It retains 1515's fields
profile, diameter pairs, vacancies and marks, followed by
test and word ABPFQ. The numerical lines report mode, open,
bounds, chain, rank-gap and extension leaf counts followed
by completion rejections. All modes have zero open primary
leaves.

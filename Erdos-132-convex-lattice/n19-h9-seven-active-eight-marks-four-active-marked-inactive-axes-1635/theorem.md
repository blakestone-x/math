# A marked inactive pair: two trapezoids on a common diameter

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose the strict
hull has nine vertices, exactly seven diameter endpoints
(active vertices) and eight second-length hull pairs
(marks). Suppose four marks are active-active and the two
inactive vertices are marked to each other. Then up to
dihedral symmetry the diameter list is 04 05 16 38. The
only retained incidence labels are modes 10 and 11 below.

This removes modes 6–9 of
[1633](../n19-h9-seven-active-eight-marks-four-active-marked-inactive-pair-1633/theorem.md).
It does not test the 260 four-active-mark labels with a
low inactive pair. A retained label is not a realization.

## Inputs

Use the clockwise order 0,…,8, diameter one, second length
d, r=d², p=1−r. Low means below d. The scan repeats
1633's crossing and strict diagonal-sum tests and dihedral
normalization, checking the full list of twelve marked
inactive-pair labels. Modes 0–5 were removed there. For
each other mode, X,Y are the inactive vertices, X is
marked to B,P and Y to Z besides the XY mark.

| Mode | Diameters | All marks | XYBPZ |
|--|--|--|--|
| 6 | 04051627 | 0306151726283738 | 38702 |
| 7 | 04051627 | 0306151726283848 | 83240 |
| 8 | 04051627 | 0306151726373848 | 38704 |
| 9 | 04051627 | 0615172628373848 | 83247 |
| 10 | 04051638 | 0306151726272848 | 27681 |
| 11 | 04051638 | 0306151726273748 | 72136 |

As in 1633, r≥1/4, every length is at least 1/256
and successive lengths have ratio at most two. There
are at least two distinct nonvertices with two marked
active neighbors each: at least twelve of the twenty
or more second-length pairs touch the ten nonvertices,
each such pair joins a nonvertex to an active vertex,
and the nonvertex degree is at most two.

## Common-diameter chart for modes 6–9

Write Aᵢ for the positions, ij for a segment or its
length, J for counterclockwise quarter-turn, and
l(a)=sqrt(1−a²/4). In both 0156 and 1267, diagonals
are diameters and legs marked. The vertices of one
base are mirror images across the perpendicular bisector
of the opposite base, by swapped distances and common
half-plane. The two bases are parallel with opposite
boundary directions. Their lengths multiply to p by
subtracting squared leg from squared diagonal. Thus for

    x=01,   y=56,   z=12,   w=67

we have xy=zw=p. Put A₁=(0,0), A₆=(1,0). By the
projections from 06²=26²=r, clockwise 160 and
counterclockwise 162, we get

    U=((x+y)/2,−l(x+y)),   V=((z+w)/2,l(z+w)),
    A₀=xU,   A₅=A₆−yU,   A₂=zV,   A₇=A₆−wV.

Here c=U·V<0 since (x+y)²=x²+y²+2p<2r+2p=2 and
similarly (z+w)²<2. The four further low squares
in this six-vertex core are

    02²=x²+z²−2xz c,   57²=y²+w²−2yw c,
    07²=1−2p+2xw c,   25²=1−2p+2yz c.

For t=45, put e=A₅−A₀, a unit vector. Since 054
is counterclockwise and 04=1,

    A₄=A₀+(1−t²/2)e+t l(t)Je.

Write δ=2l(x+y)t l(t)−(x+y)t²/2. We have
U·e=−(x+y)/2 and U·Je=−l(x+y), so that
2U·(A₄−A₅)=−δ. Hence

    14²=r−xδ,   46²=y²+t²+yδ.

Since 14 is low, δ>0 and t≤sqrt(r−y²).

## Exhaustion

Try each largest width among x,y,z,w. More explicitly,
for outer variables b₀,b₁,b₂ in [1/256,1], require
b₂≥b₀,b₁, put p=b₀b₁ and b₃=p/b₂, and clip b₃ to
[1/256,min(b₀,b₁)]. The latter upper bound follows
from b₂ being largest. Starting with the four b's in
order, optionally exchange the last two, then optionally
exchange the pairs. This covers every placement of a
largest width, including ties. Use r≥1/4 and b₂²≤r.

Check the core lows. When X has both supports in the
core (modes 6,8), check X against it early, and in
mode 6 also Y against the core and X. From outer depth
four search the entire fourth interval
[1/256,min(1,sqrt(r−y²))]. Check the slide identities,
all active distances involving 4, all pairs involving
X or Y, and the clockwise half-plane tests against
every directed hull side. Construct X then Y as in 1633:
for marked neighbors i,j and target v use

    b=Aⱼ−Aᵢ,   q=|b|²,
    Aᵥ=(Aᵢ+Aⱼ)/2 ± sqrt(r/q−1/4) Jb,

with minus for clockwise ijv and plus otherwise.

At fourth-axis depth 16 and outer depth at least 12,
enforce the two occupied nonvertex doubles. Try all 42
ordered distinct active pairs in the same formula using
the minus sign, hence both intersections. Require low
distances to all other seven hull points, and try
every pair of distinct retained entries jointly with
its mutual low distance. One entry cannot represent
two distinct sites at fixed parameters. No adjacency
assumption is made on the supports.

Use 1633's rank test on collected squared lows throughout,
including for each candidate double and each pair. Repeated
enclosures of the same length are harmless. Eight disjoint
intervals reject. In order of increasing right endpoint,
propagate lower bounds on zero-based ranks: strict separation
costs one step, and a larger lower endpoint exceeding
4^(k−1) times a smaller upper endpoint costs at least k
steps. Reject rank ≥7, or an upper endpoint at rank at
least j that cannot reach 1/4 after multiplication by
4^(7−j). Both follow from the successive-ratio bound.

Bisect all three outer intervals simultaneously through
depth 16. The nested t search uses closed halves and
returns success on any unexcluded leaf. Such success
requires further outer subdivision or counts as open at
final outer depth. Each nested subinterval recomputes
everything beyond the fixed outer prefix of the low list;
each outer child restarts the fourth search. All interval
operations round outward in units 2^−34 using signed
128-bit products and integer-corrected roots. Clip computed
coordinates to [−1,1] where used since the origin is a
site, and squared distance denominators to [1/65536,1].

## Reproduction

Python 3.10+, GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 axes.cpp -o axes
    python3 -B scan.py --input >words.txt
    (python3 -B scan.py && ./axes <words.txt) | diff -u receipt.txt -

The four final receipt rows list outer leaves by open,
initial bounds, fourth width, core distances, core rank,
exhausted slide, early inactive test, unused; then the
number of nested slide calls. All four open counts are zero.

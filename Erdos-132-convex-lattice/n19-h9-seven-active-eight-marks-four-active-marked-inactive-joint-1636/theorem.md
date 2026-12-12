# A marked inactive pair: two trapezoids at a single vertex

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there
are nine strict hull vertices, exactly seven diameter
endpoints (active vertices) and eight second-length hull
pairs (marks), four of them active-active. Then the two
inactive vertices are **not** marked to one another. Each
is marked to exactly two active vertices.

This excludes modes 10 and 11, the last two marked
inactive-pair labels after
[1633](../n19-h9-seven-active-eight-marks-four-active-marked-inactive-pair-1633/theorem.md)
and the [common-diameter chart](../n19-h9-seven-active-eight-marks-four-active-marked-inactive-axes-1635/theorem.md).
The 260 low inactive-pair labels remain untested here.
The scan repeats the same diagonal constraints and dihedral
normalization, also checking the final incidence assertion
on all 260.

## Positions

Use clockwise strict hull order 0,…,8, normalize the
diameter to one and let d be the second length, r=d²,
p=1−r. Low means shorter than d. Both remaining modes
have diameters 04 05 16 38, with active marks 03 06 15 48.
The inactive X,Y are marked to each other, X to B,P
and Y to Z:

| Mode | All marks | XYBPZ |
|--|--|--|
| 10 | 0306151726272848 | 27681 |
| 11 | 0306151726273748 | 72136 |

As in 1633, consecutive lengths have ratio at most two,
r≥1/4, all lengths are at least 1/256 and at least two
distinct nonvertices have exactly two active marked
neighbors each. All distances from either such nonvertex
to its nonsupporting hull vertices and to the other
nonvertex are low.

Let Aᵢ be position vectors, ij a segment or length,
J counterclockwise quarter-turn, l(a)=sqrt(1−a²/4).
Trapezoids 0156 and 3480 have diameter diagonals and
marked legs. By swapped distances and common half-plane
each base is symmetric in the perpendicular bisector of
the other, so the bases are parallel with opposite
boundary directions. Their lengths multiply to p by
subtracting squared leg from squared diagonal. Put

    x=01,   y=56,   z=08,   w=34,   xy=zw=p,   t=45.

Set A₀=(0,0), A₅=E=(1,0). Counterclockwise 054 and
04=05=1 give R=A₄=(1−t²/2,t l(t)). The legs
15=48=d give the projections below, with signs fixed by
counterclockwise 051 and clockwise 048:

    U=((x+y)/2,l(x+y)),   V=((z+w)/2)R−l(z+w)JR,
    A₁=xU,   A₆=E−yU,     A₈=zV,   A₃=R−wV.

Define

    δ=2l(x+y)t l(t)−(x+y)t²/2,
    η=2l(z+w)t l(t)−(z+w)t²/2.

Then 2U·(R−E)=δ and 2V·(E−R)=η. Consequently

    14²=r−xδ,      46²=y²+t²+yδ,
    58²=r−zη,      35²=w²+t²+wη.

Since all four distances are low, δ,η>0 and
t≤min(sqrt(r−y²),sqrt(r−w²)).

For one more upper bound let α,θ,γ be respectively
the angles 304,405,506 in radians. Their sum is angle
306 by strict convexity and cyclic order. This angle
is less than π/3 because 03=06=d and 36<d. Taking
determinants in the preceding coordinates gives

    sin α=w l(z+w)/d,    sin γ=y l(x+y)/d.

Thus

    t=2sin(θ/2)<θ<22/21−(w l(z+w)+y l(x+y))/d,

using π<22/7. This bound uses neither a vacant contact
nor an unproved relation among low lengths.

## Reproduction and coverage

Python 3.10+, GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 joint.cpp -o joint
    python3 -B scan.py --input >words.txt
    (python3 -B scan.py && ./joint <words.txt) | diff -u receipt.txt -

Use the common-diameter chart's largest-width covering:
start with b₀,b₁,b₂ in [1/256,1], b₂≥b₀,b₁, put
p=b₀b₁ and b₃=p/b₂≤min(b₀,b₁), with b₃≥1/256.
Optionally swap the last two widths, then optionally
exchange the two pairs, to obtain x,y,z,w. Ties are
included. Use b₂²≤r and r≥1/4.

From outer depth four search [1/256,1] in t, clipped
above by the three bounds just proved. Check the four
displayed cross distances by their formulas and all
cross pairs between 3,4,8 and 1,5,6 except the parameter
45 by coordinates. This gives all active lows with the
widths and t. Place X then Y by circle intersections:
for marked neighbors i,j of v put b=Aⱼ−Aᵢ, q=|b|² and

    Aᵥ=(Aᵢ+Aⱼ)/2 ± sqrt(r/q−1/4) Jb,

using minus for clockwise ijv, plus otherwise. Check
all pairs involving X or Y and clockwise orientation
against all directed hull sides.

Use closed halves through depth 16, simultaneously in
the three outer axes and separately in t. A child
recomputes the entire nested low list beyond the widths,
and further outer subdivision restarts the t range.
At t depth 16 and outer depth at least 12 try two actual
nonvertex doubles: all 42 ordered distinct active pairs
with the minus intersection sign (both signs covered),
then all pairs of distinct surviving entries with their
mutual low distance. One entry cannot represent distinct
sites at fixed parameters.

As in the common-diameter chart, check at most seven
low values throughout. Eight disjoint intervals of low
squares reject. In increasing upper endpoint order,
propagate zero-based rank lower bounds across strictly
separated intervals, charging k≥1 ranks when the larger
lower endpoint exceeds 4^(k−1) times the smaller upper
endpoint. Rank ≥7 rejects, as does an upper endpoint at
rank at least j failing to reach 1/4 after multiplication
by 4^(7−j). Both use consecutive length ratio at most two.

Intervals round outward in units 2^−34, with signed
128-bit products and integer-corrected roots. Coordinate
clips use [−1,1] since the origin is a site, squared
distance denominators [1/65536,1]. The two final receipt
rows count outer leaves by open, initial bounds, fourth
width, t bounds, unused, exhausted slide, unused, unused,
then list nested slide calls. Both open counts are zero.

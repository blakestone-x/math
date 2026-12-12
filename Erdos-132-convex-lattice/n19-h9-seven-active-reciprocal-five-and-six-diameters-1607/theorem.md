# Reciprocal insertions with five or six diameters: seven of twelve reciprocal labels remain

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, assume nine
strict hull vertices, exactly seven diameter endpoints,
and at least nine hull pairs at the second distance (marks).
Of the twelve reciprocal labels with no full arrangement
in [1597](../n19-h9-seven-active-exposed-trapezoids-1597/theorem.md),
five more are impossible. The residual seven consist of
one five-diameter label with neither leg marked, and six
four-diameter labels. No spoke-center count is assumed.
This test does not act on the nonreciprocal labels.

## Matching and chart words

Reuse the enumeration and classification of 1597. The three
reciprocal cases with six diameters and the two with five
diameters and one marked leg have clockwise local order

    0,1,2,7,3,4,5,6,8.

Here local 0,…,6 are the seven active vertices, 7 and 8
inactive. They correspond in local numerical order to
original 0,1,2,4,5,6,7,3,8. The scan checks this table
of all high pairs. In every case 07,67,28,38 are marked.
The additional mark 78 occurs only in mode 1.

| Mode | Diameters | Active-active marks |
|---|---|---|
| 0 | 03 04 14 15 25 26 | 02 05 13 16 24 |
| 1 | 03 04 14 15 25 26 | 05 13 16 24 |
| 2 | 03 04 14 15 25 26 | 05 13 16 24 36 |
| 3 | 03 04 14 15 26 | 02 05 13 16 25 |
| 4 | 03 04 14 15 26 | 05 13 16 25 36 |

Normalize the diameter to one and denote the squared
second length by r. Use J for counterclockwise quarter
turn, l(z)=sqrt(1−z²/4), and C(z)v for

    (1−z²/2)v−z l(z) Jv.

For points P,Q and squared radii u,w, write R(P,Q,u,w)
for the intersection on the right of PQ, using the minus
sign in the circle formula of 1597. In every mode the
two length parameters x,y range over [1/256,1] by the
rich-distance bound of [1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md),
and r is required to lie in [1/4,1].

## Modes 0–2: reflecting the diameter path

The consecutive diameter path 3,0,4,1,5,2,6 has all
four third-step chords marked: 31,05,42,16. Its five
angles between the incident diameter rays alternate
as in 1595. Indeed each angle lies in (0,π/3) since
the corresponding two-step chord is shorter than one;
the turns have the same sign by cyclic order. The
squared third-step chord

    3−2 cos a−2 cos b+2 cos(a+b)

is symmetric and strictly decreasing in each successive
angle a,b since 2a+b,a+2b<π. This proves alternation
without either endpoint relation 02 or 36.

Let x=45, y=01. The five successive two-step chord
lengths are x,y,x,y,x. Choose positions

    A₁=(0,0),   A₄=(x/2,−l(x)),   A₅=(−x/2,−l(x)),
    A₀=A₄+C(−y)(A₁−A₄),
    A₃=A₀+C(−x)(A₄−A₀).

The sign follows from the clockwise order of the triples
(4,0,1) and (0,3,4): from the ray to the later path
vertex back to the earlier one is a counterclockwise
rotation. Reversal of the path reverses the turn sign
and preserves the angle sequence. So does reflection
in the vertical axis, which interchanges A₄ and A₅
and fixes A₁. The lengths and directed turns determine
the rest uniquely, giving A₂ and A₆ as reflections of
A₀ and A₃ respectively. Set r=|A₃|².

## Modes 3–4: two different equilateral seeds

The quadrilateral 1256 has diameter diagonals and
marked legs 16,25. As in 1597 take x=12, y=56,
r=1−xy and

    A₁=(0,0), A₂=(x,0),
    A₅=((x+y)/2,−l(x+y)), A₆=((x−y)/2,−l(x+y)).

In mode 3 triangle 250 is equilateral, so set

    A₀=(A₂+A₅)/2−sqrt(3/4) J(A₅−A₂),
    A₃=R(A₀,A₁,1,r).

In mode 4 triangle 163 is equilateral and ordered
counterclockwise, so instead set

    A₃=A₆/2+sqrt(3/4) JA₆,
    A₀=R(A₃,A₅,1,r).

The chosen right intersections use the clockwise
triples 013 and 350 respectively. In both modes
04,14 are diameters and 104 counterclockwise, hence

    A₄=A₀/2+sqrt(1/|A₀|²−1/4) JA₀.

## Common tests and one missing low value

In all modes append A₇=R(A₆,A₀,r,r) and
A₈=R(A₂,A₃,r,r), by clockwise order. Check all
36 squared distances, the right-side condition
for every directed hull side and the factor-two
rank and disjoint-interval tests of 1595.

From depth ten, if greedy right-endpoint selection
gives seven strictly disjoint low intervals, use the
two inactive vertices as anchors exactly as in 1597:
all ten nonvertices have low distances to both.
Check both signs for every ordered interval pair and
compatibility with all nine hull vertices, allowing
the low intervals and r. Reject fewer than ten
surviving boxes only if each squared diagonal is
below the least lower endpoint of the seven intervals.

From depth fifteen, if just six strictly disjoint
low intervals are selected, write λ for the missing
low distance. At most one nonvertex can have fewer
than two distances among the six known values and the
second length to anchors 0,…,4. Otherwise two such
nonvertices each have at least four λ-neighbors among
these five anchors, hence share at least three, which
is impossible by circle intersection. Here no
nonvertex can be a diameter endpoint.

Thus at least nine nonvertices must come from trying
all ten pairs of these five anchors with the six known
squared intervals and r in both positions and both
intersection signs. For each position box require all
squared distances to the nine hull vertices incompatible
with the seven allowed intervals to admit a single
common value in [1/65536,r] (using the upper endpoint
of r). This relaxes λ even between boxes. Cover surviving
boxes by rectangles, merging into a previous rectangle
only if the enclosing rectangle still has squared diagonal
below 1/65536. If any individual box is too wide or nine
rectangles are reached, decline rejection. Otherwise at most
eight points fit by the minimum separation bound.

## Replay

Python 3.10+, GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 reciprocal.cpp -o reciprocal
    (python3 -B scan.py && ./reciprocal) | diff -u receipt.txt -

The scan prints mode and original pair lists, or with
--ledger also the seven other reciprocal labels. The
charts use closed halves of both axes to depth 24,
outward fixed-point intervals in units 2^−34,
128-bit products and integer-corrected roots as in
1597. Coordinate and denominator clips use the actual
origin site A₁ and squared distance range [1/65536,1]
for distinct sites. Columns are open, initial bounds,
further construction, distance or orientation failure,
disjoint/rank, reserved zero, seven-value and six-value
completion rejection. All open counts are zero.

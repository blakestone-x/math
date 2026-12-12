# Seven diameter endpoints and nine or more marks: both inactive vertices have two active supports

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 suppose the strict
hull has nine vertices, exactly seven of them diameter-active,
and at least nine hull pairs at the second length (marks).
Then there are **exactly nine marks**. Both inactive vertices
are marked to two active vertices apiece. There are five
active-active marks if the two inactive vertices are not
marked to one another and four if they are.

There is no assumption on the number of centers (hull vertices
with a second-length contact to a nonvertex). In particular,
with seven centers, [1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md)
forces exactly seven diameter endpoints when there are at
least nine marks. This argument leaves ninety necessary
hull labels before using any center or support restrictions.

## Hull enumeration

Use the same enumeration as 1592, now with exactly seven
diameter endpoints. For disjoint noncrossing pairs in cyclic
hull order the sum of the crossing diagonals is strictly
greater. Thus two such diameters are forbidden, a diameter
and mark require both diagonals to be diameters and two
marks require at least one. Generate all diameter graphs
and complete mark sets of size at least nine under just
these constraints, keeping the least diameter list over
dihedral relabelings, then the least mark list under its
stabilizer. There are 496 diameter lists before marks and
178 labels afterward.

Call a vertex active when it belongs to a diameter. In
the following table the seven **active** points alone are
numbered cyclically from 0 to 6 after rotation or reflection.
Read digit pairs. The first four rows are excluded here.

| Mode | Diameters | Marks among active | Nine marks | Ten marks |
|---|---|---|---:|---:|
| C7 | all step-three | all step-two | 4 | 0 |
| 0 | 03 04 15 26 | 02 05 14 16 25 36 | 39 | 9 |
| 1 | 03 04 14 15 26 | 02 05 13 16 25 36 | 22 | 4 |
| 2 | 03 04 14 15 25 26 | 02 05 13 16 24 36 | 9 | 1 |
| Residual | various | five marks | 86 | 0 |
| Residual | various | four marks | 4 | 0 |

There are no larger mark counts. The scan checks the
claimed inactive incidences on every residual label.

## Two anchors

For modes 0,1,2 use clockwise active order (reflect the
plane if necessary). The two inactive vertices are not
marked to each other. Exactly one at nine marks, both at
ten marks, have a marked pair of active supports i,i+1.
For **each** such inactive vertex X the scan verifies the
following assertions. Use indices modulo seven.

* The possible i are 0,1,2,4,5,6 in mode 0; 1,2,5,6 in
  mode 1; and 2,6 in mode 2. Put m=i+4 when i<3 and
  m=i−4 otherwise.
* X is inserted strictly between m and m+1 in the cyclic
  hull order. It is right of the directed support edge
  i to i+1, but left of the directed edge m to m+1.
* The two edges form bases of a trapezoid with diameter
  diagonals (i,m),(i+1,m+1) and marked legs (i,m+1),
  (i+1,m). No intervening inactive point need be absent.

Let X be one such vertex. Its five other active distances
are low, meaning below the second length. We require another
site Z with exactly two active contacts at the second length,
low to the five other active vertices, and XZ low. At ten
marks use the other inactive vertex. At nine marks use a
nonvertex double: since every nondiameter length is rich,
at least eleven second-length pairs must be spokes, and
each nonvertex has at most two second-length neighbors,
all active, by [1030](../second-distance-local-degree2-1030/README.md).
Every nonvertex is low to every inactive vertex, as well
as to every other nonvertex, by the same farthest-point
argument. There remain at least **nine nonvertices** low
to both X and Z. We make no assumption of adjacency among
the active supports of a nonvertex.

## The regular case

In C7 traverse the diameter walk with cyclic step three.
All its third-step chords (hull step two among the active
points) have the second length. The successive angles a,b
between incident diameter rays lie in (0,π/3), and turns
have the same sign by cyclic order. In diameter units
the corresponding squared third-step chord is

    3−2 cos a−2 cos b+2 cos(a+b).

This is symmetric and strictly decreasing in either
argument since 2a+b,a+2b<π. Hence angles alternate;
by odd order they are all equal. Their common value is
π/7: the sum is an odd multiple of π by closure of
the seven directions, and below 7π/3. The equal edges
and equal turns therefore give a regular heptagon.

Normalize the second length to one for this paragraph.
The radius is ρ=1/(2 sin(2π/7)). A unit disk at the
vertex opposite a side has outward support at most
1−ρ relative to the circle center, less than the side
support ρ cos(π/7) since 1+cos(π/7)>2 sin(2π/7).
Every inactive point is in all these disks and hence
inside the heptagon, contradicting strict extremality.

## Two-parameter charts

Now use diameter one, squared second length r. By the
rich factor-two bound used in 1592, including the step
from second length to diameter, r≥1/4. Indeed for a
rich length λ with no length in (λ,2λ], distances at
most λ define equivalence classes by the triangle
inequality. Every λ-pair is a diameter of its class,
giving at most nineteen in total by the planar diameter
bound. The seven low lengths thus lie in [1/256,sqrt(r)).

Write A_i for active point i, J for counterclockwise
quarter-turn, l(z)=sqrt(1−z²/4). To meet squared
distances u,v about P,Q respectively use

    d=Q−P,    q=|d|²,    t=(u−v+q)/2,
    B(P,Q,u,v,±)=P+(t d ± sqrt(u q−t²) Jd)/q.

The positive sign is on the left of PQ. Both chart
parameters x,y range over [1/256,1].

**Modes 0 and 1.** The trapezoid 1256 has base lengths
x=12, y=56. As in [1589](../n19-h9-eight-centers-low-spokes-excluded-1589/theorem.md),
subtracting the squared distances to the first two
points gives parallel bases, xy=1−r and coordinates

    A₁=(0,0),    A₂=(x,0),
    A₅=((x+y)/2,−l(x+y)),    A₆=((x−y)/2,−l(x+y)).

The triangle 250 is equilateral by the three marks,
so

    A₀=(A₂+A₅)/2−sqrt(3/4) J(A₅−A₂).

Let q=|A₀|². In mode 0 the trapezoid 0145 has the
same base product xy, giving

    A₄=A₅−A₀ xy/q,      q≥(xy)²

since 45 is at most one. In mode 1 both 04 and 14
are diameters, giving instead

    A₄=A₀/2+sqrt(1/q−1/4) JA₀.

Indeed the triple 104 is counterclockwise. In both
modes A₃=B(A₀,A₆,1,r,+) by the triple 063.

**Mode 2.** Along 3,0,4,1,5,2,6 place the first two
at (0,0),(1,0). The four successive third-step chords
are marked. Thus the five pivot angles alternate by
the formula above. Each path triple is counterclockwise
in the chosen labeling. Rotate the ray to the previous
vertex clockwise to reach the next, using the map

    v ↦ (1−z²/2)v−z l(z) Jv

with z successively x,y,x,y,x. Set r=|A₁|².

In every mode check the clockwise side orientations,
all prescribed active pairs and the remaining low
active distances. From depth six try all permitted
choices of i. Use X=B(A_i,A_(i+1),r,r,−) with the
opposite-side test above. Append the five low distances.
For Z try all 42 ordered pairs of different active
points with the same negative sign, thus both signs
for each unordered pair. Include its five lows and
the distance XZ. The test keeps a box if any choice
passes.

## A strict comparison and finite completion

Write a,b for the lengths of the support and opposite
edges for X. The distance between their parallel lines
is sqrt(r−(a−b)²/4), by projecting the marked legs.
X has depth sqrt(r−a²/4) toward the opposite base.
Since X lies strictly beyond its line,

    b>2a,     |X−A_m|>b/2>a.

The second inequality uses the common perpendicular
bisector of both bases. In particular the two low
squared distances f=a² and g=|X−A_m|² are **strictly
different**, even in a chart box where their intervals
overlap.

Use closed squared length intervals. Reject eight
strictly disjoint low intervals by selecting greedily
in increasing right-endpoint order. Propagate rank
lower bounds starting at zero. Each strict separation
costs at least one rank, raised to k if the larger
lower endpoint exceeds the smaller upper endpoint
times 4^(k−1). A rank of seven is impossible, as is
a rank at least j with upper endpoint times 4^(7−j)
below 1/4, since r≥1/4.

From depth fourteen try to certify seven low values
by the same disjoint selection. If fewer are found,
take instead the enclosing interval of f and g as
a block. From the other intervals strictly disjoint
from this block select disjoint intervals greedily.
Six refute the palette; five suffice together with
f and g. Otherwise decline completion. Whenever seven
values are certified, their seven intervals cover the
whole low palette; their least lower endpoint is a
lower bound on the squared minimum. The block is
used only for selection: keep the individual intervals
of f and g for the next step.

Every remaining nonvertex W must be among

    B(X,Z,u,v,±)

for some ordered pair u,v of the seven low intervals.
Test all 98 possibilities, requiring each squared
distance to the seven active points to meet a low
interval or r. A surviving position box is counted
at most once only if its squared diagonal is strictly
below the squared minimum lower bound. Otherwise
decline the rejection. Fewer than nine such position
boxes cannot accommodate the remaining nonvertices.
No equality is inferred from interval overlap.

## Reproduction

With Python 3.10+ and GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 bridge.cpp -o bridge
    (python3 -B scan.py && ./bridge) | diff -u receipt.txt -

Use --ledger for G, marks, row, original vertices
in local order (increasing for residual rows), and
triples of original inactive vertex, i and m. Replay
uses closed halves on both axes through depth 22 and
outward fixed point intervals in units 2^−34 with
signed 128-bit products and integer-corrected roots.
Coordinate clips to [−1,1] are valid since the origin
is an actual point. Each squared distance denominator
is between 1/65536 and one. Negative radicands may
be clipped to zero as a relaxation of empty parts.

Receipt columns after each mode give open, initial
bounds, intersection failure, active high mismatch,
orientation or low miss, palette/rank and failure
of all anchor choices. The two final counts record
completion calls reaching seven values and rejections
by insufficient position boxes. Every open count is
zero. The four- and five-active-mark cases remain.

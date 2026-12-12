# Two hinges and an eleven-site path at seven or more marks

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and at most thirteen spokes, suppose
all ten nonvertices are supported. Then the minimum m and
diameter D in units of the second length satisfy

    m ≥ w(1),    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

In particular every pivot flank is vacant. This does not
exclude the weak gap or assume a result for unsupported sites.

In fact the following count needs neither the gap nor full
support. If there are at least two eligible hinges (defined
below), the sole noncenter is inactive and the diameter graph
on the eight centers consists of two three-vertex paths and a
single edge.

## Seven marks

Label the cyclic strict hull H=0,…,8 with centers C=0,…,7
and T=8. A spoke is a unit contact from H to a nonvertex;
a mark is a unit pair in H. All distances between nonvertices
are below one. Since every length other than D occurs at
least twenty times, at most thirteen spokes require at least
seven marks. This is the lower-spoke setting following
[1535](../n19-h9-eight-centers-fourteen-spokes-excluded-1535/theorem.md),
not a reuse of its fourteen-spoke census.

In the diameter graph G write A for its active vertices
and N(i) for the partners of i. Use the local incidence
facts of
[1437](../n19-h9-five-second-pairs-eight-center-fifteen-spokes-1437/theorem.md):
every center is active, disjoint diameters cross, at most
two center partners occur at a vertex and only T can be an
intermediate diameter neighbor in radial order. There is
no diameter triangle or four-cycle and neither a hull side
nor a center side is a diameter. These facts use no lower
bound on the number of spokes. A pivot has two center
partners, its flank, a consecutive center pair of length
h<1. When their junction is occupied, its site is at
distance w(h)<w(1) from the pivot by 1437.

An eligible hinge is a hull side whose two endpoints have
the same singleton diameter neighborhood. Use the 214
graphs of the local diameter scan of
[1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md);
all have D<1.155 by the packing checks there. Among 149
graphs with active T, six have exactly two eligible hinges
and sixteen exactly three. On each of these 22 graphs there
are **only six candidate marks** even before comparing one
mark with another. Indeed a disjoint noncrossing mark and
diameter require both diagonals to be diameters: their sum
strictly exceeds 1+D by the crossing point and strict
triangle inequalities. Of 65 graphs with inactive T only
twelve have at least two eligible hinges. In each the two
eligible hinges are the endpoint pairs of two three-vertex
path components, leaving one edge. This proves the count.

For the finite check run Python 3.10+ with assertions enabled:

    python3 -B verify.py | diff -u receipt.txt -

The script generates increasing diameter lists, checking
the crossing and fan conditions above. It prints G and
eligible hinges as digit pairs in the twelve inactive
cases. The count does not require the remaining candidate
marks in these cases to be jointly possible.

## Strict-gap accounting

Now assume full support and m<w(1), so

    D²−1 > m²+sqrt(3)m,     D>1+(sqrt(3)/2)m.

Write Y for the ten sites off H, and J=Y if T is active,
J=Y union {T} otherwise. Apply the full-support minimum
accounting of 1437 as in
[1509](../n19-h9-eight-centers-fourteen-spokes-weak-gap-1509/theorem.md),
**before** any bound involving the number of singles.
The ten or eleven sites of J are strictly convex, with
minimum pairs only on polygon sides. Minimum pairs within
A are eligible hinges. The mixed minima between A and J
form a matching; a leaf's mixed minimum to Y is a single
at its diameter partner by
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
Indeed the strict gap holds, D<1.155, and every open hull
chain of a diameter contains a center since neither hull nor
center sides are diameters. Inactive T, if present, belongs
to the intersection of the center disks, is globally extreme
and has no unit contact with Y; its mixed matching bound
is the same inward-semicircle and strict-cone test of 1437.

Let k count minimum hinges, r unmatched vertices in A and
L polygon sides in J longer than m. Then

    20 ≤ k+|A|−r+|J|−L,    r+L ≤ k−1.

Use also L≥1 from the full-support packing proof cited
in 1437 and 1509. Its hypotheses are the strict gap,
diameter graph, the ten- or eleven-point polygon J and a
minimum hinge (already forced); there is no count of
singles in this step. Thus k≥2. The seven-mark count
forces inactive T and the two paths and one edge. We
have k=2, r=0 and L=1.

## A middle position with no possible role

First D<1.14. Indeed arrange the five diameter directions
modulo π as in 1509. Angles between components are at least
δ=2 acos(1/D), since the sum of the length-D vectors
oriented at their acute or right angle is the sum of two
connecting vectors of lengths at most one. Within a path
the angle is 2 asin(m/(2D))≥m/D. There are at least three
cyclic gaps between components. If D≥1.14 then δ>1 by
cos(1/2)>1/1.14 (alternating series), and m≥D−1 from
a mixed minimum to Y and the triangle inequality. Therefore

    π ≥ 3δ+2m/D > 3+2·.14/1.14 > 22/7,

impossible. Here any extra intercomponent gap also exceeds
m/D. It follows that m<w(1)<.159, giving 1/m>6 and
D/m>1/m+sqrt(3)/2>7.

Number J from 0 to 10 along its path of ten minimum
sides; positions are not hull labels. Every center has
a mixed target. A supported site must be at least six
path steps from its support's target, since adding the
mixed edge gives a walk spanning a unit. Targets of
diameter partners must likewise be at least six steps
apart, adding the two mixed edges. Hence position 5 is
neither supported nor a target. It must be unmatched T,
and all eight mixed targets lie in Y.

Take either hinge uv with common partner O. The targets
W,V of u,v are distinct singles on the unit arc about O.
They are consecutive among Y even if other singles are
unused. Indeed for the unit radial projection Q of u
about O we have

    D·QW²=m²−(D−1)²<m²/4,

and likewise at v. Each ray error is below
2 asin(m/4)<θ/2 with θ=2 asin(m/2). The angle uOv is
2 asin(m/(2D))<θ. Thus the shorter angular distance
between the two singles is below 2θ. The unit arc is
short and any intervening single would require at least
θ on each side; no junction is interior to that arc.
This proves consecutiveness in the cyclic order of Y.

Insertion of T cannot split this pair. In fact both
indices must be at least six steps from the same index,
the target of O. Thus both are at most 4 or both at
least 6. They cannot be 4 and 6, the neighbors of T
in J. The two hinges therefore give distinct sides of
J. At least one has length m since L=1.

For that hinge the four sites u,v,V,W form a rhombus
with side m. The opposite chords on the circles of
radii D and one about O are parallel, their midpoints
separated by m. Their radial heights cannot sum to m,
so their difference is m, i.e. w(m)=m as in
[1508](../n19-h9-eight-centers-fourteen-spokes-all-supported-1508/theorem.md).
Rationalizing yields

    m ≤ (D−1)/sqrt(1−m²/4) < 1.01(D−1) < 1/7.

Now a supported site must be at least **seven** steps
from its support's target. Position 4 has distance at
most six to any index but is a supported site. This
contradiction proves the theorem.

# Seven diameter endpoints: two double contacts and an exterior site

**Local theorem.** Let a finite planar set have at most nine
distinct positive distances, with each distance at most twice
its immediate predecessor. Let d be the second-largest distance.
Suppose the set A of all diameter endpoints has size seven.
Let X,Z,Y be three distinct further sites with

* X and Z each at distance d from exactly two members of A;
* XZ, XY and ZY all shorter than d;
* Y outside the convex hull of A.

Then at most **five** pairs within A have distance d.

No size nineteen or richness hypothesis is needed here.
The two double contacts must be actual sites; two potential
junctions of a disk intersection do not suffice. No adjacency
of their supports, nor exposure of either contact, is assumed.

## Corollaries for Erdős–Pach #132

In an exactly-nine-distance nineteen-point counterexample
every nondiameter distance occurs on at least twenty pairs,
by the planar diameter bound. The consecutive ratio condition
follows: if no next length is at most twice a rich length λ,
the relation at distance at most λ is transitive. All λ-pairs
are diameters of their classes and hence total at most nineteen
by the same planar bound.

Suppose A has seven members, the strict hull has h≥8 vertices
and e≤h−1 hull pairs at d. A nonvertex cannot be farthest
from any other site, so its d-neighbors are in A and every
pair of nonvertices is shorter than d. Each nonvertex has
at most two d-neighbors by the
[local degree lemma](../second-distance-local-degree2-1030/README.md).
There are at least 20−e incidences to the 19−h nonvertices,
forcing at least h+1−e≥2 of them to have degree two. Use two
as X,Z and any strict hull vertex outside A as Y. This Y is
outside the convex hull of A and cannot have a d-pair with
either chosen nonvertex. Thus the local theorem applies.

In particular, at h=9 with exactly seven diameter endpoints
and e=8, the initial diagonal tests below yield 1,012 labels.
The local theorem excludes 178; the 834 remaining labels have
three (18), four (272) or five (544) active-active marks.
These are necessary labels, not realizability claims.

## Active lists

Normalize the diameter to one. Call pairs at d marked and
shorter pairs low. Write r=d², so r≥1/4, and μ=1/256, a
lower bound on all positive distances by the ratio assumption.
The seven diameter endpoints are strict vertices by strict
convexity of squared distance. Number them cyclically 0,…,6.

In a convex quadrilateral, the sum of the diagonals is
strictly larger than either sum of opposite sides. Thus two
disjoint diameters cross. For disjoint noncrossing pairs a
diameter and a mark require both crossing diagonals to be
diameters, and two marks require at least one. Generate all
diameter sets covering all seven vertices under this test,
then all compatible mark sets of size at least six, reducing
first the diameter list and then the mark list dihedrally.
Only these possibilities occur; the last column is the
separate h=9, e=8 count.

| Mode | Diameters | Active marks | Nonagon labels |
|---|---|---|---:|
| 0 | 03 04 15 26 | 02 05 14 16 25 36 | 73 |
| 1 | 03 04 14 15 26 | 02 05 13 16 25 36 | 52 |
| 2 | 03 04 14 15 25 26 | 02 05 13 16 24 36 | 33 |
| 3 | 03 04 14 15 25 26 36 | 02 05 13 16 24 35 | 16 |
| 4 | 03 04 14 15 25 26 36 | 02 05 13 16 24 35 46 | 4 |

The nonagon count repeats the same diagonal tests on nine
vertices with exactly seven diameter endpoints and eight
marks. Each resulting restriction to A is put into the
least dihedral (diameter, mark) word. The --ledger option
prints every original label and the removed mode, or the
retained active mark count.

## The two cycle rows

Orient the active labels counterclockwise here. Along a
diameter walk with step three, each pivot angle between
incident diameter rays lies in (0,π/3), since the flanks
are low. The consecutive path triples are counterclockwise
and the squared third-step chord at successive angles a,b is

    f(a,b)=3−2 cos a−2 cos b+2 cos(a+b).

This follows by adding three unit vectors with turns π−a
and π−b. The function is symmetric and strictly decreasing
in either variable since 2a+b,a+2b<π. All but at most one
of the seven third-step chords are marked. Six consecutive
relations f=r thus give a cyclic shift of the angle list
a,b,a,b,a,b,a.

Let u=exp(−ia), v=exp(−ib), t=uv. Starting with the edge
just before this list, the next six edge vectors relative
to the first are −u,t,−ut,t²,−ut²,t³. Closure gives

    1+t+t²+t³ = u(1+t+t²).

The latter geometric factor is nonzero because
0<a+b<2π/3. Dividing shows u exp(i(a+b)/2) real, by
pairing the terms symmetrically about their middle phase.
Thus a=b. The walk has equal edges and equal turns and is
a rotation orbit of length seven, hence a regular heptagon.

In circumradius-one units d is now 2 sin(2π/7).
For any side, the disk of radius d centered at the opposite
vertex has outward support d−1 relative to the polygon
center, strictly less than the side support cos(π/7):
2 sin(2π/7)<2 cos(π/7)<1+cos(π/7).
But Y lies in every such disk since it is not a diameter
endpoint. This contradicts exteriority.

## Three two-dimensional charts

Use clockwise active labels for the other modes. Write J for
counterclockwise quarter-turn, l(z)=sqrt(1−z²/4). Both axes
x,y are site distances in [μ,1]. The active constructions
are those of [1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md)
and the [mirrored path](../n19-h9-seven-active-reciprocal-five-and-six-diameters-1607/theorem.md);
only the indicated active relations are needed.

In modes 0 and 1 trapezoid 1256 has diameter diagonals and
marked legs, so for x=12 and y=56 put r=1−xy,

    A₁=(0,0), A₂=(x,0),
    A₅=((x+y)/2,−l(x+y)), A₆=((x−y)/2,−l(x+y)).

Indeed the opposite base points have reversed distances
to 1 and 2, thus are mirror images across their perpendicular
bisector. Triangle 250 is equilateral, giving

    A₀=(A₂+A₅)/2−sqrt(3/4) J(A₅−A₂).

Write q=|A₀|². Mode 0 has another such trapezoid 0145, so

    A₄=A₅−A₀ xy/q,       q≥(xy)²

by 45≤1. In mode 1 use 04=14=1 and counterclockwise
104 to get A₄=A₀/2+sqrt(1/q−1/4) JA₀. In both modes
intersect the circles about 0 and 6 with squared radii
1,r on the left of 06, giving A₃ by the order 063.

In mode 2 the diameter path 3,0,4,1,5,2,6 has all four
third-step chords marked. Its angles alternate by the
same f formula, so its five two-step lengths are
x,y,x,y,x with x=45 and y=01. Put

    C(z)V=(1−z²/2)V−z l(z) JV,
    A₁=(0,0),   A₄=(x/2,−l(x)),
    A₀=A₄+C(−y)(A₁−A₄),   A₃=A₀+C(−x)(A₄−A₀).

The signs use clockwise triples 401 and 034. Reflection in
the vertical axis gives A₅,A₂,A₆ from A₄,A₀,A₃: path
reversal preserves the two-step sequence and reverses the
turn signs just as this reflection does. Set r=|A₃|².

Require all seven side orientations, the indicated diameter
and mark constraints and all other active distances low.

## Actual doubles and low-distance localization

Use closed intervals of squared lengths. Reject eight
pairwise disjoint low intervals, selecting greedily by
increasing right endpoint. Propagate lower bounds on ranks
starting at zero in this order. Strict separation costs
at least one rank, raised to k when the lower endpoint
of the larger exceeds 4^(k−1) times the smaller upper
endpoint. Rank seven is impossible; so is rank at least j
if the upper endpoint times 4^(7−j) is below 1/4, since
r≥1/4. These tests use at most seven low lengths.

From depth seven, for all 42 ordered pairs i,j of distinct
active vertices, set b=A_j−A_i and try

    W=(A_i+A_j)/2 − sqrt(r/|b|²−1/4) Jb.

This includes both signs for every unordered pair.
Check that the other five active distances are low.
Try each unordered pair of distinct retained entries
as X,Z, requiring XZ low. This covers all possibilities:
one entry cannot represent two distinct sites for fixed
geometry. Test the low palette on the active lows, with
each double, then jointly including their mutual distance.

From depth eleven, if seven strictly disjoint low intervals
are selected, these cover all low lengths. Since XY and ZY
are low, try all 49 ordered pairs of those intervals and
both signs to locate Y. For centers P,Q and squared radii
u,v use

    b=Q−P, q=|b|², t=(u−v+q)/2,
    Y=P+(t b ± sqrt(u q−t²) Jb)/q.

Require all nine squared distances to A, X and Z compatible
with the seven intervals or r, relaxing the test at X,Z.
If none survive reject this double pair. This step asks
only for one further site, not any capacity for nineteen.

## A cap bound even without seven known values

From depth sixteen, for each clockwise active side from A_i
to A_(i+1) use the indicated two disk centers U,V in A.
They may coincide. In side order starting at zero use

    44, 56, 06, 00, 11, 12, 23.

These are merely a fixed selection of valid constraints:
Y has distance at most d to every active point. Put

    C=(U+V)/2,  n=J(A_(i+1)−A_i),  q=|n|²,
    h=(A_i−C)·n,  T=C+(h/q)n,
    Δ=r−|U−V|²/4−h²/q.

The test requires h>0. If Y is exterior across this side,
(Y−T)·n≥0. Averaging the two disk inequalities gives

    |Y−C|²≤r−|U−V|²/4,        |Y−T|²≤Δ.

Thus Δ<0 excludes the side; otherwise either
sqrt(Δ)+|T−X|<μ or sqrt(Δ)+|T−Z|<μ also excludes it,
since both **occupied** double contacts are distinct
from Y. Reject the double pair if all seven sides are
excluded, as Y is outside the active polygon. No inference
that merely possible junctions occupy any sites is used.

## Replay

Use Python 3.10+ and GCC C++20 with assertions enabled:

    g++ -O3 -std=c++20 doubles.cpp -o doubles
    (python3 -B scan.py && ./doubles) | diff -u receipt.txt -

The checker uses closed halves in both dimensions through
depth 26, outward intervals in units 2^−34, signed 128-bit
products and integer-corrected roots. Coordinates are bounded
by one in absolute value since the origin is an actual site.
Squared-distance denominator clips use [1/65536,1].
The final three lines give open, first bounds, intersection
failure, active high mismatch, active low or orientation
failure, active rank and failure of all double choices.
The two extra counts are double-pair rejections for no
further site and by the seven caps. All open counts are zero.

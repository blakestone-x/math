# The equilateral apex and the two congruent paths

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and thirteen spokes, all ten
nonvertices must be supported. They occupy three junctions
and seven single positions, and the weak gap holds.
This is a necessary condition; it does **not** exclude
the fully supported row.

Indeed [1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md)
gives the occupancy alternatives and the gap for full
support; [1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md)
and [1551](../n19-h9-eight-centers-thirteen-spokes-no-two-unsupported-1551/theorem.md)
exclude one or two unsupported sites. For three, we use
the two exact patterns of
[1555](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-two-patterns-1555/theorem.md).
There cannot be more at thirteen spokes.

Normalize the second length to one. In the three-unsupported
row, the diameter D, minimum m and seven low lengths
(below one) satisfy

    1/128 ≤ m < w(1),    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4),
    1+1/160 < D < 1.144.

The lower bound follows from D>1+(sqrt(3)/2)m by the
strict gap; the upper one is the inactive direction bound
of 1555. Use the two oriented diameter paths A,B on the
eight centers, indexed from zero. In either pattern let h
be the common flank length at internal vertices targeted
by their own junctions at distance m. Thus m=w(h), and
m≤h<1. The only data needed from 1555 are its two
normal forms, not the individual placements giving them.
Let J denote counterclockwise quarter-turn.

## P35: two variables D,h

The paths have orders three and five. The marks are

    B₀B₃, B₁B₄, A₀B₄, A₁B₀, A₁B₃, A₂B₁.

The flanks at B₁ and B₃ have length h, and at least one
of A₁,B₂ has flank length h as well. In particular

    B₀B₂=B₂B₄=h,       A₀A₂=h or B₁B₃=h.

Use the equilateral triangle to set

    B₀=(0,0),    B₃=(1,0),    A₁=(1/2,sqrt(3)/2),

allowing reflection. Put p=D²−1. Write B₂=(x,y).
Then x=(h²−p)/2 and

    |A₁−B₂|²=1+(h²+p)/2−sqrt(3)y ≤ 1,

so y=sqrt(h²−x²)>0. Let f=sqrt(D²−h²/4). The two
remaining B vertices are

    B₁=B₂/2−(f/h) J B₂,
    v=B₃−B₂,
    B₄=B₂+(h²/(2D²))v+(hf/D²) Jv.

For B₁ intersect the two diameter circles at B₀,B₂.
Its first coordinate must be at least D²/2 because
B₁B₃≤1. The other sign has first coordinate at most
x/2<1/4. Thus B₀,B₁,B₂ are counterclockwise.
Consecutive triples along the diameter path have the
same orientation: at a common edge the two nonshared
vertices are on the same side of its line, since the
two disjoint outer diameters cross. Hence B₂,B₃,B₄
are also counterclockwise, giving the positive sign
from B₂B₄=h and B₃B₄=D.

To find A₀ use a=A₁,b=B₄, and to find A₂ use a=A₁,b=B₁.
Let u=b−a, t=|u|²≥1/16384, X=(t+p)/2. Both circle
intersections at distances D from a and one from b
are covered by

    a+(X/t)u ± (sqrt(D²t−X²)/t) Ju.

Both signs are tried independently at each end, including
a possible tangency. Check the above disjunction on h,
the unit B₁B₄, and the bounds of one on B₀B₄, B₁B₃ and
all cross-path distances. In the code the coordinate
array contains B followed by A. Clipping B₁,A₀,A₂ to
[−2,2] in both coordinates is safe since B₀ is the origin
and D<1.144.

## P44: one variable D

All four internal pivots of the two four-vertex paths
have flank h. The marks are

    A₀A₃, B₀B₃, A₀B₃, A₁B₂, A₂B₀, A₃B₁.

Both paths have common internal angle β between diameter
rays. From the same-turn calculation above, the third-step
chord has length D(2 cos β−1)=1 since β<π/3. Thus

    a=D cos β=(D+1)/2,    b=(D−1)/2,    t=D sin β=sqrt(D²−a²),
    h²=2D²(1−cos β)=D(D−1).

Reflect if necessary to make the initial triples of both
paths clockwise; their relative orientation is fixed by
1555. Therefore both are direct isometric copies of

    V₀=(−1/2,t), V₁=(D/2,0), V₂=(−D/2,0), V₃=(1/2,t).

Indeed the middle edge can be placed as V₁V₂, and the two
other edges have vectors (a,−t),(a,t). In a common frame
write Aᵢ=R(−z)Vᵢ and Bᵢ=(x,y)+R(z)Vᵢ, using rotation
R and some relative angle 2z. Put c=cos z, s=sin z.

The marks A₀B₃,A₁B₂ say two unit vectors B₃−A₀,B₂−A₁
have mean and half-difference (up to sign)

    (x−bc−ts,y),       (ac−ts,0).

The marks A₂B₀,A₃B₁ give likewise

    (x+bc−ts,y),       (0,as−tc).

Each half-difference is nonzero: otherwise the two
corresponding disjoint diameter segments have identical
directed vectors, contrary to proper crossing. Equal
lengths force orthogonality of each mean and half-difference.
Consequently

    x=bc+ts,   y=0,    |ac−ts|=1,   (2bc)²+(as−tc)²=1.

We may choose ac−ts=1, since replacing z by z+π and
negating (x,y) rotates the whole picture by π. Using
c²+s²=1, write r=sqrt(D²−1). The two solutions are

    c=(a±tr)/D²,      s=(±ar−t)/D²

with the signs linked. Both are tested, retaining the
second squared equation.

## Exact exclusion

For either pattern the checker uses the common low value
m=w(h) and all 28 distances between the eight reconstructed
centers. A squared length below m² or above D² is impossible.
From the intervals for m² and the squared center distances
certified strictly below one, take pairwise disjoint
intervals greedily by smallest upper endpoint, requiring
each next lower endpoint strictly greater than the last
chosen upper endpoint. Eight disjoint intervals contradict
the seven low values.

Compile verify.cpp with assertions enabled, for example:

    g++ -O3 -std=c++20 -fsanitize=undefined -fno-sanitize-recover=all verify.cpp -o verify
    ./verify | diff -u receipt.txt -

The primary intervals have endpoints in units of 2⁻³⁶
with S=2³⁶. For D use [1+floor(S/160)/S,
1+floor(145S/1000)/S], containing the entire required
range; for independent h use [1/128,1]. The arithmetic
uses signed 128-bit products, floor and ceiling shifts
(C++20), positive denominator reciprocals rounded out,
and integer-checked roots (floating point only seeds
the correction loops). A wholly negative radicand or
empty clip excludes only the branch in which it occurs.
Sign-dependent failures in P35 are caught inside the
loop over both signs at both ends; the P44 signs have
no sign-dependent radical or clip.

A box is discarded only upon an initial contradiction
or exclusion of every sign choice; otherwise it splits
at a shared dyadic midpoint. The recursion depth and
overflow assertions never count as exclusions. No
comparisons are transferred across subdivisions.

| Mode | Splits | Initial failure leaves | All signs excluded leaves |
|---|---:|---:|---:|
| P35 | 676764 | 481 | 676284 |
| P44 | 20 | 0 | 21 |

This covers all 244 P35 and 324 P44 necessary assignments
without assuming that any of them were realizable.

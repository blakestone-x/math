# Twelve spokes require a doubly marked noncenter

**Theorem.** Suppose an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 has nine strict hull vertices,
eight centers and twelve spokes. The sole noncenter T has
exactly **two** marks.

By [1576](../n19-h9-eight-centers-twelve-spokes-support-1576/theorem.md),
T is inactive in the diameter graph, has one or two marks,
and there are t=3 or 4 unsupported nonvertices. We exclude
one mark only. No conclusion about existence in the remaining
two-mark cases is intended.

## The four center forests

Normalize the second length to one, writing D,m for diameter
and minimum. Use cyclic hull labels 0,…,8 with T=8, C=0,…,7
the centers. Write G for diameter edges, U for marks (unit
hull pairs), N for diameter neighborhoods. Use 1576's initial
scan: inactive T, all centers active, at most two partners
per vertex, disjoint diameters crossing; take complete sets
of eight to ten marks under the radial and diagonal rules.
For one mark at T, forgetting T and up to cyclic rotation
and reversal on C, the 54 labels have the following center
data. Read edges in digit pairs. The number in the last
column counts labels **before** forgetting the position
of T or identifying symmetries.

| Row | Diameters | Center marks | Count |
|---|---|---|---:|
| P8 | 03 04 14 15 25 26 37 | 05 13 16 24 27 36 47 | 10 |
| P6 | 03 04 14 15 26 37 | 05 13 16 25 27 36 47 | 12 |
| P4 | 03 04 15 26 37 | 05 14 16 25 27 36 47 | 14 |
| Matching | 04 15 26 37 | 03 05 14 16 25 27 36, optionally also 47 | 18 |

Include T as an actual single on its marked center arc,
as in 1576. Let I consist of T and all supported nonvertices.
The sites of I lie on the boundary of the intersection K of
the eight center unit disks. Each site is low (below one)
to all nonsupporting centers, and the sites are mutually
low. Every center has a contact other than T. The minimum
pairs inside C would be hinges, absent in every row of
the table. Write L for minimum edges between C and I and
R for minimum sides in the strictly convex polygon I.
By the projection, matching and unsupported-degree rules
of 1576 all minimum pairs not touching the t unsupported
nonvertices are in L or R. L is a matching with every
target support a diameter partner of its source. The
bounds of 1576 before excluding one mark give:

| t | Sites of I | Junctions | Singles | Required size of L union R |
|---:|---:|---:|---:|---:|
| 3 | 8 | 5 | 3 | ≥10 |
| 4 | 7 | 6 | 1 | ≥5 |

**Matching.** Each mixed minimum (edge of L) needs a
single. Every arc has a leaf partner. Therefore every arc
without singles forces a missing side in R by the endpoint
loss of [1573](../n19-h9-eight-centers-inactive-noncenter-1573/theorem.md).
This needs no mixed minimum or active T: the diameter
partner is a leaf in C, the bounding centers are each
at most one from that leaf and the arc center, and
m<w(1) for w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
A missing side serves at most two arcs since every center
has a contact. At t=3 at least five arcs have no singles,
giving at most 3+5=8 edges. At t=4 at least seven such
arcs give at most 1+3=4 edges. Both fall short.

**P8.** Along 7,3,0,4,1,5,2,6 all five third-step
and both sixth-step chords are marked. By
[1553](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-one-noncenter-mark-1553/theorem.md)
these eight centers form a regular nonagon with one site
deleted. At least four occupied junctions lie on original
neighbor pairs (at most one pair straddles the deleted
vertex). Their inward intersections are on distinct
regular rays, at least one retaining its center. Among
four such junctions there are at least two circular
steps since at most two others can be at any given step
from one junction. As in 1576 the two low center steps,
four center distances to the selected junction and two
junction-pair steps give at least eight low lengths.
This exceeds the available seven.

**P6** will be excluded outright by chart 0 below. We
first narrow P4 to the two chart hypotheses.

## P4: a minimum side at the end of a diameter path

The path is 7,3,0,4. Its pivots are 3 and 0. A mixed
double means a junction used as a target in L; this
can only be the flank (partner pair) junction of its
source pivot. When there are two mixed doubles, we have
chart 1. Otherwise the scan retains all fourteen original
hull labels with their actual T mark. We show that, up to
dihedral relabeling of the centers, we need

    X = junction at 07,    Y = junction at 67,
    distance(3,X) = distance(X,Y) = m.             (chart 2)

First L must be nonempty. This is immediate for t=3.
At t=4 the six centers 0,1,2,3,5,6 have leaf partners.
At least five of these arcs have no single, so at least
three sides are missing and |R|≤4. Thus D≤1+m by the
center disks and a mixed minimum. As in 1576 this gives
D<1.144 by the inactive direction bound, and in L union
R a diameter needs at least eight minimum steps and a
unit at least seven.

Use the following local tests of 1576. They require just
the strict gap, D≤1+m, the preceding bound on D, and the
specified contacts.

* Call a pivot occupied if its flank junction belongs to I.
  At a mixed pivot w(h)≤m for flank length h; at an
  occupied pivot w(h)≥m. A mixed occupied pivot can use
  only its own junction. Ban a side between mixed targets
  sharing an occupied pivot as a support if one is a
  double (the short-chord test).
* An arc with no single requires a missing side touching
  it if it has a leaf partner, or if it is at an occupied
  pivot with a mixed pivot partner. An arc with one
  single requires a missing side if at an occupied pivot
  with either two leaf partners or a leaf partner and a
  mixed pivot partner. These are the same span tests:
  each minimum side has short normal turn below 90°,
  so each partial chord is at most m. An arc with `a`
  singles touches a+1 sides and would have span at most
  (a+1)·2 asin(m/2) if all were minimum. A side crosses
  at most one vacancy, regardless of the total number
  of vacancies.

After the path bounds, apply just the middle-ray test
of [1555](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-two-patterns-1555/theorem.md).
At least one possible single representing T must pass.
If both incident sides are minimum and its mixed source
is i, then at least one side neighbor must have all its
supports in N(i). Indeed the ray to i is extreme among
the three minimum rays at the globally extreme T; the
middle neighbor's supports must have i as a diameter
partner by the disk comparison in 1555. This is the
same three-ray test with T a marked single, independent
of how many other singles occur.

For every complete label choose all layouts, placing
singles before the outgoing junction at each center,
assigning consecutive site labels starting at 9. Require
a single at T's mark partner and another contact there.
Try every nonempty matching allowed above with at most
one mixed double, then all unbanned side sets meeting
the budget (with at least the floor of half the number
of charged arcs missing). Apply all span losses and
test paths against G, center marks and I contacts.

| t | Trials | After spans | After paths | Middle-ray exclusions | Chart 2 |
|---|---:|---:|---:|---:|---:|
| 3 | 267304 | 744 | 272 | 228 | 44 |
| 4 | 67886 | 352 | 352 | 216 | 136 |

Every last call explicitly tests the P4 diameters and
center marks in the chart labeling, and the two displayed
minimum incidences. With --ledger the scan prints t,G,U,
vacancies in I, single centers,L,R, and either middle
or edge with the map from original to chart center labels.

## The three two-variable charts

For this section only, divide all lengths by D. Write
r=1/D for the second length and μ=m/D for the minimum.
The seven low lengths now lie in [1/256,r) since m≥1/128
and D<1.155. We have r²>3/4:
P6 and P4 have all path orders even, so the even-order
direction argument of [1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md)
gives D<1.144 without any minimum hypothesis. Indeed
four matched edges have at most three connecting edges,
and D≥1.144 would force total direction gap modulo π
at least 2 acos(1/D)+6 acos((D+1)/(2D))>π.
Also r²<.988 from D>1+.86m. In every chart the centers
A₀,…,A₇ have counterclockwise order after reflection
as needed. Denote counterclockwise quarter-turn by J.
For l(x)=sqrt(1−x²/4) write

    C(v,x)=(1−x²/2)v−x l(x) Jv

for clockwise rotation by 2 asin(x/2). For intersections
at squared radii t,r² about u,v respectively, set

    d=v−u,   q=|d|²,   b=(t−r²+q)/2,
    B(u,v,t,±)=u+(b d ± sqrt(t q−b²) Jd)/q.

Positive sign is to the left of the directed line uv.
At equal radii the formula is
(u+v)/2 ± Jd sqrt(r²/q−1/4).

### Chart 0: P6

Write V₀,…,V₅ for centers 7,3,0,4,1,5 in that order.
All three third-step chords have length r, so the
four angles between incident diameter rays alternate by
the symmetric strictly decreasing formula in 1553.
Let h,g be the chord lengths of their first two angles,
i.e. the lengths of V₀V₂,V₁V₃. Each path triple in
path order is clockwise by center order. Starting at
V₀=(0,0), V₁=(1,0), use

    Vᵢ₊₁=Vᵢ+C(Vᵢ₋₁−Vᵢ,−xᵢ),    x₁,x₂,x₃,x₄=h,g,h,g.

Take r²=|V₃|². The two remaining centers are

    A₂=B(A₇,A₅,r²,−),    A₆=B(A₃,A₁,r²,−).

Indeed 72,52,36,16 are marks and the triples 752,316
clockwise. Check A₂A₆ has length one. Use h,g in
[1/256,1].

### Charts 1 and 2: P4

Place A₃=(0,0), A₀=(1,0), with h=A₀A₇ and g=A₃A₄.
The orientation and the diameter path give

    A₇=C(A₀,h),   A₄=A₀−C(A₀,−g),
    r²=|A₄−A₇|²=1−2hg(l(h)l(g)−hg/4).

The junction X of 07 is mixed at 3, so

    μ=l(h)−sqrt(r²−h²/4)
     =(1−r²)/(l(h)+sqrt(r²−h²/4)).

**Chart 1.** Both pivot junctions are mixed; hence g=h
by strict monotonicity. Use h in [1/256,1] and z in
[0,1], with z=2 sin(∠405/2). The angle is positive
counterclockwise at A₀ and below π/3, since 04 has
length one, 05 length r and 45 length below r. Thus

    A₅=A₀+r C(A₄−A₀,−z),
    A₁=B(A₅,A₄,1,−),    A₂=B(A₅,A₇,r²,+),
    A₆=B(A₁,A₃,r²,+).

The triples 541,572,136 have clockwise, counterclockwise,
counterclockwise orientation respectively. Check 26
has length one.

**Chart 2.** Use h,g in [1/256,1]. The near intersection X
is μ along the bisector at 3. Along arc 7 the junction Y
at 67 precedes X in counterclockwise order, so a clockwise
turn around A₇ through the short angle of chord μ reaches
Y from X. With z=μ/r this gives

    X=μ(l(h),−h/2),     W=A₇−X,
    Y=X+(z²/2)W+z l(z) JW.

Try both signs of A₆=B(A₃,Y,r²,±), using 36 and the
support 6 of Y. Then use

    A₂=B(A₆,A₇,1,+),    A₁=B(A₄,A₆,r²,+),
    A₅=B(A₀,A₂,r²,+).

The triples 672,461,025 are counterclockwise. Check 15
has length one. In particular no equality g=h is imposed
in this mode.

## Numerical rejection and replay

With GCC C++20 and Python 3.10+, assertions enabled:

    g++ -O3 -std=c++20 charts.cpp -o charts
    (python3 -B scan.py && ./charts) | diff -u receipt.txt -

All boxes are closed and both axes are bisected through
depths 18,21,18 respectively. The integer arithmetic is
outward in units 2^−34, with signed 128-bit products,
floor/ceiling shifts and roots checked against integer
squares. A radicand may be intersected with the nonnegative
axis; an upper endpoint below zero in the root routine
itself just yields the harmless enclosure [0,2^−34] of
an empty set. Squared nonzero denominators are clipped
below by 1/65536 and center-pair denominators in B above
by r² (all corresponding pairs are low). Coordinate clips
to [−1,1] are valid since the origin is a center.

Use all low squared center distances (15 on P6, 16 on
P4); include μ² also on P4. Reject low intervals outside
[1/65536,r²] or, in mode 2, outside [μ²,r²] for a
distance with μ≥1/256. Eight strictly separated intervals
contradict the palette: sort by right endpoint and accept
an interval when its left endpoint exceeds the last
accepted right endpoint. Mode 2 includes the twelve low
distances from X,Y to nonsupporting centers. It rejects
a box only when both signs fail or a common bound fails.

In modes 0 and 1 from depth seven, test every consecutive
center pair for a junction, trying both equal-radius
signs. Require each candidate to pass the coordinate
clip and the same low range and palette tests after
including its six nonsupporting center distances. Require
at least five passing candidates, counting signs
separately as a relaxation. This uses no assumed hull
adjacency across the missing center and no assumptions
on omitted singles. In the receipt the seven chart counts
are open, initial bounds, denominator/radical, completion,
low bounds, palette and junction shortage for modes
0 and 1. Mode 2 uses the third failure bucket for all
cases where both signs fail. All open counts are zero.

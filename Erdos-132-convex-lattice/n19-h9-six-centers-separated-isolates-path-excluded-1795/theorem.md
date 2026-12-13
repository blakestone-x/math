# Charging one unsupported site excludes the separated-isolates path

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose six hull vertices have a contact with a nonvertex at
the second-largest distance. Number these six centers cyclically
0,…,5. Their induced diameter graph cannot consist of exactly
the edges **02,03,25**.

This removes one of the six necessary cyclic types in
[1791](../n19-h9-six-centers-exactly-two-isolates-1791/theorem.md).
It does not exclude the other two path types or the three types
with two disjoint edges.

## A minimum budget with one unsupported site

Write H for the nine strict vertices, I for the ten other sites,
C for the six centers. Normalize the second length to one.
Use [1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md)
and its notation: D is the diameter, m the minimum, A the active
vertices (diameter endpoints), Z=H−A, z=|Z|≤1. Let
```
 F = {i in A with no diameter partner in C},
 A′ = A−F,      f=|F|.
```
Let M be the set of H-sides within A′ whose endpoints have
identical singleton diameter partner sets. Put k=|M|+z.
Let h count H-sides within F with that same singleton property.
In particular F includes all isolates in the induced graph but
may be larger.

**Claim.** Still with nine strict hull vertices and six centers,
assume the strict gap
```
                  D²−1 > m²+√3 m
```
and exactly one unsupported nonvertex U, i.e. exactly one site
in I with no unit contact. Then
```
                        f ≤ h+k.                              (1)
```
There is no requirement that every diameter have a center
intervening on each side.

Let Y=I−{U} and J=Y∪F∪Z. Here is the transfer from 1725.
Its diameter data use only H, C and the diameter graph, not
full support. In particular D<6/5, m<.225, D+m<√3 and
D−1>√3 m/2. All centers still have contacts in Y. Thus:

* No minimum joins F to Y. Indeed the no-minimum argument in
  1725 uses only the supported endpoint and a witness for an
  intervening center, not support of every other site. To spell
  out the application, if i in F has minimum neighbor W in Y
  supported by R in C then R≠i and iR≤1. For each diameter
  partner P of i the disk-margin comparison of
  [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
  forces PR=D (the comparison uses iR≤1, not that i is a
  leaf). Two partners give a forbidden diameter four-cycle.
  For the unique partner P, the projection X of i onto the
  all-H disk intersection is on the open P arc with XW<m/2.
  Each open hull chain from P to R contains a center outside
  P's partner set by the second graph test of 1725. On the
  short turn from X to W, of width below 120° since the
  normals differ by at most D+m, such a center has a contact
  different from X and W. It is in Y automatically. As in
  1725 this contact would see XW under more than 60° by the
  short turn and less than 30° by its distance at least m
  from W.
* J is strictly convex: Y is exposed by center disks containing
  J and the inserted hull vertices are globally exposed.
  Minimum pairs in J are sides. The normal argument of 1725
  for two supported ends or one supported and one inactive
  end applies on J without U; pairs within H are already
  sides there. Active-active minima have identical singleton
  partner sets, by the strict 30° cone and absence of a
  diameter four-cycle, so no minimum joins A′ to F. Each
  member of A′ has at most one minimum to I∪Z, since all
  such rays are within 30° of a fixed diameter ray there.
* Each member of Z has at most one active minimum neighbor.
  Indeed for i active and V in Z at distance m, every partner
  P of i satisfies angle iVP>150° by the strict gap and VP≤1.
  In the open semicircle of hull rays at V, two such neighbors
  would be in opposite end zones of width 30° by minimum ray
  separation. Their partners are then over 120° apart at radii
  at least D−m, giving distance above √3(D−m)>D. This part of
  1725 does not rely on any equality case.

Let L count the sides of J longer than m. There are at least
f+1 sides incident to F since F is nonempty and proper in J.
At most h+z can be minima, by the three preceding observations.
Thus L≥f+1−h−z.

Count separately only the minimum neighbors of U **in J**.
We show there are at most three. This restriction of the count
is important: minima to A′ will be charged to their active ends,
so no injectivity of mixed minima at U is needed.

Suppose there are four, and consider just these four rays from
U. They have pairwise separation at least 60°. Assign a vector
to each as follows.

1. For a Y-neighbor W with support R use U−R. Its length is
   at least 1−m>.775. All four neighbors are in R's unit
   disk, including the F-neighbors by definition of F. Hence
   W maximizes distance from R and its ray is closest in angle
   to U−R among the four, allowing ties.
2. For an F-neighbor i with partner P use U−P, of length
   at least D−m>.775. The same closest-ray property follows
   since iP=D is the diameter.
3. For a Z-neighbor take its globally exposing outward unit
   normal. It too selects its ray by maximal dot product.

These closest-ray assertions use equality of the four radii
about U. Any two assigned vectors make angle below 120°:
two difference vectors differ by at most D<1.2<√3(.775),
and a normal n at V in Z satisfies n·(U−R)>−m by n·(V−R)>0
for the relevant active vertex R. There is at most one normal.
The four directions therefore fit in a single arc of width
below 120°: lift about one of them, giving span below 240°,
which must then be below 120° by the extreme pair.
But each assigned direction lies in the closed angular cell
of its ray among the four. Each cell has width at least 60°,
being bounded by the midpoints of the neighboring gaps.
Meeting all four cells requires traversing at least two
complete cells, impossible even allowing shared endpoints.

Now every length other than D occurs at least twenty times
by the planar diameter bound and the counterexample assumption.
Counting minimum pairs gives
```
 20 ≤ |M| + |A′| + |J| − L + 3 = |M| + 21 − L.
```
Here |A′|+|J|=18 since only U is omitted. Combining this
with the lower bound on L proves (1).

## The path 3–0–2–5

Assume the induced graph in the theorem. By 1720 as used in
1791 there are at least eight active vertices, so there are
at most seven unit hull pairs by
[1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md)
and [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md).
Write e for this count, j for the number of nonvertices with
two contacts, t for the number with none. By the disk facts
of [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md),
```
                  e+10−t+j ≥20,       j≥3.
```
Each double occupies a different successive-center junction.
Call the junction from i to i+1 slot i, indices modulo six.

The isolates 1 and 4 have noncenter diameter partners P and
Q respectively. Crossing with all three indicated diameters
puts P in the open center chain from 3 to 5 through 4 and Q
in the open chain from 0 to 2 through 1. Thus P and Q are
distinct, and every partner of 1 or 4 is in its corresponding
chain. The two slots containing P,Q in their hull gaps are
vacant by [1644](../n19-h9-matching-outside-fan-1644/theorem.md):
each isolate has no center partner, every center arc including
endpoints has a nonvertex witness, and D<√2. These vacancies
are in {3,4} and {0,1}, respectively, so j≤4.

Both flanks 23 and 50 are shorter than one. Indeed 23 is
disjoint and noncrossing with 1P; a unit 23 would force
both diagonals to be diameters by strict diagonal sum and
the absence of intermediate lengths, impossible at 13.
Likewise use 4Q for 50. Since j≥3 at least one of slots 2,5
is occupied. For a flank length x<1 the junction is at
distance
```
 √(D²−x²/4)−√(1−x²/4) < √(D²−1/4)−√3/2
```
from its common pivot, by the bisector formula and strict
increase in x. The other circle intersection has distance
above one and is impossible. Thus m is smaller than the
right side, which is precisely the strict gap. By 1725
we have t≥1, so e≤7 and j≤4 force t=1 and j=4.

Finally f≥2, and the graph of the h counted sides within F
is a union of paths (F is a proper subset of H). The vertices
1,4 cannot lie in the same component because they have
disjoint diameter partner sets. Hence h≤f−2.
Among 0,2,3,5,P,Q there is no pair with identical singleton
partner sets: 0,2 are pivots, while 3,5,P,Q have respective
partners 0,2,1,4. This list lies in A′. Only the third
noncenter hull vertex could add a side to M, and it can
add at most one since two such sides would force two of
the six listed vertices to have the same singleton set.
If this third vertex is inactive it adds none. Thus k≤1.
We obtain h+k≤f−1, contradicting (1).

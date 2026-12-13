# Two four-vertex paths: the one-unsupported alternative is impossible

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose exactly six hull vertices have a contact at the
second-largest distance with a nonvertex. Number these centers
cyclically 0,…,5, and suppose their **induced** diameter graph
is one of
```
        I   01,02,15            II   02,03,13 .
```
Then exactly seven hull pairs have the second-largest length.
Writing j for the number of nonvertices with two such contacts
and t for the number with none, the only possibilities are
```
              (j,t) = (3,0) or (5,2).
```
In particular one unsupported site is impossible. This is a
necessary reduction, not an exclusion of either graph.

## Setup and gaps

Use the setting of [1795](../n19-h9-six-centers-separated-isolates-path-excluded-1795/theorem.md),
**its minimum budget**, not the exclusion specific to 02,03,25.
Write H for the nine strict vertices, I₀ for the ten nonvertices,
C for the six centers, D for the diameter, one for the second
length, m for the minimum. Write A for all diameter endpoints,
Z=H−A, z=|Z|, and
```
 F = {i in A with no diameter partner in C},
 A′=A−F,      f=|F|.
```
In particular F includes both isolated centers and need not
equal that pair. As in 1795 we have z≤1, C⊆A, D<6/5. If e
counts unit hull pairs then e≤7 and e+j≥10+t. Each of the
j doubles occupies a distinct slot i (the junction for centers
i,i+1 modulo six). These facts use the same predecessors
[1791](../n19-h9-six-centers-exactly-two-isolates-1791/theorem.md),
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md),
[1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md),
[1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md)
and [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).

Take the diameter from an isolated center to a noncenter P.
Crossing with 01 in I or with 02 and 13 in II puts P in the
open center gap 0 or 1, respectively. This slot is vacant by
the outside-fan lemma of [1644](../n19-h9-matching-outside-fan-1644/theorem.md):
the partner sector of the isolate is empty, every center has
a nonvertex witness, noncenters are strictly below one to
nonvertices and D<√2. Hence j≤5.

The two flanks between the two center partners of each internal
path vertex are 12,50 in I and 23,01 in II. Each has length
below one. Indeed each is disjoint and noncrossing with the
diameter to P just used. A unit flank would force both diagonals
to be diameters by strict diagonal sum and the gap above one;
the diagonal joining a flank end to the isolate is not one.
Each flank is a successive-center pair. For partner separation
x≤1 put
```
       w(x) = √(D²−x²/4) − √(1−x²/4).
```
This is the distance from the pivot to the intersection of
its two partners' closed unit disks, by projection onto the
bisector; the nearest point is the nearer circle intersection.
An occupied flank gives an actual distance w(x), as the farther
circle intersection is over one from the pivot. Since w increases
strictly, j≥4 forces m≤w(x)<w(1) at one of the two flanks, i.e.
```
                  D²−1 > m²+√3 m.                              (1)
```
Here one slot other than the flanks is already vacant. By
1725 this requires t≥1. Thus it suffices to rule out t=1:
for t=0 we get j=3, e=7, while t≥2 forces j=5, t=2, e=7.

Assume now t=1. Then j≥4, e≥6, (1) holds and m<.225.
Let U be the unsupported site, Y=I₀−{U}, J=Y∪F∪Z.
Use the following consequences proved in the minimum budget
of 1795:

* J is strictly convex, its minimum pairs are sides, and
  no minimum joins Y to F. Each center's unit disk contains J.
* Minimum pairs within H are hull sides; active-active ones
  have identical singleton diameter neighborhoods. In particular
  none joins F to A′. Each active site has at most one minimum
  to I₀∪Z, and each inactive site has at most one to A.
* U has at most three minimum neighbors in J.

## One extra charge

If U has any minimum neighbor i in A′, it has at most **two**
minimum neighbors in J. Here is the local argument, adapting
[1434 part 3](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
without requiring a center in every diameter chain.

Choose a center P at diameter from i. Put q=U−P and r=|q|.
Then 1≥r≥D−m>1−.14m>.96 by (1). Any three proposed minimum
neighbors in J belong to the P disk. Their rays from U are
within 100° of −q: their cosines against it are at least
```
              (r²+m²−1)/(2rm) > −.14/.96 > −sin(10°).
```
As in 1795, assign to each such neighbor W a vector:
U−R for W in Y with supporting center R; U−R for W in F with
diameter partner R; or a globally exposing outward unit normal
at W for W in Z. It selects its own ray as a closest ray
among the three by maximizing the dot product. All assigned
vectors make angle below 110° with q: the difference vectors
have lengths above .775 and distance to q at most D<1.2
(hence cosine above −.2), and a normal has dot product with
q above −m, so cosine above −.3. Here sin(20°)>.3 and
sin(10°)>1/6, for instance by the triple-angle identity.
Yet in the indicated interval the middle ray's two angular
midpoints are within 70° of −q by the 60° minimum separations.
Its assigned vector must lie between these midpoints, impossible.

## A leaf-pair lemma with no intervening-center hypothesis

Suppose X₁,X₂ at distance m have the same singleton diameter
partner T in C, and both have minimum neighbors W₁,W₂ in Y.
Then W₁W₂ is a side of J. Moreover if W₁W₂=m, then w(m)=m.

Set T=(0,0), X₁=(−m/2,B), X₂=(m/2,B), where
```
       B=√(D²−m²/4)>1+√3 m/2
```
by (1). Write Wᵢ=Xᵢ+m(tᵢ,−vᵢ). Since Wᵢ is in T's unit disk,
vᵢ>√3/2, |tᵢ|<1/2 and tᵢ²+vᵢ²=1. Thus the two sites are
distinct with strictly increasing abscissas.

They are both on the upper boundary of J. Indeed a supporting
center R at Wᵢ gives the exposing normal n=Wᵢ−R. Its vertical
coordinate must be positive: otherwise
```
  D² ≥ |R|² = |Wᵢ|²+1−2n·Wᵢ
     ≥ (B−m)²+1−2m > .96²+1−.45 > 1.2² .
```
Therefore any intervening vertex on this upper boundary has
abscissa strictly between theirs, and ordinate B−km with
√3/2<k≤max(v₁,v₂), using the unit disk and the chord.
Put b=1/2−min(|t₁|,|t₂|)>0. Since √(1−t²) on [0,1/2]
has derivative bounded in absolute value by 1/√3,
we have |vᵢ−k|≤b/√3. The horizontal separation between the
two W's, divided by m, would then be at least
```
   2√(1−b²/3) ≥ 2−2b²/3 > 2−b ≥ 1+t₂−t₁,
```
by the minimum distances to the intervening vertex, impossible.

If W₁W₂=m then t₁=t₂. Indeed d=t₁−t₂ must be nonnegative,
and 2d=d²+(v₁−v₂)²≤4d²/3 with d<1. Thus the four sides give
a rhombus. If the common t is positive, W₁ lies strictly in
the T disk since W₂ has the same ordinate and larger absolute
abscissa. A supporting center R at W₁ is not T. The normal
W₁−R has negative horizontal coordinate since W₂ is also in
R's disk. Its vertical coordinate is positive as above.
The vector X₁−W₁=m(−t,v₁) therefore has positive dot product
with that normal. This forces X₁R>1, impossible since X₁
has only the diameter partner T. Negative t is symmetric.
At t=0 the same dot-product test forces R=T, so
(B−m)²+m²/4=1 and B−m>0, giving w(m)=m.

## Saturating the budget

Let M be the H-sides in A′ whose endpoints have identical
singleton partner sets. The finite check below gives |M|≤1
in both graphs at e=6,7. Write

* h for the number of **actual minima** within F and v
  for their count between F and Z;
* a for the number of vertices in A′ with no minimum to I₀∪Z,
  b for three minus the number of minimum neighbors of U in J,
  and r for the number of sides of J longer than m not incident to F;
* M₀ for the number of actual minima in M.

The sides of J incident to F number at least f+1, of which
only h+v are minimum. Thus, counting minimum pairs,
```
 20 ≤ M₀ + |A′|−a + |J|−(f+1−h−v)−r + 3−b,
                    f+a+b+r ≤ h+v+M₀.                          (2)
```
Here |J|+|A′|=18. We have h≤f−1, v≤z≤1, M₀≤1.

In fact w(m)<m. Otherwise both internal path vertices would
lack a minimum to I₀∪Z: each has two center partners at
separation x>m (one is itself a nonleaf), hence w(x)>m.
But a≥2 violates (2).

If v=1 then z=1. If in addition h<f−1, (2) forces M₀=1
and a=b=r=0. Both endpoints of that M side must have
minimum neighbors in Y, since Z is already used by F and
b=0 excludes minima between U and A′ by the extra charge.
The leaf-pair lemma and r=0 then give w(m)=m, impossible.
Thus v=1 requires h=f−1.

If v=0 then (2) forces h=f−1, M₀=1, a=b=r=0.
Again U cannot have a minimum to A′. Unless an endpoint
of M has a minimum to Z we get the same contradiction by
the leaf-pair lemma. In particular z=1 also in this case.

In summary, Z is a singleton and F consists of a single
chain of consecutive H-vertices sharing the same singleton
partner P, since h=f−1. There must be a minimum to Z from
a vertex of F or an endpoint of M. If f=2 then these two
F vertices are exactly the isolated centers. Their common
flank cannot be occupied since w(m)<m. This creates a
second vacancy besides the slot of P, so j≤4 and e=7.

## Inactive contact test and replay

For a prospective leaf i at minimum from the unique inactive
vertex Z₀, write Q for its diameter partner. The following
are necessary.

1. iZ₀ is a hull side. Every unit neighbor R of Z₀ in H
   is Q or a diameter partner of Q. Indeed iR≤1 for R≠Q;
   the disk-margin proof of [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
   uses only Z₀Q≤1, Z₀R=1, iQ=D and iR≤1 to exclude QR≤1
   under (1), not that Z₀ is a nonvertex.
2. If QZ₀=1, there is no unit neighbor V of Q in the open
   hull chain from Z₀ to Q going away from i. Otherwise the
   cyclic order i,Z₀,V,Q gives
   angle iZ₀V = angle iZ₀Q + angle QZ₀V.
   The first summand is above 150° by (1) as in 1795;
   the second is at least 60° since QZ₀=QV=1 and Z₀V≤1.
   This contradicts strict convexity.

Run `python3 -B verify.py | diff -u replay.txt -` with
assertions enabled. Fix the first center at hull position
zero. Place the other five in increasing order. Extend the
prescribed diameter set by arbitrary edges with at least one
noncenter endpoint, requiring every disjoint pair to cross,
every center active and at least eight active vertices.
Enumerate unit sets of size e avoiding diameters. For two
noncrossing disjoint edges, a unit and a diameter require
both diagonals to be diameters, and two units require at
least one, by strict diagonal sum. These are the only
mark filters. First verify |M|≤1 for every label. Then
filter to the singleton inactive vertex and the necessary
common-leaf chain, discarding f=2 at e=6. The final 634
raw labels all fail the inactive contact test for every
eligible endpoint. No metric feasibility of any enumerated
label is presumed.

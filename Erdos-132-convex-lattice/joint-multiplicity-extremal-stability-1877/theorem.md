# Deficit and stability for simultaneous short and long multiplicities

For n distinct planar sites normalize the second-largest distance
to 1. Let D>1 and m be the diameter and minimum distance, let
p=D²−1, and let N,M be the unordered multiplicities of 1,m.
Use the partition A,B,U and H=A∪B of the
[joint multiplicity theorem](../joint-shortest-second-longest-multiplicities-1872/theorem.md):
A consists of diameter endpoints, B of unit endpoints outside A
and U of the other sites. Put a=|A|, b=|B|, h=a+b, F=3h−2N≥0.

**Theorem.** Uniformly over planar sets as n grows,
```
                4N+3M ≤ 9n−F/2 + O(√n).                    (1)
```
Suppose a sequence has min(N,M)≥9n/7−z, with 0≤z=o(n). Then
```
      F=O(z+√n),          h=6n/7+O(z+√n),
      a,b=3n/7+O(z+√n),   |U|=n/7+O(z+√n).
```
All but O(z+√n) of B have exactly two unit neighbors, both in
A. Moreover
```
                       (D²−1)/m → 0.                       (2)
```
These are necessary conditions, not a uniqueness assertion.

## Strengthening the charge

The [joint theorem](../joint-shortest-second-longest-multiplicities-1872/theorem.md) proves
M≤3n−2h+2F/3+O(√n); we replace 2F/3 by F/2. The cases
m<D−1, p<m/2 and its minor cases a≤2 or b≤1 already hold
without the F term, by §§1–3 there. In the middle range
m≥D−1 and p≥m/2, use exactly the good-tile rules of §§2–4
there, with β=.01. Write C for the count of retained shortest
edges of types A–A and A–B in good tiles. It suffices to show
```
                     C ≤ a+L+l/2 ≤ a+F/2,                  (3)
```
where L sums the numbers of excess diameter leaves beyond one
per pivot and l counts sites in B with just one unit neighbor,
belonging to A. The second inequality is the
[leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md).

Recall that a mixed edge iX counted in C, i∈A and X∈B, forces
every unit neighbor P of X to be a diameter mate of i. For a
nonleaf i, no other active site can share such a neighbor X in
the mixed graph, and if there are at least two mixed edges at i,
their other ends are funded singles by §5 of the joint theorem.
In fact the number d of such edges is at most **two**. For each
of them the direction (i−X)/m makes angle ±θ with the normal
(i−P)/D, where cos θ=(p+m²)/(2Dm) is fixed. Those normals lie
in an arc of width ≤β, so the possible directions lie in two
arcs each of width ≤β. Each admits at most one neighbor by
the π/3 separation of shortest directions. Thus the excess over
one per nonleaf is at most 1/2 per funded single used there.

At a pivot P with k≥1 leaf neighbors, let e be the number of
edges inside that leaf group counted by C. We have e≤k−1 and
each leaf has at most two such neighbors by the arc order.
Let d_i count the mixed edges in C from each leaf i, and l′
the number of distinct opposite sites used. Each such site
is a funded single at P. Both sides have mixed degrees at most
two, since these chords connect the D-circle and unit circle
at P with a fixed unsigned angular offset φ.

For every shortest leaf edge ij we have d_i+d_j≤2. Indeed the
same offset sign cannot occur at both leaves: rotating by that
angle and scaling by 1/D sends i,j to distinct sites just m/D
apart. If φ=0 the degrees are already at most one. Thus
```
        2e ≤ ∑_i deg_e(i)(2−d_i) ≤ 2∑_i (2−d_i).
```
Consequently e+∑d_i−k≤k, which is at most k−1+l′/2 when
l′≥2. When l′=0 the claim follows from e≤k−1. For l′=1
we have ∑d_i≤2, giving excess at most one for k≥2 (including
k=2), and no excess for k=1 because then ∑d_i≤1.

The common-partner rule of §4 there ensures the A–A edges
in C are all in these groups, and no funded single is reused
in different groups or at a nonleaf. Summation proves (3).
Substitution gives (1), equivalently M+N≤3n−h/2+O(√n).

## Structure forced by near equality

Let E=z+√n. From (1) both N and M are 9n/7+O(E), and F=O(E).
This gives h=6n/7+O(E). The
[top-gap estimate](../second-distance-excess-top-gap-1878/theorem.md)
gives p=O(n⁻²) and a≥N−n by its skeleton count. Thus for large
n we have D<√2 and a≥3. Apply the leaf charge to H itself,
where the two long levels have the same pairs. With its notation
q for occupied gap pairs, r for cut endpoints, v for sites with
two A contacts and no cut, and l for funded singles, we have
```
     b=r+l+v,      N≤h−L+q+v,       v+2q≤min(a,b−l).
```
In particular F≥2L+2q+|a−b| and F≥2L+2q+l. It follows that
a,b=3n/7+O(E), L,q,l=O(E) and v≥N−h−q=b−O(E), proving the
population assertions.

If m<D−1, there are no mixed shortest edges between A and
its complement. Any pair in A at distance m has identical
diameter mates by the triangle inequality and hence consists
of leaves with a common mate (two common mates are impossible
as in §4 of the joint theorem). Thus there are at most L such
pairs by the leaf arc count. Brass's bound on the complement,
as in §1 there, now gives M≤L+b+3|U|+4=6n/7+O(E), impossible
for large n.

## Eliminating a positive relative top gap

If (2) fails we may therefore take a subsequence with
τm≤p≤(D+1)m, where 0<τ≤1/2 is fixed. Repeat the good-tile
construction of the joint theorem with β=τ/100, retaining
**all** long normals. The loss in discarded edges and long
sites is O_τ(√n). In a good tile the projection tilt may be
taken between β and 2β beyond the normal arc. Thus at B
outdegree toward B∪U is still at most one, and no edge goes
from A to B∪U because 3β<τ/(2D). All other outdegrees are
at most three by the open semicircle.

The common-partner rule now holds even up to distance 4m
for two active sites in one good tile. Indeed their partners
are at most 4m+β+2(D−1)<τ/8 apart for large n, whereas
different mate sets require a pair at distance ≥p/(8m)≥τ/8
by the squared-distance identity of §4. The mixed shortest
edge rule holds for the same reason. All estimates proving
(3) consequently still hold with this smaller β.

The bound M≤b+3|U|+C+O_τ(√n) now implies C≥a−O_τ(E);
also C≤a+O(E) by (3). In particular at least b−O_τ(E)
edges must be oriented from B toward B∪U within good tiles,
by summing outdegrees. At most L edges of C are A–A,
and at most 6l mixed edges use funded singles by the degree
bound. No mixed edge in C meets a cut endpoint by the
mixed shortest edge rule. Thus at least a−O_τ(E) edges of
C join an active nonleaf i to a site X in B with two unit
neighbors. These edges form a matching by §§4–5 of the joint
theorem: two active partners prevent sharing X, and the
bisector rule prevents i from having another such neighbor.
Call the matched B sites typical. Only O_τ(E) of B are not.

Within each good tile distinct typical X,Y have separation
**greater than 2m**. Otherwise their matched active sites
would lie at distance ≤4m there, forcing both to be leaves.
In particular no retained B–B shortest edge in a good tile
has two typical ends, and no U site in a good tile has two
typical neighbors there. Thus at most 6 times the number of
atypical B sites, plus |U|, edges can go from B toward B∪U
within the good tiles. This contradicts the required
b−O_τ(E), since b−|U|=2n/7+O(E). This proves (2).

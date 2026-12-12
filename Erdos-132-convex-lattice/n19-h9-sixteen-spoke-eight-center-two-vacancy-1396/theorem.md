# Eight centers and six occupied junctions: a line-packing obstruction

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices.
Normalize the second-largest length to one. Suppose exactly eight
hull vertices have unit contacts to the remaining ten sites,
all ten of those sites have such contacts, and there are sixteen
contacts in total. Write D for the diameter and m for the minimum.
Then
```
                      D²−1 ≤ m²+sqrt(3)m.
```
Each vertex with two diameter partners among the eight centers
uses a different **unoccupied** junction between those partners.
There are at most two such vertices.

In particular this is a necessary reduction in the four-mark
branch of [1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md),
not an exclusion of that branch. No numerical search or assumption
about which four hull pairs are marked is used.

## Setup

Let H be the strict hull vertices, C the eight centers (vertices
with contacts), T the remaining vertex of H and I the ten other
sites. Call the graph of all diameter pairs G, its nonisolated
vertices A, and its neighbor sets N(i). Every center is active
(in A): without a diameter partner its off-hull contact would be
a farthest point, impossible by strict convexity of squared
distance. Write J=I if T is active and J=I union {T} otherwise.

We recall the local facts from
[1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
and [1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md),
not their counts of single contacts. Off-hull pairs are shorter
than one and off-hull sites are at most one from each hull
vertex. The eight positive short arcs bounding the intersection
of the center unit disks follow center order. Every supported
site belongs to one open arc or a junction of two successive
arcs; thus there are six occupied junctions and four sites with
a single supporting center, called singles. The supporting disks
expose I; an inactive T belongs to all those disks and is itself
a strict hull vertex. Therefore J is strictly convex. The
perimeter of I is less than π by the width formula, so m<.315.

Disjoint diameters cross, the diameter graph has no triangle
or four-cycle, and every intermediate diameter neighbor in
radial order must be T by the fan bound. Thus G has maximum
degree three, with T in the middle of **every** degree-three
fan, and the graph on C has maximum degree two. Two center
partners of any vertex are consecutive in C. Indeed an intervening
center on the chain avoiding that vertex would need a diameter
meeting or crossing both arms, forcing a third center partner.

No side of the center polygon is a diameter. For a side XY, a
diameter in C must then meet X or Y. All eight centers would
be among X,Y and the center neighbors of X,Y,T, at most
2+1+1+2=6 distinct vertices after omitting the known edge XY.
Likewise a side XY that is a flank (the two center partners of
one vertex) has length **below one**. If it had length one,
every disjoint diameter in C would force both diagonals in its
quadrilateral with XY to be diameters by the strict diagonal
sum. Again all centers would be among X,Y and the center
neighbors of X,Y,T. The common partner cannot be T if XY spans
T in hull order, because both arms would be hull sides; a
diameter hull side would force every diameter to meet it and
account for at most six active vertices. If the common partner
is in C, the count is at most 2+3+2=7. In the remaining case
XY is an actual hull side, so the same diagonal argument
applies to **every** disjoint diameter, including ones at T;
the two ends and their center neighbors account for at most six
centers.

G contains three disjoint edges. If all eight centers have
partners in C, a graph of maximum degree two without isolates
on eight vertices and with no triangle has a matching of size
at least three (use paths and cycles). Otherwise at most two
centers lack a partner in C because they must be adjacent to T.
The induced graph on C then has at least six nonisolated vertices,
so contains two disjoint edges; add the edge from T to an
isolated center of that graph.

For two disjoint diameters the smaller angle between their
unoriented lines is at least
```
 ε = 2 acos((D+1)/(2D)),   or    δ = 2 acos(1/D)
```
when no diameter joins their two endpoint sets in the latter
case. Indeed orient the vectors to this angle; their sum,
of length twice D times the half-angle cosine, is a sum of two
opposite sides of the quadrilateral. At most one such side is
a diameter by crossing. Packing three directions on the circle
of length π gives ε≤π/3, so D≤1/(sqrt(3)−1)<1.37.

## Minimum accounting

Suppose to the contrary that p=D²−1>m²+sqrt(3)m. Apply only the
local strict-cone facts of 1371 under this inequality. For clarity:

* Each minimum pair within A is a hull side joining two leaves
  with the same diameter partner. Write M for these pairs and
  k=|M|. Each pair in M has a unique common neighbor,
  possibly the same for two pairs.
* An active vertex has at most one minimum to J, called a mixed
  minimum here. Vertices with a common diameter partner cannot
  share their mixed neighbor. An inactive T can serve as a mixed
  neighbor only once. These follow from the open 30-degree cones
  and the inward semicircle at T in 1371.
* For a mixed minimum from i to I, every supporting center c
  satisfies
  ```
      c≠i,    ic not in M,    c in N(i) union N(v) for every v in N(i).
  ```
  In particular the supporting centers are in i's own component.

Every minimum within J is a polygon side by the
[normal test](../n19-h9-at-least-two-second-pairs-1325/theorem.md).
For two members of I the supporting unit normals differ by at
most D+m<sqrt(3). For inactive T and X in I with TX=m, let n be
a supporting outward unit normal exposing T in the entire set.
For a supporting center U of X,
```
 n·(X−U)=n·(X−T)−n·(U−T)>−m>−1/2,
```
so the normal difference is again less than sqrt(3).

Let L be the number of J sides not at m and r the number of
vertices in A without a mixed minimum. As D is rare, the minimum
must occur at least twenty times. Counting gives
```
               20 ≤ k+|A|−r+|J|−L,     r+L ≤ k−1.              (1)
```
In particular k≥1.

Fix a pair of M, with leaves U,V and common neighbor P. G on
A is a forest. Indeed any diameter cycle is odd: relative to
one edge of a cycle, the other vertices along the path between
its endpoints alternate sides by crossing, and its first and
last interior vertices lie on the same side: otherwise the
two edges incident to the chosen edge at opposite ends could
not cross. (Triangles are already excluded.) Thus the number of
interior vertices on that path is odd. P cannot lie on a cycle since it already has two leaves
and degree at most three. The edge PU is therefore disjoint
from a prospective odd cycle, whose vertices cannot alternate
sides of its line. This is impossible.

When P has degree two, its two leaves give an isolated three-site
path. When it has degree three, T must be one of U,V: otherwise
T lies between them on the hull chain avoiding P, although UV
is a hull side. Then T is itself a leaf, so no **other** vertex
has degree three. This group uses at least four vertices and
contributes at most two minimum pairs, since only consecutive
leaves can be joined in M. All other groups contributing to M
are disjoint three-site paths. In particular k≤3.

## All sides of J cannot be minimum

Assume L=0. At most two vertices lack a mixed minimum by (1);
three disjoint diameters ensure that both ends of some diameter
have mixed minima. Between their neighbors the shorter path on
the ten- or eleven-gon J has at most five edges. Thus D≤7m.
Consequently
```
               (48/49)D² > 1 + sqrt(3)D/7,     D>8/7.
```
For the last implication the difference of the two sides increases
for D≥1 and is negative at 8/7 (671<392 sqrt(3)).
It follows that δ>1 and ε>7/10 in radians, by
cos(1/2)>7/8 and cos(7/20)>15/16. The two arms PU,PV
make the acute line angle
```
                 β=2 asin(m/(2D)) ≥ m/D ≥ 1/7.
```

Delete U,V,P from the forest on A. We need one of two selections:

1. three disjoint edges in the remaining forest; or
2. two disjoint edges with no further edges among their four
   ends and no edges from those ends to P.

Here is a direct verification. If P has degree two, the remaining
five or six vertices have no isolates. In distinct components
choose one edge apiece for selection 2. If connected, a path of
four edges gives selection 2 using its end edges. A tree of
diameter at most three and maximum degree three on five vertices
would need degree three, impossible as five vertices remain only
when T is inactive. On six vertices it would be two adjacent
degree-three vertices with two leaves each: both would need T
as a neighbor, impossible in a tree.

If P has degree three, six vertices remain. They induce paths
of maximum degree two; only P's third neighbor W can be isolated,
and W has degree at most one there. If all path orders are even,
use selection 1. Otherwise the path orders are 1+5, 1+2+3 or
3+3. For the first use the end edges of the five-vertex path;
for the last two use one edge per nontrivial path avoiding W.
These give selection 2.

In selection 2 include the two original arms among the chosen
lines. All cyclic gaps between consecutive directions other
than a possible gap between the arms are at least δ. The sum
is thus greater than 3+1/7=22/7, impossible, also when the arms
are nonadjacent. In selection 1 there are five lines. If the
arms are nonadjacent the sum exceeds 5·7/10>π. If adjacent,
contract their gap in the cyclic list. The other four gaps are
at least ε and **at least one is at least δ**. Indeed if all
four had an additional diameter joining their endpoint sets,
contract the selected two-arm tree and each of the three disjoint
selected edges in G. The four additional edges would give a
cycle on the four contracted vertices, contradicting the forest
property. The angle sum therefore exceeds 1/7+3·7/10+1>π.
This proves L≥1.

## The remaining minimum pairs

By (1), k≥2 and r≤k−2≤1. First suppose no pair of M uses a
degree-three neighbor. Two isolated three-vertex paths then
occur. The remaining two or three active vertices form a single
edge or another three-vertex path. The six leaves need distinct
singles whenever their mixed neighbors are in I: a leaf can use
only its partner or that partner's other neighbor as support;
these cannot jointly support a site since a diameter is not a
center side. Different components have disjoint support lists.
Within a three-vertex path the two leaves cannot share a mixed
neighbor; within an isolated edge their required support centers
differ. Four singles and possibly one inactive T leave at least
one failure if T is inactive (then k=2), or at least two if
active. Both contradict r≤k−2.

It remains to have a degree-three neighbor P for a pair of M.
Write its three neighbors in fan order as U,T,W, with U,T the
two leaves of the minimum pair. All nine vertices are active.
The only possible supports for mixed minima of U,T lie in
{P,W}, since T is not a center and U cannot support T's mixed
neighbor. As PW is a diameter, these minima would be to two
distinct singles. If W is a leaf, its mixed minimum likewise
requires a third distinct single (supports in {P,U}).

* If W is a leaf, five vertices remain in other components:
  either paths of orders two and three, or one path of order
  five. In the former case at least seven leaves need different
  singles, impossible with r≤1. In the latter k=2, so every
  active vertex needs a mixed minimum. The two ends of a path
  A,B,C',E,F of order five cannot use one single. Its center
  would have to be C' by the support rule. The two neighbors of C'
  in center order are A and F, by the flanks at B,E. Hence
  the angle AC'F contains the ray C'B and is greater than 60
  degrees by AB=BC'=D and AC'<1. But two points within m of
  the same site at distance one from C' subtend at most
  2 asin(m)<60 degrees. This again requires at least five singles.
* If W is not a leaf, k≥2 requires a separate isolated three-vertex
  path, and k=2 since there is no room for a second such component.
  All vertices must have mixed minima. The leaves of the separate
  path take two singles at its middle vertex since they form a
  minimum pair. U,T take the other two, outside that component.
  The separate middle vertex can use only sites supported by
  its two leaves, by the support rule. It must therefore use
  their occupied junction. Its mixed distance is w(m)=m, where
  ```
       w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
  ```
  But P's two center partners U,W have separation x>m: they
  are not consecutive hull vertices. All sites of I lie in the
  two corresponding disks, whose projection along the bisector
  bounds their distance to P below by w(x)>w(m)=m. This rules
  out P's mixed minimum.

All cases contradict (1), proving the theorem's inequality.

## Consequences for vacancies

An occupied junction of the two center partners of a vertex
with flank length x<1 is at distance w(x) from it (the other
circle intersection is farther than one). This would give
m≤w(x)<w(1), exactly the strict inequality just ruled out.
Different such vertices have different flanks by the four-cycle
obstruction, so there are at most two.

In particular the induced diameter graph on C has the following
possible component orders, omitting isolated vertices in the last
column. Let a count centers having only T as a diameter partner.

| a | Nontrivial components on C |
|---|---|
| 0 | 2+2+2+2, 2+2+4, or 2+3+3 |
| 1 | 2+2+3 |
| 2 | 2+2+2 |

Indeed a≤2. The number of degree-two vertices on C has the same
parity as 8−a, is at most two, and is at most one if a=2 because
T then also uses a vacancy. No cycle is possible with at most
two degree-two vertices. This table is necessary only and does
not classify the remaining marks or prove realizability.

# Three isolated centers and a diameter path: a cycle obstruction

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, take nine strict hull vertices and six
second-length spoke centers. Suppose the diameter graph induced by
the centers consists of a three-vertex path and three isolates.
Normalize the second length to one; write D for the diameter and
m for the minimum. Under the strict gap
```
                  D²−1 > m²+sqrt(3)m
```
at least one nonvertex has no spoke. If exactly one has no spoke,
the hull parameter k below equals three, every eligible minimum
side in M₀ has length m, and the sole inactive hull vertex, if
present, has a minimum to an isolated center. There is one loss
in the cycle or in the mixed pairs specified below.

These criteria and occupied flanks reduce 14,701 labels to 911.
Neither this path nor any other induced graph is ruled out here.
In particular the path assumption is explicit, not an assumption
about triangles in general.

## Diameter census

Use [1536](../n19-h9-six-centers-four-isolates-strict-gap-1536/theorem.md)
for notation and local arguments, but not for its one-edge census
or numerical conclusion. Write H for the strict hull, C for the
centers, V=H−C, I for the ten other sites. Unit H-pairs are marks;
unit H-to-I pairs are spokes. By
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
all distances to I are at most one, pairs within I are below one,
and if Y consists of the sites in I with spokes, t=|I−Y|, j is
the number of occupied junctions of successive center unit disks,
there are 10−t+j spokes, j≤5. Thus e marks give
```
                  t≤b=e+j−10.
```
We have e≥6 since e=5 would force fifteen spokes, impossible
for three isolates by
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md).

As in [1532](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md),
enumerate all graphs G on nine cyclic vertices in increasing edge
order, allowing every stopping point and requiring disjoint
diameters to cross. Choose the three noncenters as 0,u,v with
u≤v−u≤9−v by rotation and reversal. Require each center active
and none intermediate in any diameter fan. Select exactly two
center diameters on three vertices. Let S(i) be the diameter
partners of i, N(i)=S(i)∩C. Let A be the active vertices, Z=H−A
and F the three isolated centers (those with N empty). Define
M₀ as the hull sides whose ends have identical singleton diameter
neighborhoods, and k=|M₀|+|Z|.

The checker finds the following 198 graph-placement labels by
the two steps in **center** order:
```
 steps \ k      0    1    2    3
    1,2        13   30   34   33
    2,3        10   28   19   31
```
It verifies the following facts throughout:

* |Z|≤1. There is no diameter triangle or four-cycle. There
  exist three pairwise-disjoint diameters with no additional
  diameter on their six ends. Thus D≤2/sqrt(3) by orienting two of their vectors
  within 60° of each other and bounding the norm of their sum
  by the two cross lengths, at most two in total.
* For each f in F with unique diameter partner P and each
  R in N(P)−{f}, both open chains from P to R contain a
  center outside N(P). That is, the exceptional set E of
  1536 is empty.
* For two leaves in F whose respective partners P,Q are at
  diameter, Z is empty and both open chains from P to Q
  contain a center.

## Strict-gap count

Assume the strict gap. Then m<sqrt(D²−1/4)−sqrt(3)/2<.18
and D>6m (use 1+sqrt(3)m−35m²>0 on this interval). Put J=Y∪Z.
The local minimum arguments of 1536 now apply:

* Within A every minimum is in M₀; each active vertex has
  at most one minimum to I∪Z. The strictly convex J has
  minima only on its sides, by the diameter and unit support
  normals and the exposing normal for a possible z in Z.
* No f in F can have a minimum to Y, by local application 1
  there with E empty. In particular for fW=m, W supported
  by R, one has fR≤1 by isolation, so the disk-margin test
  would force every partner P of f to have PR=D. Absence
  of four-cycles gives a unique P. The intervening center on
  the shorter normal turn from the radial projection on Pf to
  W contradicts the projection being within m/2 of W.
* Each unsupported site and each z in Z has at most one
  minimum to F, by local application 2 using the last chain
  test above. Each unsupported site has at most three minima
  to F∪J by local application 3. These arguments require
  neither a particular number of isolated centers nor a chain
  condition on every diameter.

Count minima within A, within J, from A−F to I∪Z, from F to
Z, from I−Y to F∪J and within I−Y. This gives
```
 20 ≤ |M₀|+|J|+(|A|−3)+|Z|+3t+t(t−1)/2
    = 16+k+2t+t(t−1)/2.
```
In particular t cannot vanish. For t=1 the upper bound is
18+k.

## The cycle obstruction when t=1

Suppose both the J and A−F terms are attained. Thus J is a
cycle of minimum sides on nine or ten vertices, and every
active vertex outside F has a minimum in I∪Z.

**All those minima go to J.** In fact no active vertex i can
have a minimum to the unsupported site U. We give details of
the extra inactive vertex in the projection loss argument
of [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
Let K be the intersection of closed unit disks at all of H.
If iU=m, the projection X of i onto K satisfies
```
             |XU|² ≤ m²−(D−1)² < m²/4.
```
Here i is outside K by activity, U lies in K, and the strict
gap gives D−1>sqrt(3)m/2. In particular X is distinct from
every member of J. Moreover X belongs to the convex hull of
H: otherwise projection onto that hull decreases its distances
to all H, hence stays in K and decreases the distance to i.

If Z={z}, take a unit normal n exposing z on the full hull.
Intersect K with one further closed disk centered at z−Ln
of radius L large enough to contain H. This is possible since
n·(h−z)<0 for each other vertex h. The extra disk retains
U,X and all J, with z on its boundary. With or without this
disk we now have a strictly convex intersection with interior
(it contains J), X on the boundary and every J-site on the
boundary. Use the center normals at Y and n at z.

The J-side bracketing X must be longer than m by the chord
argument in 1434, Proof of 1. Indeed if it had length m, the
two chosen normals turn through less than 120° on their shorter
interval, since the norm of their difference is at most D+m for two
unit-disk normals, or their
dot product is greater than −m for one exposing normal and a
unit-disk normal. The corresponding boundary portion has no
other J-site since such a site would subtend the side at more
than 60°. Thus it contains X. As there, scaling the side to
[0,1] horizontally with X above it, U cannot be above it
by the supporting half-planes and minimum separation. The
angle subtended at X exceeds 60°, so its horizontal coordinate
is between −1/4 and 5/4: otherwise at height h the dot product
of its vectors to the ends is at least h²+5/16>h, the absolute
cross product. Hence U has depth below 1/2 and horizontal
coordinate between −3/4 and 7/4. It lies within one of the
ends at distance strictly below one in these scaled units,
impossible.

Now take the path hub and its two leaves. All three are in
A−F. Their minimum neighbors in J for either hub-leaf pair
have distance at least D−2m>4m. In a cycle of at most ten
edges of length m, there is at most one such vertex relative
to the hub's neighbor: the opposite vertex in a ten-cycle.
But the leaves cannot share a minimum neighbor W. For hub P
the two unit rays from W to the leaves each make angle below
30° with W−P by the strict gap and |W−P|≤1 (their cosines
are at least (D²−1−m²)/(2m)). This contradicts the 60°
separation.

Thus at least one of the two counts is short. For t=1 this
forces k=3, exactly one loss across these two counts and
saturation of every other term, as claimed.

## Replay

Enumerate mark sets of size e≥6, j from max(0,10−e) through
five and each set of j occupied junctions. Use the same tests
as 1536, Occupied flanks and replay:

* A noncrossing disjoint mark-diameter pair requires two
  diameter diagonals; two such marks require at least one.
* Any vertex without a center diameter partner is in the
  center-disk intersection and can have at most two marks
  to centers, with two requiring their unoccupied junction.
  For a noncenter outside every open chain of an unoccupied
  junction, each of its diameter partners must have two
  center diameter partners, and it cannot mark a vertex
  without a center diameter partner.

Call a label witnessed if **any** vertex, including the path
hub, has two center diameter partners at mutual distance x<1
whose junction is occupied. This gives the strict gap: the
junction is at distance sqrt(D²−x²/4)−sqrt(1−x²/4) from the
vertex (the other intersection is farther than one), strictly
less than the same expression at x=1.

For witnessed labels discard b=0, then b=1 with k≤2. For b=1
and k=3, if Z={z} a minimum fz to some f in F is necessary.
They must be adjacent on H by the inactive-vertex test of 1435
(the ray from z to f is within 30° of opposite the ray to a
partner P of f; any more extreme hull ray gives distance above
D to P). For every such P there must be no distinct R outside
{z,f,P} with zR=1, PR≤1 and fR≤1, by the disk-margin argument
of 1434 as in [1548](../n19-h9-four-isolates-full-support-1548/theorem.md).

```
            discarded by test          witnessed left     others
 steps      b=0    k≤2     z test       b=1    b≥2
  1,2      8869   1748       818       126    378          326
  2,3      2039    150       166        14     24           43
```
Run with assertions enabled:
```sh
python3 -B verify.py | diff -u replay.txt -
```
Labels can retain symmetries and inconsistencies. In particular
absence of the witness does not establish a weak gap.

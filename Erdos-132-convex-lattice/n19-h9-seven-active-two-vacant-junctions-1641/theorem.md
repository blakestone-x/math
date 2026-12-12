# An inactive pair costs two junctions

## A geometric lemma

Let K be the intersection of finitely many closed unit disks.
Suppose K has interior and its boundary consists of positive
circular arcs shorter than semicircles, with their endpoints
called junctions. Suppose two disk centers are at distance D>1.
If X,Y are in K, neither is a disk center, and XY=1, then
there are **distinct** junctions P,Q with

    XP ≥ 1,    YQ ≥ 1.

The junctions need not be sites. In particular the conclusion
does not require X or Y to be a junction.

**Proof.** If every junction is strictly within one of X,
so is every boundary arc. Indeed, on the unit circle about
a center A, with u a unit direction, the condition is

    |A+u−X|<1   iff   u·(X−A)>|X−A|²/2.

Since X differs from A this cuts out a single open arc
shorter than a semicircle whenever it is nonempty. If it
contains both ends it contains the entire shorter arc between
them. Thus the boundary, and by convexity all of K, lies in
the open disk, contrary to XY=1. This gives P and likewise Q.

In coordinates centered at the midpoint of the two specified
disk centers, with those centers (±D/2,0), each closed half
of their lens cut by the horizontal axis has diameter at
most sqrt(2−D)<1. Indeed for points (x,y),(x′,y′) with
y≥y′≥0 we have |x′|≤1−D/2 and

    (x−x′)²+(y−y′)²
      ≤ (|x|+1−D/2)²+1−(|x|+D/2)²
      = 2−D−2(D−1)|x|.

Reflect for the lower half. Thus no three points of K can
be pairwise at least one apart. A common junction P=Q
would give such a triple with X,Y. In fact every possible
P lies strictly on Y's side of the line of centers and
every Q strictly on X's side, with X and Y strictly on
opposite sides. This holds for every center pair at
distance greater than one.

## Application to nine hull vertices

In the exactly-nine-distance nineteen-point counterexample
setting of Erdős–Pach #132, suppose there are nine strict
hull vertices, exactly seven diameter endpoints and c≥5
centers. Normalize the second-largest distance to one.
A center here is a hull vertex at distance one from some
nonvertex. Write e for the number of unit pairs of hull
vertices (marks), s for the number of unit pairs touching
the ten nonvertices (spokes), t for the number of nonvertices
with no spoke, and j for the number with two.

**Theorem.** At least two of the c junctions of the center
disks are not occupied by nonvertices. Hence

    j ≤ c−2,   s ≤ c+8−t,   t ≤ e+c−12.

In particular with seven centers and exactly seven diameter
endpoints one needs at least five marks; at five marks there
are exactly fifteen spokes, all ten nonvertices are supported,
and the nonvertices comprise five doubles and five singles.

**Proof.** A farthest site from any fixed point is a strict
hull vertex by strict convexity of squared distance. Thus
all diameter endpoints are strict and each center is a
diameter endpoint: otherwise the nonvertex in a spoke would
be farthest. Every nonvertex pair is low (below one), and
nonvertices have at most two unit neighbors by the
[local degree lemma](../second-distance-local-degree2-1030/README.md);
another nonvertex exists. Nonvertices lie in all center disks.
They are noncollinear, as ten collinear sites give nine lengths
already from an extreme point on the line, all low.

By the [seven-active transfer](../n19-seven-active-transfer-1324/theorem.md)
there is a unit pair X,Y between sites not incident to any
diameter. These sites are farthest from each other, so are
precisely the two inactive strict hull vertices. In particular
neither is a center, both belong to K, and every distance from
either to a nonvertex is strictly below one.

There must be a diameter between two centers. The
[fan argument](../n19-h6-diameter-fan-1198/theorem.md)
implies that any vertex has at most two diameter partners
among the centers: any intervening diameter neighbor between
two others has no spoke. Thus in the absence of such an edge,
the 7−c remaining diameter endpoints would have to supply
partners for all c centers, forcing c≤2(7−c), false for c≥5.

For clarity, K uses just the c center disks. It has interior
since it contains the noncollinear nonvertices. The boundary
has c positive short arcs and c junctions by the disk argument
of [1234](../n19-h7-spoke-bound-1234/theorem.md):
each contributing circle meets each other disk in a short
closed arc, and their common part on that circle is nonempty
by an actual spoke. If it were a singleton, the spoke would
meet at least three centers, since two distinct intersecting
circles here cross transversely. The positive arcs form the
boundary cyclically, and every nonvertex double occupies a
distinct junction. This reasoning uses actual contacts, not
an assumption that every junction is occupied.

Apply the geometric lemma. Neither P nor Q can be a nonvertex.
It follows that j≤c−2. Counting the spokes gives
s=10−t+j. By the planar diameter bound the diameter is
already rare, so e+s≥20, proving the remaining inequalities.

## A previously open occupancy

Even **without prescribing the number of diameter endpoints**
or the mark count, seven centers, seven nonvertex doubles and
two unsupported nonvertices are impossible. Indeed the one
remaining nonvertex is a single. In precisely this occupancy,
[1455](../n19-h9-seven-centers-seven-junctions-inactive-hull-1455/theorem.md)
and [1459](../n19-h9-seven-centers-seven-junctions-two-inactive-necessary-1459/theorem.md)
require both noncenters inactive. All seven centers are active,
so the theorem gives j≤5, contradicting j=7.

This last use inherits the cited computer-assisted results.
The theorem itself does not presume that seven centers imply
seven diameter endpoints, or resolve all five-mark cases.

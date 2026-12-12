# An external disk that reaches the intersection must enter through a vacancy

**Gap localization.** Let a finite set C of at least three centers
be in strictly convex position in the plane. Let K be the intersection
of their closed unit disks, with interior and a boundary of positive
arcs, one for each center, in cyclic center order. Assume all but
one of the successive junctions are occupied by specified points I,
with exactly the two indicated disks tight there. Let P,Q denote
the consecutive centers at the missing junction, the gap. Suppose
that each center's arc contains at least one specified point, and
that W is an additional vertex in strict convex position with C.
Assume every specified point is **strictly within one** of W.

If some point Z of K has WZ≥1, then W lies on the open hull chain
from P to Q avoiding the other centers, in the cyclic order of
C∪{W}. Equivalently any W inserted in a different slot satisfies
```
                         max over Z in K of WZ < 1.
```
Only the specified junctions need be used for I.

### Proof

By moving W a sufficiently small distance directly away from Z,
if necessary, we may take WZ>1. All inequalities at the finitely
many specified points stay strict, and all orientations of triples
in C∪{W} are unchanged by a sufficiently small perturbation. The
claimed position concerns only this order.

Intersect K with W's unit disk. The new intersection has interior,
since there are interior points of K arbitrarily close to a
specified point. The new disk has a positive arc: the segment
from such an interior point strictly inside the disk to Z crosses
its circle strictly inside K. Every old arc retains positive
length because some point on it lies strictly inside the new disk,
even if this point is an arc endpoint. Each occupied junction
and a neighborhood of it on the old boundary are unchanged.

For clarity, these positive arcs follow center order also after
insertion. On a unit circle centered at A the directions u retained
by another disk at B satisfy
`u·(B−A)≥|B−A|²/2>0`, so each nonempty positive arc is a single
short interval of directions (intersect shorter-than-semicircle
arcs, unwrapping at a common interior direction). On its interior
the normal u points outward from the intersection and −u strictly
exposes A among the centers. Traverse the convex boundary in
positive order. The directions u, hence also −u, turn in the
same cyclic order as the outer normals of the convex polygon of
centers. Since every center contributes a positive arc, and its
strict exposing normals are in the interior of its own normal
cone, the orders agree. Thus W's positive arc can only insert
at the one adjacency not already preserved by an occupied
junction. This proves the lemma, including equality WZ=1.

## Seven centers at sixteen spokes

Use the nine-hull, four-mark, sixteen-spoke, seven-center sector
of [1402](../n19-h9-four-second-pairs-sixteen-spoke-seven-center-993-labels-1402/theorem.md)
for a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132. Normalize the second length to one, let D be the
diameter, let H be the nine strict hull vertices, C the seven
centers with spokes and V the two noncenters. Let G denote the
diameter graph on H; a mark is a unit pair in H. There is exactly
one gap.

**Theorem.** At most 160 labeled assignments of 1402 remain.
Among them, 159 have exactly three disjoint diameters and one
isolated vertex in the diameter graph **induced on C**. Every
diameter partner of this isolated center lies strictly in the
gap slot of the full hull order. The sole remaining alternative
in the labeling convention of 1402 is
```
        V=02       gap=56
        G: 05 15 16 26 37 48          marks: 04 06 25 27.
```
In every case `D²−1 ≤ 3−2sqrt(2)`. These are necessary conditions,
not assertions that the labels are realizable.

Indeed every noncenter W has strictly low distances to all the
specified points, since they are outside H and W has no spokes.
All seven positive arcs retain at least one occupied junction
as only one junction is missing. Any hull vertex i with **no**
diameter partner in C belongs to K, including when i is itself
a center. Thus if iW is a diameter or a mark, W must be in the
gap slot by the lemma. Apply this test to every such i in H,
not just to centers isolated in the induced graph. For the
mark case the perturbation above changes only an auxiliary disk:
the perturbed W need not realize the distance assignment.

The checker reads all 993 labels once. The diameter test removes
831, then the mark test removes two more. It verifies the stated
center graphs, that the maximum degree on H is at most two,
and that the full component sizes and counts are as follows:

| Component sizes on H | Matching and isolate on C | Exceptional label |
|---|---:|---:|
| 1,2,2,2,2 | 100 | 0 |
| 2,2,2,3 | 55 | 0 |
| 2,2,5 | 4 | 1 |

Each component is a path: in addition to the degree bound the checker
verifies that the edge count is nine minus the number of components,
so this is a forest. In particular there are four
disjoint diameters with **no** further diameters on their eight
ends. Take one edge from each nontrivial component, except that
a five-vertex path supplies its two end edges. Two of these four
lines have smaller angle at most π/4. Orient their vectors to this
angle; their sum has length at least 2D cos(π/8) and is a sum of
two cross-pair vectors of lengths at most one. Thus D≤sec(π/8),
giving the claimed bound.

For a replay, pipe the reserved label stream, including its footer:
```sh
python3 ../n19-h9-four-second-pairs-sixteen-spoke-seven-center-993-labels-1402/verify.py --residual | python3 verify.py
```
The input digest is checked. Add `--residual` to the second command
for the 160 lines, or `--ledger` for the first removal pair W,i or
surviving profile of every input. No new interval computation is
needed.

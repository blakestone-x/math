# Nineteen points with an octagonal hull and disconnected active diameter graph

**Theorem.** Suppose nineteen distinct points in the Euclidean plane
have exactly eight strict convex-hull vertices. If the diameter
graph has at least two components containing an edge, there are
two distinct realized lengths each occurring on at most nineteen
unordered pairs. This does **not** address the case of just one
nontrivial component.

**Proof.** Suppose otherwise. By the
[distance-count reduction 1016](../../notes/Fathom-proof-batch-2026-12-11-1016utc.md)
there are exactly nine distances. Normalize the three greatest as
$D>1>d$. By [2199](../only-low-deficit-diameter-forests-2199/theorem.md) the diameter graph is a forest and
$1-d^2<D^2-1$. In particular the diameter is rare, so each other
length occurs at least twenty times.

Call the endpoints of diameter pairs active. Each is strictly
exposed by the diameter disk at a mate. There are at least six
by [1323](../n19-h8-low-active-reduction-1323/theorem.md); six are excluded by [1353](../n19-h8-six-active-complete-1353/theorem.md), and seven by [1324](../n19-seven-active-transfer-1324/theorem.md).
Indeed the latter possibility would require a unit pair of inactive
points. Each would be farthest from the other and hence a strict
vertex by strict convexity of squared distance, though there would
be just one inactive vertex. Thus **all eight vertices are active**,
and the same argument excludes every unit pair among the eleven
inactive sites. In particular there is no cut in the terminology
of the results below.

Write $g$ for the number of nontrivial components. These trees
contain exactly eight vertices in all, so $2\le g\le4$. Denote a
path on $k$ vertices by $P_k$ and count an edge as a star.

* If $g=4$, all components are edges, excluded by [2157](../mixed-diameter-hinges-and-stars-2157/theorem.md).
* If $g=3$, the orders are $4,2,2$ or $3,3,2$. Three stars are
  excluded by [2183](../three-diameter-stars-low-deficit-2183/theorem.md). The only other case is a $P_4$ and two edges,
  excluded by [2180](../three-components-one-hinge-2180/theorem.md).
* If $g=2$, the orders are $6,2$, $5,3$ or $4,4$.
  Two stars are excluded by [2215](../two-diameter-stars-all-jumps-2215/theorem.md). A tree of graph diameter three
  consists of an edge and pendant neighbors at both ends. When its
  companion is a star, apply [2228](../two-components-double-star-star-no-cuts-2228/theorem.md) for at least three pendants
  and [2232](../two-components-hinge-star-no-cuts-2232/theorem.md) for exactly two. Both results apply at $n=19$ with no
  cut, $1-d^2<D^2-1$ and at least twenty unit pairs.

In this last case the remaining order-$4,4$ profile is two
$P_4$'s, and at $5,3$ it is $P_5$ with $P_3$. At $6,2$ the larger
tree must have graph diameter at least four. It is $P_6$, or a
longest $P_5$ with one extra leaf at its middle or at a neighbor
of its middle. These last two trees are exactly the trees with
degree list $3,2,2,1,1,1$: their three nonleaves induce a path,
with the degree-three vertex internal or terminal in that path.

These are precisely the five profiles treated by [2236](../n19-h8-two-components-five-strict-profiles-2236/theorem.md) for
$m<\sqrt{D^2-1/4}-\sqrt3/2$ and [2242](../n19-h8-two-components-five-weak-profiles-2242/theorem.md) for
$m\ge\sqrt{D^2-1/4}-\sqrt3/2$, where $m$ is the minimum distance.
Both contradict the assumed counterexample. $\square$

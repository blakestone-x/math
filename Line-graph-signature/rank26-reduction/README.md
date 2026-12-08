# Rank 26: exact lower witness and the next reduced frontier

**Scope.** The unrestricted cycle-rank-26 maximum is at least 13. To prove equality, the only remaining reduced scopes are triangle-free seeds at ordinary orders 18, 20 and 22 of ordinary girth at least six and decorated girth at least seven. This packet does not prove that upper bound.

## Arbitrary roots and portable local transfers

Repeat the [even-rank reduction](../rank24-reduction/README.md) with the [constructive rank-24 unit theorem](../rank-twenty-four-exact-max.md). An expansion bridge with even sides splits into smaller exact values summing to 13. If all bridge sides are odd and there is a non-loop-leaf bridge, the block completion ranks $p+t$ are even and lie between 2 and 24, since each block has a branch containing one shore of that bridge of odd rank at least three. The pieces supply a total of $(26+2(b-1)-2b)/2=12$ acyclic matching edges. As before, they avoid artificial leaf vertices and the union preserves acyclicity across bridges.

The loop-only compression uses $O+2R=50$. When $O=0$, pair 24 consecutive vertices of the 25-cycle. When $O\ge40$, the unit graph has $25+O/2\ge45$ vertices and the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) gives at least twelve. Longer unit chains and double-bundle cases use the same portable rank-drop-two transfers from the completed rank-24 matching input. The remaining ordinary orders are even $O=14,\ldots,38$ with $R=25-O/2$; order 12 and below are impossible by mark capacity. The required twelve-edge acyclic match gives $s(L(G))\le26-1-12=13$.

The [square and pentagon transfers](../rank22-final-transfers/README.md) work for arbitrary spoke marks in a bridgeless seed. The [hexagon extension](../rank24-reduction/README.md#unmarked-ring-of-length-six-in-a-bridgeless-seed) works when decorated girth is six and ordinary girth at least six. All are portable one-edge gains via rank drop two. For triangles, the full four-side cap covers a repeated neighbor; the marked-triangle transfer covers any mark on its six local links; and a sterile triangle contracts to a bridgeless simple seed, with one artificial spoke mark giving the smaller quota. This last case uses [spoke absorption](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) and induction in ordinary order.

## Complete ordinary order 14

There are 21 links, 18 marked. Any triangle is nonsterile because there are just three unmarked links in all. If the ordinary girth is four or five, apply the portable transfers. Otherwise the two-terminal and three-terminal edge-rooted neighborhood arguments in the [rank-24 reduction](../rank24-reduction/README.md) exclude all two-edge cuts and all nontrivial three-edge cuts: their smaller shores have at most seven vertices. In particular any ordinary cut with at least two vertices on each side has at least four edges.

Let $F$ be the three unmarked links and $D$ the spanning graph of marked links. We seek two rooted trees covering $D$'s vertex set. Each nonroot ordinary vertex is matched to the unit on its parent link, giving twelve matching edges. All selected midpoint units lie on these trees. All that could create a cycle is a direct link from $F$ whose endpoints are both nonroots.

If $F$ has a vertex cover of size at most two, choose the covering vertices as roots, adding an arbitrary distinct root when needed. If $D$ is connected, split a spanning tree on the root-to-root path to produce two trees. If $D$ disconnects, its absent links must be a three-edge cut isolating one ordinary vertex: the three omitted links form a star, and the rest is connected by the seed's cubic 3-edge connectivity. Use the isolated center as one root and take a spanning tree of the other component. No link of $F$ can then add an induced adjacency on the selected vertices.

The only other possibility is that $F$ consists of three disjoint links $e_0,e_1,e_2$. The marked graph $D$ is connected (no such three-edge cut) and has minimum degree at least two. If it has a cut vertex $z$, every component of $D-z$ has at least two vertices and at least four edges in its ordinary cut. Summing these cut sizes uses at most three incidences at $z$ and twice the number of omitted links between components. Thus there are exactly two components and every link of $F$ crosses between them. Choose a root from $e_1$ in the first component and one from $e_2$ in the second; attach $z$ to either component via a marked edge. Each component with this optional attachment has a spanning tree. The endpoints of $e_0$ are in different trees.

If $D$ is 2-vertex-connected, attach separate new temporary vertices to the two ends of $e_1$ and of $e_2$, one vertex per link. Adding a vertex with two distinct neighbors preserves 2-vertex connectivity. By the vertex version of Menger's theorem there are two vertex-disjoint paths from the two endpoints of $e_0$ to those two temporary vertices. Remove the temporary vertices, taking their predecessors as roots. The two disjoint paths in $D$ cover one end of $e_0$ each. Extend their two vertex sets to a connected partition of all of $D$ by assigning unassigned adjacent vertices successively, and take a spanning tree of each part. The roots suppress $e_1,e_2$ and the surviving direct edge $e_0$, if both ends are selected, only joins distinct selected forests. Thus in all cases the twelve matching edges have forest endpoints.

At order 16 the [unique high-girth seed is fully certified](../rank26-o16/README.md). Lower ordinary girths and triangles then follow by the portable transfers and the complete order-14 result.

## Triangle-free orders 24 through 38

By the portable switches it suffices to treat ordinary girth at least six and decorated girth at least seven. Reuse the [matching quotient](../rank24-reduction/README.md#ordinary-orders-2034-with-decorated-girth-at-least-seven): $h$ matched pairs, total deficiency $d=n-2h$, $t$ exposed ordinary vertices, and quotient edge count $m-h-2d-t$. The quotient is simple, triangle-free, and has maximum degree four. The Alon–Mubayi–Thomas bound here gives $(25+h+t)/4$, hence twelve by integrality when $h+t\ge20$. When connected, [Shi–Xu, Theorem 2](https://archive.ymsc.tsinghua.edu.cn/pacm_download/138/9019-Shi_et_al-2017-Journal_of_Graph_Theory.pdf) yields
\[
(20h-5(m-h-2d-t)-5)/19=(5(h+t)+120)/19,
\]
which is greater than eleven whenever $h+t\ge18$.

The incidence Hall and pseudoforest argument of the rank-24 proof gives at most two unmatched units with 11, 12 or 13 marks in ordinary girth at least six, at most one with ten, and at most two with nine by the general bridgeless incidence bound. Choose the augmented maximum matching preserving that pseudoforest saturation. The quotient remains connected whenever deletion of the $t$ exposed ordinary vertices leaves the ordinary seed connected. With no two-edge cut a simple cubic graph is 3-vertex-connected, as proved in the linked rank-24 manuscript. This applies at orders 24 and 26 by the two-terminal short-shore bound. Any bridgeless cubic graph is 2-vertex-connected, since the components after deleting a cut vertex would each need at least two links to it. The relevant numerical cases are:

| Ordinary order | Total vertices and marks | Lower bound on $h$ | When the connected bound is needed |
|---:|:---:|---:|:---|
| 24 | $(37,13)$ | 17 | $h=17$ implies $t\ge1$ by Hall; $h=18$ or $h=17$ with $h+t<20$ needs at most two ordinary deletions. |
| 26 | $(38,12)$ | 17 | $h=17$ implies $t\ge2$ by Hall; $h=18,19$ have $t\le1$ when $h+t<20$. Use connectivity through $t=2$. |
| 28 | $(39,11)$ | 18 | $h+t<20$ implies $t\le1$, permissible by bridgeless cubic 2-vertex connectivity. |
| 30 | $(40,10)$ | 19 | If $h=19$, deficiency two and Hall imply $t\ge1$. |
| 32 | $(41,9)$ | 19 | If $h=19$, deficiency three and Hall imply $t\ge1$. |
| 34,36,38 | $(42,8),(43,7),(44,6)$ | 20 | Not needed. |

The bounds on $h$ follow from $d\le R/3$ and parity. In every case with $h+t<20$ the connected bound has $h+t\ge18$. Thus all triangle-free orders 24 through 38 are covered. The only remaining triangle-free scopes are 18, 20 and 22 with higher ordinary and decorated girth. Finishing them would allow the sterile-triangle induction, starting from full order 16, to finish all other orders.

## Lower witness

The twelve-module rank-25 amplifier with an attached square has 117 vertices and 142 edges, hence cyclomatic number 26. Two exact methods give line-graph inertia $(77,1,64)$, hence signature 13.

```sh
python3 verify_rank26_witness.py
python3 verify_rank26_witness_charpoly.py
```

The coefficient stream after removing the single zero factor has SHA-256 `753fb4b23ef7ba566827e617bde587d7d8d39a299b8cdade933adb42c3a5dfe4`.

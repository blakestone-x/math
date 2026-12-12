# Rank 32, ordinary order 20 and girth at least six: hexagon-incidence closure

**Theorem.** Let $K$ be a connected simple cubic graph on 20 ordinary vertices of girth at least six. Subdivide any 21 distinct seed links once. The resulting graph $U$ has a 15-edge acyclic matching. There is no hypothesis on the decorated girth. The proof does not enumerate the 21-mark decorations or any matchings on them.

## A four-mark hexagon is forced

For an ordinary seed $K$, let $\mathcal H$ be its set of six-cycles and let $d_e$ be the number of those cycles containing a seed edge $e$. Arrange the 30 nonnegative $d_e$ in decreasing order, including zeros. The small exact census below proves, for every seed in scope, that
$
d_1+\cdots+d_9<3|\mathcal H|.
$
There are exactly nine unmarked links. If each hexagon had at most three marked links, then it would contain at least three unmarked links. Counting incidences between unmarked links and hexagons would give
$
3|\mathcal H|\le \sum_{e\text{ unmarked}}d_e\le d_1+\cdots+d_9,
$
a contradiction. Thus at least one hexagon has four, five, or six marked sides.

## The known local transfer applies at rank 32

The [fixed pure-hexagon transfer](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md) treats exactly those three interior weights. It needs an induced hexagon, six distinct exterior port neighbors, and connected exterior. Ordinary girth at least six implies inducedness: any chord would create a cycle of length at most four. It also implies distinct ports: a repeated exterior neighbor would make a cycle of length at most five by the shorter hexagon arc. Connectivity of the ordinary exterior is not assumed: the finite check below deletes **every** hexagon's six ordinary vertices, then independently flood-fills the exterior and requires all 14 outside vertices to be reached. It also confirms every ordinary seed is bridgeless by literal single-edge deletion.

The transfer models the $s\in\{4,5,6\}$ marked cycle sides exactly. It permits every boundary-spoke marking: the unit of a marked spoke is assigned to the exterior and becomes the port, with the other half of the spoke extending to its original outside endpoint. Thus the exterior stays connected after its own subdivisions and these pendant extensions, and the ports remain distinct.

Replace the hexagon by the specified fresh six-leaf cubic tree with four ordinary interior centers and $s-1$ units, retaining the boundary ports. The unit graph remains simple by freshness and distinct ports; each new tree edge has a bypass through the connected exterior between leaves of the opposite sides of that edge. An old exterior edge nonbridging in the outside alone remains so, and any old exterior bypass using the previous module can instead use the new connected tree. The child is therefore a connected simple bridgeless unit graph, with degrees two and three. No assumption of once-subdivided links is made for the child; some certified tree fixtures place two units on one tree edge.

The input has 41 vertices, 51 edges and ordinary cycle rank 11, with fictitious unit rank $41-11+2=32$. Replacement removes $6+s$ interior vertices and inserts $4+(s-1)$, lowering the order by three. The module loses its one independent cycle, so the full ordinary cycle rank becomes 10. The child has fictitious rank $38-10+2=30$. The constructive [completed rank-30 unit matching theorem](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank-thirty-exact-max.md) and its [unit reductions](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank30-reduction/README.md) give fourteen matching edges in the child, including with the permitted repeated subdivision chains. This is not a converse inference from the scalar signature maximum. The exact hexagon profile comparison preserves the external matching, consumes only a subset of the formerly consumed ports, introduces no new selected-port connectivity, and gains at least one local matching edge. It therefore lifts an induced forest matching of size fifteen.

## Exact ordinary census and independent geometry audit

In ordinary girth at least six, the root, its three neighbors and their six fresh neighbors are all distinct. Label this depth-two tree as in the established breadth-first census, with root 0, neighbors 1 through 3, and their fresh neighbors 4 through 9. Complete each discovered vertex's higher-neighbor list in increasing order, using exactly the next unused label when discovering a new vertex. Reject an added link if its endpoints are already joined by a path of length at most four, since adding the link would otherwise create a repeated link or a cycle of length at most five. Every connected cubic seed of the stated girth admits one such breadth-first labeling; given that labeling the generator follows it exactly and the path test cannot reject it. Exact upper-triangle adjacency codes for all breadth-first relabelings (every root and every ordering of fresh neighbors) make equality equivalent to isomorphism. Thus the generated 32 rows exhaust the ordinary scope. The same census was used in the [rank-30 order-20 proof](https://github.com/blakestone-x/math/blob/27676d848f5e785e8c6a120db2b6c42c22251735/Line-graph-signature/rank30-o20/README.md).

The incidence auditor computes the literal edge-mask set of every length-three through length-six cycle independently in two ways. The first fixes the minimum vertex and one orientation; the second fixes the least cycle edge and searches for its simple return paths using only higher-numbered edges. It requires full equality of the two edge-mask sets. No triangle, square, or pentagon is found. It independently checks the local geometry of all 473 hexagons, including the literal exterior connectivity above, and verifies both the incidence count sum $6|\mathcal H|$ and the strict top-nine inequality for each seed. There are 8–20 hexagons per seed; the smallest slack is 2. At seed 31, the nine largest incidences sum to 22, strictly below 24. The receipt contains every per-seed inequality.

## Replay

```sh
set -eu
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census.cpp -o census
(ulimit -v 65000; ulimit -t 8; timeout 12 ./census) > regenerated.txt
diff -u scope.txt regenerated.txt
(ulimit -v 65000; ulimit -t 8; timeout 12 python3 hex_incidence.py regenerated.txt) > observed.txt
diff -u incidence.txt observed.txt
sha256sum census.cpp scope.txt hex_incidence.py incidence.txt
```

```text
f84e27320358c649428bc8ef4b188eed6560e6a73534f002e1e5cd5c2d4acbef  census.cpp
16501751d96d0f86104dfaaab21ce92d30673bcb4497ef498d5f2b6e82f1f738  scope.txt
97feac6ac35bae736b895723e1b624a2ae61726ca879c74f6d6221f58311c559  hex_incidence.py
aee3a13563f9c2bfb530f7ed74bd15bec939b4ec7330526de5d1390aa3b58653  incidence.txt
```

The theorem covers all $\binom{30}{21}$ assignments on every one of the 32 seed isotypes by the incidence and transfer argument, not by a per-assignment search.

## Independent subset replay

A third count enumerates each six-vertex subset, recognizes a connected induced 2-regular subgraph, then checks the exterior and independently totals the edge–hexagon incidences. Because the separately authenticated ordinary girth is at least six, every six-cycle is induced. The third exact receipt matched the other two enumerators' per-seed output byte-for-byte. The repeated byte digest of that per-seed receipt is `aee3a13563f9c2bfb530f7ed74bd15bec939b4ec7330526de5d1390aa3b58653`.

```sh
python3 audit-subsets.py scope.txt > independent.txt
cmp incidence.txt independent.txt
```

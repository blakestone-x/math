# Rank 20: the cyclically four-edge-connected order-22 girth-four class

**Theorem.** Let $K$ be a connected simple cubic graph on 22 vertices of exact girth four, with no cyclic edge cut of size at most three. If eight distinct links are each subdivided once, the resulting graph has an acyclic matching of nine edges. No enumeration of order-22 seeds or mark sets is needed. The statement does not address the remaining small-cut, triangle-bearing, or other-order cases.

## Geometry and the earlier strict-gain transfers

Choose a square and label its vertices $v_0,v_1,v_2,v_3$ in order and its exterior neighbors $p_0,p_1,p_2,p_3$. There are no chords, since each would form a triangle. If some exterior neighbor meets two spokes, the square together with that neighbor is a connected set of five vertices with at most three boundary edges, impossible: both sides of such a cut must contain cycles. In detail, a nonempty shore inducing a forest with $a$ vertices and $b$ components has boundary size $a+2b$ by cubic degree counting, so neither of these shores can be acyclic. The four ports are thus distinct. The exterior $E=K\setminus V(C_4)$ has minimum degree at least two and therefore each of its components contains a cycle. Each such component must meet at least four of the four boundary edges, since the other shore contains the square. Hence $E$ is connected.

It is also bridgeless. A putative exterior bridge splits $E$ into two shores each containing a cycle: before the deletion the exterior has minimum degree at least two, so each shore after deletion has at most one degree-one vertex and cannot be an isolated singleton. Such a finite connected graph cannot be a tree. Accordingly, each shore must have at least four boundary edges in $K$, one of them the bridge and the others square spokes. This would require at least six spokes, not four.

The [strict-gain square comparison](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-square-ports.md) drops fictitious rank by two with gain at least one if there is any internal square mark, or a marked opposite spoke pair. Its sole untested above-seven case is all eight local links marked; then model three of the marked spokes and put the fourth spoke unit on the exterior side (so that unit is the corresponding port). This uses an already certified weight-seven mask with the same four marked square links, and keeps the actual graph and exterior connectivity. The lower graph at fictitious rank 18 has eight acyclic matching edges by the constructive unit argument of the [rank-18 reduction](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-reduction.md) and its [completed rank-18 seed coverage](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-exact-max.md). Thus the strict gain closes all those cases.

For the bare-square operation below we will need $p_0p_2,p_1p_3$ to be absent. The prior [intersecting-squares](https://github.com/blakestone-x/math/blob/3be2ced24b9bcb5acc4db1db20c7bdda735fc174/Line-graph-signature/rank18-o22-square-motifs/intersecting-squares.md) and [square–pentagon](https://github.com/blakestone-x/math/blob/3be2ced24b9bcb5acc4db1db20c7bdda735fc174/Line-graph-signature/rank18-o22-square-motifs/square-pentagon.md) transfers can be applied first if needed. The first has zero internal marks after the square rule; the second explicitly includes every local mask: 8 in the four-port theta, 16 in the clean five-port theta, 64 in each absorbed cross-repeat theta, and 3 in the last absorbed theta. These are full sets of local choices, not a truncation at six: after the old square gates there are at most three, four, six, or one eligible local marks in the respective modules. Thus the two transfers stay valid at eight total marks: both use the same exact local replacements, dropping fictitious rank two and gaining at least one edge, now using the rank-18 eight-edge unit input. If neither transfer applies, an edge $p_i p_{i+2}$ would create a pentagon $v_i v_{i+1} v_{i+2} p_{i+2} p_i v_i$ meeting the square, which is forbidden. The square–hexagon transfers and the structural seed census are not required.

## Three fixed replacements at the same rank

The remaining local configurations have no internal marks and, up to square symmetry, are: no marked spokes, just spoke 0, or just adjacent spokes 0 and 1. The original module includes every marked spoke unit, not merely the segment on the square side of any unit. In these three comparisons all four ports are the original ordinary vertices $p_i$, and no spoke units are assigned to the exterior.

1. **No marks on the square or its spokes.** Delete the four square vertices. Add new seed links $p_0p_2,p_1p_3$ and subdivide each once. The seed has 18 vertices, is cubic since each port gets back exactly one link, and is simple because the two new links are disjoint and were absent. It is connected and bridgeless because the exterior was connected and bridgeless, and each new edge has an exterior bypass. The two artificial subdivisions are on distinct fresh links, so the result has ten links subdivided once and no new two-unit chains. The [complete rank-20 order-18 theorem](https://github.com/blakestone-x/math/blob/6a949251bc183f1773a63d9bf2013b68140def76/Line-graph-signature/rank20-o18-complete/README.md) gives nine acyclic matching edges.

2. **Spoke 0 marked.** Replace the square and its marked spoke unit by a two-center tree. Attach $p_0,p_2$ to one fresh center $a$, $p_1,p_3$ to the other $b$, and join the centers. Subdivide the new links $ab,ap_2$ once.

3. **Adjacent spokes 0 and 1 marked.** Use the same two-center tree and subdivide $ab,ap_0,bp_3$ once.

In cases 2 and 3 the seed has 20 ordinary vertices and is simple, connected, cubic, and bridgeless. Its fresh centers cannot introduce a repeated link. Every replacement edge lies on a cycle via the connected exterior, and old exterior links remain nonbridging. Each case replaces $s$ original interior/spoke units by $s+1$ new units on distinct new links, retaining all other seven or six old marked edges wholly in the exterior. Thus the decoration has exactly nine marked links, each subdivided once, and the [complete rank-20 order-20 theorem](https://github.com/blakestone-x/math/blob/7e62dd32ba3db03b92bd06b8e254d42738669874/Line-graph-signature/rank20-o20-complete/README.md) gives nine acyclic matching edges.

## Independent fixed-profile check

For either side of a replacement, fix the mask $X$ of ports matched by exterior edges. A local state records the mask $Y$ of ports matched by local edges, the connected-pair relation $C$ among selected ports in the locally induced forest, and the maximum local matching size realizing ($X,Y,C$). Every replacement state has an original state of at least its size, with $X$ fixed and both (Y,C) replaced by subsets. Thus restoring never touches an exterior matching edge, never increases the set of selected exterior vertices, and never joins selected ports previously disconnected in the local piece. Where the two endpoint forests meet at selected ports, their union is a forest if and only if their component-incidence multigraph, with one edge per common port, is a forest. Restoration only splits component vertices or deletes incidences, so preserves that property. The nine matching edges therefore lift.

The verifier independently computes each entire profile twice. It first enumerates endpoint sets, checks their perfect matchability by recursion, and uses vertex reachability plus the edge/component count for induced forestness. Then it enumerates all subsets of local edges, tests matching endpoints, and applies union-find to every induced adjacency for every allowed exterior occupation. The two complete profiles must agree. There is no replacement search and no seed census.

| Square marking | Original states | Replacement states | Minimum gain |
|---|---:|---:|---:|
| Bare | 140 | 64 | 0 |
| One marked spoke | 173 | 124 | 0 |
| Adjacent marked spokes | 206 | 159 | 0 |
| Total | 519 | 347 | 0 |

```sh
set -eu
(ulimit -v 100000; ulimit -t 8; timeout 12 python3 verify_square_switch.py) > observed.txt
diff -u replay.txt observed.txt
sha256sum verify_square_switch.py replay.txt
```

```text
86af05aecdbc471700deb6a292cf3316aa754a13405bc9ff62dc6d0d072f0451  verify_square_switch.py
37d0ecbc3d2887731ea3f9a92cd9ae624a242fdb1018286d72ae7f5a4bc8bce6  replay.txt
```

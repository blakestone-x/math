# Rank 22: complete ordinary order 20

**Theorem.** Subdivide any eleven distinct edges of any connected bridgeless simple cubic graph on 20 vertices once. The resulting graph has a ten-edge acyclic matching. This is one ordinary-order case of the rank-22 short-seed reduction, not an upper bound on the unrestricted signature by itself.

## Structural exhaustion

In the presence of a two-edge cut, simplicity and cubic degree counting force the splits 4+16, 6+14, 8+12, or 10+10. For the first two, use the full four- and six-side caps in the [portable port transfers](../rank-eighteen-port-refinement.md). In 8+12, if the eight-side has at most nine marks, use its old cap seven or the [eight-/nine-mark extension](../rank20-heavy-eight-side/README.md). Otherwise the twelve-side has at most one mark (there are only eleven in all, including the cut links) and is within cap two. In 10+10 one side has at most five marks, so the [cap-five theorem](../rank20-o22-cap5/README.md) suffices. The lower-rank input supplies nine edges, and each applicable transfer gains one.

Now assume 3-edge connectivity. If a triangle or any of its three spokes has a mark, the marked-triangle transfer applies. For a sterile triangle, contract it to a single ordinary vertex, retaining all marks and adding a twelfth on any one of the three spokes. The neighbors are distinct: a repeated neighbor would make a diamond with a two-edge cut or a whole four-vertex component. Cuts of the contracted graph lift to cuts of the same size, so it is simple cubic and 3-edge-connected. The [order-18 theorem](../rank22-o18-complete/README.md) supplies ten edges and [spoke absorption](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) lifts them.

For a triangle-free seed, a nontrivial three-edge cut has smaller shore of odd order 5, 7, or 9. The full five- and seven-side transfers and the [complete nine-side transfer](../rank20-o18-complete/README.md) suffice. The latter comprises the earlier high-local-mark postponement gates and every mask that survives them. The remaining seed is cyclically four-edge-connected. The [square transfer](../rank22-square-ambient/README.md) covers exact girth four, and the [pentagon and terminal proof](../rank22-girth-five-terminal/README.md) covers exact girth five.

## Girth at least six

The terminal checker is an exhaustive BFS cubic generator. Fix one root and its first two layers (one vertex, three neighbors and six distinct children; girth at least six forces this shape). Process discovered vertices in numerical order. Their higher-numbered neighbors are considered in increasing order, either known already or introduced consecutively. Any connected graph in scope can be labeled in this order, with the prescribed first two layers. Exclude an attempted edge whenever its endpoints are already at distance at most four. The generator retains one representative per isomorphism type by constructing all BFS relabelings of every new representative, considering all roots and discovery orders, and recording exact adjacency encodings, not hashes alone. It obtains 32 types, agreeing with the earlier [order-20 census at rank 20](../rank20-o20-girth-six/README.md), which uses the same seeds but a different mark weight. The terminal census includes all connected simple cubic graphs of this girth, so no extra connectivity test is needed.

For each seed, initialize all 54,627,300 masks of weight eleven on thirty links. Every iteration starts at a still-uncovered mask and finds a ten-edge witness. A certificate records positive and negative link literals and the ten matched edges on the twenty endpoints; a selected midpoint keeps the identity of its seed link in every reuse. Required matching edges are present in every completion. The endpoint-induced supergraph permits all ordinary direct adjacencies unless ruled out by a positive literal, and all possible adjacencies to a selected midpoint. If this graph is a forest, so is each actual endpoint-induced graph. The independent auditor checks this fact for **every** recorded cube by adjacency counts and flood-fill. Search heuristics play no role in the implication.

The coverage bitmap stores all 64 possible low-six-bit words at the literal 24-bit upper part. A cube enumerates exactly the compatible upper parts at each allowed remaining weight, masks off its compatible lower assignments, and counts only freshly cleared bits. The implementation checks both the cardinality of the cube and that its initiating mask was removed. The initial count and final exact removal count both equal the binomial coefficient at each seed. No fallback was used. The separate auditor verifies the witnesses and audits the claimed count sum; the generator's bitmap, not that sum alone, verifies distinct coverage.

| Seeds | Distinct seed-mark assignments | Independently audited matching cubes |
|---:|---:|---:|
| 32 | 1,748,073,600 | 3,035,690 |

The retained receipts are ordered by seed ID, with the full reproducible witness-stream hash and both verifier and auditor outputs per seed. The receipt SHA-256 is `26986c192f8df2514f1bf1d8f8f165da174bb0c497b0b49da07408b6a51c139d`. Assertions must stay enabled. With fresh output paths:

```sh
set -eu
g++ -O3 -std=c++20 cubes.cpp -o cubes
g++ -O3 -std=c++20 audit-cubes.cpp -o audit-cubes
python3 replay.py 0 8 > part0.ndjson &
p0=$!
python3 replay.py 8 16 > part1.ndjson &
p1=$!
python3 replay.py 16 24 > part2.ndjson &
p2=$!
python3 replay.py 24 32 > part3.ndjson &
p3=$!
wait "$p0"; wait "$p1"; wait "$p2"; wait "$p3"
cat part{0,1,2,3}.ndjson > fresh.ndjson
cmp full.ndjson fresh.ndjson
```

# Rank 70, ordinary order 68: zero reached excess

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six on 68 vertices, with 35 distinct links subdivided once. In the zero reached-excess case the decorated graph admits an acyclic matching of at least 34 edges. The positive excess transfer is separate and uses the [constructive rank-68 theorem](../rank-sixty-eight-exact-max.md).

Use the [rank-68 order-68 conventions, ordinary maximizer proof, and generic repairs](https://github.com/blakestone-x/math/blob/2b222d6ce5b164b7b5f3e2c4f7dbcb1afd8e1db6/Line-graph-signature/rank68-o68/README.md). The bare-hexagon and adjacent-mark surgeries now use rank 68 as the child; hence we may assume no marked link outside an ordinary two-cut meets another marked link. Choose a maximum matching with only ordinary exposures \(S\), as allowed in zero excess, and put \(t=|S|\). Its ordinary residual is \(J=K-S\). The matched-pair quotient is simple and triangle-free after the bare-hexagon transfer, and the projection/lift works as before. Deficiency parity and the ordinary estimate give \(t=1,3,5,7,9,11\). The matching has \((103-t)/2\) pairs and the allowed feedback loss is \((35-t)/2\), identical to rank 68. The connected \(t=1\) proof therefore carries with no modification except the new child rank.

For \(t\ge3\) the ordinary profiles and repairs are independent of the number of units. In detail, for a minimum-part maximizing Nebeský partition of \(J\), write \(F=\max(k+p-|X|)\). Then \(F\le t+1\) suffices, and otherwise \(F\ge t+3\) by parity. The minimum-part partition consists of individually upper-embeddable parts, with even parts unsplit and a simple compression; its part cut/orders determine an ordinary baseline, and sufficient separate deep-dimer savings repair the loss and any macro cycle rank as in rank 68. The [checker](verify.js) recomputes the same raw and viable counts and reaches the same four genuine split profiles (all \(X=0\), \(F=t+3\)). Only their unit allocations depend on the rank increase.

## Allocation replay

Order, cut, and unit allocation \((o,b,s)\) give quotient \(n=(o+s)/2,\ m=(2o+s-b)/2,\ a=4n-m-1\). The checker uses the identical rank-68 restrictions (including \(s\le10\) for a 12-four-shore), ordinary and quotient estimates and small literals, with the additional already proved [a44→13](https://github.com/blakestone-x/math/blob/2b222d6ce5b164b7b5f3e2c4f7dbcb1afd8e1db6/Line-graph-signature/rank68-literal-small/README.md). It now sums \(s\) to 35 and checks for 34 matching pairs.

| t | Ordered ordinary (order, cut) profile | Unit allocations | One-pair residuals |
|---:|---|---:|---:|
| 3 | (12,4), (23,3), (30,2) | 59 | 5 |
| 5 | (12,4), (12,4), (12,4), (27,3) | 124 | 0 |
| 5 | (12,4), (12,4), (16,4), (23,3) | 204 | 1 |
| 7 | (12,4), (12,4), (12,4), (12,4), (13,5) | 420 | 0 |

The new \(a=44\) literal handles precisely the previously deficient \((8,8,8,11)\) allocation on the second profile: its order-27 component has \(n=19,m=31,a=44\) and keeps 13 pairs, in addition to seven in each of the three order-12 components.

The five \(t=3\) residues have allocations \((8,11,16),(8,13,14),(8,15,12),(10,11,14),(10,13,12)\). The \(t=5\) residue has \((8,8,8,11)\) on the third profile. They all have an actual order-23 cut-three component B of \(J\). Ordinary loss five on B suffices in each: the total loss is \(3+5+8=16\) for \(t=3\), or \(3+3+4+5=15\) for \(t=5\). These other-component baselines are the ones certified by the ordinary maximizing profile.

## The actual order-23 component costs at most five

If B has a leaf, removing it leaves a 22-two-shore, with no further possible leaf removal (ambient cut at least two). Its usual deep22 repair costs five, and restoring the leaf introduces no cycle. Otherwise B is internally bridgeless: an internal bridge would leave two cyclic sides, whose cuts sum to five and are each at least two. Cyclic cut-two and cut-three sides need at least 14 and 13 vertices, respectively, exceeding 23.

In the bridgeless case, a crossing ordinary two-cut splits the two cells inside B with cut at most three each. Indeed submodularity and posimodularity each bound the sum with the opposite outside cell by \(2+3=5\), and every outside cell has cut at least two. The inside cells must be connected (a disconnected cell has cut at least four), and not both can be cyclic because they would each have order at least 13. A tree of cut at most three is a singleton. But that vertex has at least two neighbors within the internally bridgeless B; both links to its opposing B cell would belong to the same ordinary two-cut, impossible in a bridgeless cubic graph. Two cut links incident with a vertex would make its third link a bridge on the side containing that vertex.

Thus every two-cut with an internal link of B has one shore A strictly inside B. Its order is even and at least 14. The difference \(B-A\) has cut at most five and odd order at most nine. It cannot be cyclic by the small-cut minima, and a forest with cut at most five has order at most three. The singleton case forces a leaf of B: if \(B-A=\{v\}\), then
\[
 3=b(A)+3-2e(A,v)=5-2e(A,v).
\]
Consequently any such A has order 20 and is unique. Two distinct order-20 two-shores in B would overlap without nesting, and crossing two-cuts force each of the four cells to have cut two, by submodularity and posimodularity; the two inner cells of either 20-shore would each require at least 14 vertices. So the only B-internal links in ordinary two-cuts are at most the two nonincident links of the unique nested two-shore.

The absence of the adjacent-mark transfer implies that internal marked links of B are therefore disjoint, numbering at most eleven. With at most three boundary units matched inside B we get \(s_B\le14\); its parity is odd, so \(s_B\le13\). Since B is an actual component of \(K-S\), no ordinary–ordinary matched link crosses its boundary. It contains \((23-s_B)/2\ge5\) OO dimers. The [rank-66 23-three-shore replacement proof](https://github.com/blakestone-x/math/blob/10bcf0c70ad2a2369dd76e13ea49c6895088e772/Line-graph-signature/rank66-o68-o70-split/deep-23-three-shore.md) requires only five, as checked in rank 68: one is the first selected D and at most three touch the adverse hexagon, leaving one alternate dimer. It costs at most five in B. In particular the \((8,15,12)\) allocation, if realized, must be in the leaf case already repaired above.

**Replay.** Run node verify.js and compare stdout with [replay.txt](replay.txt). The source asserts the ordinary profile counts and all four exact allocation lists. It ranges only over ordinary integer profiles, abstract macro compressions, and unit counts on the four split rows; it does not enumerate ordinary hosts or marking assignments.

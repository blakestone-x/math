# Rank 56, ordinary orders 58 and 60: zero reached excess

**Theorem.** Let K be a simple connected bridgeless cubic graph on \(O=58\) or 60 ordinary vertices, of ordinary girth at least six. Subdivide \(R=55-O/2\) distinct links once. The resulting graph has at least twenty-seven acyclic matching edges in the zero reached-excess case. The universal marked-cycle transfer handles positive excess with the [constructive rank-54 theorem](https://github.com/blakestone-x/math/blob/97a2e54691425cda8a446bf0cc1fe44506497ffd/Line-graph-signature/rank-fifty-four-exact-max.md).

Use the usual bare/fully marked hexagon transfers with the same rank-54 input, and the [ordinary matching normalization](https://github.com/blakestone-x/math/blob/97a2e54691425cda8a446bf0cc1fe44506497ffd/Line-graph-signature/rank54-o50-o52/README.md). Among maximum matchings of deficiency \(d\), maximize the number \(t\) of exposed ordinaries, with their set \(S\). Zero reached excess means \(d=t\); all units are matched and S is independent. There are \(h=(O+R-t)/2\) matched pairs, of which \(h-R\) are ordinary–ordinary (OO). The pair quotient is \(K-S\) with OO links contracted; it is simple triangle-free of maximum degree four. Induced forests lift; ordinary feedback sets project without increasing cost. Parity and the usual Tutte–Berge bound give t in \(0,2,4,6,8\) at O58, and in \(1,3,5,7\) at O60.

## Small two- and three-shores

We use the [adjacent-mark compression](https://github.com/blakestone-x/math/blob/395b81bea64f07fa3cf7eec6cc5c7ecf976040c8/Line-graph-signature/rank50-o42-o44.md) with constructive rank 54 as child. If an ordinary marked link \(xy\) outside every ordinary two-edge cut is incident at x to another mark, delete the unit on \(xy\), keep y as a degree-two unit, and shorten the other length-three/four path through x by two edges. The represented rank drops by two and expansion gains one acyclic pair. Henceforth assume this transfer is not available.

A dimer internal to a shore is called deep if it avoids all cut owners. If one side B of an ordinary two-cut has order at most 18, any other two-cut is compatible with it, even in a larger K: crossing partitions would require all four intersection cells to be two-shores, so already the two cells in B need at least 28 ordinaries. Thus no internal link of a 14-two-shore lies in a two-cut (it would cut off a smaller two-shore). For an 18-two-shore, an internal two-cut link must correspond to a nested two-shore. Its order cannot be 14, because the four-vertex difference would have cut at most four, impossible for a forest of that order and below the cyclic cutoff. Hence the smaller shore has order 16. There is at most one such nested shore by compatibility, and its two boundary links are nonincident (two edges of a two-cut cannot meet at a vertex of a bridgeless cubic graph, since deleting that vertex leaves the rest connected). This proves that no two internal links belonging to two-cuts are adjacent within an 18-two-shore either. Consequently internal marks are disjoint on either order 14 or 18. There are at most \(o/2\) such marks, and at most two cut links can be used for a crossing OO or a cut-unit match toward the shore. If no vertex of the shore is exposed, at least \(o-o/2-2\) of its ordinaries must lie in internal OO dimers. This gives at least three dimers in order 14 and at least four in order 18, hence one avoiding both ports. For an order-14/two-cut component of \(K-S\) the same count of internal and cut units gives \(s\le9\), improved by parity to \(s\le8\); this is a ledger filter.

The 15-three-shores used below have rank seven. Such a shore is either a bridgeless cyclic block on fifteen ordinaries or a rank-seven block on fourteen with a leaf, by the ordinary cycle-rank block minima. In the latter case the block is a 14-two-shore, already supplying a deep dimer. In the former case its three ports are distinct and no internal link belongs to an ordinary two-cut. For a crossing two-cut A, with a 15-shore B, the cut inequalities give
\(\delta(A\cap B)+\delta(K-(A\cup B))\le5\) and
\(\delta(B-A)+\delta(A-B)\le5\).
Thus each of the two cells in B has cut at most three, and is a singleton or has order at least thirteen. The split must be singleton plus fourteen. The singleton has at least two internal neighbors in the bridgeless B, so two crossing links of \(\delta(A)\) meet at it, impossible. A compatible cut through an internal link would give a smaller two-shore inside B, of order fourteen; its complement in B would then have one vertex attached to B by one link and is a leaf. Thus the internal marks of a bridgeless 15-shore are disjoint and number at most seven. If \(i\) internal OO dimers all meet a port, and \(j\) outside matches consume other ports (crossing dimers or cut-unit matches in B), then \(i+j\le3\). At most \(7+2i+j\le13\) ordinaries of B could then be covered, impossible when B has no exposures. Hence there is a deep dimer in a 15-three-shore as well.

The [prescribed-dimer arguments](https://github.com/blakestone-x/math/blob/97a2e54691425cda8a446bf0cc1fe44506497ffd/Line-graph-signature/rank54-o50-o52/README.md) on 12-four-shores (rank five), 14/18-two-shores (ranks seven/nine) and 15-three-shores (rank seven) apply unchanged. They permit a deep OO to save one quotient pair relative to the ordinary cap \((r+1)/2\). The last argument uses the inner block in the leaf case. These local proofs depend on sizes and cuts only: removing a deep dimer deletes two vertices and five edges; the remaining connected even-rank graph has feedback at most \((r-3)/2\), and D projects to a single pair.

The same four shores also permit prescribing deletion of a port within the ordinary cap \((r+1)/2\). In a 15-shore with a leaf restrict this prescription to the non-leaf port, not the leaf. Indeed all the bridgeless cyclic blocks at issue have no cut vertex (subcubic), and these prescribed ports have ordinary internal degree two. The remainder after deleting such a port is connected, with \((o,r)\) respectively \((11,4),(13,6),(17,8),(14,6)\) for the orders \(12,14,18,15\). They have an even cotree: in a nontrivial minimal maximizing cotree partition (described below) either two odd parts join by a bridge, or at least three cyclic parts fit. The latter would need order ≥18. In the former, the odd ranks summing to four, six or eight would need at least sixteen, eighteen or twenty ordinaries, respectively. For the 15-shore with a leaf, apply the prescription on the 14-two-shore at the port other than its leaf anchor; the leaf adds no cycles.

## Numerical and cotree ledger

For a component of \(K-S\) use \((o,b,s)\) for ordinary order, ordinary cut, and number of units matched within it, summing to \(O-t,3t,R\). The ordinary rank is \(r=1+(o-b)/2\), quotient order and size \(n=(o+s)/2,\ m=(2o+s-b)/2\), factor \(a=4n-m-1\). The [ledger](zero-ledger.js) inherits parity, triangle-free quotient capacity, cyclic cut minima 14,13,12,11 at cuts 2,3,4,5 (also on a necessarily cyclic complement), and short-shore exclusions from [rank 54](https://github.com/blakestone-x/math/blob/97a2e54691425cda8a446bf0cc1fe44506497ffd/Line-graph-signature/rank54-o50-o52/README.md) and [rank 52](../rank52-o52-o54/README.md). It adds \(s\le8\) at a 14-two-shore. It scores with ordinary feedback tokens and proper Kelly–Liu, AMT, Shi–Xu, and previously proved literal factors through [a90,a91](https://github.com/blakestone-x/math/blob/c1a38ccdff62f145ac2d87856c0a6021085566f1/Line-graph-signature/rank52-o60-o68/README.md#strict-literal-factors-90-and-91). No new literal factor is assumed.

On deficient rows bound more closely using [Nebeský](https://dml.cz/handle/10338.dmlcz/101776): the least odd cotree count is \(\xi=\max_X(k+p-|X|-1)\), where k and p count, respectively, all and odd-rank components of \(J-X\) for the ordinary connected shore J. The ordinary feedback cost is at most \((\beta(J)+\xi)/2\) by adjacent-edge pairing of the cotree, paying a vertex for each leftover odd edge. A minimum-part maximizing partition has connected induced parts, all odd if nontrivial, and no pair of parts with more than one inter-part link. Internal erased edges can be restored without lowering the score. Restoring all \(\ell\) links between adjacent parts and merging them changes the score by \(\ell-1\) plus the change in odd count. It is nonnegative if either part is even or if both are odd and \(\ell\ge2\); minimality proves the claim.

For a part of rank \(r_i\) and order \(v_i\), let \(b_i=v_i+2-2r_i\), its ordinary K-cut. The shore's missing incidence count is \(D=3|V(J)|-2|E(J)|\), and the inter-part edge count is \((\sum b_i-D)/2\). Twice the score before subtracting one is \(D+\sum(4-b_i)\). A positive term requires \(b_i=2\) or 3, contributing +2 or +1, with order at least fourteen or fifteen. At most four positive terms fit here; the checker enumerates all relevant margin tuples and tests whether their simple connected inter-part adjacency with the required edge count and degree caps exists. This is an upper-estimating local check, with no ambient host or marks generated. It uses parity of \(\xi\) and the trivial one-part score. The replay leaves seven one-pair deficits in the eight nonperfect rows:
```
O58 t2:
(26,2,12)+(30,4,14)
(28,2,16)+(28,4,10)
(30,2,12)+(26,4,14)
(27,3,11)+(29,3,15), in both ledger orders
(56,6,26)
O60 t1:
(59,3,25)
```

## O58, t=2

In each case a loss of at most fourteen is required. For the two-component rows, the smaller-cost alternatives already pass; the only stubborn case is when the component in the middle column has the listed nontrivial cotree split:
```
ordinary components   stubborn shore   odd-part sizes of that shore
26/2 + 30/4           30/4            12+18; 14+16; 15+15
28/2 + 28/4           28/2            14+14
30/2 + 26/4           26/4            12+14
27/3 + 29/3           29/3            14+15
```
Each inter-part graph is a bridge. The ordinary caps of these pieces are half their ranks rounded up, as guaranteed by the feedback token and cotree scores in the ledger. Their caps plus the other component's cap sum to fifteen; save one pair in a deep shore of size 14, or, in the two splits without one, choose the 18-two-shore or either 15-three-shore. The preceding mark argument ensures the required dimer unless rank-drop compression already gave the target.

For the connected order-56 shore (rank 26, cut six), its ordinary bound succeeds if \(\xi\le2\). Otherwise the cotree replay gives eight splits:
```
6+14+14+22, 6+14+18+18, 10+14+14+18, 12+12+14+18,
12+14+14+16, 12+14+15+15, 13+14+14+15, 14+14+14+14.
```
They all have four parts and three inter-part links, a tree. The ordinary caps again sum to \((26+4)/2=15\). Each split includes a 14-two-shore (even the 14+14+14+14 profile has three such shores and one cut-six rank-five part). Save one pair there. The bridge trees allow all local forests to unite.

## O60, t=1

The ordinary rank is 29 and missing incidence D is three. If \(\xi\le1\), cost fifteen suffices. The only larger deficiency in the replay is \(\xi=3\). Its three-part profiles have two inter-part links; their sizes are
```
14+14+31, 14+15+30, 14+18+27, 14+19+26, 14+22+23,
15+18+26, 15+22+22, 18+18+23, 18+19+22.
```
All corresponding part costs are at most half rank rounded up. The large parts of order 23, 26, 27, 30 or 31 are upper-embeddable by the additional empty cotree checks; the smaller parts satisfy the standard caps. Save one pair in a deep 14-, 15- or 18-shore (of the indicated two/three-cut type). The inter-part links are a tree.

The four-part profiles have four inter-part links, yielding a simple connected unicycle. The sizes are
```
12+14+14+19, 12+14+15+18, 13+14+14+18,
14+14+14+17, 14+14+15+16, 14+15+15+15.
```
Each part again costs at most its rank rounded up after halving. The baseline sum is sixteen because the macro cycle accounts for one of the original 29 ranks. If there are two or more 14-two-shores, at least one lies on the macro cycle. Prescribe a port there and choose a deep dimer in a different 14-side. In 12+14+15+18 choose deep in 14 and prescribe a cycle port in 12 or 18 (at least one lies on the cycle). In 14+15+15+15, if the 14-side is on the cycle, prescribe its port and choose deep in a 15-side. If it is not, the cycle is the triangle of 15-sides. An internally bridgeless 15-side can prescribe a cycle port. If they are all a 14-block plus a leaf, some cycle link must use a non-leaf port of one of them: otherwise the three actual leaves form an ordinary triangle. Prescribe that non-leaf port and choose deep in the outer 14-side. In every case the macro cycle is broken within the baseline cap, and deep-dimer saving reduces the projected feedback cost to fifteen.

## O58 perfect matching

The ordinary rank is thirty and \(h=42\). If K is upper-embeddable, ordinary cost fifteen is enough. Otherwise its minimal cotree cut profile is one of:
- three odd two-shores joined in a triangle, of sizes 14+14+30, 14+18+26, 14+22+22, or 18+18+22;
- four odd shores of size 14+14+15+15 and cuts 2,2,3,3, whose macro graph is \(K_4\) minus the edge between the 14-parts.

For the triangle, all local caps are half rank rounded up. Indeed the two-shores through order 26 have room for only one positive term; on order 30 a violating score with two positive terms needs two odd two-shores and no negative term, but their sizes are 2 modulo 4 and cannot exhaust 30 (and there is no room for a zero term). The baseline sum is sixteen. Choose a deep dimer in a 14- or 18-two-shore. Prescribe a port in a different 14- or 18-shore if possible; for the 14+22+22 profile use a port of a 22-shore instead. Such a 22-shore is internally bridgeless, because an internal bridge would split it into two cyclic sides of ordinary K-cut at most three and thus order at least thirteen each. Deleting its port leaves a connected order-21 graph of rank ten and missing incidence count three. At most one positive cotree term fits, so it has an even cotree and costs five further deletions, giving the ordinary cap of six including the port. The deep dimer saves one pair while the prescribed port breaks the triangle within its cap.

In the \(K_4\)-minus-edge case all local ranks are seven, baseline sixteen. Select a prescribable port in one 15-side, taking the non-leaf port if necessary. If its edge leads to a 14-side, pick deep in that 14-side and prescribe a port in the other 14-side; the two prescribed edges break the two macro cycles. If its edge is between the two 15-sides, either 14-side can host the deep dimer and the other can delete a cycle port, breaking the residual four-cycle. These deletions preserve the local caps, and the deep dimer saves one quotient pair. This gives fifteen lost pairs and at least 27 selected.

**Replay.** Run `node zero-ledger.js` and compare with `zero-replay.txt`. The checker uses ordinary integer tuples and small abstract cotree inter-part graphs only.

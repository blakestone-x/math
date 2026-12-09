# Rank 58, ordinary orders 60 and 62: zero reached excess

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six, with \(O=60\) or 62 ordinary vertices. Subdivide \(R=57-O/2\) distinct links once. The resulting graph has a twenty-eight-edge acyclic matching in the zero reached-excess case. The universal marked-cycle transfer handles positive excess using the [constructive rank-56 theorem](../rank-fifty-six-exact-max.md).

Use the usual small transfers and [ordinary matching normalization](../rank56-o58-o60/README.md). Among maximum matchings of deficiency d, maximize the number t of exposed ordinaries S. Zero reached excess means \(d=t\), so every unit is matched and S is independent. There are \(h=(O+R-t)/2\) pairs, of which \(h-R\) are ordinary–ordinary (OO). The matched-pair quotient is \(K-S\) with OO links contracted; it is simple triangle-free and has maximum degree four. Quotient induced forests lift, and ordinary feedback sets project at no larger cost. At O60 the possible t are \(1,3,5,7,9\), and at O62 they are \(0,2,4,6,8\), by parity and the usual \(3d\le R\) estimate (the empty separator gives at most one).

## Small-shore mark restrictions and prescribed pairs

Call a marked link a **transfer link** if it is outside all ordinary two-edge cuts and shares an endpoint with another marked link. If there is one, the [adjacent-mark compression](https://github.com/blakestone-x/math/blob/395b81bea64f07fa3cf7eec6cc5c7ecf976040c8/Line-graph-signature/rank50-o42-o44.md) with constructive rank 56 as child already gives twenty-eight. It deletes the unit on the non-two-cut link \(xy\), retains y as a degree-two unit, and shortens the other length-three/four path through x by two edges. The represented rank drops by two, and expansion gains one pair. Henceforth assume no transfer link exists.

Every ordinary two-cut is compatible with any specified 14- or 18-two-shore B. Indeed crossing two-cuts force all four nonempty partition cells to have boundary two, so already the two cells contained in B would need at least twenty-eight ordinaries. An internal two-cut link in B consequently separates a strictly smaller two-shore from part of B. There is no such subset for order 14. For order 18 the only possible nested shore has order sixteen: an inner fourteen would leave four vertices of cut at most four, impossible for a forest of that order and too small to be cyclic. The inner sixteen, if present, is unique by compatibility and has two nonincident cut links. Thus internal cut links in an 18-two-shore are pairwise nonincident as well. Since any adjacent internal marks would both belong to two-cuts, all internal marks in either type of shore are disjoint. There are at most seven or nine. In a component of \(K-S\) with one of these types, at most two more matched units come from the boundary; parity gives \(s\le8\) or \(s\le10\), respectively. More generally, whenever all its ordinaires survive, at least \(o-o/2-2\) are matched in internal OO dimers. By evenness there are at least three in order 14 and four in order 18, so at least one of these dimers avoids the two distinct cut owners. Call such a dimer deep.

A 15-three-shore has rank seven and either is internally bridgeless or consists of a rank-seven cyclic block on fourteen plus a leaf, by the ordinary cyclic-block minima. In the leaf case the inner block is a 14-two-shore, so has a deep dimer. In the bridgeless case no internal link is in a two-cut. Indeed a crossing 2-cut would partition this 15-shore into cells each of cut at most three, by the cut inequalities (a complementary cell has cut at least two and each opposed pair has summed cut at most five). Such a cell is a singleton or has at least thirteen vertices. Thus one cell in the 15-shore would be a singleton, whose at least two neighbors within the 15-shore cause two incident links of the same 2-cut. This cannot occur in a bridgeless cubic graph; deleting any vertex leaves the rest connected. A compatible cut splitting an internal edge would cut off a smaller 14-side, leaving one leaf, also impossible in the bridgeless case. Thus the internal marks of such a 15-shore are disjoint, at most seven. If there were no deep dimer, each internal OO would consume a cut owner; if there are \(i\) such dimers and \(j\) ordinary vertices consumed by matches using boundary links, then \(i+j\le3\), accounting for at most \(7+2i+j\le13\) matched ordinaries. When the whole shore survives, this is impossible. Finally in a component of \(K-S\) of this type, \(s\le9\) by parity: in the bridgeless case at most seven internal units and three on the cut; in the leaf case at most seven internal to its 14-block, one on the leaf link, and only two on the boundary (the leaf can match at most one of its two exterior units).

We use the [prescribed-dimer proofs](../rank56-o58-o60/README.md) on 14/18 two-shores and 15 three-shores: their baseline ordinary feedback costs are four/five/four; a deep dimer saves one quotient pair relative to this cap. In the leaf case take the deep dimer inside the 14-block. We also use the prescribed port deletion in a 12-four-shore, 14/18 two-shore or 15-three-shore at its non-leaf port; it is included in the same ordinary feedback cap, by deleting a port of internal degree two and using an even cotree in the remainder. For use below, the same applies to a 22-two-shore: it is internally bridgeless (two sides of an internal bridge each need at least thirteen ordinaries), so deleting its degree-two port leaves a connected graph on 21 vertices of rank ten with missing incidence three. At most one positive cotree part fits and its positive score is ≤2, so this graph has an even cotree, giving five further feedback deletions; the total six is the ordinary baseline cap of the 22-shore.

## Integer ledger and cotree refinement

Each component of \(K-S\) has coordinates \((o,b,s)\) for order, ordinary K-cut, and matched units. Their totals are \(O-t,3t,R\). Its rank is \(r=1+(o-b)/2\), and its quotient has \(n=(o+s)/2,\ m=(2o+s-b)/2,\ a=4n-m-1\). Use parity, triangle-free quotient capacity, the small cut and small shore rules of the [rank-56 ledger](../rank56-o58-o60/README.md), and \(s\le8,10,9\) on the 14-two, 18-two, and 15-three shores proved above. The ordinary feedback tokens, proper Kelly–Liu cap, AMT, Shi–Xu, and the known literal factors through [a90,a91](https://github.com/blakestone-x/math/blob/c1a38ccdff62f145ac2d87856c0a6021085566f1/Line-graph-signature/rank52-o60-o68/README.md#strict-literal-factors-90-and-91) apply as in that ledger. No new literal factor is used. The exceptional regular endpoints at a15/a19 cannot occur: in a four-regular quotient all pairs would be OO, giving ordinary cut-zero since \(a=o+b/2-1\) and \(a=2n-1=o-1\), whereas a proper ordinary shore has cut at least two.

Where the summed scores fall below 28, refine using [Nebeský](https://dml.cz/handle/10338.dmlcz/101776). For ordinary connected J the least odd cotree count is \(\xi=\max_X(k+p-|X|-1)\), with k the number of components of \(J-X\) and p the count of its odd-rank components. It gives ordinary feedback cost at most \((r+\xi)/2\) by cotree edge pairing and one singleton in each odd cotree component. A maximizing minimum-part partition has induced connected parts, all odd if nontrivial, and at most one link between any pair. Indeed internal edges can be restored without decreasing the objective, and merging an even part with a neighbor across \(\ell\) links changes the score by \(\ell-1\) plus the change in odd count, nonnegative. If both parts are odd and \(\ell\ge2\), the same change is \(\ell-2\) or \(\ell-3\), again nonnegative. This proves the reductions by minimality.

For an induced part of order v and rank \(r_i\), put \(b_i=v+2-2r_i\), its cut in K. With missing incidence count \(D=3|V(J)|-2|E(J)|\), the inter-part edge count is \(X=(\sum b_i-D)/2\), and the doubled score before subtracting one is \(D+\sum_i(4-b_i)\). Positive terms are at most two and require order at least fourteen, so at most four fit. The [checker](zero-ledger.js) counts integer shore profiles and enumerates only the abstract matched-deficit tuples of this cotree partition, testing the existence of a simple connected inter-part graph with X links and degrees at most the \(b_i\). This safely overestimates the allowed partitions. It bounds \(\xi\) using its parity and the indicated score, then recomputes the feedback score. All cases except the exact one-deficit rows in the replay pass directly; the remaining repairs below use no prospective extra graph or marking census.

## Disconnected ledger repairs

Here \((o,b)\) denotes a component; the listed stubborn component has a nontrivial minimal maximizing cotree partition if it needs its larger cap. The replay gives the cut and rank of every part. Cases with the same profile and different unit allocations use the same repair.
```
O,t     components               stubborn component   odd-part sizes
60,3    (28,2)+(29,7)             (28,2)               14+14
60,3    (46,2)+(11,7)             (46,2)               14+14+18
60,3    (29,3)+(28,6)             (29,3)               14+15
60,3    (47,3)+(10,6)             (47,3)               14+14+19 or 14+15+18
60,3    (26,4)+(31,5)             (26,4)               12+14
60,3    (30,4)+(27,5)             (30,4)               12+18, 14+16, or 15+15
62,2    (28,2)+(32,4)             (28,2)               14+14
62,2    (30,2)+(30,4)             (30,4)               12+18, 14+16, or 15+15
62,2    (34,2)+(26,4)             (26,4)               12+14
62,2    (46,2)+(14,4)             (46,2)               14+14+18
62,2    (13,3)+(47,3)             (47,3)               14+14+19 or 14+15+18
62,2    (29,3)+(31,3)             (29,3)               14+15
```
In every split the inter-part graph is a tree (a bridge in the two-part cases). Each listed part's ordinary feedback cap is half its rank rounded up; for dense 12/16 pieces this uses the token cap, and the 14/18 two-shores and 15/19 three-shores are upper-embeddable by at most one positive term and missing incidence at most three. With the ordinary cap of the other component, the sums are exactly one above budget. Every split has a deep 14/18 two-shore or a deep 15-three-shore, by the first section, and its one saving suffices. The tree links and the lack of edges between original \(K-S\) components let the local forests combine.

## O60, t=1: connected order 59

The ordinary rank is 29 and \(D=3\); \(\xi\le1\) would give ordinary cost fifteen immediately. The replay allows only \(\xi=3\) if larger. Its three-part profiles have two inter-part links, hence a tree:
```
14+14+31, 14+15+30, 14+18+27, 14+19+26, 14+22+23,
15+18+26, 15+22+22, 18+18+23, 18+19+22.
```
The feedback caps are half rank rounded up. The note's additional cotree checks confirm upper embeddability of the larger 23/26/27/30/31 shores when used; the smaller shores use the ordinary or immediate cotree cap. Choose a deep 14/18 two-shore or deep 15-three-shore; it saves the pair required.

In its four-part profiles there are four macro edges, hence one macro cycle. Their sizes are
```
12+14+14+19, 12+14+15+18, 13+14+14+18,
14+14+14+17, 14+14+15+16, 14+15+15+15.
```
The sum of the ordinary local caps is sixteen, since one cycle rank is in the macro graph. If there are at least two 14-two-shores, one must lie on the macro cycle; prescribe its port and choose deep in another. In 12+14+15+18, choose deep14 and prescribe a cycle port in 12 or 18 (at least one lies on the cycle). In 14+15+15+15, if the 14-side lies on the cycle, prescribe its port and take a deep 15 dimer. Otherwise the three 15-sides form the triangle. If one is internally bridgeless it can prescribe a cycle port; if all are 14-blocks with leaves, some cycle link uses a non-leaf port since three actual leaves cannot form a triangle in K. Prescribe that port and take a deep dimer in the outside 14. In all cases breaking the macro cycle does not raise the cap, and the deep saving leaves cost at most fifteen.

## O62, t=2: connected order 60

The ordinary rank is 28 and \(D=6\). If \(\xi\le2\), its ordinary cost is at most fifteen. Otherwise the replay allows only \(\xi=4\), with four-part tree profiles or the single five-part unicyclic profile of sizes 6+12+14+14+14. In every four-part tree profile at least one part is of the deep types (14/18 two-shore or 15-three-shore). All the local feedback caps are half rank rounded up, summing to \((28+4)/2=16\), and the deep dimer saves one. For the five-part profile at least one 14-side is on the macro cycle, since there are only two other sides. Prescribe its port and choose deep in a different 14-side. Local caps sum to \((28-1+5)/2=16\), the prescribed port breaks the cycle and the deep saving again leaves fifteen.

## O62 perfect matching

The ordinary rank is 32 and \(h=44\); cost sixteen suffices if K is upper-embeddable. Otherwise the replay gives exactly seven minimal maximizing cotree profiles:
- three odd two-shores joined in a triangle: 14+14+34, 14+18+30, 14+22+26, 18+18+26, or 18+22+22;
- four shores with cuts 2,2,3,3 and sizes 14+14+15+19 or 14+18+15+15, joined by the graph \(K_4\) minus the link between the two 2-shores.

In a triangle all local ranks are odd and each shore has an odd cotree of minimum odd count one. For the two-shores up to order 26 this follows because at most one positive contribution fits; for order 30 or 34, two +2 parts cannot exhaust the shore (each size is 2 modulo 4), nor can they leave a zero part (the zero minimum twelve plus the two positives needs at least forty). Thus each cap is half rank rounded up, totaling seventeen. Choose deep in a 14/18 side and prescribe one port in a different 14/18/22 side; the 22 prescription is needed at 18+22+22. This breaks the triangle within the cap and saves the extra pair.

In \(K_4\) minus a link, choose a prescribable (non-leaf if needed) port in a 15-side. If this port links toward one of the two low-degree sides (14 or 18), take deep there and prescribe a port in the other low-degree side. Otherwise its edge is between the two high-degree sides; after breaking it, prescribing a port in either low-degree side breaks the remaining four-cycle, and take deep in the other. Thus the local caps again sum to seventeen, the macro is acyclic after the prescribed deletions, and the deep saving leaves sixteen. The resulting matching has at least 28 edges.

**Replay.** Run `node zero-ledger.js` and compare with `zero-replay.txt`. The replay ranges over integer ordinary shore data and their abstract cotree partitions, never an ordinary host or a pattern of marks.

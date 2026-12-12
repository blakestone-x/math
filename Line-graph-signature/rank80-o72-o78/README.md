# Rank 80, ordinary orders 72 through 78

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six, with \(O=72,74,76,\) or \(78\) ordinaries. Subdivide \(R=79-O/2\) distinct links once. The resulting graph has an acyclic matching of at least 39 edges. The constructive rank-drop input is the [verified rank-78 theorem](https://github.com/blakestone-x/math/blob/076dd28250643d2e87166545c75838ac03add09a/Line-graph-signature/rank-seventy-eight-exact-max.md).

Use the established bare-hexagon and marked-adjacency/mixed rank-drop transfers from the [rank-78 low-order proof](https://github.com/blakestone-x/math/blob/076dd28250643d2e87166545c75838ac03add09a/Line-graph-signature/rank78-o72-o76/README.md), and the universal marked-cycle transfer for positive reached excess. Thus the decorated girth is at least seven, the maximum matching maximizing ordinary exposure has only ordinary exposed vertices, and the absence of the adjacent-mark transfer gives the same local cut/mark packing hypotheses as in those proofs.

## Orders 72 and 74

In the inherited two-cut cactus analysis, a surviving vertex incident with at least two marked links is all-cut. Let \(a\) count all-cut ordinaries and \(L\) be the leaf count of the blob–cycle incidence tree. The rank-78 proof establishes
\[
 a\ge R-O/2=79-O,\qquad a\le2(L-2),\qquad O\ge14L+a .
\]
For O72, these force \(a\ge7,\ L\ge6,\ O\ge91\); for O74 they force \(a\ge5,\ L\ge5,\ O\ge75\). Both contradict the ordinary order. A rank-drop transfer therefore applies in all of these cases.

## Orders 76 and 78: ordinary maximizer and exact macro repairs

Let \(S\) be the independent set of exposed ordinary vertices, \(t=|S|\), and \(J=K-S\). The inherited matching deficiency estimate and parity give \(t=1,3,5,7,9,11,13\) at O76 and \(t=0,2,4,6,8,10,12\) at O78. The pair count is \(h=(O/2+79-t)/2\) and the allowed loss is \(L=h-39=(O/2+1-t)/2\). The simple triangle-free pair quotient has induced forests lifting to acyclic matchings; an ordinary feedback deletion projects at no greater pair cost.

Use a minimum-part maximizing Nebeský partition, write \(F=k+p-|X|\), and omit the cases \(F\le t+1\) already supplied by the ordinary cotree estimate \((m(J)-n(J)+F)/2\). The original excess is \(\delta=(F-t-1)/2\). The parts are induced (otherwise restore an internal deleted link). Only odd parts can have inter-part links, and the compression is simple, since merging an adjacent even part or merging two odd parts linked by at least two links cannot reduce the maximizing score. Each part is individually upper-embeddable: replacing it by one of its local maximizing deletions would raise the total score if its deficiency exceeded its parity. Hence its ordinary feedback cap is half of its rank rounded up, with no local cap excess. In particular, there is no use of the rank-76 intrinsic 28/42/46 repairs as separate depth credits.

For each integer maximizing cut/order profile the [checker](verify.js) visits all compatible abstract simple compression layouts, with the inherited cut minima, excluded tiny actual tree components, required external cut incidences and hexagon contacts. An abstract layout of compression cycle rank \(\rho\) requires \(\rho\) macro-edge breaks. We use the existing depth savings for 14/18/22/26 two-shores and 15/19 three-shores, and the existing flexible types (6,6), (12,4), (16,4), (20,4), (23,3), (30,2), (34,2) from the rank-78 packet. Each flexible type either can prescribe its specified port within its local cap or has an outright projected saving that pays for an ordinary deletion on that edge.

The checker selects \(\rho\) macro links whose deletion leaves a forest, maximizing the number \(u\) that can be assigned to distinct flexible non-deep endpoint parts. If there are \(e\) known deep parts, use all their projected savings. A flexible part and a deep part never supply two credits from the same component. The other \(\rho-u\) macro links cost at most one pair each. Thus the exact layout passes if \(e+u-\rho\ge\delta\). Its remaining macro-forest links glue the local forests, and costs count projected pairs, so any extra overlaps only help.

The scan visits 5,651 raw and 5,417 feasible cut/order profiles and 206,837 compatible simple compression layouts. Of these, 664 proceed to the grouped check or triangle procedure below. In particular the O78 perfect case has 54 profiles and 99 layouts, all closed by the preceding direct macro rule. It uses no new factor at 137.

## Grouping the remaining forest layouts

For a remaining forest compression, first take each of its actual \(J\)-components as a whole. A group of parts has ordinary order the sum of their orders, and ambient cut equal to their summed cuts minus twice its number of macro links. Inside the group, the sum of the ordinary half-rounded caps less any intrinsic-to-those-small-parts deep credits is a valid pair-loss bound because the macro is a forest. There is no need to assume that the joining edge is unmatched: each group is an actual component of \(J\), so no OO pair crosses between different groups.

If a group contains \(s\) retained units and has ordinary order/cut \((o,b)\), its pair quotient has \(n=(o+s)/2,\ m=(2o+s-b)/2\) and factor \(a=4n-m-1\). Compare the grouped ordinary cap with the AMT and Shi–Xu literal bounds and the [rank-78 proved literal table through 140, including the order-sensitive \(a=25,n\ge10\) score eight](https://github.com/blakestone-x/math/blob/076dd28250643d2e87166545c75838ac03add09a/Line-graph-signature/rank78-o78-o98/README.md). The group allocations use \(s\equiv o\bmod2,\ 0\le s\le o\), total \(R\), and only the elementary quotient capacity conditions. No bound on retained unit count in a 12-four-shore is needed.

For the 98 grouped profiles the replay checks 15,503 allocations (identical groups are interchangeable). There are exactly five deficits and each is one pair:

| O | \(t\) | Actual group \((o,b,s)\) tuples | Repair |
|---:|---:|---|---|
| 76 | 3 | (12,4,10), (23,3,13), (38,2,18) | deep 23 |
| 76 | 3 | (16,4,10), (23,3,13), (34,2,18) | deep 23 |
| 76 | 3 | (23,3,13), (23,3,13), (27,3,15) | deep 23 |
| 78 | 2 | (16,4,10), (60,2,30) | 30/30 bridge |
| 78 | 2 | (23,3,13), (53,3,27) | deep 23 |

In the four deep-23 rows the order-23 shore is an actual component of \(J\) and has exactly five internal OO dimers. The [rank-78 cited five-dimer repair](https://github.com/blakestone-x/math/blob/076dd28250643d2e87166545c75838ac03add09a/Line-graph-signature/rank78-o72-o76/README.md#order-76-cotrees-and-bounded-width-compression) gives projected loss five instead of six. This saves the one pair in each case.

In the bridge row the order-60 group consists of two order-30 two-shores joined by a single macro bridge. If that bridge is an OO matched pair, prescribe each bridge owner within the cap of its 30-shore (or use a flexible type's outright saving). These two deletions project to just one pair, saving one. If not, no OO pair crosses between any parts of the original profile (16,4),(30,2),(30,2). Allocate units to the separate parts. Its 64 exact allocations all pass with the same literal table, and the bridge joins local forests without a cycle.

## The remaining triangle layouts

The only short cyclic macro is six (12,4) parts at O78 \(t=6\), with three macro links forming a simple triangle on three parts and no links elsewhere. The replay has 20 such labeled layouts. If a triangle link is itself an OO pair, prescribe its owners within their cap of three each. This breaks the triangle and counts as one pair instead of two, so the total loss is at most \(6\cdot3-1=17=L\).

Otherwise no OO pair crosses between parts. The same packing check on the six individual parts has 32 allocations, all with total capped loss at most 17. Since each ordinary cap is three, in each allocation at least one part saves one by its literal estimate. Choose a *different* triangle part (there are three on the cycle) and prescribe a cycle port within its cap of three. The originally identified literal saving is unaffected, and deleting that port breaks the macro cycle. The resulting total loss is at most 17 as required.

**Replay.** Run node verify.js and compare stdout with [replay.txt](replay.txt). The checker enumerates integer ordinary profiles, abstract simple compressions, and symmetric allocations on the remaining grouped profiles. It does not enumerate ordinary hosts, matching assignments, or marking sets.

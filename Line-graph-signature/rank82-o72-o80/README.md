# Rank 82, ordinary orders 72 through 80

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six with \(O=72,74,76,78\), or \(80\). Subdivide \(R=81-O/2\) distinct links once. The rank-82 decorated graph has an acyclic matching of at least 40 edges. The rank-drop input is the [constructive rank-80 theorem](../rank-eighty-exact-max.md).

Use the bare-hexagon, adjacent-mark and mixed transfers and the low-order cactus invariants of the [rank-80 low-order proof](../rank80-o72-o78/README.md), and the universal marked-cycle transfer when reached excess is positive. The surviving decorated graph has girth at least seven. In the cactus argument call an ordinary *all-cut* if all three original links incident to it lie in ordinary two-cuts. Then an ordinary incident with two marked links is all-cut.

## Orders 72, 74 and 76: cactus

Let \(a\) be the number of all-cut ordinaries and \(L\) the leaf count in the blob–cycle incidence tree of the two-cut cactus. The inherited bounds are
\[
 a\ge R-O/2=81-O,\qquad a\le2(L-2),\qquad O\ge14L+a.
\]
At O72, \(a\ge9\) implies \(L\ge7\), impossible by the last bound; at O74, \(a\ge7\) implies \(L\ge6\), again impossible. Thus a rank-drop transfer already settles those orders.

At O76, \(R=43\) and \(a\ge5\) force \(L=5\). Leaf blobs each have at least 14 ordinaries and contain no all-cut ordinary. Thus all nonleaf blobs contain at most six ordinaries in total, of which at least five are all-cut. All-cut ordinaries are isolated within their own blob. There is at most one other ordinary in the nonleaf blobs, so there is no internal edge in any of them. Consequently every nonleaf ordinary is all-cut. The nonleaf total is even (each blob has even boundary and hence even order) and is at least five, so it is six. In particular all five leaves have order exactly 14.

If \(B\) is the number of nonleaf blobs, the sum of their incidence-tree degrees is nine, since all their six ordinaries have all three edges leaving their own blob and a blob of degree \(d\) has ordinary cut \(2d\). They contribute \(9-2B\) to the degree excess. The entire tree has excess \(L-2=3\) over vertices of degree two, counted on nonleaves. Each nonleaf blob has at least two ordinaries, so \(B\le3\), forcing \(B=3\). All three blobs have order two and degree three, and every cycle node has degree two, hence represents a digon. In the ordinary blob tree the three degree-three poles form a path of two digons, and its central pole has just one leaf-arm digon.

Omit the six pole ordinaries. Orient all marked leaf units at their leaf-side owners and the marked links inside each leaf as in the [rank-78 cactus orientation](https://github.com/blakestone-x/math/blob/076dd28250643d2e87166545c75838ac03add09a/Line-graph-signature/rank78-o72-o76/README.md); each leaf has order 14 and at most two prescribed boundary owners. The disjoint forest witnesses use all units except those on the two pole–pole digons. If at most three such links are marked, this gives at least 40 pairs. If all four are marked, restore one ordinary of the central pole and match it to the unit on one of its two internal pole–pole links. Each of those digons uses distinct owners within the pole, so the restored ordinary has exactly one incidence toward a leaf. Its opposite pole ends remain omitted, and the unchosen pole–pole units remain omitted. The added matched pair therefore attaches to a leaf forest in at most one place, creating no cycle. Again at least 40 pairs survive.

## Orders 78 and 80: maximizing partitions and exact abstract layouts

In zero reached excess let \(t\) be the ordinary exposure count of a maximum matching maximizing ordinary exposure, and \(J=K-S\) for its independent exposed set. The usual deficiency estimate and parity give \(t=0,2,4,6,8,10,12,14\) at O78, and \(t=1,3,5,7,9,11,13\) at O80. The pair count is \(h=(O/2+81-t)/2\) and the allowed loss is \(L=h-40=(O/2+1-t)/2\).

Use the [same ordinary maximizer and macro-repair argument as rank 80](../rank80-o72-o78/README.md#orders-76-and-78-ordinary-maximizer-and-exact-macro-repairs). For a minimum-part maximizing Nebeský partition with score \(F\), the ordinary cotree bound suffices at \(F\le t+1\). Otherwise set \(\delta=(F-t-1)/2\). The parts are induced and individually upper-embeddable (if not, their profitable local refinement would raise the global score), and their compression is simple with links only between odd parts. Their ordinary caps are half-rounded ranks. If the compression has cycle rank \(\rho\), let \(e\) count the six known deep-type parts, and let \(u\) count macro cotree links that can be assigned to distinct flexible non-deep endpoint parts; the checker maximizes \(u\) over choices of links whose removal leaves a forest. The condition \(e+u-\rho\ge\delta\) certifies the layout: the flexible ports pay for their assigned links, the other links cost at most one pair, and the local forests glue. There is no double use of a part.

The [checker](verify.js) visits 8,065 raw and 7,758 feasible cut/order profiles, giving 395,038 simple compatible compression layouts. Exactly 876 layouts need the remaining rules below. O78 perfect has the same 54 maximizer profiles and 99 compatible layouts as rank 80, all already handled by this direct test. O80 \(t=1\) has 210 feasible profiles and 4,407 layouts, also all handled directly.

### Remaining forest compressions

Group each forest macro's connected components, which are actual components of J, without assuming whether the joining links are ordinary–ordinary matched pairs. The grouped ordinary cap is the sum of the local half-rounded ranks minus any known independent deep savings inside the group, valid because its compression is a forest. If a group of ordinary order/cut \((o,b)\) owns \(s\) units, its pair quotient has \(n=(o+s)/2,\ m=(2o+s-b)/2,\ a=4n-m-1\). Compare the ordinary cap with the usual AMT, Shi–Xu, and strict literal estimates from rank 80. This includes the inherited order-sensitive \(a=25,n\ge10\) rule, and the [rank-80 proved small additions \(a72\to21,a83\to24,a94\to27,a105\to30\)](../rank80-literal-138-142/README.md). No new literal factor is used. The only allocation filters are ordinary/unit parity, total units and the elementary quotient capacities; in particular no 12-shore unit cap is imposed.

The checker logs 149 grouped profiles and 30,366 symmetric unit allocations, leaving precisely these six one-pair residues.

| O | t | Grouped actual \((o,b,s)\) tuples | Repair |
|---:|---:|---|---|
| 78 | 2 | (12,4,10), (64,2,32) | (30,2)–(34,2) bridge |
| 78 | 2 | (34,2,18), (42,4,24) | (12,4)–(30,2) bridge |
| 78 | 2 | (16,4,10), (60,2,32) | (30,2)–(30,2) bridge |
| 78 | 2 | (23,3,13), (53,3,29) | deep 23 |
| 78 | 4 | (16,4,10), (23,3,13), (35,5,19) | deep 23 |
| 80 | 3 | (16,4,10), (23,3,13), (38,2,18) | deep 23 |

In each deep-23 row the actual order-23 component contains five internal ordinary–ordinary pairs. The [established five-dimer repair](https://github.com/blakestone-x/math/blob/076dd28250643d2e87166545c75838ac03add09a/Line-graph-signature/rank78-o72-o76/README.md#order-76-cotrees-and-bounded-width-compression) gives loss five instead of six. For each bridge row the entire original compression has just the indicated bridge, and both endpoint types are flexible. If the bridge is an OO pair, take a flexible outright saving or prescribe both owners and count their common pair only once. Otherwise no OO pair crosses between its parts, and the alternate access to the same literal estimates on the separate parts passes every allocation: 90, 90, and 62, respectively. Its one remaining connector cannot create an induced cycle.

### Remaining cyclic compressions

The only cyclic packing profile is O78 \(t=6\), six order-12 four-shores with exactly three macro links forming a triangle. Its 20 labeled layouts use the same repair as rank 80. If a triangle link is an OO pair, prescribe both owners; this breaks the triangle with a one-pair saving. Otherwise none of the parts has a crossing OO pair. The 32 separate allocations all give total capped loss at most 17, so at least one part has a literal saving below its cap three. Prescribe a cycle port in a different triangle part without increasing its ordinary cap. This breaks the macro cycle and retains the chosen saving. The permitted loss is 17.

**Replay.** Run node verify.js and compare stdout with [replay.txt](replay.txt). The computation is only over integer ordinary profiles, abstract simple macro layouts, and scoped unit allocations. No ambient graph, mark set or candidate matching is enumerated.

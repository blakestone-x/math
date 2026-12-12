# A marked-branch rank-drop-two transfer

**Lemma.** Let U be obtained by subdividing selected links of a simple connected bridgeless cubic ordinary graph K once. Let x be an ordinary vertex with all three incident links marked. If one such link e=xy lies in no two-edge cut of K, a constructive acyclic matching of size b at represented rank r−2 yields one of size b+1 in U at represented rank r.

Delete the subdivision unit on e. The new graph is a subdivision of K−e, which is connected and bridgeless because e is in no two-edge cut. Both x and y now have degree two. Keep y with its original two incident paths. Replace the four-edge path through x and its two remaining marked-link units by a two-edge path with one fresh unit. The graph remains simple and bridgeless. The number of degree-three vertices drops by two, and the number of degree-two units changes by \(-1+2-2=-1\), so the represented rank \(1+O/2+R\) drops by exactly two.

If the fresh unit is matched to an outer endpoint, match that endpoint to its nearer original unit and match x to the farther unit. This subdivides an existing selected connection or attaches a path at one end, and gains one matching edge. If the fresh unit is omitted, match x to one original unit and omit the other; the new pair has at most one attachment to the rest. This also gains one edge and preserves acyclicity.

## When no marked link at x is available

In a bridgeless cubic graph, \(J=K-x\) is connected: a cut vertex would need at least four incident links. If the three links at x each lie in a two-edge cut of K, for each neighbor \(u_i\) there is a bridge of J cutting off a connected shore \(A_i\) containing \(u_i\) and neither of the other two neighbors. Contract each bridgeless component of J to obtain its bridge tree; the three chosen shores are disjoint. Indeed two sides of different edge splits of a tree that intersect are either nested or have union the whole tree. Nesting would include the wrong neighbor, and the union cannot contain the third neighbor. The three cut shores in K have order at least fourteen each by the [ordinary girth-six cut bound](rank42-o30/README.md#quotient-and-inherited-bounds). In particular such a vertex x is impossible when \(O\le42\).

When \(O=44\), the three shores have order exactly fourteen and the two remaining vertices are poles x,y, each attached once to each shore. Each shore is internally bridgeless, as an internal bridge would strand a proper cyclic two-shore on fewer than fourteen vertices, or leave a tree side whose complementary side has cut at most one. Any two-edge cut in K consists only of the two connections to one of the shores: deleting internal links in two different shores, or one internal link with one connecting link, leaves the remaining connecting system connected. Deleting two internal links in one shore can disconnect K only by stranding a component containing neither port, again a proper two-shore on fewer than fourteen vertices. Hence only the two poles have all three of their links in two-edge cuts.

## Consequence for rank 48

In maximum matching normalization, the reached marked ordinary graph has minimum degree two and total excess \(j=d-t\). It has exactly \(2j\) degree-three vertices, each fully marked in K. At ordinary order at most 42, any positive excess supplies a marked branch to which the transfer applies. At order 44 and excess at least two, at least one of the marked branches is not a pole in the only possible exceptional graph. Thus these cases have 23 acyclic pairs from the constructive [rank-46 theorem](rank-forty-six-exact-max.md). At order 44 and excess one, the only case not settled by the transfer is handled below.


## The two-pole case at order 44 and excess one

If the transfer does not apply, the two reached degree-three vertices are precisely the poles. In each of the three fourteen-vertex shores, both connector links are marked and reached. Within each shore every reached vertex has degree two in H, so there is a marked path from port to port; in particular neither pole nor any port is exposed. The reached graph is the resulting marked theta. Erase any one of its six connector links and keep a spanning unicycle for the matching normalization. Every surviving ordinary cycle is internal to a shore or uses two of the still complete connections between the poles.

When t=0, the [three-shore rank-46 construction](rank46-o44/README.md#the-deficiency-one-no-exposed-ordinary-row) applies verbatim to the ordinary graph after one connector erasure. It deletes twelve ordinary vertices including both endpoints of one deep OO dimer. There are ten OO dimers at rank 48, so one avoids both poles and all six ports. Consequently the twelve deletions lose at most eleven quotient pairs out of 34, leaving 23.

For \(t=2,4,6\) the exposures are independent nonports. In a shore with \(k\) exposures, the ordinary leftover has \(14-k\) vertices and \(20-3k\) edges. The following bounds count ordinary feedback deletions inside that shore, without yet breaking the intershore cycle:
\[
\begin{array}{c|rrrrrrr}
k&0&1&2&3&4&5&6\\
\text{bound}&4&3&2&1&1&0&0 .
\end{array}
\]
For \(k=0\) use [the ordinary girth-six feedback bound](https://arxiv.org/pdf/1603.03855#page=15). For \(k=1\) the shore remains connected and has rank five on thirteen vertices, costing at most three by the [ordinary block cap](rank46-o34/README.md#quotient-and-feedback-conventions). For \(k=2\), two cyclic components would require two six-rings and could supply only twelve of the fourteen edges. If connected the rank is three. If disconnected there is one cyclic component; it has rank four on at most eleven ordinaires if there is one other component, or at least rank five on at most ten if there are more, which is impossible by the same cap. Thus two suffice. For \(k=3\) at most one component can be cyclic. If there are one or two components, its rank is at most two; two disjoint six-rings cannot fit. Three or more components would need rank at least three on at most nine ordinaires, impossible. For \(k=4\), eight edges on ten ordinaires cannot contain two cycles: two disjoint cycles need twelve ordinaires, and an overlapping pair at girth at least six has at least nine edges by the theta bound. For \(k\ge5\) there are fewer than six edges, hence no cycle.

Deleting either pole breaks every intershore cycle and costs at most one ordinary feedback deletion (or its quotient projection). Alternatively, prescribe a port deletion in an untouched shore that keeps both connectors; this breaks the intershore cycle at no increase over that shore's bound of four, since deletion leaves it connected on thirteen vertices with rank six and the ordinary cap is three further deletions. In that case choose the erased marked connector in a different shore.

The ordinary deletion budgets are 10, 9 and 8 for \(t=2,4,6\), respectively, because \(d=t+1\). At \(t=2\) the local bounds sum to at most ten and there is an untouched shore, so prescribe its port if the sum is ten. At \(t=4\), only distribution \((4,0,0)\) up to permutation has sum above eight; in it prescribe a port in an untouched shore. At \(t=6\), only \((6,0,0)\) has sum above seven; again prescribe a port in an untouched shore. Otherwise delete a pole. All cases reach 23 quotient pairs.

This completes every positive-excess case for ordinary order at most 44. The cases with excess zero must be handled separately.

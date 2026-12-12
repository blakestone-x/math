# Rank 34, ordinary order 26: deficiency four, two exposed ordinaries, two cyclic quotient components

**Theorem.** Let K be a simple connected bridgeless cubic graph on 26 ordinary vertices with girth at least six. Subdivide 20 distinct links once to form U of decorated girth at least seven. Suppose a largest matching exposes four vertices, exactly two ordinary and two subdivision units, and its matched-endpoint quotient has exactly two components and each is cyclic. Then U has a 16-edge acyclic matching. This proof covers every such split quotient itself, without needing the three-clean suppression property or any enumeration.

## Ordinary shores and cycle-rank accounting

Let S be the two exposed ordinary vertices, and L the two seed links represented by exposed units. S is independent even in K: adjacent exposed ordinaries along an unmarked link could be matched; along a marked link its unit could be matched to neither ordinary and would be exposed adjacent to them, again contradicting maximality. Similarly no erased link in L is incident with S, because its unit would be adjacent to an exposed ordinary in U.

Remove all exposed vertices in U and contract the matching. The quotient Q is the ordinary graph K−S−L with the OO matching edges contracted: retaining a unit and contracting its match into its ordinary mate restores the ordinary adjacency when both ordinaires survive. Q is simple and triangle-free by decorated girth, and induced forests in Q lift to acyclic matching subsets. An ordinary cycle resulting from expanding a quotient cycle (restoring OO edges where necessary) uses only ordinary representatives of its quotient vertices. Thus vertex-disjoint quotient cycles yield vertex-disjoint ordinary cycles; j such cycles need at least 6j ordinary representatives. Every quotient deletion removes at least one representative.

We have |U|=46, |E(U)|=59, and the largest matching has 21 edges. The quotient has 21 vertices and 28 edges after removing ten incidences at the exposed vertices (six from the two exposed ordinaries and four from the two units) and contracting 21 matched edges. Thus its total cycle rank is nine. A feedback set of at most five quotient vertices gives the required sixteen-edge acyclic matching.

Lift the two quotient components to ordinary shores A and B in K−S−L, and write v_i for their ordinary orders and δ_i for their boundaries in K. They are connected and cyclic before as well as after the erased links are removed, because quotient cycles expand to ordinary cycles; each shore's old internal edges include its retained graph. Their order sum is 24. Use the [girth-six ordinary shore bounds](https://github.com/blakestone-x/math/blob/25632cad9f650d40e07bdbeb8de1480fd63780f8/Line-graph-signature/rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible): K has no two-cut at order 26 since both sides would need order at least fourteen, hence K is 3-edge-connected and is 3-vertex-connected. For the latter, a disconnect on removing at most two vertices forces two components of boundary exactly three. Neither can be a singleton (three distinct neighbors cannot lie in two removed vertices), and then their orders are at least thirteen apiece, exceeding the available vertices. The argument for two-cut shores can be given directly: each side is connected by bridgelessness and cyclic since a nonempty tree shore has boundary at least three. Connected cyclic shores of boundaries 3,4,5 have minimum ordinary orders 13,12,11 respectively. These bounds allow repeated terminals: trimming leaves of a connected cyclic h-vertex, b-port shore to its min-degree-two core on h'≤h preserves excess and gives D=h−b degree-three vertices. The standard depth-two edge count there gives h'≥10+(24D−12h')/(2h'+D), whose right side is nonincreasing in h'. Hence h≥10+(12h−24b)/(3h−b). Together with parity h≡b (mod 2) this gives the claimed lower orders at b=2,3,4,5.

By 3-vertex-connectivity K−S is connected. Hence at least one erased link crosses A,B. Write j=1 or 2 for their number. All six incidences into S come from A or B (S independent), and the j crossing links contribute two incidences each, giving δ_A+δ_B=6+2j. Each δ_i is at least three. If l_i is the number of erased links internal to shore i, cycle rank on its quotient component is
$
r_i=1+(v_i-δ_i)/2-l_i.
$
Indeed its ordinary size before the erasure is (3v_i−δ_i)/2, removal of l_i edges leaves it connected, and OO contractions preserve cycle rank. Also l_A+l_B=2−j.

## Feedback deletions in small ordinary shores

When distinct cycles intersect, a theta or two edge-disjoint cycles with a common vertex exists. Deleting a theta branch, or the common vertex respectively, drops cycle rank by at least two: three directions remain in one component after deletion in the theta, or two pairs of directions remain connected in the second case. Formally the drop equals degree minus the number of components left in the deleted vertex's old component. If the cycle rank is r and fewer than 6r ordinary representatives remain, there must be two intersecting cycles, since simple cycles span the cycle space. We call this a double drop. A single deletion always drops positive rank by at least one. The following elementary budgets follow by applying double drops and then, if needed, a final single deletion:

| Ordinary order | Cycle rank | Feedback deletions at most |
|---|---:|---:|
| at most 10 | 2 | 1 |
| at most 11 | 3 or 4 | 2 |
| 12 | 4 | 2 |
| at most 13 | 5 or 6 | 3 |
| at most 16 | 7 | 4 |

For rank four on order 12, the first double drop leaves at most eleven ordinary representatives, so if rank two remains it double-drops. Similarly rank six on order 13, after two double drops, has at most eleven ordinary representatives if rank two remains. Rank seven on order at most 16 may use three double drops from ranks seven, five, three, then a single. The other entries are immediate from the same packing inequality. The same two-deletion bound for rank three holds at order 12, since three disjoint ordinary cycles would need 18 representatives.

One slightly stronger bound is needed: a connected ordinary girth-six shore J of order 14 and boundary four has 19 edges and a feedback set of size at most three. A bridge of J with cyclic sides would leave each side of order at most eight (the other cycle needs six), so each side would have at least six cut incidences in K by the short-shore bounds. But summed in K they have only the four outer incidences of J plus the bridge counted twice, six in all, contradiction. Trim away trees to the connected nonempty minimum-degree-two core. It is bridgeless since a bridge in that core would have two cyclic sides. A bridgeless subcubic core is 2-connected (a cut vertex would need two neighbors into each of two sides). If its edge count m is at most 18, [Kelly–Liu Theorem 5.3(2)](https://arxiv.org/abs/1603.03855) gives feedback size at most floor((m+1)/5)≤3; its cubic exceptions R1 and R2 have girth five by Lemma 3.4. If its edge count is 19, the core is J itself on 14 vertices (a leaf deletion would remove an edge), so the same theorem gives floor(m/5)=3: F4,4 has order 16 and F4,3 order 13 by Lemma 3.2(8); R has girth five, and a construction joining multiple exceptional subgraphs by cut edges would have a bridge. Trees add no cycles. The resulting ordinary feedback set projects to a quotient feedback set of no greater size: a quotient cycle avoiding its image would expand to an ordinary cycle avoiding all deleted ordinary vertices.

## Exact split list

If j=1, then the boundary splits are 3+5 and 4+4, and one link is erased internally. The first forces ordinary orders 13+11, giving ranks (5,4) or (6,3). The second forces orders 12+12 and ranks (4,5) up to interchange. Each costs at most five by the table.

If j=2, then no link is erased internally. The boundary splits and corresponding possible orders and ranks (in boundary order) are:

| Boundary split | Ordinary orders | Rank split | Resolution |
|---|---|---|---|
| 3+7 | 13+11 | 6+3 | 3+2 deletions |
| 3+7 | 15+9 | 7+2 | 4+1 deletions |
| 3+7 | 17+7 | 8+1 | impossible, below |
| 4+6 | 12+12 | 5+4 | 3+2 deletions |
| 4+6 | 14+10 | 6+3 | 3 by the ordinary 19-edge shore lemma, plus 2 |
| 4+6 | 16+8 | 7+2 | 4+1 deletions |
| 4+6 | 18+6 | 8+1 | impossible, below |
| 5+5 | 11+13 | 4+5 | 2+3 deletions |

To see the two exclusions, an ordinary vertex outside a cycle of length six or seven can neighbor at most one cycle vertex: two neighbors would give an ordinary cycle of length at most five along the shorter arc. For the proposed order-seven, boundary-seven side, its rank one and girth six make it an ordinary 7-cycle or a 6-cycle with one pendant vertex. The two exposed ordinaires in S can receive at most two total links from the cycle, and the possible one pendant vertex could send at most two more links into S. This gives at most four such links, whereas the boundary seven with two erased links crossing to A requires five into S. For the order-six, boundary-six side, its rank one makes it a 6-cycle, with at most two links into S but four required. Thus neither exceptional split occurs.

Every possible split admits feedback deletion of at most five quotient vertices, leaving sixteen induced forest vertices and the desired acyclic matching of U. No other deficiency or quotient component pattern is asserted here.
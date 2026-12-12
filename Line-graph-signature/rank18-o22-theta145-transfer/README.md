# Rank 18: portable exclusion of theta(1,4,5) in the reduced girth-five class

**Theorem.** Let \(K\) be a connected simple cubic seed on 22 ordinary vertices of exact girth five. Assume no nontrivial cut of size at most three, no \(\Theta(2,3,3)\) or \(\Theta(2,3,4)\), and pairwise vertex-disjoint pentagons. If \(K\) contains \(\Theta(1,4,5)\), then subdividing any six marked seed edges once yields an eight-edge matching whose endpoints induce a forest. Thus a remaining unresolved seed has no such theta. The proof is local, not a new census or a claim about all remaining girth-five seeds.

## Seven-port geometry follows from the restrictions

Label the paths \(uv\), \(u,a_1,a_2,a_3,v\) and \(u,b_1,b_2,b_3,b_4,v\). Their length-one path plus the length-four path is a pentagon; its union with the length-five path's hexagon is the module. There are nine ordinary interior vertices, ten links, and usual cycle rank two. The branch vertices \(u,v\) already have full degree. A chord within either one of the two short cycles would make a triangle or a square. The cross-path distance matrix, within the theta, is
\[
\begin{pmatrix}
2&3&4&3\\
3&4&4&3\\
3&4&3&2
\end{pmatrix}.
\]
Any extra cross-path link at distance two or three makes a triangle or square. At distance four it makes a new pentagon meeting the installed one at least in \(a_i\). Thus the theta is induced.

The exterior neighbors of all seven spoke vertices are distinct. Two vertices on the pentagon's own ordinary path are within distance two, so sharing a neighbor gives a short cycle. For the four vertices on the hexagon's ordinary path, all such pairs are within distance two except \(b_1,b_4\); they are antipodal in the hexagon, so a shared neighbor would give \(\Theta(2,3,3)\). For a cross-path pair, a shared exterior neighbor at distance at most two gives a short cycle, and at distance three gives a new pentagon intersecting the original at \(a_i\). The four distance-four pairs \((a_1,b_3),(a_2,b_2),(a_2,b_3),(a_3,b_2)\) have respective shortest paths
\[
a_1uvb_4b_3,\quad a_2a_1ub_1b_2,\quad
a_2a_3vb_4b_3,\quad a_3vub_1b_2 .
\]
Each uses exactly two consecutive original pentagon edges and then leaves the pentagon. A repeated exterior neighbor adds a new two-edge path to create a hexagon from that four-edge path; this hexagon and the original pentagon share exactly the displayed two-edge path, giving the excluded \(\Theta(2,3,4)\). Hence there is no repeat.

The ordinary exterior is connected. It has seven incident spokes, each at a distinct vertex. If disconnected, each component would need at least three of the seven spokes, so there would be two components with counts 3 and 4. Each has at least two vertices, as no exterior vertex has more than one spoke. The three-spoke component would therefore give a forbidden nontrivial three-edge cut. The constituent hexagon is also clean: its six exterior neighbors consist of \(a_1,a_3\) at \(u,v\) and the four distinct exterior neighbors of \(b_1,\ldots,b_4\). Its exterior is connected by the same cut argument with six spokes.

## Masks and the portable replacements

Use port labels 0 through 6 at \(a_1,a_2,a_3,b_1,b_2,b_3,b_4\), respectively. Label the interior links by bit 0 for \(uv\), bits 1 through 4 along the \(a\)-path, and bits 5 through 9 along the \(b\)-path, both starting at \(u\). Keep all marks on module inside links. For any marked boundary spoke, move its unit to the exterior and use that unit as the local boundary vertex. In this description the seven theta spokes are all unmarked; the actual graph is unchanged and the exterior remains connected.

Any mark pattern excluded by the earlier pentagon rule already has the desired witness. Its 25 conflict pairs are tested in the local pentagon, whose exterior is connected and whose ports are distinct by girth and the seed cuts. After these conflicts there are 104 feasible pure inside patterns. The hexagon \(u,b_1,b_2,b_3,b_4,v,u\) uses bits \(5,6,7,8,9,0\) for its internal links. Its modeled spokes at positions 0 and 5 have theta bits 1 and 4; for the earlier clean-hexagon table check all subsets of those spokes, keeping the exact interior mask. This handles 50 patterns. Of the rest, 11 have four or more interior hexagon marks and are handled by the [separate clean-hexagon four-through-six theorem](../rank18-o22-pure-hex-ge4/README.md). The other 43 have explicit replacement certificates.

For the connected certificates use a seven-leaf cubic tree with five interior cubic vertices and \(q=s\) new units for \(s\) theta marks. Then the vertex count drops by four, usual cycle rank by two, and fictitious rank by two. Fresh interior vertices and distinct ports give simplicity. Every new edge is bypassed through the connected exterior; old exterior bypasses through the original module can use the new connected tree.

Four masks \(0,1,128,320\) use a disconnected forest with boundary group sizes \(2|5\), three ordinary interior vertices, and \(q=s+1\) units. The exact graphs, including units, are:

| Mask | Replacement edge list |
| ---: | --- |
| 0 | 0-1 7-8 8-9 7-2 7-6 8-3 9-4 9-10 10-5 |
| 1 | 1-2 7-8 8-9 7-10 10-0 7-6 8-5 9-11 11-3 9-4 |
| 128 | 0-1 7-8 8-9 7-2 7-6 8-10 10-5 9-11 11-3 9-4 |
| 320 | 5-10 10-6 7-11 11-8 8-9 7-12 12-1 7-2 8-0 9-3 9-4 |

The direct port-to-port edges are only \(0\!-\!1\) or \(1\!-\!2\). If the ports are original exterior neighbors, an already present exterior edge between them would create a square through the adjacent original interior vertices. If a port is a moved spoke unit, its only exterior neighbor is its own original outside endpoint, which is distinct from all other original outside endpoints. Hence the direct edge does not duplicate an exterior link in any application. Other replacement edges have at least one fresh internal endpoint.

To check every old exterior edge after the disconnected replacement, first use the ordinary exterior core. It has minimum degree two since the seven boundary links are at distinct vertices. For a bridge of that core each shore thus has at least two vertices. Each shore gives a nontrivial seed cut of size one plus its number of boundary terminals, so each side must have at least three terminals, giving a \(3|4\) split. Subdividing any exterior core edge preserves the split if it was a bridge, and preserves nonbridging if it was not. Moving marked spoke units to the exterior creates only pendant bridges splitting \(1|6\). Neither a \(3|4\) nor a \(1|6\) partition can be a union of whole components in the replacement's \(2|5\) grouping. Hence an exterior bridge is bypassed by some replacement component meeting both shores. Every new replacement edge is itself bypassed through the connected exterior, because each component is a tree whose leaves are its boundary vertices. The new host is connected, simple and bridgeless.

In these forest cases the global vertex count drops by \(9+s-(3+(s+1))=5\). For a connected exterior, a module with \(p\) ports, usual cycle rank \(\beta_M\), and \(c_M\) components contributes \(\beta_M+p-c_M\) to the host usual cycle rank. The old connected rank-two module becomes a rank-zero two-component forest, reducing usual cycle rank by three. Thus the fictitious rank again drops by two.

## Exact matching lift and verification

Use the [rank-16 unit theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-exact-max.md) to obtain seven acyclic matching edges after replacement. In every fixed externally matched port state, the original module realizes at least one more local matching edge than the replacement, while consuming only a subset of the locally matched terminals and introducing no new connections among selected ports. Splitting component vertices or deleting incidences in the incidence forest of the glued local and exterior forests cannot create a cycle. A removed port was matched locally, so the outside matching is untouched. The restored matching has at least eight edges.

The reflection exchanging \(u,v\) reverses both long paths. Its inside bit permutation, in old-bit order, is \(0,4,3,2,1,9,8,7,6,5\), and its terminal permutation is \(2,1,0,6,5,4,3\). These maps produce nine additional fixed witnesses from earlier labels, and the verifier independently rechecks every resulting labeled witness. The final replay tests no candidate search: it uses fixed connected trees or the four forests above. An independent profile check enumerates endpoint sets, checks perfect matchability, and recomputes the entire induced forest for each external mask via union-find. It checks all 43 cases not handled by a clean-hexagon rule, including the four forests and nine reflected cases. It also asserts the \(2|5\) topology, terminal pairing safeguards, rank-drop budgets, and exact weight counts.

| Inside mark weight | Earlier clean-hexagon rule | Clean hexagon with at least four interior marks | Directly audited |
| ---: | ---: | ---: | ---: |
| 0 | 0 | 0 | 1 |
| 1 | 0 | 0 | 10 |
| 2 | 7 | 0 | 22 |
| 3 | 27 | 0 | 10 |
| 4 | 16 | 6 | 0 |
| 5 | 0 | 5 | 0 |
| 6 | 0 | 0 | 0 |
| Total | 50 | 11 | 43 |

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic ../rank18-o22-pure-hex-ge4/verify_pure_hex_ge4.cpp -o verify_pure_hex_ge4
./verify_pure_hex_ge4
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_theta145_fixed.cpp -o verify_theta145_fixed
g++ -O3 -std=c++20 -Wall -Wextra -pedantic ../rank18-o22-six-port-hexagons/verify_hex_six_ports.cpp -o verify_hex_six_ports
./verify_hex_six_ports > hexagon-local-rules.txt
./verify_theta145_fixed hexagon-local-rules.txt
```

Use the frozen earlier clean-hexagon output with SHA-256 `e775da8e096ef5ab85757a4bb39cac75097a6d8bbed1e1753eb57d40c2c5d6f9`; `verify_pure_hex_ge4` separately certifies the four-through-six mark result used here. The local theorem is independent of any seed dump. For calibration only, all twelve previously fixed theta(2,3,4)-free witness seeds contained the motif, with 115 instances total; no inference was made for other seeds and no additional seed was enumerated.

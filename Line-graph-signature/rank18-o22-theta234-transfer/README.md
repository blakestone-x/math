# Rank 18: a portable theta(2,3,4) exclusion in the disjoint-pentagon girth-five class

**Theorem.** Let \(K\) be a simple ordinary-order-22 cubic seed of exact girth five with pairwise vertex-disjoint pentagons and with no nontrivial cut of size at most three. If \(K\) contains \(\Theta(2,3,4)\), then every six-edge marking of \(K\), with each marked edge subdivided once, has an eight-edge matching whose endpoints induce a forest. In particular an unresolved seed satisfying the preceding restrictions also excludes this theta. The result is a local theorem, not an enumeration of all remaining seeds.

## Geometry of the module

Write the three internally disjoint paths as \(u,x,v\), \(u,a,b,v\), and \(u,c,d,e,v\). These eight vertices induce exactly the nine theta edges. The two branch vertices \(u,v\) already have degree three. Among the six other vertices \(x,a,b,c,d,e\), every pair has theta distance at most three: \(x\) is within two of \(a,b,c,e\) and three of \(d\); on the two longer paths one has the path adjacencies, distance two from \(a\) to \(c\) and from \(b\) to \(e\), and distance at most three for the remaining cross pairs. Thus any extra interior link creates a triangle or square, impossible.

These six other vertices each have a spoke to the exterior. Their exterior neighbors are distinct. A repeated neighbor at theta distance at most two gives a short cycle. If the distance is three, at least one endpoint lies among \(x,a,b\), since \(c,d,e\) are pairwise within distance two. The outside vertex and the three-edge path then make a second pentagon meeting the original \(u,x,v,b,a,u\), also impossible. The ordinary exterior is connected: if it split into components, every component would need at least three of the six spokes. Thus there would be exactly two with three spokes apiece, and at least one gives a nontrivial three-edge cut, excluded. The boundary order below is \(x,a,b,c,d,e\), numbered 0 through 5.

The existing hexagon \(u,x,v,e,d,c,u\) is also clean. Its two exterior spokes from \(u,v\) reach \(a,b\), and its other four reach distinct exterior neighbors of the larger theta; these six endpoints are distinct. The same six-spoke cut argument gives a connected exterior for this hexagon.

## Marks and rank-drop-two replacements

If an earlier pentagon or clean-hexagon rule already applies, use that result. Otherwise, model all marks on theta internal links and no marks on its boundary spokes. For a marked spoke whose unit is not modeled, place that unit in the exterior and treat it as the current boundary vertex. This leaves distinct ports and a connected exterior, as the added exterior portion is a pendant link at its original outside endpoint. The global host has not changed.

The checker labels the theta edges by the ordered pairs
\[
 (u,x),(x,v),(u,a),(a,b),(b,v),(u,c),(c,d),(d,e),(e,v)
\]
in bit positions 0 through 8. After the earlier single pentagon's conflict pairs, 56 pure internal masks of weight at most six can occur. Of these, 24 already satisfy the proved clean-hexagon rules. For this check the local hexagon order \(u,x,v,e,d,c,u\) has interior mask indices \(0,1,8,7,6,5\). Theta bits 2 and 4 are its spokes at positions 0 and 2. Other spoke markings can be omitted, and all subsets of these two modeled spokes are tested. These are precisely the existing criteria, not a new mark conflict.

For each unhandled nonempty theta pattern with \(s\) marked inside links, replace the module by a connected six-leaf cubic tree with four interior vertices and \(s\) new units. The vertex count falls by four and the usual cycle rank by two, reducing fictitious rank by two. The new graph is simple and connected. The new tree's edges are bypassed through the connected exterior, and an old exterior bypass using the module can use the new tree instead. Thus the replacement is bridgeless.

**Bare theta.** Use the fixed disconnected forest with edges
\[
0\!-\!1,\;6\!-\!7,\;6\!-\!2,\;6\!-\!5,\;7\!-\!8,\;8\!-\!3,\;7\!-\!4 .
\]
The only unit is vertex 8; vertices 6 and 7 are cubic. The two components use two and four boundary leaves. The direct \(0\!-\!1\) edge cannot duplicate an exterior link. With both ports unchanged it would make a second pentagon along \(x-u-a\), sharing vertices with the installed pentagon. If a port is a moved spoke unit, its only exterior neighbor is its own original outside endpoint, distinct from every other original outside endpoint. All other links of the replacement have a fresh internal endpoint.

Every new forest edge is bypassed through the connected exterior. A bridge of the unsubdivided ordinary exterior splits its six terminals \(3|3\): its two shores have at least two vertices because distinct spoke endpoints give exterior minimum degree two; each shore then gives a nontrivial seed cut consisting of that bridge and its terminals' spokes, so must have at least three terminals. Subdividing exterior links preserves such a split. The only additional exterior bridges after moving spoke units into the exterior are pendant links that split \(1|5\). Neither split can align with the replacement's \(2|4\) grouping, so a replacement component meets both shores and bypasses the old bridge. This checks all old exterior and new replacement edges, not merely connectivity.

The bare forest replaces eight ordinary interior vertices by three vertices (two ordinary and one unit), a drop of five. The global usual cycle rank falls by three: two from removing the theta's internal cycles, and one more from replacing the connected module by two components while all six ports are still used. Equivalently, gluing an exterior of rank \(\beta_E\) to a module with \(p\) ports, \(c_M\) components and rank \(\beta_M\) gives rank \(\beta_E+\beta_M+p-c_M\). Thus the bare case also drops fictitious rank by exactly two.

## Matching lift and exact check

The rank-16 unit theorem gives a seven-edge acyclic matching in the replaced graph. For each fixed set of externally matched terminals, the old module realizes at least one additional local matching edge compared with every replacement state, consumes only a subset of the locally matched terminals, and creates no new connection among selected terminals. The standard incidence-forest argument preserves acyclicity: removing incidences or splitting local or exterior components cannot create a cycle. This applies when the replacement has two components as well.

The checker enumerates local matchings to build maximum cardinalities for all profiles, including the edge between the two boundary leaves of the bare forest when both leaves are selected. It independently checks each chosen positive replacement by enumerating endpoint sets, testing for a perfect matching on those endpoints, and recomputing induced forestness for every external terminal mask by union-find. All 32 not already covered by the clean-hexagon rule pass rank drop two and all 32 independent profile checks pass. They include one bare forest and 31 connected trees. By weight zero through six, the direct positive counts are \(1,9,14,4,3,1,0\), and previously covered counts are \(0,0,6,14,4,0,0\). No case is reported negative or left as an extrapolation.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_theta234_local.cpp -o verify_theta234_local
./verify_theta234_local hexagon-local-rules.txt
```

Use the frozen clean-hexagon rule file, SHA-256 `e775da8e096ef5ab85757a4bb39cac75097a6d8bbed1e1753eb57d40c2c5d6f9`. The local checker asserts the precise 24-mask projection set, 56 total masks and 32 direct audits. To replay the optional incidence check, generate both inputs and compile the preflight as in the [twelve-seed matching replay](../rank18-o22-disjoint-pentagon-tier/witness-12.md). Save the preflight's standard output with `./preflight_disjoint_pentagon_12 hexagon-local-rules.txt disjoint-pentagon-tier-final.txt > preflight-fixed-12.txt`, then run `python3 incidence_theta234_first12.py preflight-fixed-12.txt`.

The optional incidence script examines **only** the existing first twelve restricted seed rows; all twelve have a clean theta, with 59 occurrences. That is only a sample observation. The portable theorem does not assume there is such a motif in any other specific seed and does not enumerate new seeds.

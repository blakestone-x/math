# Rank 18: exclude duplicate-neighbor hexagons in ordinary-order-22 girth five

**Theorem.** In the rank-18 ordinary-order-22 simple short seed of exact girth five, after the existing cut reductions and pentagon transfers, a possible unresolved seed contains no six-cycle with a repeated exterior neighbor. Equivalently it is \(\Theta(2,3,3)\)-free, for the graph with three internally vertex-disjoint paths of lengths 2, 3, and 3 between two vertices. This is a structural exclusion on the seed and does not assume a particular placement of its six marks. It does not decide all girth-five seeds.

## Boundary geometry

The existing cut exclusions let us assume that the cubic seed \(K\) is 3-edge-connected and has no nontrivial 3-edge cut. The earlier two-port and three-port transfers cover the relevant nontrivial cuts, including the [\(9+13\) and \(11+11\) cases](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/notes/Fathom-proof-batch-2026-12-08-91utc.md); the triangle-side residual is absent at girth five. A six-cycle \(v_0\ldots v_5v_0\) is induced in girth five: a chord would complete a triangle or a square. The exterior neighbor of a cycle vertex cannot equal the exterior neighbor of a vertex at cycle distance one or two, again by girth. Thus any repeated neighbor serves exactly one pair of antipodal cycle vertices, and there can be at most three such repeats.

Absorb every repeated neighbor into the module. For a single repeat, take its endpoints at \(v_0,v_3\) and shared neighbor \(x\). The five boundary links come from \(v_1,v_2,v_4,v_5,x\). The new neighbor of \(x\) cannot be any other cycle vertex, because each of those four is adjacent to at least one of \(v_0,v_3\), producing a triangle. It cannot coincide with another exterior neighbor of this module: if the third neighbor of \(x\) is also the exterior neighbor of \(v_i\), the link from \(v_i\) to a nearest endpoint among \(v_0,v_3\) gives a square. The remaining original exterior neighbors are distinct because there was only one repeat.

For two repeats orient the cycle so the endpoints are \(v_0,v_3\) for \(x\) and \(v_1,v_4\) for \(y\). The new four boundary links originate at \(v_2,v_5,x,y\). The vertices \(x,y\) cannot be adjacent because \(v_0,v_1\) are adjacent and would give a square. A new neighbor of either cannot be one of the original two remaining exterior neighbors, by the same nearest-endpoint square argument. The only remaining possible collision is a common new neighbor \(z\) of \(x,y\). Absorbing \(z\) then gives a nine-vertex side with at most three outgoing links; by 3-edge-connectivity it has exactly three, contradicting the eliminated \(9+13\) cut. With three repeats, absorb all three repeated neighbors. Any two branches have a pair of consecutive endpoints on the cycle, so the three absorbed neighbors are pairwise nonadjacent by the square argument. The nine-vertex side has exactly three outgoing links, also already excluded.

In each retained case, by distinctness the new module has five or four distinct exterior neighbors. Its outside is connected: each exterior component needs at least three outbound links and the module has at most five boundary links. Conversely, a repeated exterior neighbor yields the short two-edge path of the theta; the two opposite arcs of the induced hexagon are its two long paths. A theta subgraph in girth five always has this induced six-cycle and repeated exterior neighbor. Thus the motif is equivalent to a theta, and early forbidding the theta is safe in a future residual census.

## Exact transfer on either module

The local templates are the following. Internal bits start with the six cycle links in cyclic order, then \(v_0x,v_3x\), and in the two-repeat case \(v_1y,v_4y\). The boundary links then appear in the origin order above. Each of the six marks on the host either lies on one of the modeled edges or remains outside; there are at most six marked edges in the module. Include any marked boundary units in the model. The verifier also permits moving marked boundary units outside, retaining a distinct local boundary vertex at the moved unit, but the portable theorem needs no such omission because all locally feasible full masks pass.

If an existing pentagon transfer applies anywhere, the seed is already covered. Otherwise, for each pentagon with all its incident links present in the module, a marked mask must avoid the [earlier pentagon conflicts](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md): no two marked interior cycle links, and no marked interior link paired with a marked spoke at relative offset 0, 1, or 3. Every such pentagon has distinct exterior endpoints because of girth five, and its exterior is connected because of 3-edge-connectivity and its five boundary links. These are valid constraints in the host even when a pentagon's single-link spoke ends at another vertex *inside* the larger modeled module. Enumerating the small graphs gives two pentagons and 39 marked-edge-pair conflicts for the five-port module; four pentagons and 57 conflicts for the four-port module. The checker examines every locally feasible mark mask of size at most six. It does not discard any other mask by assumption.

In the five-port case, the module has seven interior ordinary vertices, eight internal links and usual cycle rank two. Replace it by a five-leaf cubic tree with three interior vertices and \(q=s\) new subdivisions, where \(s\) counts the modeled marks. The vertex count drops by \(7+s-(3+q)=4\) and cycle rank drops by two, so fictitious rank drops by two. In the four-port case the module has eight interior ordinary vertices, ten internal links and usual cycle rank three. Replace by a four-leaf cubic tree with two interior vertices and \(q=s+1\) units: the vertex count drops by five and cycle rank drops by three, again a fictitious-rank drop of two. Every such replacement is connected, simple, and bridgeless: its tree-edge cuts can be bypassed through the connected exterior between boundary leaves, and paths that formerly traversed the module can now traverse its replacement tree. The [rank-16 unit theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-sixteen-exact-max.md) gives a seven-edge acyclic matching there.

For each chosen replacement, compare all fixed sets \(X\) of externally matched boundary vertices, all sets \(Y\) of locally matched boundary vertices, and all pairwise connections of selected boundary vertices in the induced local forest. In the restored module keep \(X\), use only a subset of \(Y\), introduce no new pairwise connections, and match at least one more edge. The exact test compares the maximum matching count for each replacement state. This is the established port-profile method: the selected graph is glued through an incidence forest of local and exterior components, which stays acyclic when incidences are removed or component vertices split. The exterior matching is unchanged because a removed port was matched locally. Thus the seven-edge matching lifts to eight.

There are 15 labeled cubic tree types with five leaves and three with four leaves; consider all distributions of \(q\) new units over their links. Enumeration finds the following exact numbers of positive rank-drop-two witnesses, without needing the rank-drop-one branch:

| Local marked edges | Five ports | Four ports |
| ---: | ---: | ---: |
| 0 | 1 | 1 |
| 1 | 13 | 14 |
| 2 | 39 | 34 |
| 3 | 42 | 24 |
| 4 | 21 | 9 |
| 5 | 5 | 2 |
| 6 | 0 | 0 |
| Total | 121 | 84 |

The primary profile finds the endpoint-induced forest and records component connections when external ports are selected. A separate direct evaluator checks every one of the 205 accepted witnesses: enumerate endpoint subsets, compute existence of a perfect matching on them by a separate memoized recurrence, and recompute the full induced forest by union-find for every external port mask before comparing the profiles. All per-weight exact counters, both local pentagon counts and conflict counts, and both positive fixture audit counts are asserted.

## Fixed-prefix effect and replay

From this directory, first compile and run the [clean six-port checker](../rank18-o22-six-port-hexagons/README.md). Then run the duplicate-port computations:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic ../rank18-o22-six-port-hexagons/verify_hex_six_ports.cpp -o verify_hex_six_ports
./verify_hex_six_ports > hexagon-local-rules.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_hex_duplicate_ports.cpp -o verify_hex_duplicate_ports
./verify_hex_duplicate_ports 5 > duplicate-five-rules.txt
./verify_hex_duplicate_ports 4 > duplicate-four-rules.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic apply_hex_duplicate_prefix.cpp -o apply_hex_duplicate_prefix
./apply_hex_duplicate_prefix hexagon-local-rules.txt duplicate-five-rules.txt duplicate-four-rules.txt
```

On the fixed 512-seed prefix, 454 seeds survive earlier cut checks. Of them, all 454 have a five-port module (1,612 modules), 330 also have a four-port module (728), and 424 have a clean six-port module (1,479). The prior pentagon rules leave 4,276,893 masks, and the prior clean-hexagon rules leave 765,282. All 765,282 additionally transfer by a five-port witness, leaving none in this prefix. There are no additional four-port-only removals on this prefix, which does not limit the portable four-port theorem. Both application counts and structural counts are asserted. The prefix is deterministic and biased toward hexagons rich in overlaps; its complete coverage is not a proof for unenumerated girth-five seeds.

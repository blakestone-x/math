# Rank 16: closing the six-pair 2-factor partitions

**Theorem.** In the remaining rank-16 cases of ordinary order 16 or 18, every central unit graph of girth at least five that admits a 2-factor has a seven-edge acyclic matching. This combines the [seven-pair factor theorem](rank-sixteen-seven-pair-factors.md) with the six-pair cases here. It does not cover remaining unit graphs of girth four or graphs without a 2-factor; the unrestricted rank-16 maximum remains open.

The central unit graph has 23 or 24 vertices, with respectively 16 or 18 ordinary degree-three vertices. Each unit is degree two and units are isolated from one another. As in the preceding factor proof, every factor cycle contains at least five ordinary vertices, since otherwise its projection is a decorated triangle or square; each cycle of length \(L\) contains at least \(\lceil L/2\rceil\) ordinary vertices. At most three factor cycles can therefore occur. Every factor has at least four cross-factor chord endpoints by the earlier 3-edge-cut reductions. In particular a factor cycle of length five consists of five ordinary vertices and has no internal chord by girth.

## Two local reductions

Suppose a factor cycle projects to a pentagon and has at least two internal units. It has five distinct exterior endpoints because the off-factor chords are a matching. The outside is connected: otherwise one of at least two components would meet at most two of those five links, contradicting the prior exclusion of one- and two-edge cuts in the seed. Replace the cycle module by a three-center cubic tree on the same five ports. With \(s\ge2\) internal units of the original cycle, use \(s-1\) replacement units distributed among the tree edges. The original module has one internal cycle and the order drops by \(5+s-(3+s-1)=3\), so fictitious rank drops by two, to 14. The exact five-port profile checker tries all 15 labeled five-port trees and distributions, and certifies a one-edge matching gain for all 26 masks with \(s\ge2\). For each profile, as in the earlier two- and three-port checks, the large module may only use a subset of the old locally matched ports and must not introduce new connections between retained ports. The smaller rank-14 unit graph has a six-edge acyclic matching.

For a factor octagon with six ordinary vertices and two units, the same process uses a six-port interface with four ordinary replacement centers and six external ports. The internal tree is a path or a three-leaf star on four centers; their port assignments give 105 labeled six-port trees up to internal relabeling. The checker settles nine of the fifteen two-unit masks using one replacement unit (rank 14). The remaining six consist precisely of marks on two hexagon edges at cyclic distance two. In the octagon itself this means that the two units have cyclic distance three. The extra zero- and one-unit fixtures are negative local-transfer tests, not signature counterexamples.

For order 23, the six-pair feasible partitions with at most three factors were \(5+5+13,5+7+11,5+8+10,7+8+8\). The first is impossible: after the two five-vertex factors use ten ordinary vertices, length 13 needs at least seven of the remaining six. In the other three partitions at least one longer factor has exactly five ordinary vertices and at least two units (use the lower bounds above and 16 total ordinary vertices). The pentagon reduction settles them all.

For order 24, the six-pair feasible partitions are \(5+5+14,5+8+11,8+8+8\). We handle each directly below.

## The partition \(5+5+14\)

The pentagons are ordinary-only, and the 14-cycle has eight ordinary vertices. Let \(x\) count chords between the two pentagons. The number of cross-links from them to the long factor is \(10-2x\), so \(x\ge1\) by its capacity of eight and \(x\le3\) by its cut lower bound four. Accordingly the long factor has \(b=x-1\) internal chords.

Choose any one pentagon-to-pentagon chord as a matching edge; omit both factor neighbors of its endpoint on each pentagon, and match the remaining two adjacent vertices on each. The chosen chord is isolated in the selected induced graph, since its endpoints have no other chord and their factor neighbors are omitted. Seek four matching pairs in the 14-cycle, separated by positive gaps.

If \(b=0\), there is no other inter-pentagon chord. After contracting the short matched pairs and the long matching pairs the remaining chord graph is bipartite between short and long pairs. At most four edges can be retained from the short pairs. Choose a long phase omitting the long endpoint of one such chord (if there is none, no restriction is needed); at most three edges remain, so there is no cycle.

For \(b=1,2\), the exact bridge-state checker enumerates all isolated placements of the six units on the long cycle and all sets of \(b\) disjoint internal chords at cyclic distance at least four. Between the two selected pentagon pairs there is either no chord or one chord (\(f=0,1\)), because two would make a four-cycle. Each short pair then has at most \(2-f\) remaining links into the long factor; enumerate their distinct long endpoints, conservatively allowing any subset of the available long ordinary vertices. Two endpoints assigned to the same short pair cannot be adjacent on the long cycle (again a four-cycle). All other edges incident to omitted short vertices are immaterial. The checker tests the 35 positive-gap patterns of four long matching pairs, and directly verifies the forest after contracting all chosen factor edges. The two finite relaxations give 241,304 and 288,372 exact states, respectively, all passing.

## The partitions \(8+8+8\) and \(5+8+11\)

At \(8+8+8\), any factor with five ordinary vertices is settled by the decorated-pentagon reduction. Otherwise all three have six ordinary vertices, and the hexagon local transfer leaves just the case of two units at cyclic distance three in each octagon. Rotate/reflect each cycle to put these units at positions 0 and 3. Exactly one fixed geometry remains.

At \(5+8+11\), the pentagon has five ordinary vertices, leaving 13 across the other two factors. The octagon cannot have only five ordinary vertices unless already settled by the local pentagon transfer, and the 11-cycle needs at least six. The remaining ordinary counts across the two are \((6,7)\) and \((7,6)\). In the first case a residual octagon has unit mask 9 (bits 0 and 3); the 11-cycle's four isolated units give four canonical masks \(85,149,165,293\) under rotations and reflections. In the second case the octagon has one unit, mask 1, and the 11-cycle's five isolated units have canonical mask 341.

For those fixed geometries, the exact checkers enumerate the entire chord matching by pairing the first unused ordinary vertex with each remaining eligible ordinary partner. They require at least four cut ports per factor by limiting internal chords to \(\lfloor(\mathrm{ordinary}-4)/2\rfloor\), and adding a chord is forbidden if its endpoints already have a path of length at most three (which would create a cycle of length at most four). These are necessary constraints, so no actual residual graph is discarded. This bounded enumeration does not enumerate any other cubic seeds. For each complete arrangement choose a cross chord and match it. On its two factor cycles make the anchor the center of the gap of three vertices; choose the remaining cycle pairs in the unique arrangement with all other gaps one. On the third factor enumerate every positive-gap pattern of the required pair count. The matching has seven edges and the anchor chord is isolated. Check the induced forest exactly. All arrangements passed:

| Factor geometry | Exact chord assignments | Unresolved |
| --- | ---: | ---: |
| \(8+8+8\), all masks 9 | 1,447,360 | 0 |
| \(5+8+11\), masks 9/85 | 1,751,880 | 0 |
| \(5+8+11\), masks 9/149 | 1,799,040 | 0 |
| \(5+8+11\), masks 9/165 | 1,828,000 | 0 |
| \(5+8+11\), masks 9/293 | 1,741,440 | 0 |
| \(5+8+11\), masks 1/341 | 1,499,160 | 0 |

Thus there are no remaining girth-five-or-more cases with a 2-factor under the established structural reductions.

## Replay

Use `node verify_pentagon_ports.js`, `node verify_hexagon_ports.js`, `node verify_five_five_fourteen.js`, and compile `verify_three_octagons.cpp` and `verify_five_eight_eleven.cpp` with `g++ -O3 -std=c++17`. Both C++ programs run without input. The assertions record all positive fixture totals and local failure masks; those local negative masks are not counterexamples. These bounded reproductions concern prescribed factor layouts, not a search over all remaining cubic seeds.

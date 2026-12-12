# Rank 18: exact workload of the rooted square completion template

**Result.** After the earlier square-square, square-pentagon, and both square-hexagon exclusions, every remaining order-22 ordinary girth-four seed with a chosen root square is represented within **43,747 rooted completion orbits**. This is the exact number for the stated *structural superset before remaining cycle and cut checks*, and an upper bound for the genuine residual seeds. It is not a count of those seeds or a matching result.

## Template and ten arm patterns

A surviving root square has four vertices, four distinct independent outside ports, eight distinct arms in four pairs (two additional neighbors per port), and six leftover vertices \(X\). This is the rooted partition in the companion one- and two-edge square–hexagon notes. Each arm is adjacent to its own port and no other port. No arm-arm edge can lie within a pair (triangle), or between neighboring pairs around the root (that gives a hexagon meeting the square). The two opposite-pair blocks are \(2\times 2\); neither can have three edges, since any such three give two distinct intersecting squares through their two corresponding ports. Each block therefore has 11 labeled possibilities: the empty choice, four single edges, two double matchings and four double stars. Two blocks have 121 labeled patterns.

Up to swapping individual arm pairs and dihedral symmetries of the root square, one block has just four types: empty E, singleton S, double matching M, or double star T. Arm pair swaps choose all within-type shapes. The dihedral group can reverse either individual opposite pair (a reflection through the other pair) and exchange the two opposite pairs (a rotation). Thus the two block types can be taken as an unordered pair, giving ten cases. The code also checks its ten arm-pattern orbits under the exact 128-element group \(D_4\ltimes(C_2)^4\): they are disjoint and their sizes sum to 121.

If \(a\) is the total number of edges in the two arm-arm blocks and \(b\) is the number within the six leftover vertices, equating the arm and leftover demands to the same cross-layer edge count gives \(16-2a=18-2b\), so \(b=a+1\le5\). The induced graph \(H=K[X]\) has maximum degree three and no triangle. The code enumerates only the 15-bit six-vertex edge masks of sizes one through five, retaining these conditions. Exact relabeling under the 720 permutations gives \(1,2,4,6,7\) isotypes and \(15,105,435,1095,1647\) labeled graphs, respectively. For each representative it independently tracks its orbit size and full automorphism group. This is the only graph catalogue used in the workload computation.

## Bipartite matrix counting and group quotient

Once the root, the two arm blocks, and one representative \(H\) are fixed, all remaining seed adjacencies are the bipartite \(8\times6\) simple incidence matrix between the arms and \(X\). Its row sums are \(2-d_{\rm arms}(i)\), and its column sums are \(3-d_H(j)\). All labeled matrices with those sums can be counted by assigning each row its required subset and recursing with the reduced column demands. The calculation imposes no triangle or square filter involving a new incidence edge, and no cut test. It deliberately counts the entire resulting superset.

Fixing the root square setwise, every isomorphism preserves the port, arm, and leftover layers, because these layers are determined by distance to the root square. On the arms its action is precisely one of the dihedral/pair swaps described above, preserving the canonical arm blocks. On the leftover vertices it is an automorphism of \(H\). Conversely any such pair of actions sends a matrix to the isomorphic rooted template. Thus, for each canonical block pattern and representative \(H\), the relevant group is the direct product of the exact preserving arm group and \({\rm Aut}(H)\).

Compute the orbit count by Burnside. For fixed row/column permutations \((\rho,\gamma)\), take a row cycle \(i,\rho i,\ldots\) of length \(r\). The entire sequence of its neighbor subsets must be \(S,\gamma(S),\ldots,\gamma^{r-1}(S)\), and it closes exactly if \(\gamma^r(S)=S\). Its initial set must have the prescribed row size, here zero, one or two. Each allowed set contributes a six-component vector of column incidences; count all such contribution choices and recurse over row cycles to hit the prescribed column sums. Group permutations by the multiset of (cycle length, demand) pairs. Such permutations are conjugate by a relabeling within equal-demand rows or columns, so the fixed count depends only on these two signatures. The script compares the identity fixed count with a separate direct labeled-row recurrence, and directly enumerates and quotients all labeled matrices of four small fixtures to check the column and full-group Burnside counts independently.

| Blocks | Arm stabilizer | Labeled \(X\) | \(H\) representatives, labeled incidences | Column orbits | Full rooted orbits |
| --- | ---: | ---: | ---: | ---: | ---: |
| EE | 128 | 90,291,600 | 6,019,440 | 128,800 | 1,352 |
| ES | 16 | 98,055,900 | 1,932,960 | 139,035 | 9,805 |
| EM | 32 | 66,774,780 | 706,500 | 94,011 | 3,658 |
| ET | 16 | 29,758,500 | 318,100 | 42,255 | 3,360 |
| SS | 8 | 66,774,780 | 706,500 | 94,011 | 12,178 |
| SM | 8 | 30,785,400 | 179,700 | 43,025 | 5,879 |
| ST | 4 | 13,772,700 | 80,700 | 19,398 | 5,529 |
| MM | 32 | 9,631,440 | 42,840 | 13,377 | 567 |
| MT | 8 | 4,347,000 | 19,380 | 6,090 | 946 |
| TT | 8 | 1,962,900 | 8,760 | 2,783 | 473 |
| Total | | 412,155,000 | 10,014,880 | 582,785 | **43,747** |

Every survivor of further necessary filters is in this superset. Different chosen squares of one unrooted seed may represent different rooted orbits, so this exact count must not be read as a count of unrooted graph types.

## Small monotone structural tests for a later generator

At any square \(Q\) in a triangle-free cubic template, let each \(p_i\) be the outside endpoint of its sole spoke. The necessary isolation checks are: distinct ports, no edges between ports, no common second-layer arm, and no adjacent-position arm-arm edge. Distinctness follows because a repeated port makes a triangle or a square meeting \(Q\). An edge between two ports creates a square for adjacent indices or a pentagon for opposite indices. A shared further neighbor creates a pentagon for adjacent indices or a hexagon for opposite indices. An edge between arms from neighboring pairs creates a hexagon meeting \(Q\). Conversely, after these checks every exterior path from an adjacent-position port to another is of length at least four, and from an opposite-position port at least three. An excursion from \(Q\) and back then uses at least six edges when the exit/reentry vertices are adjacent, or at least five when opposite. A simple cycle with multiple such excursions cannot have length at most six. One such excursion closed along \(Q\) has length at least seven: even a shortest return arc inside \(Q\) has length one or two, respectively. In a cubic graph a distinct cycle meeting \(Q\) cannot meet it only at isolated common vertices, since each shared vertex supplies a common edge. Therefore these isolation checks are also sufficient to rule out any distinct square, pentagon or hexagon meeting \(Q\). The root square is isolated by construction; other squares still require checking.

In partial completion, triangles and any already present conflicting cycles are monotone forbidden and can be pruned immediately. A generator may avoid the 412 million labeled workload using successive stabilizers on column subsets. For each arm row in order take the least subset in its orbit under the current subgroup of leftover automorphisms, then restrict the subgroup to its set stabilizer. This gives one representative per full column orbit, by induction. It does not require walking all complete labeled matrices, and at most 582,785 complete column-normalized templates can occur before final filtering. The column-orbit generator and complete residual graph check are separate from the workload proof.

## Replay and limits

~~~sh
(ulimit -v 100000; ulimit -t 15; timeout 20 python3 count_square_rooted_frontier.py)
~~~

The script has a 15-second internal deadline and a 1,500,000 recurrence-state cap. It completes with 1,047 fixed-signature DP instances, 60,824 charged recursive states, and four direct small audits. All exact counts above are asserted. No full seed completions were enumerated.

Source SHA-256: **68404bd27d55c69084f87e992c1708231cfeeac4d1149c6e1d9ea3cc4e0318d6**. Replay SHA-256: **88c7b0974d304610cf3488a30deb15829884748fa3f0ac40b1906f173eecda12**.

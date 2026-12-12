# Seven mixed-diameter blocks cannot omit the origin after centering

In the all-root, split residue-\(\mathbb F_{64}\) setting of the [pinned gap-incidence theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md), assume the seven hues form a binary affine basis and the mixed diameter hue \(d\) is outside their unique odd relation. Assume the gap valuation between its two actual squared values is \(e=v(2)\), the binary affine site-span dimension is seven, and each actual shorter distance occurs at least 18 times. **If there are exactly seven binary parallelogram blocks, the 17-site set translated by its binary site sum must contain zero.** This excludes the \(P=7\), zero-absent branch only. Other block counts, larger spans, or different valuation/palette regimes are not addressed here.

The previously proved inputs from that note are: distinct blocks intersect in at most one site, every site belongs to at most three blocks, and a common monochromatic hue \(\rho\) is internal to none of the blocks. Every point outside a block has an odd number of incident \(\rho\) edges to its four vertices. This gives \(m_\rho\le28-P=21\) under the multiplicity assumption at \(P=7\). The triple-intersection graph of the centered zero-absent sites is bipartite, has maximum degree three and no four-cycle, and on \(N\) distinct zero-sum triples has at least \(3N-17\) edges. An intersection edge represents the block consisting of the symmetric difference of its two triples.

## 1. There must be exactly eight zero-sum triples

Use the site translation and Walsh formula from the pinned theorem. The values at all frequencies satisfy \(F\equiv1\pmod4\), with \(F(0)=17\). Off zero frequency the signed first moment is \(-17\) when the centered zero is absent; the second and fourth moments are \(1887\) and \(23103+3072P\). The identity
\[
 \sum_{\xi\ne0}(F(\xi)^2-9)(F(\xi)^2-25)=3072P-12480=9024
\]
implies \(|F(\xi)|\le 9\): already \(|F|=11\) costs 10752, and every contribution is nonnegative. The possible signed values are therefore \(1,-3,5,-7,9\). With \(u=n_7,v=n_9\) the second and fourth moments and the sum of counts give
\[
 n_1=47-5u-21v,\qquad n_3=10+9u+35v,\qquad n_5=70-5u-15v.
\]
The signed first moment is \(367-64(u+3v)\), so \(u+3v=6\) and \(v\le2\). Character orthogonality gives the number of ordered zero-sum triples as the total third moment divided by 128; every such triple contains three distinct points in the zero-absent case, and thus has six orders.

| Counts \((n_1,n_3,n_5,n_7,n_9)\) | Unordered triples |
|---|---:|
| (17,64,40,6,0) | 8 |
| (11,72,40,3,1) | 10 |
| (5,80,40,0,2) | 12 |

Twelve triples would need at least 19 edges in their intersection graph but maximum degree three allows at most 18. Ten triples would need 13 edges. If the smaller bipartition class has at most four vertices, degree three allows at most 12. If both sides have five, the degrees summing to at least 13 on one side give at least 11 unordered pairs of neighbors by convexity (minimum at \(3,3,3,2,2\)); this exceeds the ten pairs on the other side, contradicting absence of a four-cycle. Therefore \(N=8\).

## 2. The graph on the eight triples is a tree

A six-cycle in the intersection graph would be chordless, by bipartiteness and absence of four-cycles. More generally on a chordless cycle of length \(k\ge6\), denote the intersection of \(T_i,T_{i+1}\) by \(p_i\), and the remaining third point of \(T_i\) by \(r_i\), with subscripts cyclic. The \(2k\) sites are distinct: sharing between nonconsecutive triples would give a chord, consecutive triples share only their specified one site, and no site belongs to three triples. The toggle on edge \(i\) is
\[
                 T_i\triangle T_{i+1}=\{p_{i-1},p_{i+1},r_i,r_{i+1}\}.
\]
The toggles are distinct, since their pairs of private third sites are different.

For a six-cycle, its six blocks use exactly its twelve cycle sites and each of those sites belongs to exactly two of these six blocks. The five outside sites each need at least three \(\rho\) neighbors among the cycle sites to see all six blocks, hence at least 15 crossing edges. An internal edge within the twelve cycle sites serves at most four of the required block–outsider incidences; a crossing edge serves at most two; an outside edge serves none. Consequently the \(13\cdot6=78\) required incidences are bounded above by \(4m_\rho-2\cdot15\le54\), a contradiction. This uses just the six blocks from the cycle, not a claim about the seventh block. An eight-cycle on eight vertices would likewise be chordless, and its eight distinct toggles exceed \(P=7\). With no odd cycles, four-cycles, six-cycles or eight-cycles, the graph is a forest. Its lower edge bound \(3\cdot8-17=7\) forces one tree with exactly seven edges. The union of its triples then has size \(3\cdot8-7=17\), all occupied sites.

Represent the sites by one shared atom per tree edge and \(3-\deg(v)\) private atoms at each triple vertex \(v\). There are 7 shared and 10 private atoms. The seven edge toggles are distinct: triple indicators are linearly independent, since any nonempty proper selection of vertices of a tree has a boundary edge, whose shared atom has odd parity in that selection. In the whole vertex set the private atoms have odd parity. Thus different unordered pairs of triple vertices have different symmetric differences. As each edge toggle is a block and there are exactly seven blocks, the toggles account for all blocks.

## 3. The seven tree shapes already require too many rho edges

Index the seven tree edges as the seven block coordinates. Write \(I_v\) for the bitmask of the tree edges incident with vertex \(v\). A private atom at \(v\) has block-membership mask \(I_v\). The shared atom at edge \(uv\) has mask \(I_u\triangle I_v\), of size \(\deg(u)+\deg(v)-2\). The bound of three memberships therefore rules out adjacency of two degree-three vertices. The complete shape list has only seven entries. To derive it, if \(b\) is the number of degree-three vertices in a subcubic tree on eight vertices, the number of leaves is \(b+2\), and the number of degree-two vertices is \(6-2b\). The value \(b=3\) has no degree-two vertices and so would require adjacent degree-three vertices; it is excluded. For \(b=0\) the tree is the path. For \(b=1\) its three arm lengths sum to seven and, after sorting, are \((1,1,5),(1,2,4),(1,3,3),(2,2,3)\). For \(b=2\) the branch vertices are joined by a path of length at least two. If that path has length two, the four leaf arm lengths are \(2,1,1,1\), unique up to symmetries of the branches and arms. If it has length three, all four arms have length one. Greater connecting lengths leave fewer than four edges for the four arms.

For a site \(x\) with membership mask \(M_x\), a possible \(\rho\)-neighbor \(y\ne x\) must have \(M_x\mathbin{\&}M_y=0\), because no internal edge of a block has hue \(\rho\). The required parity to each block gives
\[
                 \bigoplus_{y\sim_\rho x} M_y=127\mathbin{\mathrm{XOR}}M_x.
\]
For each row minimize the number of distinct allowed neighbors having this XOR. This is a **relaxation**: different rows are minimized independently, ignoring symmetry and excluding neither a four-cycle of \(\rho\) nor any other forbidden graph. Every actual row has degree at least that independently computed minimum. For an exact 128-state recurrence, initialize \(D(0)=0\), \(D(r)=+\infty\) for \(r\ne0\). Each candidate neighbor of mask \(m\) updates simultaneously
\[
                         D_{\rm new}(r)=\min(D(r),1+D(r\mathbin{\mathrm{XOR}}m)).
\]
Distinct sites with repeated masks remain distinct candidates. The final sums are:

| Tree shape | Sum of 17 minimum row degrees | Necessary number of \(\rho\) edges |
|---|---:|---:|
| Path | 51 | 26 |
| Fork \((1,1,5)\) | 50 | 25 |
| Fork \((1,2,4)\) | 52 | 26 |
| Fork \((1,3,3)\) | 47 | 24 |
| Fork \((2,2,3)\) | 51 | 26 |
| Double fork, branch path length 2 | 52 | 26 |
| Double fork, branch path length 3 | 57 | 29 |

Every sum is greater than \(2\cdot21=42\). This contradiction excludes the seven-block zero-absent case.

Run \(\texttt{node verify_f64_mixed_diameter_p7_absent_tree.js}\) for a standalone subsecond exact replay. It verifies the three Walsh histograms, regenerates all seven mask arrays and tests all 17 row minima both by the recurrence and by separate direct enumeration of allowable neighbor subsets. It asserts all seven aggregate values. No outside data or nonstandard packages are needed.

# The binary centroid is absent in the seven- and eight-block branches

Use the pinned [mixed-diameter incidence and Fourier theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md). In particular this is only the split all-root residue-\(\mathbb F_{64}\) case with seven affinely spanning hues, mixed diameter \(d\notin C\), distinct diameter steps, and normalized squared gap valuation \(v(A-B)=v(2)\). Assume the #132 shorter-distance multiplicities, no four collinear real points, and no seven concyclic real points. In binary affine dimension seven the earlier theorem leaves \(P=7\) or \(8\) binary parallelograms (called blocks). Every block is an actual parallelogram with mixed diagonals, and carries no edge of the fixed mono hue \(\rho\); every outsider has an odd number of \(\rho\) edges into the block. Blocks intersect pairwise in at most one vertex. The graph of hue \(\rho\) is four-cycle-free, with \(m_\rho\le28-P\) edges.

**Refinement.** The binary centroid, the sum of the 17 normalized digit sites, is not itself an occupied digit site. After translating this sum to zero, the occupied digits have exactly eight unordered zero-sum triples for \(P=7\), or exactly seven for \(P=8\). Neither of these residual alternatives is eliminated in this note.

## Exact Walsh table

With digit sum zero, every Walsh coefficient is \(1\bmod4\). The pinned second and fourth moments give
\[
\sum_{\xi\ne0}(F(\xi)^2-9)(F(\xi)^2-25)=3072P-12480.
\]
At absolute values \(1,7,9,11\), the summands are \(192,960,4032,10752\), respectively; absolute values 3,5 give zero and any absolute value \(13\) or above is already too large. Write \(a=n_7,b=n_9,c=n_{11}\) for the counts among nonzero frequencies. Then
\[
\begin{split}
n_1&=16P-65-5a-21b-56c,\\
n_3&=178-24P+9a+35b+90c,\\
n_5&=14+8P-5a-15b-35c .
\end{split}
\]
These follow from the fourth-moment difference, the 127 frequency count, and the second moment 1887. With signs \(+1,-3,+5,-7,+9,-11\), the signed sum off zero frequency is \(128P-529-64(a+3b+8c)\). It must be 111 or \(-17\), according as zero is occupied or absent. Therefore \(a+3b+8c=2P-10\) or \(2P-8\), respectively. The full third moment divided by 128 gives the ordered zero-sum triple count; explicitly it is \(13P+14-(19a+33b)/2-64c\). The integer possibilities are:

| \(P\) | zero occupied? | \((a,b,c)\) | ordered triples | blocks through zero, or unordered triples |
|---|---|---|---:|---:|
| 7 | yes | \((4,0,0),(1,1,0)\) | \(67,79\) | \(3,5\) blocks |
| 8 | yes | \((6,0,0),(3,1,0),(0,2,0)\) | \(61,73,85\) | \(2,4,6\) blocks |
| 7 | no | \((6,0,0),(3,1,0),(0,2,0)\) | \(48,60,72\) | \(8,10,12\) triples |
| 8 | no | \((8,0,0),(5,1,0),(2,2,0),(0,0,1)\) | \(42,54,66,54\) | \(7,9,11,9\) triples |

For zero occupied the conversion uses \(49+6r\) ordered triples for \(r\) blocks through zero; otherwise every triple has distinct entries. The prior incidence theorem excludes four or more blocks through any site when \(P\ge7\). Thus an occupied zero \(v\) would lie in exactly \(r=3\) blocks for \(P=7\), or \(r=2\) for \(P=8\).

## Excluding an occupied centroid

Let \(G_1,\ldots,G_r\) be the disjoint exclusive triples of these center blocks, so the blocks are \(\{v\}\cup G_i\). Write \(X\) for the \(16-3r\) sites outside their union, and \(N\subset X\) for the \(\rho\)-neighbors of \(v\), with \(k=|N|\). The degree in this mono distance graph is at most six: the real neighbors for any vertex lie on a circle of one actual radius, and no seven points are concyclic. Thus \(k\le6\).

Between two exclusive triples there are at least three \(\rho\) edges, since each vertex of either triple is outside the other block and cannot reach its common center by \(\rho\). Each point of \(X\setminus N\) needs at least one \(\rho\) edge into *each* of the \(r\) exclusive triples; each point of \(N\) already has its edge to \(v\).

At most one vertex in \(N\) can be a leaf of the \(\rho\) graph. Indeed, a leaf whose only neighbor is \(v\) belongs to every block omitting \(v\); otherwise it would not see that block. Since at least two such blocks exist and meet in at most one site, there cannot be two such leaves. The edges already counted give vertices of \(N\) only their edges to \(v\); consequently at least \(\lceil(k-1)/2\rceil\) extra edges are required to make \(k-1\) of them nonleaves. Overall
\[
                 m_\rho\ \ge\ 3\binom r2+k+r(16-3r-k)+\left\lceil\frac{k-1}{2}\right\rceil .
\]
For \(P=7,r=3\), the bound \(m_\rho\le21\) forces \(k=6\) and equality. For \(P=8,r=2\), \(m_\rho\le20\) forces \(k=5\) or \(6\) and equality. Thus:
- every pair of exclusive triples is joined by exactly three \(\rho\) edges, forming a matching;
- each point of \(X\setminus N\) has exactly one \(\rho\) neighbor in each exclusive triple;
- there are exactly two extra edges if \(k=5\), or three if \(k=6\).

There is no extra edge from an \(N\)-vertex to an exclusive triple: that vertex already sees the corresponding center block at \(v\), so a positive number of further edges into that exclusive triple would have to be at least two, by odd parity. Two extra edges devoted to one \(N\)-vertex cover only that one vertex; even if all remaining extras meet two \(N\)-vertices each, this cannot make \(k-1\) of them nonleaves in either case.

Because the \(\rho\) graph has no four-cycle, the graph induced by \(N\) is a matching: two consecutive edges in \(N\) would close a four-cycle through \(v\). When \(k=5\), the two extras must be two disjoint \(N\)-pairs, with one remaining leaf. When \(k=6\), either the three extras are three \(N\)-pairs, or they are two \(N\)-pairs and one edge between \(N\) and \(X\setminus N\), with one remaining leaf. This exhausts the placements because the extras must meet at least \(k-1\) vertices of \(N\).

Take any block \(T\) omitting \(v\). It contains exactly one endpoint from each \(N\)-pair: neither endpoint could see \(T\) if both were omitted, while both cannot occur in a block with no internal \(\rho\) edges. Every leaf belongs to \(T\). In the case of the extra \(N\)-to-\(X\setminus N\) edge, say between \(a\in N\) and \(u\notin N\), the same argument forces exactly one of \(a,u\) into \(T\), using that the only other \(\rho\) neighbor of \(a\) is \(v\). If \(a\) were chosen, \(T\) would contain four members of \(N\), which would give the outsider \(v\) even incidence. Thus \(u\) is chosen in that case. In every case \(T\) has three vertices of \(N\) and only one other vertex.

No member of \(N\) has a \(\rho\) edge to an exclusive triple. Therefore the one other vertex must supply a \(\rho\) edge to every exclusive vertex outside \(T\), at least \(3r-1\) of them. If that vertex is in an exclusive triple, it has only \(r-1\) such edges (one to each other triple, and none to its own). If it is in \(X\setminus N\), it has just \(r\) such edges, one per triple. Both counts are below \(3r-1\) for \(r=2,3\). This contradiction excludes an occupied centroid.

## The unoccupied-centroid triple counts

As in the pinned theorem, the intersection graph of unordered zero-sum triples is bipartite, has maximum degree three, has no four-cycle, and has at least \(3N-17\) edges for \(N\) triples. For \(P=7\), twelve triples would need nineteen edges, beyond the degree-three bound on a bipartite graph of order twelve. Ten triples would need thirteen edges; a part of size at most four allows at most twelve, while a \(5+5\) split with thirteen edges gives at least eleven pairs of neighbors on one side, exceeding the ten available pairs with no four-cycle. Hence \(P=7\) leaves eight triples.

For \(P=8\), eleven triples would need at least sixteen edges, but the smaller bipartite part has size at most five. Nine triples would need at least ten edges and hence a six-cycle: a bipartite four-cycle-free graph of girth at least eight on nine vertices has at most nine edges, as shown in the pinned theorem. Such a six-cycle is induced, since a chord would create a four-cycle. Its six block toggles are distinct, and their twelve support sites each occur exactly twice, as in the six-block argument of the pinned proof: six are the cyclic common vertices of consecutive triples and six are their distinct private third vertices. Count incidences for just these six blocks, regardless of the two other blocks. The five sites outside their union each need at least three \(\rho\) edges into that union, so there are at least fifteen crossing edges. Edges within the union contribute at most four block–outsider incidences, crossing edges at most two, and outside edges none. Hence all \(\rho\) edges cover at most \(4m_\rho-30\le50\) of the \(6\cdot13=78\) needed incidences, contradiction. Therefore \(P=8\) leaves seven triples.

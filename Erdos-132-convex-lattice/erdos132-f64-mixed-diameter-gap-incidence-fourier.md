# Incidence and Fourier refinement for the mixed-diameter gap obstruction

Use the mixed-diameter, distinct-diameter-step setting of the [gap obstruction](https://github.com/blakestone-x/math/blob/6a1564542dca69fbf99acd47357f7a160e3fbdc4/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-distinct-step-gap-obstruction.md). The residue field is \(E=\mathbb F_{64}\), all digit pairs are root, and the seven active hues form a binary affine basis. The actual diameter \(D\) and shorter length \(S\) share hue \(d\); their locally normalized squared values are \(A,B\). Write \(e=v(2)\), \(\nu=v(A-B)\), and let \(C\) be the unique nonempty odd relation of the seven hues. The geometric inputs are the pinned no-four-collinear and no-seven-concyclic conclusions used in the gap obstruction.

**Main refinement.** Suppose \(d\notin C\) and \(\nu=e\). Every binary step has multiplicity at most two. Every binary parallelogram is an actual parallelogram with diagonals \(D,S\), two fixed mono side hues, and its own diameter edge. If there are \(P>0\) blocks, let \(\rho\) be the third member of their side-hue relation \(C\). Every point outside a block has an odd number of incident hue-\(\rho\) edges to the block, and none of the six internal edges has hue \(\rho\). The hue-\(\rho\) graph has no four-cycle.

If the binary affine direction span of the 17 occupied sites has dimension seven, the geometric and Fourier assumptions alone give \(P\ge5\). **With the #132 multiplicity condition** that there are exactly eight actual colors and every actual shorter distance occurs at least 18 times, this strengthens to \(P\in\{7,8\}\). It does not exclude those two remaining block counts, or the higher-dimensional cases.

## Block geometry and incidence

By the prior gap result, the assumptions \(d\notin C\) and \(\nu=e\) allow only the exactly-one-split, coincident-midpoints case. Therefore every binary parallelogram is a real one with the mixed lengths \(D,S\) on its unequal diagonals. Denote the normalized squared side colors of a particular block by \(H,K\) and their hues by \(h,k\). If \(h=k\), the odd parity of the three opposite hues is \(\{d\}\); the odd-circuit constraint \(\lvert\{d\}\triangle C\rvert\le2\) contradicts \(d\notin C\). Since \(h\ne k\), the same constraint on \(\{d,h,k\}\) forces \(|C|=3\) and \(h,k\in C\). The parallelogram law \(H+K=(A+B)/2\) now gives the same nonzero residue \(\rho=h+k\) for every block. Hence \(C=\{h,k,\rho\}\), and the two side hues are the same on all blocks. They are mono, so the real side lengths are fixed. The outsider parity from the odd-circuit lemma is \(\{d,h,k\}\triangle C=\{d,\rho\}\). In particular the hue-\(\rho\) adjacency matrix \(A_\rho\) over \(\mathbb F_2\) satisfies
\[
                            (I+A_\rho)\mathbf1_T=\mathbf1
\]
for every block \(T\). There are no internal \(\rho\) edges and every outsider has at least one such edge to \(T\). The graph of hue \(\rho\) has no four-cycle: the norm-fiber argument in the gap obstruction makes any monochromatic four-cycle a binary parallelogram, but \(\rho\) occurs on none of them.

Three different equal-step edges must be disjoint. If their three actual lengths are equal, each pair is opposite sides of a real parallelogram (not the unequal diagonals), so they can be oriented along the same real vector \(U\). For every pair of their midpoints \(M_i,M_j\), the real diagonal vectors are \(M_i-M_j\pm U\). The difference of their squared lengths in absolute value is \(D^2-S^2=4|(M_i-M_j)\cdot U|>0\). The three real numbers \(M_i\cdot U\) cannot be pairwise separated by the same positive distance. If some lengths differ, any unequal pair must be the \(D,S\) diagonals and share its midpoint. Three distinct actual lengths are impossible, and if only two lengths occur, the two equal-length segments would then share a midpoint with each other. Their block would be a true parallelogram with those equal lengths as diagonals, again impossible.

Thus step multiplicity is at most two. Each block gives exactly three doubled steps, and every doubled step gives exactly one block. Therefore different blocks share at most one vertex: a common edge would have distinct opposite equal-step partners. Each has its own actual diameter edge (already by this same intersection argument); hence \(P\le m_D\), where \(m_D\) is the diameter multiplicity. The number of distinct nonzero pair sums is \(136-3P\).

## The dimension-seven Walsh bound

Translate the set by the binary sum of its 17 sites so that its sum is zero, and identify its 7-dimensional affine direction span with \(\mathbb F_2^7\). Put \(F(\xi)=\sum_{x\in S}(-1)^{\xi\cdot x}\). The even number of negative terms follows from the site sum zero; hence \(F(\xi)\equiv1\pmod4\) for every \(\xi\). At \(\xi=0\), \(F=17\). The sums over the 127 nonzero frequencies are
\[
        \sum F^2=1887,\qquad \sum F^4=23103+3072P.
\]
Indeed Parseval gives total second moment \(128\cdot17\). The ordered pair-sum counts at nonzero sums are 2 or 4. There are \(3P\) of count 4, \(136-6P\) of count 2, and count 17 at zero, so the additive energy is \(833+24P\); the fourth moment is \(128\) times this energy, minus \(17^4\) when excluding the zero frequency. Because an odd integer \(t\) satisfies \((t^2-9)(t^2-25)\ge0\), these formulas give
\[
                  3072P-12480
             = \sum_{\xi\ne0}(F(\xi)^2-9)(F(\xi)^2-25)\ \ge0 .
\]
Thus \(P\ge5\), without a frequent-color multiplicity premise.

The following steps additionally use the #132 hypothesis that each of the seven shorter actual distances occurs at least 18 times. This also implies \(m_D\le10\). In particular
\[
                       m_\rho\le136-m_D-6\cdot18=28-m_D\le28-P.
\]
The exact moment exclusions of \(P=5,6\) are given below.

## Triples and their intersection graph

Use the centered digit set above. If it contains zero, the number of ordered zero-sum triples is \(49+6r\), where \(r\) is the number of blocks through zero: there is the all-zero triple, 48 triples with one zero and equal other entries, and six orders for each distinct nonzero triple completing a block through zero. If the centered set omits zero, every zero-sum triple has distinct entries.

In the latter case consider the intersection graph on unordered zero-sum triples, with an edge when two triples intersect. Two different triples share at most one site, and if they share one their symmetric difference is a block indicator. Every linear dependency among block indicators uses an even number of blocks, since applying \(I+A_\rho\) maps every block to \(\mathbf1\). Hence the linear map sending each block indicator to one is well-defined on their span. Differences of triple indicators along any graph path lie in this span, so that map makes the graph bipartite. Consequently no occupied site lies in three triples (they would form a triangle), its maximum graph degree is three, and the number of graph edges is \(3N-U\ge3N-17\) for \(N\) triples whose union has size \(U\).

There is no dependency among four distinct block indicators: each point of a block would have to occur in one of three other blocks, yet pairwise intersection at most one covers at most three of its four points. A graph four-cycle would therefore have alternating equal toggle labels (the XOR of its labels is zero, and adjacent equal labels would repeat a triple). Its four cyclic common vertices and four private third vertices are all distinct: adjacent triples share only one vertex, and opposite triples are disjoint by bipartiteness. The two opposite edges with one toggle label then have different private vertices in their symmetric differences, contradiction. Thus the intersection graph has no four-cycle.

## Excluding five blocks

For \(P=5\), the Walsh inequality sum is 2880. Contributions at absolute values 1 and 7 are 192 and 960; values 3 and 5 contribute zero and any absolute value \(\ge9\) alone exceeds 2880. If \(n_j\) counts absolute value \(j\) among nonzero frequencies, the equations give
\[
                  n_1=15-5n_7,\quad n_3=58+9n_7,\quad n_5=54-5n_7.
\]
The signs \(+1,-3,+5,-7\) follow from \(F\equiv1\pmod4\). The signed first moment off zero frequency is \(111-64n_7\); it is 111 if the centered set contains zero, or \(-17\) otherwise. Thus \(n_7=0\) or \(2\), respectively.

With zero in the set, the third moment including zero frequency divided by 128 is 79, so all five blocks contain zero. Their exclusive triples are disjoint, and every pair of those triples forces at least three \(\rho\) edges between them: each point of either triple is outside the opposite block and cannot connect to their common center by \(\rho\). That gives at least \(3\binom52=30\) edges, contradicting \(m_\rho\le23\). Without zero in the set, the same third moment gives 60 ordered triples, hence 10 unordered. Their bipartite intersection graph has at least 13 edges, degree at most three, and no four-cycle. A part of size at most four would give at most 12 edges. For a \(5+5\) bipartition with at least 13 edges, the five degrees on one side have at least 11 unordered neighbor pairs by convexity, but there are only ten pairs on the other side and no pair can be used twice. Contradiction.

## Excluding six blocks

For \(P=6\) the Walsh inequality sum is 5952. Absolute values at most 9 are possible; absolute value 9 contributes 4032, and value \(\ge11\) is too large. Put \(u=n_7,v=n_9\), with \(v\le1\). The same moment equations give
\[
 n_1=31-5u-21v,\quad n_3=34+9u+35v,\quad n_5=62-5u-15v .
\]
The signed sum off zero frequency is \(239-64(u+3v)\). With zero in the centered set it gives \((u,v)=(2,0)\); the third moment gives 73 ordered triples, hence four blocks through zero. Those four have twelve exclusive vertices and force at least 18 \(\rho\) edges between the four exclusive triples. The four sites outside their union each need at least one additional \(\rho\) edge into that union. But \(m_\rho\le22\), so every such site has exactly one \(\rho\) edge, and that edge must hit the common center to serve all four blocks. Any additional block omits the common center and must contain all four outside sites (otherwise one of them sees no \(\rho\) edge to it). Then the center sees four \(\rho\) edges to that block, contradicting the required odd parity.

Without zero in the set, \(u+3v=4\), yielding \((u,v)=(4,0)\) or \((1,1)\). The third moments give 54 or 66 ordered triples, so 9 or 11 unordered. Eleven triples would need at least 16 graph edges; a bipartition has a part of size at most five and degree at most three, allowing only 15.

Nine triples would need at least 10 graph edges. A graph 6-cycle would be chordless, since the graph is bipartite without four-cycles. Its six toggles are all distinct: if \(p_i\) is the common vertex between triples \(T_i,T_{i+1}\) and \(r_i\) the third vertex of \(T_i\), cyclically, these twelve sites are all distinct by chordlessness and linear intersections. The toggle on edge \(i\) is \(\{p_{i-1},p_{i+1},r_i,r_{i+1}\}\). Thus a 6-cycle would use all six blocks, whose union is exactly twelve sites, each in two blocks. The five outside sites need at least three \(\rho\) neighbors each in that union to meet all six blocks, so at least 15 edges cross the union boundary. Each \(\rho\) edge within the union can cover at most four block–outsider incidences, a crossing edge at most two, and outside edges none. This gives at most \(4m_\rho-2\cdot15\le58\) incidences, fewer than \(13\cdot6=78\). Hence there is no 6-cycle. Finally, a graph of girth at least eight on nine vertices has at most nine edges. Two cycles meeting in at most one vertex already need at least 15 vertices; otherwise two cycles give a theta subgraph, three internally disjoint paths with pairwise combined lengths at least eight, spanning at least 11 vertices. This contradicts the ten required edges.

## The upper bound when at least seven blocks occur

At \(P\ge7\) there cannot be four blocks through any site: as above they need at least 18 \(\rho\) edges between their four exclusive triples and at least four more from sites outside their union, but \(m_\rho\le21\). Each point therefore belongs to at most three blocks. A \(\rho\) edge is not internal to any block, so its block–outsider incidence count is the sum of the block memberships of its two endpoints, at most six. Hence so \(13P\le6m_\rho\le6(28-P)\). Thus \(P\le8\), proving the asserted dimension-seven residual counts under the shorter-color multiplicity premise.

## Two further local consequences, also outside the main lane

* In the gap theorem's two-split kite, its equal-length diagonals are perpendicular. Normalize the integral split coordinates by the unit components of the first diagonal vector. The second then has coordinates \((\iota,-\iota)\), with \(\iota^2=-1\) by equality of the squared lengths. Thus the exceptional gap \(\nu=e/2\) realized by a two-split block requires \(\sqrt{-1}\) in the exact split-coordinate field, not just even absolute ramification.
* In the gap theorem's noncentral one-split case, all four digit sites lie on an affine \(E\)-line. The two parallel real split sides have exact vectors \(W,W'=\ell W\) whose common nonzero digit step forces \(\ell\equiv1\). With their midpoint difference \(M\), choose a cross vector \(Z=M+(1-\ell)W/2\). The exact split polar identity \(M\perp W\) gives \(\beta(W,Z)=(1-\ell)q(W)\). It reduces to zero; the residue polar orthogonal space of the nonzero digit step is its \(E\)-line. Thus the cross step, and hence the entire digit block, lie on that line. No half-vector is assumed integral.

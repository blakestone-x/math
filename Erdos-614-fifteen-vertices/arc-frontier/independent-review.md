# Independent review of the sharp arc bound for Erdős 614

13 December 2026 · AI-assisted internal review

**Pass after a notation correction.** I found no remaining blocking error in the finite graph, colored-triangle, word-packing or conditional linear statements. An early Section 07 gave two conflicting readings of a word. The author removed the stray display. The checked rule for $rstuv$ is $(u,v)\to(t,s)$ of color $r$, with $(s,r)\to(t,u)$ of color $v$ at the other center.

The graph examples are sharp with the denominator counting paths on ten-cycles. The second construction is sharp for all four-letter words in the stated relaxation. It leaves open whether actual graphs can approach the required density of covered paths, and it does not improve the linear coefficient unconditionally.

## External theorem and local lift

I checked [Martin Otto's July 2024 revision](https://www2.mathematik.tu-darmstadt.de/~otto/papers/localglobal.2024.pdf), especially Definitions 2.6, 2.8, 3.24, 4.1, 4.6 and 4.7, Observation 4.8 and Corollary 4.11. The [v3 revision history](https://arxiv.org/abs/1709.00031v3) identifies Theorem 3.22 as the link to the [corrected groupoid paper, v6](https://arxiv.org/abs/1806.08664v6). The original groupoid argument had a documented error. The manuscript cites the corrected versions. I checked applicability and took the revised theorem as an external input.

Parallel links are permitted. The two templates have a common finite relational vocabulary. The cycles are induced and the partial maps preserve both adjacency and the unary side predicate. For $i\to j$, applying the displayed substitution twice recovers the original ordered paths, using the common endpoints in each chart. On both charts it places the other pole pair at positions two of $i$ and three of $j$. The base pattern need not be coherent. Corollary 4.11 supplies simple strong coherence at the product level and acyclicity for the chart hypergraph at $N=4m+6\ge18$.

The distinction between an ordinary homomorphism and the required embedding is essential. One cannot simply quote Proposition 4.14. In the natural product the lifted links are individually determined and inverse steps undo one another. Between two product sites each common vertex has a transport walk, and Definition 2.8(iii) gives one walk simultaneously extending all these transports by finite iteration. It also ensures that the image of a chart is induced, since two common vertices supporting an edge transport together.

On the trace of at most $N$ vertices, a join tree can be reduced to maximal bags. A contained bag contracts into its neighbor toward a containing bag because the running-intersection condition puts its entire content in that neighbor. An empty separator disconnects the chosen connected subgraph. Lifting the transport walks from parent to child in the unfolding now gives a well-defined image of each vertex and preserves every edge. Projection is a left inverse on this set, so different vertices stay distinct. This argument uses the product presentation in addition to acyclicity. It covers a fifteen-vertex witness, all short cycles, and $m+1$ distinct five-edge paths at the same ends since their union has at most $2+4(m+1)$ vertices.

## Graph structure and triangle equality

When attaching a chart, the unlinked cycle has just two old paths at the new poles. The new interiors are disjoint and any path between old vertices entering one uses at least five edges. Hence no other old pair gains a five-edge path. Any new ten-cycle uses a whole fresh branch and another branch between the new poles. A nonpole opposite pair on such a cycle contains a fresh vertex. Three branches there would all lie in the new chart, where this is impossible. A four-edge overlap with any old cycle except the attaching cycle would be a trim simultaneously at two positions differing by two modulo five. Those two trim lists are disjoint.

In a bipartite graph of girth ten, a fifteen-vertex minimum-degree-two witness must be connected. Taking its shortest cycle leaves a forest, with leaf attachments forcing shorter cycles if its length is twelve or fourteen. At length ten every remaining component has at least four vertices, so there is a single tree of size five. A nonpath has two leaves distance two apart. A path gives a six-edge attachment whose shorter closing arc must be four by parity and girth. That gives exactly the two complements disagreeing at both ends excluded by the overlap property.

Every heavy pair in the quotient therefore has exactly $m$ branches and every cycle is linked. Reversing the ordered poles exchanges the second and third branch coordinates and reverses tournament arrows. For any triangle in $D(c)$ its three addresses and $c$ are pairwise co-charted, hence lie in one chart by conformality. A chart has diameter five, so a competing distance-two path would give a cycle shorter than ten. Distinct first steps force $c$ to be a pole. The same reasoning excludes cliques of size $m+1$. Two heads in the triangle determine distinct colors, and their unique four-edge path determines the other pole. Thus each counted colored triangle has a unique ordered-pair origin. Conversely each transitive triangle has one sink and its two incoming arrows agree in color. Completeness gives the other equality.

## Accounting, mixtures and linear term

Two complementary six-edge paths sharing an interior projected label must agree at an end by comparing prefixes or suffixes of total length at most six. Otherwise, if they disagree at both ends, their disjoint interiors supply the forbidden $4,6,6$ configuration. A heavy trim therefore forces its extension. The pair's other branches supply two complements differing at the far end, which also rules out an alternative heavy extension there. This accounts for exactly $S$ unoriented trims before omitting the $z$ absent from clean cycles. A clean cycle's nontrim arcs each occur only once. The $e$ light pairs with dirty cycles contribute one excess each. With $P=P_4-2U$, direct subtraction gives

$$
3\mathcal L=P+5C_2-5C_0-S/2-3h+2z+3e.
$$

Here $z\le10J$ and $e\le5J$. At girth ten the exact gap below the proposed line is $(10C_0+S+6h)/(3P)$. For the linked graph $2C_2=h\binom m2$ and $S=2mh$, giving $C_2/S=(m-1)/8$. The single chart has $C_1=\binom m2$ and $S=2m$. Their limiting points are $(1,3/2)$ and $(0,2/3)$, respectively. Weighting by covered path count, integer copy ratios approximate any convex combination. Girth forbids a fifteen-vertex witness straddling distinct components. Adding a sufficiently large disjoint girth-twelve Benson component dilutes the covered fraction to zero.

I checked the split estimates in the earlier linear-error argument. The proposed density assumption gives $2\mathcal L/(nd^4)\le3/2-10\delta/3+o(1)$. The four walk-reversal costs add four to this coefficient, leaving a positive quantity for the full stated range of $\delta$. After division by $n(N'/n)^2$, expansion of the fifth power divides the correction by five and conversion from mean degree to edges divides by two. Hence the conditional coefficient is $11/20-\delta/3$. The peeling cost is covered by the leading term since $x^{6/5}\le x$ on $[0,1]$. The remaining linear coefficient is positive and the edge deletion cost is sublinear.

## Packing and independent computations

[Alon and Yuster, Theorem 1.1](https://web.math.princeton.edu/~nalon/PDFS/ayhyper2.pdf) states Pippenger's near-perfect matching criterion for fixed uniformity, near regularity and sufficiently small maximum codegree relative to maximum degree. After removing duplicate hyperedges the permutation action still gives exact regularity. Two distinct covered words in one hyperedge use at least five labels, since a simple path's edge set determines it up to reversal. Conditional on containing the first word, a specified additional label occurs with probability at most $(|E(F)|-4)/(d-4)$ by exchangeability. This proves the codegree condition. Keeping $F$ fixed while choosing $d$ and only then taking a diagonal sequence is important. The ratio $(d)_4/[d(d-1)^3]$ tends to one.

A fixed three-letter prefix and its reverse retain the incidence graphs by disjoint union. The four-letter trim identifies the terminal extension and the extra preceding label distinguishes outgoing edges. Pooling can create extra triangles. In three single charts assign one branch in each the respective words $01234$, $01256$, $76534$ and use globally fresh labels elsewhere. The copies share at most three labels pairwise, so the covered four-letter words are disjoint. Both $(3,4)$ and $(5,6)$ enter $(2,1)$ in color zero. The third chart joins those tails in color seven. The pooled triangle count is one and all three charts have no tournament arrows. I checked this strict example for every $3\le m\le50$.

The author's checker reproduced the recorded output byte for byte. I separately generated all labeled tournaments through order five starting at three, expanded chart trees to the radii shown, and reconstructed paths of lengths one through five from adjacency. I checked bipartition, girth, repeated complements, heavy multiplicities, orientations, incidence reversal and quadrilateral exclusion, triangle images and the loss identity.

| Order | Radius | Tournaments | Charts | Unoriented five-edge paths | Type-two cycles | Transitive triangles |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 3 | 8 | 176 | 7,656 | 168 | 120 |
| 4 | 2 | 64 | 2,368 | 450,304 | 2,304 | 2,688 |
| 5 | 1 | 1,024 | 11,264 | 2,375,680 | 10,240 | 15,360 |

I also checked 4,828 exact mixture identities. A separate search over 194 small graphs with zero, one or two extra four-edge paths between different branches retained 17 graphs after girth and exhaustive admissibility checks. Fifteen had a nonzero dirty-cycle correction $e$, totaling 126 over 46 dirty cycles. The identity passed in every retained graph. None tested a nonzero $z$. These finite tests use trees with exposed boundary cycles and small auxiliary examples. They neither generate Otto's finite quotient nor substitute for its existence theorem. Formal verification and external review remain open.

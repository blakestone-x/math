# The clique sizes in minimal forbidden induced subgraphs for rank-three set representations are unbounded

**A negative answer to the question of Poljak, Rödl and Turzík (1981, p. 310)**

## Abstract

A rank-three set representation of a finite graph assigns a set of cardinality at most three to each vertex so that adjacency is precisely nonempty intersection; the sets need not be distinct. Poljak, Rödl and Turzík asked whether the clique number is bounded by an absolute constant in the minimal forbidden induced subgraphs for this hereditary class. We answer their question negatively. For every positive integer \(q\) we exhibit an explicit graph which is not rank-three representable, but which becomes rank-three representable whenever any one of \(q\) distinguished pairwise adjacent vertices is deleted. Consequently every minimal forbidden induced subgraph of the graph contains all \(q\) vertices. We further prove that our completed strip itself is minimal: for every \(s\ge3\), it has exactly \(3s+2\) vertices and clique number exactly \(s\). Our graph is obtained by completing one row of the triangulated strip in their Figure 8. This preserves the incompatible forced triangle choices along the middle row while permitting a simple repair at any deletion in the completed row. We do not claim to settle the separate recognition complexity question for general rank-three set representations.

## 1. Definitions and historical question

Let \(\mathcal L_3\) consist of finite simple graphs \(G=(V,E)\) possessing a family \((A_v:v\in V)\) of finite sets, with \(|A_v|\le3\), such that, for distinct \(v,w\), \(vw\in E\) if and only if \(A_v\cap A_w\ne\varnothing\). The family may contain identical sets. Equivalently, \(G\in\mathcal L_3\) if and only if there exists a collection of complete vertex subsets (not necessarily maximal) covering all edges, with each vertex in at most three members of the collection. One direction takes the complete subset of vertices carrying each individual ground-set element; the other labels each selected complete subset by a fresh element. Isolated vertices can be assigned the empty set. The equivalence is Theorem 1.1 in [PRT].

Write \(\operatorname{Forb}_3\) for finite graphs outside \(\mathcal L_3\) whose every proper induced subgraph is in \(\mathcal L_3\). This is the nondistinct version of the notation in [PRT], Section 4. On p. 310 the authors ask if there is an absolute upper bound on the maximum clique size among \(\operatorname{Forb}_3\). Their Figure 8 gives an infinite family of minimal obstructions, but with bounded clique number. Their Figure 9 and explicit text give a negative answer for the *distinct* set version; that is not the question treated here.

Theorem 1. For every integer \(q\ge1\) there is \(H\in\operatorname{Forb}_3\) with \(\omega(H)\ge q\). More precisely there is a graph on \(3q+8\) vertices with a specified \(q\)-clique, all of whose outside-\(\mathcal L_3\) induced subgraphs contain that clique.

Theorem 2 (explicit minimality). For every integer \(s\ge3\) there is an explicitly specified member of \(\operatorname{Forb}_3\) on exactly \(3s+2\) vertices and with clique number exactly \(s\). The constructed completed strip itself is such a graph; Section 5 gives a uniform 3-cover after deleting any one of its vertices.

Our construction is explicit and size linear. It does not require enumerating induced subgraphs to establish the existence of the obstruction.

## 2. The completed strip

Let \(r=q+1\ge2\). The vertices of \(G_r\) are three disjoint rows
\[
 (m_0,\ldots,m_r),\quad (t_0,\ldots,t_r),\quad (b_0,\ldots,b_r)
\]
and leaves \(\ell_0,\ell_r\). Thus the total number is \(3(r+1)+2=3q+8\).

Put in precisely the following edges:
* the paths \(m_0m_1\cdots m_r\) and \(b_0b_1\cdots b_r\);
* the entire clique on \(\{t_0,\ldots,t_r\}\);
* \(m_i t_i\) and \(m_i b_i\), for \(0\le i\le r\);
* \(m_i t_{i+1}\) and \(m_{i+1}b_i\), for \(0\le i<r\);
* \(\ell_0m_0,\ell_rm_r\).

No other edges occur. Taking only the consecutive edges of the top clique would recover the Figure 8 strip of [PRT], with the indicated diagonal directions. Here the completion of the top row is the essential new modification.

### 2.1 Forced choices at each middle vertex

Suppose that a 3-cover exists. At a vertex \(v\), the complete subsets containing \(v\), after \(v\) itself is removed from each, give a cover of the neighbors of \(v\) by at most three complete subsets of its induced neighborhood.

For \(1\le i<r\), the neighbors of \(m_i\) are the six vertices
\[
 L=m_{i-1},\quad T=t_i,\quad T'=t_{i+1},\quad
 R=m_{i+1},\quad B'=b_i,\quad B=b_{i-1}.
\]
Their induced graph is precisely the chordless cycle in the displayed circular order \(L,T,T',R,B',B,L\). This follows by inspection of the edge list. In particular, the new edges of the completed top row add no chord to this neighborhood: it contains precisely two top vertices, already consecutive in the original strip.

Each complete subset of that neighborhood has at most two vertices. Covering six neighbors by at most three such subsets therefore requires exactly three pairs, no repeats, forming a perfect matching of this 6-cycle. The cycle has exactly two perfect matchings. They give exactly these possibilities for the three complete subsets containing \(m_i\):
\[
\begin{array}{c|ccc}
\text{top mode}&
\{m_{i-1},m_i,t_i\}&\{m_i,m_{i+1},t_{i+1}\}&
\{m_i,b_{i-1},b_i\}\\
\text{bottom mode}&
\{m_{i-1},m_i,b_{i-1}\}&\{m_i,m_{i+1},b_i\}&
\{m_i,t_i,t_{i+1}\}.
\end{array}
\]

The end \(m_0\) has its isolated-in-the-neighborhood leaf \(\ell_0\) and four other neighbors inducing the path \(t_0-t_1-m_1-b_0\). One of its at most three complete subsets must be \(\{\ell_0,m_0\}\). The other four neighbors must be partitioned into two adjacent pairs, and this path has a unique perfect matching. The forced complete subsets are
\[
 \{\ell_0,m_0\},\quad \{m_0,t_0,t_1\},\quad \{m_0,m_1,b_0\}.
\]
We call this bottom mode at the left end.

Similarly, at \(m_r\) the isolated leaf uses one complete subset, and the four remaining neighbors induce the path \(t_r-m_{r-1}-b_{r-1}-b_r\). The unique forced possibilities are
\[
 \{\ell_r,m_r\},\quad \{m_{r-1},m_r,t_r\},\quad
 \{m_r,b_{r-1},b_r\}.
\]
This is top mode at the right end.

### 2.2 Incompatibility

For each consecutive center edge \(m_i m_{i+1}\), the complete subset covering that edge must agree at both endpoints. Under either forced local mode there is exactly one such subset. It is the triangle with \(t_{i+1}\) in top mode, or the triangle with \(b_i\) in bottom mode. These are different triangles. Thus all \(m_i\) must have one common mode by induction along the middle path.

The forced modes at the two ends are opposite. This proves
\[
 G_r\notin\mathcal L_3. \tag{1}
\]
The argument applies to arbitrary 3-covers, including repeated membership sets and edge-overlapping covers. It does not impose a separation or an edge-disjointness assumption.

## 3. An explicit repair after deleting an interior top vertex

Fix \(1\le j<r\) and delete \(t_j\). The following collection of complete subsets covers every remaining edge:
1. The entire remaining top clique \(K_j=\{t_0,\ldots,t_r\}\setminus\{t_j\}\).
2. The two end-leaf edges.
3. At each consecutive center edge, the bottom triangle \(\{m_i,m_{i+1},b_i\}\) for \(0\le i<j\), or the top triangle \(\{m_i,m_{i+1},t_{i+1}\}\) for \(j\le i<r\).
4. The top triangles \(\{m_i,t_i,t_{i+1}\}\) for \(0\le i<j-1\). At \(i=j-1\), replace the missing top triangle by the single edge \(\{m_{j-1},t_{j-1}\}\).
5. The single edge \(\{m_j,b_j\}\).
6. The bottom triangles \(\{m_i,b_{i-1},b_i\}\) for \(j<i\le r\).
7. The bottom edges \(\{b_{i-1},b_i\}\) for \(1\le i\le j\).

All sets are complete by the original edge list. We check every edge family and every vertex load, including the cases \(j=1\) and \(j=r-1\).

The top edges are covered by item 1, the center edges by item 3, and the leaf edges by item 2. The bottom edge \(b_{i-1}b_i\) is covered by item 7 when \(i\le j\) and by item 6 when \(i>j\).

The edges joining \(m_i\) to the top row are covered as follows. For \(i<j-1\), item 4 covers both. When \(i=j-1\), the only remaining one is covered by the replacement edge in item 4. When \(i=j\), the only remaining one, to \(t_{j+1}\), is covered by item 3. For \(j<i<r\), both are covered by the two incident center triangles of item 3. The same description covers the single top edge of \(m_r\) through the last center triangle.

For bottom-row edges incident to \(m_i\), item 3 covers all present edges when \(i<j\). For \(i=j\), item 3 covers the edge to \(b_{j-1}\), item 5 the edge to \(b_j\). For \(i>j\), item 6 covers both present bottom edges. The endpoint \(m_0\) has only \(b_0\) as bottom neighbor, and item 3 covers it; the endpoint \(m_r\) is covered by its bottom triangle.

Next count the number of listed complete subsets containing each vertex.
* Each leaf is in one.
* Each interior middle vertex \(m_i\), \(i<j\), is in its two incident center triangles of item 3 and one top subset of item 4. Each interior \(m_i\), \(i>j\), is in two incident center triangles and one bottom triangle of item 6. Vertex \(m_j\) is in its two incident center triangles and item 5. Each middle endpoint is in one center triangle, one top/bottom subset as appropriate, and its leaf edge. Thus all middle loads are exactly three.
* A surviving top vertex \(t_i\) with \(i<j\) is in item 1 and at most two subsets of item 4, since its only center neighbors are \(m_{i-1},m_i\). It is in no item 3 top triangle. A top vertex with \(i>j\) is in item 1 and its single center triangle of item 3. Thus the top loads are at most three.
* A bottom vertex \(b_i\) with \(i<j\) is in its single center triangle of item 3 and at most two adjacent direct bottom edges of item 7. It is in no item 6 triangle. Vertex \(b_j\) is in item 5, in the bottom triangle at \(m_{j+1}\) from item 6, and in the one direct bottom edge \(b_{j-1}b_j\) of item 7. A bottom vertex \(b_i\) with \(i>j\) is in at most two item 6 triangles and no other listed subset. Thus the bottom loads are at most three.

This proves that the displayed collection is a valid 3-cover and hence
\[
 G_r-t_j\in\mathcal L_3\qquad(1\le j<r). \tag{2}
\]

The graph remains representable after deleting any additional vertices, since the class is hereditary.

## 4. Extracting minimal forbidden induced subgraphs

Take an inclusion-minimal vertex set \(S\subseteq V(G_r)\) for which \(G_r[S]\notin\mathcal L_3\); it exists by (1) and finiteness. Then \(H=G_r[S]\) lies in \(\operatorname{Forb}_3\).

If \(t_j\notin S\) for any \(1\le j<r\), then \(H\) would be an induced subgraph of \(G_r-t_j\), contrary to (2) and heredity. Consequently \(t_1,\ldots,t_{r-1}\) all belong to \(S\). They induce a clique of size \(r-1=q\) in \(H\). This proves Theorem 1.

No assertion that the completed strip itself is inclusion-minimal is necessary. The explicit representable deletions force its distinguished clique into *every* induced obstruction. This is why merely obtaining a nonrepresentable graph with a large clique, which could otherwise be artificial padding, is not the argument here.

An immediate consequence is that the hereditary class of rank-three intersection graphs with repeated sets allowed cannot be characterized by a family of forbidden induced subgraphs with uniformly bounded clique number, even if an infinite family is allowed. Indeed, for every minimal forbidden graph \(H\), any forbidden induced graph witnessing \(H\)'s exclusion must be isomorphic to \(H\), since its proper induced subgraphs all belong to the class.

## 5. Strengthening: the completed strips are themselves minimal forbidden graphs

We now prove Theorem 2, strengthening Theorem 1 already proved in Sections 1–4. In fact the explicit graph \(G_r\) of Section 2 itself belongs to \(\operatorname{Forb}_3\) for every \(r\ge2\).

Fix any deleted vertex \(d\) of \(G_r\). If \(d\) is a row vertex of index \(j\), put \(c=j\). If \(d=\ell_0\), put \(c=0\); if \(d=\ell_r\), put \(c=r\). Use the following single construction, omitting singleton and empty complete subsets.

* Include the surviving top clique and each surviving leaf edge.
* For every surviving center edge \(m_i m_{i+1}\), insert the triangle \(\{m_i,m_{i+1},b_i\}\) if \(i<c\), and \(\{m_i,m_{i+1},t_{i+1}\}\) if \(i\ge c\). The chosen third vertex always survives: the index of a selected bottom vertex is strictly below \(c\) and the index of a selected top vertex strictly above \(c\), whereas any deleted row vertex has index \(c\). If the deleted vertex is a leaf, all row vertices survive.
* For each surviving \(m_i\), collect all surviving top neighbors whose edge to \(m_i\) has not yet been covered. Insert the complete subset consisting of \(m_i\) and these remaining neighbors, provided at least one remains. Do the same independently for its remaining bottom neighbors. The top neighbors are complete; the bottom neighbors, if two, are consecutive in the bottom path, so these subsets really are complete.
* Insert each surviving bottom edge not yet covered, as a two-element complete subset.

The resulting collection covers precisely all edges: top and leaf edges at the first step, center edges at the second, all center-to-row edges at the second or third, and bottom edges at the third or fourth. No other edge types exist.

We prove that every surviving vertex occurs at most three times.

**Middle vertices.** An interior surviving vertex \(m_i\) with both center edges present is in two selected center triangles. If their modes agree (both bottom or both top), all its surviving neighbors in that common row already appear in those triangles; only the other row can require an extra subset. If their modes differ, this is possible only at \(i=c\) with \(0<c<r\). The deleted vertex then has index \(c\) and cannot be \(m_c\), which survived in this case. If one deleted \(t_c\), the only uncovered top neighbor in the ordinary mixed pattern is precisely this deleted vertex. If one deleted \(b_c\), the only uncovered bottom neighbor in the ordinary mixed pattern is precisely this deleted vertex. In either case at most one extra subset is inserted. Explicitly, the mixed center triangles at \(m_c\) use \(b_{c-1}\) and \(t_{c+1}\), leaving only \(t_c,b_c\) as possible uncovered row neighbors. A middle interior vertex with at most one center edge already has at most one center triangle and two additional row subsets, so is also safe.

For a surviving \(m_0\), if its leaf edge is absent, there is at most one incident center triangle plus at most two row subsets. If its leaf edge survives and its center edge is absent, there are at most two row subsets plus the leaf edge. If both edges survive, the center triangle is in bottom mode whenever \(c>0\); then it covers the only bottom neighbor, leaving at most one top subset. If \(c=0\) and both edges survive, the deleted vertex is either \(t_0\) or \(b_0\), because deleting \(m_0\) would remove \(m_0\) itself, and deleting \(\ell_0\) would remove its leaf edge; deleting \(\ell_r\) sets \(c=r\). The selected center triangle is top mode and covers \(t_1\); its possible uncovered neighbors are \(t_0\) and \(b_0\), one of which is deleted. Again at most one row subset is needed in addition to its center triangle and leaf edge.

For a surviving \(m_r\) the argument is reversed. If either its leaf edge or center edge is absent, the total load is at most three immediately. If both survive and \(c<r\), its center triangle is top mode and covers its only top neighbor. If both survive and \(c=r\), the deleted vertex is either \(t_r\) or \(b_r\); the selected bottom center triangle covers \(b_{r-1}\), leaving at most one of \(t_r,b_r\) uncovered. This proves the middle load bound uniformly.

**Top vertices.** Apart from the surviving top clique, a top vertex appears only in subsets that contain a center. Each center neighbor of a top vertex occurs with it in exactly one such listed subset: either the single center triangle using that top vertex, or the added top subset, which collects only uncovered center-to-top edges. There are at most two center neighbors, and some such neighbors may be covered together in the same center triangle. Thus at most two further subsets occur, even with the top clique made arbitrarily large.

**Bottom vertices.** Each surviving \(b_i\) has at most two center neighbors (\(m_i,m_{i+1}\) if \(i<r\), only \(m_r\) if \(i=r\)). As above, each surviving center neighbor occurs with it in exactly one listed subset. If it has at most one surviving center neighbor, or if both surviving center neighbors occur together in the same bottom center triangle, this gives at most one subset before the final bottom-edge step. At most two additional bottom edges can occur, proving the load bound in these cases.

Otherwise \(i<r\), both center neighbors survive, and their center-edge triangle must be top mode, so \(i\ge c\). Consider \(m_{i+1}\). Its left center triangle is top. Any surviving right center triangle is also top, since its edge index is \(i+1\ge c\). Thus all surviving bottom neighbors of \(m_{i+1}\) are covered by its bottom subset in the third step. In particular, if \(b_{i+1}\) survives, this subset contains both \(b_i,b_{i+1}\), and their right-hand bottom edge is already covered. If \(b_{i+1}\) was deleted, the edge does not exist. In either case at most the left-hand bottom edge can be added in the final step. Combined with the at most two earlier subsets, the load is at most three. This also handles the case \(i=r-1\) without a right center edge at \(m_r\).

The leaves have load at most one. Isolated surviving vertices require no subset. All vertex cases have been covered, and the resulting collection is a 3-cover of \(G_r-d\).

Because \(d\) was arbitrary, the graph \(G_r\) itself is a minimal forbidden induced subgraph for \(\mathcal L_3\), by (1) and heredity. Its top row is a clique of size \(r+1\) (indeed its maximum clique size is \(r+1\) for \(r\ge2\): every clique containing a center is at most a triangle by its induced neighborhood; cliques not containing a center are confined to the top clique, a bottom edge, or an isolated leaf). Consequently the old unbounded-clique question has a fully explicit linear-size family of minimal forbidden graphs: on \(3s+2\) vertices with clique number \(s\), for every \(s=r+1\ge3\). The construction and proof do not rely on extracting a minimal obstruction computationally.

An independent exact regression implements the displayed common deletion algorithm and checks every surviving edge and vertex load for every deletion in \(G_r\), \(2\le r\le30\), passing 1,537 deletion cases. This regression is diagnostic only; the uniform proof above applies to all \(r\).

## References and scope

[PRT] S. Poljak, V. Rödl and D. Turzík, *Complexity of representation of graphs by set systems*, Discrete Applied Mathematics **3** (1981), 301–312. Original primary PDF directly read, Section 1, Theorem 1.1 and Section 4, Figure 8 and explicit question on p. 310: https://cedric.cnam.fr/~bentzc/INITREC/Files/DW8.pdf. The original (uncompleted) strip is their construction, explicitly credited. Their distinct-set counterexample (Figure 9) does not answer the nondistinct question.

This note answers the maximal clique size question for minimal forbidden induced subgraphs in the nondistinct rank-three class, with an explicit minimal-obstruction family attaining arbitrarily large clique sizes. The NP-completeness of recognition of distinct rank-three, linear rank-three and nondistinct rank-four representations are classical results in [PRT]. Recognition for the nondistinct rank-three class is not addressed here.


## Verification receipt

The base 12,076-byte mathematical proof was independently reconstructed by the research director and both peer reviewers. Each checked the exact induced cycle and path neighborhoods, forced local modes, incompatible endpoints, every listed repair clique and edge/load condition, and extraction of the distinguished clique. The 7,217-byte explicit minimality delta was independently reconstructed by the research director and both peers, including the uniform deletion cutoff, all middle and endpoint cases, and the bottom right-edge load argument. The general proof is exact and finite for each r, not a computational extrapolation. Separate Node.js routines are `RankThreeSetRepresentation-CompletedStripLocalCovers-ExactRegression-20270102.js` (2,538 bytes; 1,888 local neighborhood matchings and 1,770 interior-top deletion covers, PASS) and `RankThreeSetRepresentation-CompletedStrip-AllDeletionCovers-ExactRegression-20270102.js` (1,598 bytes; 1,537 all-vertex deletion covers, PASS). The original primary [PRT] Section 4 and literal p. 310 question, together with actual Figure 8, were directly checked. Current own canonical tree at 2515151ee0d48ee21401bc397996bee5d3dde4c8 has zero relevant Poljak/Rödl/Turzík, RankThree/SetRepresentation/Forbidden, or Krausz/Forbidden/Clique aliases; directed current web searches found the old question and adjacent linear/distinct recognition but not the exact nondistinct clique-size answer. Fresh direct full-record registry searches at 06:37 UTC January 2, 2027 examined 14,045 WRS and 5,355 AIRR entries (AIRR 27,800,220 bytes); broad Poljak–Rödl/Turzík, rank-three-set, Forb3, local clique cover and minimal-forbidden-clique aliases returned zero matching records. Scoped prior gate GREEN, not an exhaustive priority claim. These are internal independent audits, not external peer review or Lean verification.

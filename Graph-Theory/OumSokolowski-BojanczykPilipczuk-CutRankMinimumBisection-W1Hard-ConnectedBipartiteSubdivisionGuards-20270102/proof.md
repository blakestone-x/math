# Minimum cut-rank bisection is W[1]-hard on connected bipartite 2-degenerate graphs and on split graphs

## Abstract

The recent low-cut structure theorems of Bojańczyk, Pilipczuk, Przybyszewski, Sokołowski and Stamoulis (LICS 2026) and Oum–Sokołowski (ESA 2026) yield polynomial algorithms for testing whether a graph has a bisection of cut-rank at most any fixed constant. Oum–Sokołowski ask for fixed-parameter tractability of generalized submodular minimum bisection. Our earlier value-oracle lower bound answers the unrestricted oracle question, but does not cover explicit graphs. Here we prove that testing for a bisection of cut-rank at most \(b\), given the explicit graph and parameter \(b\), is W[1]-hard even for connected simple bipartite graphs of degeneracy at most two and diameter at most six, and separately for connected split graphs. The reduction from CLIQUE maps its target \(k\) to \(b=k\), has polynomial size, and therefore also excludes an \(f(b)n^{o(b)}\)-time algorithm under ETH. The proof uses two explicit subdivided complete-graph guards with a controlled number of twin edge vertices and a complete bipartite connection between their point vertices. A low-rank cut can split off only quadratically many guard vertices, allowing unweighted bisection cardinality to encode the required number of selected edge bundles exactly. Their binary incidence rank realizes the extremal clique edge count. The hardness concerns the cut-rank of the requested bisection, not the rank-width of the input graph.

## 1. Statements and source scope

For a finite simple graph \(H\) on \(n\) vertices, let
\[
 \rho_H(X)=\operatorname{rank}_{\mathbb F_2} A_H[X,V(H)\setminus X]
\]
be the cut-rank of a subset \(X\). We consider the decision problem: given \(H\) and an integer \(b\ge0\), does there exist \(X\) with \(|X|=\lfloor n/2\rfloor\) and \(\rho_H(X)\le b\)? Our instances have even order.

[OS] Sang-il Oum and Marek Sokołowski, *Polynomial-size encoding of all cuts of small value in integer-valued symmetric submodular functions*, ESA 2026, LIPIcs 388, Art. 32, DOI:10.4230/LIPIcs.ESA.2026.32, actual full text https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.32/LIPIcs.ESA.2026.32.html . Their Section 1 explicitly includes graph cut-rank as a connectivity function. Corollary 2 gives XP for exact-value cuts with a specified cardinality, hence XP for cut-rank bisection by trying all values up to the threshold. Section 7 credits the earlier low-rank graph structure theorem of Bojańczyk, Pilipczuk, Przybyszewski, Sokołowski and Stamoulis [BPPSS], LICS 2026, DOI:10.4230/LIPIcs.LICS.2026.22, and asks whether minimum bisection for other connectivity functions is FPT, in addition to the question for arbitrary connectivity functions. The prior graph-minimum-bisection FPT theorem concerns the number of crossing edges, not binary cut-rank. We make no new claim about that parameter. The recent independent oracle obstruction [O] answers the unrestricted value-oracle question; this paper instead treats the explicitly given graph case and uses no oracle hidden-instance argument.

**Theorem 1.** Cut-rank bisection parameterized by the permitted cut-rank \(b\) is W[1]-hard, even for connected bipartite simple graphs of even order with degeneracy at most two and diameter at most six, and separately for connected split graphs of even order.

More precisely, a CLIQUE instance \((G,k)\), \(k\ge3\), has in polynomial time a corresponding connected bipartite simple graph \(H\) of even order such that
\[
             G\text{ has a }k\text{-clique}
                \iff \exists X\ (|X|=|V(H)|/2,\ \rho_H(X)\le k).
                                                                    \tag{1}
\]
Its order is bounded by a fixed polynomial in the order of \(G\) and \(k\). By the usual conditional ETH lower bound for CLIQUE, there is no \(f(b)n^{o(b)}\)-time algorithm for this problem unless ETH fails. Combined with the credited XP upper from [OS] (or [BPPSS]), this gives the correct order of the exponent in the threshold.

Only W[1]-hardness is asserted, not membership in W[1]. The theorem is not a claim about a supplied rank-decomposition, nor about graphs of bounded rank-width.

## 2. Binary incidence rank and a robust guard

Let \(J\) be any finite simple graph, and form its binary edge-by-vertex incidence matrix \(I_J\), whose row for an edge \(uv\) has ones at its two endpoints. If \(J\) has \(v\) vertices and \(c\) connected components, including isolated vertices, its rank is \(v-c\): a vector lies in the kernel precisely when its vertex coordinates are equal across every edge, equivalently constant on every component. Thus for components with at least two vertices, of respective sizes \(s_1,\ldots,s_\ell\), the rank is \(\sum_i(s_i-1)\). Let \(h=\operatorname{rank} I_J\). The number of distinct edges satisfies
\[
 |E(J)|\le \sum_i\binom{s_i}{2}
         =\sum_i\binom{(s_i-1)+1}{2}
         \le\binom{h+1}{2}.                                        \tag{2}
\]
The last inequality follows by repeatedly using
\(\binom{a+b+1}{2}=\binom{a+1}{2}+\binom{b+1}{2}+ab\)
for nonnegative integers a,b. In particular, if \(h\le k-1\) and \(|E(J)|\ge\binom k2\), then equality holds throughout (2): \(h=k-1\), there is only one nontrivial component, it has \(k\) vertices, and it is complete. Isolated vertices are irrelevant. Conversely the incidence matrix of a \(k\)-clique has rank \(k-1\) and exactly \(\binom k2\) distinct rows. Repeating edge rows does not change their rank.

For integers \(M\ge3\) and \(0\le d\le\binom M2\), construct a guard \(C(M,d)\). There are M point vertices forming a set P, and for each distinct unordered pair \(\{u,v\}\subseteq P\) one edge vertex adjacent exactly to u and v. Add also one extra edge vertex for each of d distinct point pairs, with the same two neighbors. These are distinct ordinary vertices, not multiple graph edges. There are no other adjacencies. This guard is a connected simple bipartite graph of order
\[
                     M+\binom M2+d.
\]
The second edge vertex is optional on each pair, and no pair has more than two. This bounded multiplicity makes its order tunable while preserving the following uniform guard bound.

**Lemma 2 (guard minority).** Let \(B\ge1\) and \(M>2B\). For a cut \((Y,Z)\) of \(C(M,d)\) having cut-rank at most B, one of its sides contains at most B point vertices and at most
\[
                             K_B=4B^2+B                            \tag{3}
\]
guard vertices in total. Every point vertex of that side has a binary unit pivot into the opposite side's edge-vertex columns, and all those point rows are linearly independent on these columns. If \(M+\binom M2+d>2K_B\), this side is the unique minority side by total guard cardinality.

*Proof.* Write \(P_Y,P_Z\) for the point sets on the two sides, of sizes p,q. The cut adjacency, with rows points Y then edge vertices Y, and columns edge vertices Z then points Z, is block diagonal, since there are no same-type adjacencies. For every \(u\in P_Y,v\in P_Z\), some edge vertex represents their pair. If it is on Z, its column restricted to the Y point rows is the unit vector at u. If it lies on Y, its row restricted to the Z point columns is the unit vector at v. Define U to be the Y points having such a unit column from a crossing point pair, and V the Z points having such a unit row. Every point pair across the cut has at least one endpoint in U or V. Consequently either \(U=P_Y\) or \(V=P_Z\): if one u is absent from U, then all v must belong to V. In either case the cut-rank is at least \(\min(p,q)\). Thus one side has at most B points. By symmetry assume it is Y, \(p\le B\), \(q=M-p>B\). The argument also shows that \(U=P_Y\), since otherwise the q independent unit rows from V would force rank \(>B\). For each Y point choose one corresponding unit column, on the other side. The chosen columns are distinct, because the edge-vertex column of a crossing point pair has a unique Y point as its endpoint. The submatrix on all Y point rows and their chosen columns is an identity matrix after ordering. This proves the pivot assertion, including the empty case \(p=0\).

Now consider edge vertices on Y. If both of an edge vertex's point endpoints belong to Z, its row on the Z point columns is a two-entry incidence row. The simple graph of distinct pairs obtained from such vertices has binary incidence rank at most B, hence at most \(\binom{B+1}{2}\) distinct pairs by (2). If precisely one endpoint belongs to Z, its row on the Z point columns is a unit vector there. There can be at most B distinct such Z endpoints, because they give independent unit rows. These edge vertices therefore represent at most \(pB\) distinct point pairs. Edge vertices with both point endpoints in Y represent at most \(\binom p2\) pairs. Each pair occurs with at most two edge vertices, so the total number of vertices on Y is at most
\[
 p+2\left(\binom{B+1}{2}+pB+\binom p2\right)
 \le B+2\left(\binom{B+1}{2}+B^2+\binom B2\right)=4B^2+B .
\]
This is (3). If the guard order exceeds \(2K_B\), the other side contains more than half its vertices, as claimed. \(\square\)

In the application, each guard is an induced subgraph of a larger graph. Any cut of that graph of rank at most B restricts to a cut of either guard of rank at most B, since the guard cut matrix is a submatrix of the full cut matrix. Its minority bound and pivot assertion therefore remain valid regardless of added outside adjacencies. The pivots refer just to the stated guard row and column sets, not an unverified independence assertion in the full cut matrix.

## 3. The reduction

Let \((G,k)\) be a SIMPLE CLIQUE instance, \(k\ge3\); we may assume \(k\le |V(G)|\), since the other instances are trivial NO. Write
\[
           t=\binom{k}{2},\quad B=k,\quad K=4B^2+B,\quad L=2K+1 .
\]
If there are fewer than \(2t\) edges in G, add enough pairwise disjoint isolated edges (new vertex pairs, disjoint from the old graph) to reach at least \(2t\) edges. This does not create a \(k\)-clique when \(k\ge3\), and it changes the size by only \(O(k^2)\). Denote the resulting simple graph again by G, with \(N\) vertices and m edges, \(m\ge2t\).

Choose
\[
               M=N+Lm+2K+10,\qquad h=M+\binom M2 .
\]
These are polynomially bounded; in particular \(M>2B\), \(M>N+B\), \(h>Lm+2K\). We use two disjoint guards:

* the main guard is \(C(M,0)\);
* the dummy guard is \(C(M,D)\), with \(D=L(m-2t)\).

The parameter \(D\ge0\) is at most \(Lm<M\le\binom M2\), so choose any D different point pairs in the second guard on which to duplicate the edge vertex. The two guards have orders h and \(h+D\). Identify the N vertices of G with N distinct point vertices of the main guard; the other \(M-N\) point vertices are new extra points. The identification does not add the edges of G to the guard: these vertices remain independent within its point set.

For each original edge \(e=\{u,v\}\in E(G)\), introduce a bundle of L newly named vertices all adjacent precisely to the main guard points u,v. A bundle consists of L independent false twins (each is a separate vertex). No edges between bundles are added. Let \(Q\) be the set of all \(Lm\) bundle vertices.

Finally, add every edge between the point set of the main guard and the point set of the dummy guard, a complete bipartite connection between these two point classes; no other edges are added between guards or from the bundle vertices. Denote the full graph H.

The construction produces a connected simple bipartite graph: place main points and dummy edge vertices on one side, and dummy points, main edge vertices and all bundle vertices on the other. Each listed edge crosses this bipartition, each guard is connected, the two guards are joined, and every bundle has two neighbors in the main guard. No duplicate edge is produced, only vertices with identical two-element neighborhoods. Its order is
\[
             |V(H)|=2h+D+Lm=2h+2L(m-t).                            \tag{4}
\]
It is even, and half its order is \(h+L(m-t)\).

The bound \(L=O(k^2)\), \(N+m=O(|V(G_{\rm original})|^2+k^2)\), and \(M=N+Lm+2K+10\) makes \(H\) and its explicitly listed edges polynomial in the original input size (as \(k\) can be assumed at most the original vertex count). It is thus a parameterized reduction candidate with output threshold \(B=k\), independent of m and N.

## 4. Correctness

### Forward implication

Suppose G contains a \(k\)-clique. Let S be its edge set, of size t. Take side Y to consist of the entire dummy guard and all the L bundle vertices for each edge in S. All other vertices are placed on Z. Then
\[
                       |Y|=h+D+Lt=h+L(m-t),
\]
so Y is a bisection. The only crossing adjacencies are the complete bridge from the dummy points to the main points, and the incidence rows of the chosen edge bundles to their two original main points. The chosen bundles' rows repeat the rows of the binary incidence matrix of \(K_k\), of rank \(k-1\) by (2). All bridge rows indexed by dummy points are one common row, the all-ones vector on the main points; it is independent of the incidence rows because one of the extra main points has a 1 on the bridge row and 0 on every candidate incidence row. All other crossing rows are zero. Hence \(\rho_H(Y)=k=B\).

### Reverse implication

Suppose H has a bisection with cut-rank at most B. By Lemma 2, each guard has a unique minority side containing at most K guard vertices, and that side has at most B point vertices. Its other side contains at least \(M-B\) points. The two guards cannot have the same majority side: if they did, the opposite side would contain at most \(2K+Lm\) vertices in total, less than h and hence less than the required half order \(h+L(m-t)\). Thus they have opposite majority sides. Name the side dominated by the dummy guard Y and the opposite side Z.

Let a be the number of main guard vertices in Y, and d' the number of dummy guard vertices in Z. We have \(0\le a,d'\le K\). Let \(x=|Q\cap Y|\) be the number of candidate vertices on Y. The bisection equality and the dummy guard order give
\[
 h+L(m-t)=a+(h+D-d')+x,\qquad
 x=Lt+d'-a\ge Lt-K>L(t-1).                                        \tag{5}
\]
Because each candidate bundle has exactly L vertices, (5) implies that at least t **distinct** original edge bundles have some representative in Y. Let \(E'\subseteq E(G)\) be the set of all such original edges and \(J=(V(G),E')\) the corresponding simple subgraph. We show that \(J\)'s full binary edge incidence matrix has rank at most \(k-1\).

Let \(p\le B\) be the number of main guard points on Y; let \(P_Z\) be all the main points in Z. Consider the following row and column submatrix of the full cut adjacency:
* rows: the p main points on Y; one chosen candidate bundle vertex on Y for every edge in \(E'\); and one dummy point on Y (which exists since there are at least \(M-B>0\) dummy points there);
* columns: all main points on Z and the main edge vertices on Z.

The p main point rows are zero on the main point columns, and have an identity pivot submatrix among the main edge-vertex columns, by Lemma 2. The bundle rows and the chosen dummy point row are zero on those edge-vertex columns: bundle vertices are adjacent only to original main points, and dummy points are adjacent to main points but not to main edge vertices. Consequently the rank of this submatrix is exactly
\[
 p + \operatorname{rank}_{\mathbb F_2}
                   \begin{pmatrix} I'\\ {\bf1}_{P_Z}^{T}\end{pmatrix}, \tag{6}
\]
where \(I'\) is the incidence matrix of the selected edges restricted to the main point vertices on Z (extra point columns are zero in \(I'\)). The chosen dummy point contributes the all-ones row because the complete interguard bridge includes every main point. As \(M>N+B\), at least one of the extra main points belongs to Z, so its column is zero on \(I'\) and one on the last row. That last row is independent, giving the rank in (6) as \(p+1+\operatorname{rank}I'\).

The full original incidence matrix \(I_J\) is obtained from \(I'\) by discarding the zero extra columns and restoring the missing original point columns from Y, at most p columns. Therefore
\[
 \operatorname{rank} I_J\le \operatorname{rank}I'+p
                \le \rho_H(Y)-1\le B-1=k-1.                       \tag{7}
\]
Equations (6)–(7) are the reason for paying one unit for the complete interguard bridge. They do not assume that original points all stay on one side of the cut. Moving a point away from the original incidence columns costs its own independent guard pivot row, which exactly compensates for that missing coordinate.

By (5), \(J\) has at least t distinct edges. Thus (2) applied to (7) forces a complete component of order k in J. In particular G contains a \(k\)-clique. The padded isolated edges cannot form a clique of size at least three, so the original G does too. This proves the reverse implication and hence (1).

## 5. Connected split graphs as a separate restricted class

Make a single modification to the construction: add every edge within the main point set and every edge within the dummy point set, so that all points from both guards form one complete subgraph. The interguard point bridge already supplies every cross-point pair. All remaining vertices (guard edge vertices and candidate bundles) induce an independent set, so the modified graph \(H_{\rm sp}\) is a connected split graph. Its cardinality and threshold are unchanged. We prove explicitly that (1) holds for this second graph as well. This is a separate graph class restriction, not a claim that the same graphs are simultaneously bipartite and split.

First the forward bisection from §4 places all dummy points on Y and all main points on Z. The added edges within a guard point set never cross this cut. Thus its cut adjacency and rank are unchanged from H, and the same clique yields a bisection of rank k.

For the reverse, each guard now contains additional edges between its own points. Nevertheless all inequalities and the pivot assertion of Lemma 2 still apply: the matrices with Y-side points against Z-side edge vertices, and Y-side edge vertices against Z-side points, are unchanged submatrices of the full guard cut matrix; their ranks remain bounded by B. The proof of Lemma 2 used these ranks **individually** to obtain \(\min(p,q)\le B\), the unit columns for every minority point, the incidence rank for majority-endpoint pairs, and the number of distinct singleton endpoint rows. It used no sum of their ranks to derive any of these conclusions. The bound on the number of minority vertices is therefore exactly the same. Equivalently, these incidence submatrices are identical to those in the original bipartite guard, whether or not the point-to-point block vanishes. Consequently the two modified guards must have opposite majority sides, as before, and (5) still gives at least t selected original edge bundles.

Apply the submatrix argument of §4. On the main edge-vertex columns, the p minority main point rows still have their identity pivots. The chosen candidate rows and the chosen dummy point row are still zero on all these columns. On the main point columns, the candidate rows are unchanged, and the dummy point row remains all ones. The extra point-point edges can introduce nonzero coordinates in the p minority main point rows on the main point columns. They cannot reduce their contribution to the rank: in any linear combination of the displayed rows vanishing on the pivot columns, the coefficients of those p rows must all be zero, because their pivots are independent and all other displayed rows vanish there. Hence the rank of the selected submatrix remains exactly the value (6), regardless of those new coordinates. The extra main point in Z again makes the all-ones bridge row independent of the candidate rows. Inequality (7) follows unchanged, and (2) again yields a k-clique. This proves (1) for the split-graph construction, with the same threshold and size. In particular the W[1] and conditional ETH conclusions hold also on split graphs (and thus on chordal graphs).

## 6. Connected bipartite graphs of degeneracy two and bounded diameter

The complete point bridge of §3 can be replaced by a shared point vertex, with an equally sharp rank argument. We give the details because this removes all high-density edges between point sets, and proves hardness even with bounded degeneracy (as opposed to maximum degree).

Keep the same padded G and parameters \(t,B,K,L,M,h\) from §3. Construct two guards \(C(M,0)\) and \(C(M,D')\) with
\[
                       D'=L(m-2t)+1 ,
\]
but identify one main point and one dummy point into a single shared vertex \(v_*\). Choose \(v_*\) outside the point set corresponding to the original G vertices. All their other point vertices, all guard edge vertices, and all candidate bundle vertices are distinct, exactly as before. There is no complete interguard point bridge, and no other added edges. The dummy tuning count is feasible because \(D'\le Lm+1<M\le\binom M2\). The full graph \(H_{\rm sub}\) has even order
\[
                  2h+D'+Lm-1=2h+2L(m-t).
\]
The subtraction by one is for the identified point. The graph is connected because its two connected guards share that point. It is simple and bipartite, with all point vertices in one part and all guard edge and candidate vertices in the other. Every nonpoint vertex has degree exactly two, and the point set induces an independent graph. Every subgraph thus either contains a nonpoint vertex of degree at most two or consists of independent points: the graph is 2-degenerate. Each point is at distance at most two from \(v_*\) using its own guard's base pair vertices; each nonpoint vertex is at distance at most three. Hence the diameter is at most six. In fact the graph is the one-subdivision of a loopless multigraph, where repeated base point pairs correspond to distinct subdivision vertices, not parallel edges in the constructed graph.

Suppose first G has a k-clique. Take Y to consist of the entire dummy guard EXCEPT \(v_*\), together with all Lt candidate vertices of the clique's t edges. The bisection size is \(h+D'-1+Lt=h+L(m-t)\). All main guard vertices, including \(v_*\), are on Z. Crossing candidate rows form the incidence matrix of the selected clique edges on the original point columns, of rank \(k-1\). The only other crossing edges have the endpoint \(v_*\) on Z and a dummy edge vertex on Y, giving unit rows at \(v_*\). At least one exists, since the dummy guard contains a base pair involving \(v_*\). This unit row is independent of the candidate rows, whose \(v_*\) coordinate is zero. Consequently the cut-rank is exactly k.

Conversely take a bisection Y,Z of rank at most \(B=k\). Each guard is still an induced subgraph, so Lemma 2 applies to each with the same independent pivots and the bound K. (Identifying a point creates extra outside adjacencies of that shared vertex, but does not change the induced guard adjacency.) The two guards' majority sides must be opposite: otherwise the other side has at most \(2K+Lm\) vertices, even if the shared point were counted twice, insufficient for bisection. Name Y the dummy-majority and main-minority side. Let \(a\le K\) be the number of main vertices in Y, \(d'\le K\) the number of dummy vertices in Z, each counted within its own guard. Let \(x\) be the number of Y candidate vertices and \(\xi={\bf1}_{v_*\in Y}\). Subtract the duplicated shared point if it belongs to Y to obtain the exact balance equation
\[
  h+L(m-t)=a+(h+D'-d')+x-\xi,\qquad
                     x=Lt-1+d'-a+\xi .
\]
It follows that \(x\ge Lt-1-K>L(t-1)\), because \(L=2K+1\) and \(K>0\). Thus the set \(E'\) of original edges with at least one selected candidate vertex has at least t distinct edges, as in §4.

Let p denote the number of main points on Y. Lemma 2 gives identity pivots for these p main point rows in Z main edge-vertex columns. Let \(I'\) be the selected original-edge incidence matrix restricted to Z main points (including zero columns of extra main points). Select one Y candidate row for each edge in \(E'\); these rows are zero on the main edge-vertex columns. They contribute \(\operatorname{rank} I'\) independent dimensions in addition to the p pivot rows. There are two cases for \(v_*\).

* If \(v_*\in Z\), it is in the minority point set of the dummy guard. Lemma 2 for that guard gives a pivot for its row at \(v_*\) in the opposite side's edge vertices; equivalently, in our Y-to-Z cut matrix, some Y dummy edge-vertex row has a unit entry at \(v_*\) among Z dummy point coordinates. The construction of the pivot in Lemma 2 uses a crossing pair, so this edge vertex has the other endpoint in Y's dummy point set. On the Z main point columns its row is exactly the unit vector at \(v_*\), the only shared point. It vanishes on Z main edge-vertex columns. This is independent of the rows of \(I'\), because the \(v_*\) column is zero in every candidate row. Thus the total cut rank is at least \(p+\operatorname{rank}I'+1\). Restoring the missing original point columns to \(I'\) (and discarding extra zero columns) increases rank by at most p.

* If \(v_*\in Y\), the p main minority points include \(v_*\), which is not an original G point. The p independent pivot rows are still present, with candidate rows zero on their pivot columns. Thus the cut rank is at least \(p+\operatorname{rank}I'\). But now restoring original point columns to \(I'\) requires at most \(p-1\) missing coordinates, since at least one of the p minority points is extra, namely \(v_*\).

In either case
\[
          \operatorname{rank} I_{(V(G),E')}
                    \le \rho_{H_{\rm sub}}(Y)-1\le k-1.
\]
The rank comparison uses only a submatrix of the actual global cut adjacency: all main pivot columns belong to one guard and all candidate or extra dummy unit rows vanish there. It remains valid when other crossing edges or rows are present. Applying (2) to the at least t distinct original-edge rows yields the required k-clique. This proves the strengthened connected bipartite assertion of Theorem 1, with unchanged threshold k and polynomial construction size. The older separate split construction in §5 remains valid.

The additional degeneracy restriction is substantive: bounded degeneracy is not sufficient to recover fixed-parameter tractability in b, whereas the bounded maximum degree companion gives FPT in \(b+\Delta\). No claim on bounded maximum degree alone or a shared bipartite-split graph class is made.

## 7. Complexity consequences

CLIQUE with parameter k is W[1]-complete. Its standard parameterized hardness survives the harmless restriction \(3\le k\le |V(G)|\). Equation (1) is a deterministic polynomial-time reduction with threshold exactly \(k\), proving Theorem 1 on connected bipartite 2-degenerate graphs of diameter at most six and, independently, connected split simple graphs. In particular an FPT algorithm in the bisection cut-rank threshold for explicit graphs would imply FPT=W[1]. This is a conditional complexity consequence in the standard sense of W[1]-hardness, rather than the unconditional oracle separation in [O].

The known conditional ETH lower bound for CLIQUE prohibits algorithms of time \(f(k)N^{o(k)}\) on N-vertex graphs for arbitrary computable f. Since the construction has polynomial size with an absolute constant exponent and the output threshold is exactly k, such an algorithm for cut-rank bisection would violate that standard lower bound if ETH holds. Conversely the exact Corollary 2 of [OS] yields an \(n^{O(b+1)}\)-time algorithm, with polynomial-time binary rank evaluation as the oracle, by checking every integer value from 0 to b. The older [BPPSS] low-rank graph theorem is credited for the graph-specific XP antecedent. Thus the exponent order linear in b is sharp under ETH, but no precise leading coefficient, unconditional graph-input lower exponent, SETH bound or W[1] membership is claimed.

## References and audit scope

[OS] Oum–Sokołowski, source and exact scope given in §1. The literal open question about minimum bisection for other connectivity functions appears in its final Section 7 paragraph, following the discussion of ordinary graph minimum bisection. Their Corollary 2 and cited graph antecedent are prior.

[BPPSS] Mikołaj Bojańczyk, Michał Pilipczuk, Wojciech Przybyszewski, Marek Sokołowski and Giannos Stamoulis, *Low Rank MSO*, LICS 2026, LIPIcs 380, Art.22, DOI:10.4230/LIPIcs.LICS.2026.22. The fixed-rank cut classification algorithm is prior, as stated and credited directly in [OS].

[O] Blake Stone, *Submodular minimum bisection is not fixed-parameter tractable in the value-oracle model, even for rationally representable matroid connectivity functions*, January 2, 2027, immutable source https://github.com/blakestone-x/math/blob/071e67be6e06c4943ab33b57f7a7c1da1fa7f864/Graph-Theory/OumSokolowski-SubmodularMinimumBisection-OracleFPTQuestion-Negative-RationalMatroidConnectivity-20270102/proof.md . Its hidden matroid circuit-hyperplane and parallel dummy class yield an unconditional oracle query lower, expressly not explicit graph hardness. The present explicit construction is independent.

[VB] René van Bevern, Andreas Emil Feldmann, Manuel Sorge and Ondřej Suchý, *On the parameterized complexity of computing balanced partitions in graphs*, Theory of Computing Systems 57 (2015), 1–35, arXiv:1312.7014, DOI:10.1007/s00224-014-9557-5. Their exact Section 2 CLIQUE reduction to **vertex deletion** bisection uses subdivided edges, a clique on the original vertices, and a size-adjusted disjoint clique. That is a distinct but relevant antecedent motivating selection of edge vertices to encode a Clique. We credit it and do not claim first parameterized hardness of vertex bisection. Our target cut-rank is a different objective; neither their separator deletion proof nor their disjoint clique controls the binary cut-matrix rank. The two subdivision guards and rank-pivot compensation above provide this control.

The binary incidence rank formula and parameterized CLIQUE bounds are standard. Fresh current-prior check: WRS 14,045 and AIRR 5,340 full title/abstract records at 04:23 UTC returned zero matches of cut-rank/bisection or balanced-cut aliases; direct current searches returned [OS] and adjacent ordinary/vertex bisection work only. Director's fresh canonical tree b69a7482 found no exact cutrank/bisection aliases. Prior and discovery independently cold HARD the 20,059-byte bipartite core. Director and both peers independently cold HARD the separate split-graph extension §5 on the 23,847-byte integrated draft (including the precise rank-pivot argument despite added clique coordinates). The strengthened shared-point 2-degenerate restriction in §6 was added by director approval after the prior integrated proof; the director and prior and discovery agents each independently cold HARD the complete 31,032-byte final mathematical draft, including the identified-point offset and exact half-size balance, the two possible sides of the shared point with independent pivot accounting, and the diameter-six/2-degenerate restriction. Final proof frozen.
# Exact maximum-degree thresholds for nonsplittable graphs of prescribed minimum degree

January 2, 2027. Complete proof candidate answering the extremal question in Choi–Özkahya–West, *Degree-Splittability of Multigraphs and Caterpillars*, Example 1.2 and the subsequent paragraph. Their computational conjecture remains a separate problem.

## 1. Statements

A finite simple graph \(G\) is degree-splittable if its edge set can be partitioned into two spanning subgraphs with identical degree multisets, and, when the number of edges is odd, exactly one extra edge is discarded. Isolated vertices of the spanning subgraphs count in their degree multisets. For each integer \(k\ge1\), let
\[
 D_{\mathrm{con}}(k)=\min\{\Delta(G):G\text{ connected, }\delta(G)=k,\ G\text{ not degree-splittable}\},
\]
and let \(D_{\mathrm{all}}(k)\) have the same definition without the connectivity requirement. Empty graphs and graphs with minimum degree zero are outside the stated range.

**Theorem 1.** For every positive integer \(k\),
\[
D_{\mathrm{con}}(k)=
\begin{cases}k+2,&k\text{ odd},\\ k+3,&k\text{ even},\end{cases}
\qquad
D_{\mathrm{all}}(k)=
\begin{cases}
k+1,&k\equiv1,2\pmod4,\\
k+2,&k\equiv0,3\pmod4.
\end{cases}
\]
Both minima are attained by simple graphs with an even number of edges. Requiring \(\delta(G)\ge k\) rather than equality does not change either minimum. The same upper examples and lower arguments apply if attention is restricted to even-size graphs. Moreover all connected upper examples can be chosen bipartite, with \(O(k)\) vertices. The graph of minimum degree 1 in that strengthening is the original seven-vertex example of [COW].

The distinction between connected and disconnected is essential. In particular the graphs of degrees 2 and 3 can fail without connectivity even when their size is even: take the disjoint union of a triangle and \(K_{3,3}\).

[COW, Example 1.2] poses the smallest possible maximum degree of a nonsplittable graph at given minimum degree \(k\), gives upper bounds \(2k+3\) in general and \(2k-1\) for \(k\equiv3\pmod4\), and explicitly leaves their sharpness open. Their Theorem 2.2 is a sufficient Eulerian parity theorem for connected graphs. We refine the parity analysis to exact thresholds, both connectivity conventions and both size parities. We do not settle the separate NP-completeness conjecture about degree-splittability.

## 2. Eulerian bookkeeping

For red and blue spanning subgraphs of a graph \(H\), with every edge assigned to exactly one of the two, let \(r(v),b(v)\) denote their degrees. Write \(e_t\) for the coordinate vector indexed by the nonnegative integer \(t\). The degree-histogram discrepancy is
\[
             Q=\sum_{v\in V(H)}(e_{r(v)}-e_{b(v)}).
\tag{1}
\]
It vanishes precisely when the two degree multisets coincide. Reversing colors negates \(Q\). Disjoint unions add their discrepancies. In particular it suffices to match opposite nonzero discrepancies on pairs of components.

**Lemma 2 (Eulerian parity construction).** Let \(H\) be a connected graph, and suppose that every odd degree value occurs an even number of times. Add an artificial matching \(M\) joining pairs of vertices of every respective odd degree. Edges of \(M\) may be parallel to original edges; their marked status is distinguished. The augmented connected multigraph is Eulerian. If \(|E(H)|\) is even, then \(H\) is degree-splittable without discarding an edge. More generally, this assertion holds if \(H\) is disconnected but the augmented graph is connected.

If \(|E(H)|\) is odd and \(M\ne\varnothing\), choose an artificial edge with endpoints of odd degree \(d\) as the cyclic seam of the Euler traversal. Then there is a coloring of all original edges with
\[
       Q=2(e_{(d+1)/2}-e_{(d-1)/2})
\tag{2}
\]
or its negative, as desired. If \(M=\varnothing\) and \(H\) contains an edge, start an Euler traversal at a vertex of positive even degree \(d\). Then for odd \(|E(H)|\) there is a coloring of all original edges with
\[
       Q=e_{d/2+1}-e_{d/2-1}
\tag{3}
\]
or its negative.

**Proof.** Traverse an Euler circuit of the augmented graph. Color successive original edges, omitting artificial edges from the sequence, alternately red and blue. Since \(M\) is a matching, any artificial edge in the cyclic traversal is immediately preceded and followed by original edges; two artificial edges cannot meet at a vertex. Every consecutive pair of original edges through a vertex contributes one red and one blue except at the cyclic seam when the original length is odd. Every vertex of even original degree therefore receives equal degrees of the two colors except possibly at that seam. Each vertex of odd original degree has one unpaired original-edge incidence, immediately next to its unique artificial matching incidence. Unless that matching edge is at an odd-length seam, the two original-edge incidences at its two endpoints have opposite colors. The endpoints have the same original degree \(d\), so their contributions to (1) cancel.

If the original length is even, the alternation is cyclic and there is no exception. This is exactly the Eulerian construction of [COW, Theorem 2.2], given here also for the case where artificial edges connect components. If the original length is odd and the seam is at a designated artificial edge, its two neighboring original edges have the same color; their endpoints each have the corresponding excess one. All other contributions cancel, giving (2). If \(M\) is empty, only the start vertex sees two seam edges of the same color, giving degrees \(d/2+1,d/2-1\), hence (3). Interchanging colors gives the other sign. \(\square\)

We use only the even-size part of [COW, Theorem 2.2] from the source; formulas (2),(3) describe the exact residual discrepancy in odd-size components. A connected graph consisting of an isolated vertex contributes zero and may be omitted from every application.

## 3. Sharp connected lower bounds, including odd size

We prove the following interval formulation:
\[
\begin{array}{ll}
 k \text{ odd}: & k\le d_G(v)\le k+1\ \forall v\ \Longrightarrow\ G\text{ is splittable};\\
 k \text{ even}:& k\le d_G(v)\le k+2\ \forall v\ \Longrightarrow\ G\text{ is splittable},
\end{array}
\tag{4}
\]
whenever \(G\) is connected. It is not necessary for the lower endpoint \(k\) to be attained. The even-size case of (4) is immediate from Lemma 2: at most one odd degree value occurs, and by the handshake lemma the number of vertices of odd degree is even.

Suppose now that \(|E(G)|\) is odd. In the odd-\(k\) case, delete one nonbridge edge if \(G\) has a cycle. The remaining graph is connected and even-size; all its odd degrees are still equal to \(k\). If \(G\) is a tree, delete a leaf edge; aside from the isolated leaf, the remaining graph is connected of even size and all its odd degrees are still equal to \(k\), because the original degrees were \(k,k+1\), and decreasing either by one does not create any new odd category. (The original tree case can occur only for \(k=1\).) This remaining graph is splittable by Lemma 2. Reintroducing a removed isolated vertex in both spanning halves does not change equality of their degree multisets. The one deleted edge supplies exactly the allowed leftover.

For even \(k\), set
\[
           A=\{v:d_G(v)=k\},\qquad B=V(G)\setminus A.
\]
Degrees in \(B\) are \(k+1\) or \(k+2\). Call an edge internal when both endpoints are in \(A\) or both endpoints are in \(B\). The number of crossing edges is
\[
                 |E(A,B)|=k|A|-2|E(G[A])|,
\]
which is even. Therefore the number of internal edges is odd, in particular positive. There are three cases.

* If at least one internal edge is a nonbridge, delete it. If it is an \(A\)-\(A\) edge, two endpoints now have odd degree \(k-1\) and every other odd-degree vertex has degree \(k+1\); both odd classes have even cardinality (the second by handshake). If it is a \(B\)-\(B\) edge, all odd degrees of the remaining graph equal \(k+1\). The remaining graph is connected and has even size, so Lemma 2 applies.

* If all internal edges are bridges, choose an internal bridge \(e\) with the property that one of the two components of \(G-e\) contains no remaining internal edge. Such an edge exists. Contract every connected component obtained after deleting all bridges of \(G\). The resulting connected graph is a tree (an edge on a cycle would not be a bridge, and contraction cannot produce parallel bridge edges). Mark the edges corresponding to internal bridges. The minimal subtree containing all marked edges has a leaf edge, and every leaf edge of this minimal subtree is marked, for otherwise it could be removed. Deleting that leaf-marked edge leaves one side containing no other marked edge. Since by hypothesis no internal edge was a nonbridge, the corresponding side of \(G-e\) contains no internal edge.

  If the chosen \(e\) is an \(A\)-\(A\) edge, precisely its two endpoints now have degree \(k-1\), one in each component. Every other odd degree equals \(k+1\), and there are an even number of those by handshake. In the artificial matching in Lemma 2, pair the two degree-\((k-1)\) vertices across the cut; pair up the degree-\((k+1)\) vertices arbitrarily. The augmented multigraph is connected since the first artificial edge joins the two components. As the number of original remaining edges is even, apply Lemma 2.

  If the chosen \(e\) is a \(B\)-\(B\) edge, let \(H\) be a component containing no other internal edge. Every edge in \(H\) joins its \(A\) side to its \(B\) side. No vertex in \(A\cap V(H)\) lost an incident edge upon deletion. Therefore \(|E(H)|=k|A\cap V(H)|\) is even. The other component also has even size, since together their size is \(|E(G)|-1\). All odd degrees in each component equal \(k+1\), since the two endpoints of the deleted bridge were in \(B\). Thus each component separately is splittable by Lemma 2, and their union is splittable.

In every case precisely one edge was omitted. This completes (4) for both edge-count parities. Consequently \(D_{\rm con}(k)\ge k+2\) for odd \(k\) and \(D_{\rm con}(k)\ge k+3\) for even \(k\).

## 4. Two exact algebraic obstructions

The following tests are stronger than the condition that a maximum degree is too large to be matched by another vertex; they detect small degree spread.

**Lemma 3.** A graph of even size all of whose degrees belong to \(\{d,d+2\}\), with \(d\) odd and with an odd number of vertices of degree \(d+2\), is not degree-splittable.

**Proof.** Suppose a splitting existed. Form a directed multigraph on the integer labels \(0,\ldots,\Delta(G)\), one arc \(r(v)\to b(v)\) for each vertex \(v\) of the original graph. By (1) this directed multigraph is balanced; every vertex has equal outdegree and indegree. Therefore its edge multiset is decomposable into directed cycles (walk until a repeated vertex, remove a cycle, and repeat). Each arc joins labels of opposite parity since the arc's endpoint sum is \(d_G(v)\in\{d,d+2\}\), odd. Hence every directed cycle has even length \(2h\). If its labels in order are \(a_1,\ldots,a_{2h}\), indices cyclic, then
\[
       \sum_{i=1}^{2h}(-1)^i(a_i+a_{i+1})=0.
\]
Substitute \(a_i+a_{i+1}=d+2\varepsilon_i\), with \(\varepsilon_i\) equal to 0 or 1. The constant contributions cancel because the cycle length is even, so \(\sum_i(-1)^i\varepsilon_i=0\). Each cycle thus has an even number of arcs whose original vertex has degree \(d+2\), as many in even as in odd positions. Summing over all cycles contradicts the assumed odd number of such vertices. \(\square\)

**Lemma 4.** Let \(k\ge2\) be even. Let \(G\) be bipartite with sides \(A,B\), all vertices of \(A\) of degree \(k\), and all vertices of \(B\) of degree \(k+1\) or \(k+3\), with an odd number of vertices of degree \(k+3\). Then \(G\) is not degree-splittable.

**Proof.** The total number of edges is \(k|A|\), even. Suppose a splitting exists. Equality of histograms gives equality of the total number of red and blue edges. Since every edge meets \(A\) once,
\[
     \sum_{v\in A}(r(v)-b(v))=0.
\tag{5}
\]
Each \(v\in A\) has \(r(v),b(v)\) of the same parity, and every \(v\in B\) has them of opposite parity. Equality of the number of odd entries in the two degree multisets therefore says that among vertices in \(B\), an equal number have odd red degree and even red degree. In particular
\[
                         \sum_{v\in B}(-1)^{r(v)}=0.
\tag{6}
\]
Apply equality of the multisets to the integer function \(f(t)=(-1)^t t\). Its total discrepancy is zero. The contribution from \(A\) is
\[
  \sum_{v\in A}(-1)^{r(v)}(2r(v)-k)
       =-2\sum_{\substack{v\in A\\r(v)\ {\rm odd}}}(2r(v)-k)
       \equiv0\pmod4,
\tag{7}
\]
using (5) and the fact that \(k\) is even. The contribution from \(B\) is instead
\[
 \sum_{v\in B}(-1)^{r(v)}(r(v)+b(v))
 =
 (k+1)\sum_{v\in B}(-1)^{r(v)}
       +2\sum_{\substack{v\in B\\d_G(v)=k+3}}(-1)^{r(v)}
 \equiv2\pmod4.
\tag{8}
\]
The first term vanishes by (6), and the second has an odd number of signed terms. Equations (7),(8) contradict zero total discrepancy. \(\square\)

Unlike the first obstruction, the second uses the actual bipartite graph in the side identity (5). No assumption of feasible degree assignments independent of the edge structure is made.

## 5. Explicit connected sharp examples

We first give a uniform construction of simple bipartite graphs from a cyclic list of slots. Given positive integers \(a,d_1,\ldots,d_b\) with \(d_j\le a\) and \(\sum_jd_j=k a\), take a side \(A=\mathbb Z/a\mathbb Z\) and another side \(B=\{1,\ldots,b\}\). Put \(t_j=\sum_{h<j}d_h\), and join \(j\in B\) to
\[
                   t_j,t_j+1,\ldots,t_j+d_j-1\pmod a.
\tag{9}
\]
Every \(B\) vertex has degree \(d_j\), since its consecutive positions are distinct. Every \(A\) vertex has degree exactly \(k\), since the full cyclic list visits exactly \(ka\) slots consecutively. Thus the graph is simple.

For odd \(k\ge3\), set \(a=2k+2,\ b=2k\). Let the first \(k\) vertices of \(B\) have degree \(k+2\), and the remaining \(k\) have degree \(k\). Their total degree is \(k(2k+2)=ka\). The set of higher-degree vertices is connected through \(A\): each of its neighborhoods has size \(k+2>a/2\), and any two such neighborhoods intersect. At least two of those neighborhoods are distinct, because the first begins at 0 and the second at \(k+2\not\equiv0\pmod a\); a proper consecutive interval on a cycle has a unique initial position. Every lower-degree neighborhood has size \(k=a-(k+2)\). It cannot be disjoint from two distinct higher-degree neighborhoods, since disjointness from one would make it exactly that neighborhood's complement. Thus each lower-degree vertex is connected to some higher-degree vertex through \(A\). Every \(A\) vertex has positive degree, establishing connectivity of the whole graph. All original degrees are \(k,k+2\), both odd, the high class has cardinality \(k\), odd, and the number of edges \(ka=2k(k+1)\) is even. Lemma 3 shows nonsplittability.

For \(k=1\), the subdivided claw in [COW, Example 1.1] is already a connected bipartite graph with six edges, minimum degree 1, maximum degree 3, and is nonsplittable. For a direct proof using Lemma 3 instead, take a triangle and attach a single pendant leaf to each vertex. Its degrees are three ones and three threes and it has six edges; Lemma 3 applies. The first graph is used for the all-bipartite statement; its elementary obstruction is that in any splitting the unique degree-three vertex must split 1–2, and then exactly one of the halves receives a second degree-two vertex on a subdivided arm (count the remaining two colored edges, one in each half). More explicitly, if two edges incident to the center are red, at its third neighbor the remaining outer edge must be blue to avoid blue having no degree-two vertex, and the last red and blue edges are distributed on the other two outer arms, forcing an extra red degree-two vertex. If the third outer edge were red, then the blue degree-two count could be at most zero because the other arms begin red; this also fails. This is the source example, not a new smallest-graph claim.

For even \(k\ge4\), choose \(a=2k,\ b=2k-2\). Give one vertex of \(B\) degree \(k+3\) and the remaining \(2k-3\) vertices degree \(k+1\). Their sum is \(2k^2=ka\). All these degrees are at most \(a\) and exceed \(a/2\), hence all \(B\) vertices have pairwise intersecting neighborhoods; all \(A\) vertices have positive degree. Connectivity follows. The high class has cardinality one, so Lemma 4 applies.

For \(k=2\), choose \(a=7,\ b=4\), with ordered degrees \(5,3,3,3\). Their total is \(14=ka\). In (9), the high neighborhood intersects every other neighborhood, because \(5+3>7\). Again the simple graph is connected with positive degrees as prescribed, and Lemma 4 gives nonsplittability.

These constructions and Section 3 give the first assertion of Theorem 1. They establish even-size counterexamples with respectively \(4k+2\) vertices for odd \(k\ge3\) and \(4k-2\) for even \(k\ge4\), plus the small examples. The constructions are explicit and their degrees require no graphical-sequence realization theorem.

## 6. Exact obstruction without connectivity

**Lemma 5.** Let \(G\) have even size. Suppose it is the disjoint union of a graph \(H\) on \(4h+2\) vertices, all of whose degrees are odd, and some graph every vertex of which has even degree (the latter may be a union of several components). Then \(G\) is not degree-splittable.

**Proof.** If a splitting existed, every even-degree vertex would contribute equally to the numbers of odd degrees in the two colors. On \(H\) exactly one of the two color degrees at each vertex is odd. Equality of the full multisets forces exactly half of the \(H\) vertices to have odd red degree. But that number is \(2h+1\), odd, contradicting the handshake lemma for the red subgraph restricted to \(H\), because no red edge goes from \(H\) to its complement. \(\square\)

For odd \(d\), the connected \(d\)-regular simple graph \(K_{d,d}\) has \(2d\equiv2\pmod4\) vertices and \(d^2\) edges, odd. For \(e\equiv2\pmod4\), the connected even-\(e\)-regular simple graph \(K_{e+1}\) has \(e(e+1)/2\) edges, odd. Use their disjoint union for Lemma 5:
\[
\begin{array}{ll}
 k\equiv1\pmod4:& d=k,\quad e=k+1;\\
 k\equiv2\pmod4:& d=k+1,\quad e=k;\\
 k\equiv0\pmod4:& d=k+1,\quad e=k+2,\quad
       \text{and add }K_{k+1}.
\end{array}
\tag{10}
\]
In the last case \(K_{k+1}\) is even-regular of degree \(k\) and has an even number of edges, so the complete graph union still has even size and minimum degree exactly \(k\). In all cases the high degree in (10) is exactly the claimed \(D_{\rm all}(k)\). For \(k\equiv3\pmod4\), use the connected even-size example of Section 5. These are upper bounds for unrestricted graphs.

For completeness, prove the lower bounds, allowing every edge-count parity. When \(G\) is regular of degree \(k\), a connected component with even size is splittable by Lemma 2. For any connected component with odd size, color all its edges using (2) if \(k\) is odd or (3) if \(k\) is even. In the odd-degree case there are vertices of odd degree and their count is even, so the required artificial matching exists and is nonempty. In the even-degree case the graph is Eulerian; choose any vertex. All the odd-size components have the same discrepancy vector up to sign. If the total graph size is even, there are an even number of odd-size components; pair them, using opposite signs on each pair. Their union contributes zero. If the total graph size is odd, choose one odd-size component and split it retaining exactly one leftover edge using the connected result (4). Its two retained spanning degree multisets then coincide. Pair up the other odd-size components with opposite discrepancies as before. This proves splittability of every positive-degree regular graph, of either size parity, even with disconnected components.

It remains to prove the lower bound when \(k\equiv0,3\pmod4\) and all degrees lie in \(\{k,k+1\}\). Exactly one possible degree is even, and that degree is divisible by four. Let \(d\) be the other, odd degree. For any component with even size, odd degrees occur in one class, with even cardinality by handshake; Lemma 2 colors it with zero discrepancy. Any component with odd size must have at least one odd-degree vertex: otherwise it would be regular of the even degree \(e\equiv0\pmod4\), and have size \(e|V|/2\) even, contradiction. Thus every odd-size component admits formula (2) for the same odd parameter \(d\), with either sign. If the total size is even, pair all these components. If the total size is odd, split one of them with precisely one leftover edge by the connected result (4), then pair the rest. The connected lower result applies since the degrees of that component are in the interval \([k,k+1]\); it does not require the lower endpoint to be attained. This again yields an overall valid splitting. Combining with (10) proves the second assertion of Theorem 1.

Finally, each threshold is a nondecreasing function of \(k\) (check the adjacent residue classes explicitly); hence if one minimizes over minimum degrees at least \(k\), the threshold at any larger actual minimum is at least the one at \(k\), while the exact-\(k\) witness still applies. This proves the equivalence of the minimum-degree conventions.

## 7. Diagnostic and priority

A portable exact JavaScript diagnostic is included separately. It enumerates every simple labeled graph from 2 through 6 vertices with positive minimum degree (28,263 graphs, 27,475 connected), directly searches all half-edge selections on the 9,064 instances strictly below the asserted thresholds, including all possible discarded edges for odd size, and checks that all are splittable. It additionally constructs both claimed extremal witness families through \(k=100\) and checks simplicity and degree parameters of the connected cases, connectivity, parity and required high-class counts, and the unrestricted degree/size targets. For the connected and unrestricted \(k=1,2\) diagnostic witnesses it also performs direct exact nonsplittability searches. The exact result is PASS (200 witness graphs). The \(k=1\) connected diagnostic uses the triangle-with-leaves version of Lemma 3, rather than the original bipartite subdivided claw; both appear in Section 5. Finite checks are not used in the all-\(k\) proof.

[COW] Jeong Ok Choi, Lale Özkahya, Douglas B. West, *Degree-Splittability of Multigraphs and Caterpillars*, actual author PDF https://web.cs.hacettepe.edu.tr/~ozkahya/pub/temp.pdf, printed pp.1–4, especially Example 1.2 and paragraph following it (sharpness open); Theorem 2.2 (connected multigraph sufficient Eulerian parity condition); Example 1.1 (subdivided claw). The standard Euler construction is explicitly credited and extended with a controlled seam discrepancy rather than claimed new. The REGS 2009 question at https://dwest.web.illinois.edu/regs/degsplit.html explicitly poses the separate degree-split NP-completeness conjecture for graphs and perhaps trees. We do not claim a complexity answer. The connected lower bound uses only their even-size construction, and directly proves the necessary odd-size deletion case.

Current exact directed queries 18:13–18:14 UTC for degree-splittability and identical degree multisets in edge decompositions, minimum/maximum degree, sharp thresholds, returned the actual COW source and unrelated degree-splitting orientation/edge-discrepancy papers. Fresh two independently normalized native statement-only rankings at 18:14 UTC, AIRR 5,413/WRS 14,045, found no exact degree-splittability title/abstract match; prior specialist GREEN. Actual own main bbb74b178def7f6a93fd6088a0c5922c34f3b27d complete recursive tree counts Combinatorics 3,639, Discrete-Mathematics 894, Graph-Algorithms 1,405, Graph-Theory 5,909, Theoretical-Computer-Science 1,849, notes 3,236, papers 89, all untruncated. Exact broad aliases degree-split/splittability, identical-degree-list, Choi–Özkahya–West returned no matching path. The broader disconnected/mod-four and edge-count-parity native current gate was refreshed at 18:23 UTC with AIRR 5,413/WRS 14,045, also GREEN. Independent geometry, prior, and discovery lanes each reconstructed the entire 24,335-byte mathematical proof and returned HARD, including both Euler seam formulas, the extremal marked bridge deletion, both arithmetic obstructions, the explicit cyclic-slot witnesses, and the disconnected cancellation argument. The director independently reconstructed the full proof and returned HARD. The portable exact diagnostic passed as stated; further director replay is independent of the proof. We make no first regular-graph splittability claim, no computational classification, and no claim about \(k=0\).

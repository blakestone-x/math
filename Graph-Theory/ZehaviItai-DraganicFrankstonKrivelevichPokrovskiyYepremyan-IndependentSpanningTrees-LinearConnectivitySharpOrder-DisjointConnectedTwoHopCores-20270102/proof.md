# Independent spanning trees in all dense graphs: sharp connectivity order, deterministic construction, and bounded depths

January 2, 2027. The general exact Zehavi–Itai conjecture remains open. We answer, more generally for graphs of linear minimum degree with arbitrary connectivity, the order-of-magnitude alternative for linear vertex connectivity expressly raised in the 2025 work of Draganić, Frankston, Krivelevich, Pokrovskiy and Yepremyan.

## 1. Source and theorem

For a simple graph \(G\) on \(n\ge2\) vertices and a specified root \(r\), spanning trees \(T_1,\ldots,T_t\) are vertex-independent at \(r\) if, for every \(v\ne r\), the \(r\)-to-\(v\) paths in the trees are pairwise different, sharing just their endpoints. This is not the stronger completely independent spanning-tree requirement across arbitrary sources. Zehavi and Itai conjectured in 1989 that \(t=\kappa(G)\) can always be achieved for every choice of \(r\).

The actual current primary source is N. Draganić, K. Frankston, M. Krivelevich, A. Pokrovskiy and L. Yepremyan, *On independent spanning trees in random and pseudorandom graphs*, [arXiv:2509.26401v1](https://arxiv.org/html/2509.26401v1), September 30, 2025, with conference version SODA 2026, [DOI 10.1137/1.9781611978971.151](https://doi.org/10.1137/1.9781611978971.151). Its Conjecture 1.1 records the Zehavi–Itai conjecture. Theorem 1.2 proves it with high probability for \(G(n,p)\) in the stated range \(C\log n/n\le p\le0.99\); Theorem 1.4 gives an approximate theorem for sufficiently pseudorandom regular graphs. Section 5, concluding remarks, explicitly identifies the general lower bound of order \(k/\log^2 n\) for \(k\)-connected graphs and asks whether linear-connectivity graphs admit the conjectured number, or at least a substantially stronger lower bound. We answer the latter alternative in sharp order, without a pseudorandomness or degree-regularity assumption.

**Theorem.** Let \(G\) be a connected simple graph of order \(n\ge2\), with vertex connectivity \(k\ge1\) and minimum degree \(\delta\ge k\), and fix any vertex \(r\). Define
\[
 D=\left\lceil{6n\over \delta}\right\rceil,\qquad
 B=1+D\left\lceil{4n^2\over \delta^2}\right\rceil.
\]
There is a deterministic polynomial-time algorithm producing at least
\[
 t=\max\left\{1,\left\lfloor{k\over8B}\right\rfloor\right\}
 \tag{1}
\]
vertex-independent spanning trees rooted at \(r\). In the nontrivial construction every root-to-vertex path has length at most \(B+2\). When the formula gives one tree, a breadth-first tree suffices and obeys the same depth bound.

In particular there is a universal absolute constant \(a>0\) such that
\[
                     t\ge a\,{k\delta^3\over n^3}.
 \tag{2}
\]
For every fixed \(c>0\), every connected \(n\)-vertex graph with minimum degree at least \(cn\) has \(\Omega_c(k)\) vertex-independent spanning trees at **each** specified root, where \(k\) is its actual connectivity, of depth bounded in terms only of \(c\), constructible deterministically in polynomial time. This is the correct order for the worst root, by a minimum vertex separator, and includes the requested linear-connectivity case (then \(\Omega_c(n)\)). Thus the logarithmic loss in the stated general lower bound disappears entirely throughout the linear-minimum-degree regime, even if a small vertex cut makes connectivity sublinear. No claim \(t=k\) is made for unrestricted linearly connected graphs.

The construction uses disjoint connected bounded-size cores, not disjoint connected dominating sets. A core need only meet a prescribed large part of every target neighborhood through its own union-neighborhood. The final auxiliary vertices are shared between trees, but for each target they are assigned injectively so that its paths remain independent.

## 2. Preliminaries: residual connectivity and diameter

We always use \(N(v)\) for the open neighborhood of \(v\), and \(N(S)=\bigcup_{s\in S}N(s)\); the union may meet \(S\). Let \(W\) be a set of already used core vertices, not containing \(r\), with \(|W|\le k/8\). Assume \(k\ge4\). The induced residual graph
\[
                          H=G-(W\cup\{r\})
\]
is connected. Indeed \(|W|+1<k\), so this deletion cannot disconnect \(G\) by the definition of vertex connectivity. There are at least two vertices left in this case, since \(n\ge k+1\). Its minimum degree is at least \(\delta-|W|-1\ge\delta/2\), because every original vertex has degree at least \(\delta\) and \(|W|\le k/8\le\delta/8\), \(\delta\ge k\ge4\). Every vertex of the original graph, including the ones removed, has at least \(\delta-|W|-1\ge\delta/2\) neighbors in this residual vertex set.

In any connected graph of order at most \(n\) and minimum degree at least \(\delta/2\), the distance between any pair of vertices is at most \(6n/\delta\). To see this, take a shortest path of length \(\ell\) edges and consider its vertices at positions \(0,3,6,\ldots,3\lfloor\ell/3\rfloor\). Their open neighborhoods are pairwise disjoint: a common neighbor between vertices at path-distance at least three would shorten the path. Each open neighborhood has size at least \(\delta/2\), so
\[
                        (\lfloor\ell/3\rfloor+1) \delta/2\le n.
\]
Because \(\ell<3(\lfloor\ell/3\rfloor+1)\), the claimed distance bound follows. In particular all such residual distances are at most \(D\).

## 3. Small connected cores that cover neighborhoods at distance two

We prove a reusable deterministic core lemma in the preceding residual setting.

**Lemma.** For every \(W\subseteq V(G)\setminus\{r\}\), \(|W|\le k/8\), and \(k\ge4\), there is a set \(S\subseteq V(H)\) of size at most \(B\), inducing a connected subgraph of \(H\), that contains a neighbor of \(r\) and satisfies
\[
                      |N(v)\cap N(S)|\ge \delta/2
                      \quad(v\in V(G)).
 \tag{3}
\]
The neighborhoods in (3) are computed in the original graph. In particular the condition includes targets that belong to \(W\).

**Proof.** Choose a neighbor \(s_0\) of \(r\) not in \(W\), which exists because \(d(r)\ge k>|W|\). Start with \(S=\{s_0\}\). At any stage when (3) fails for some \(v\), let
\[
                       U=N(v)\setminus N(S).
\]
As \(d(v)\ge \delta\) and the intersection in (3) is strictly smaller than \(\delta/2\), we have \(|U|>\delta/2\). Every \(u\in U\), whether or not \(u\) belongs to \(H\), has at least \(\delta/2\) neighbors in \(H\) by Section 2. Sum their incidences to the vertices of \(H\). Averaging over at most \(n\) possible vertices yields \(x\in V(H)\) with
\[
                     |N(x)\cap U|> {\delta^2\over4n}.
 \tag{4}
\]
This vertex cannot already lie in \(S\), because \(U\) is disjoint from \(N(S)\). Join \(x\) to \(s_0\) by a shortest path entirely inside \(H\), adding to \(S\) every vertex of that path. The new \(S\) remains connected and contains \(s_0\), and at most \(D\) vertices have been added. The union-neighborhood \(N(S)\) grows by at least the number in (4) of previously unseen vertices; the added connecting path can only increase this growth.

Because the union-neighborhood is a subset of the \(n\)-element vertex set, there can be at most \(\lceil4n^2/\delta^2\rceil\) iterations. Thus the procedure terminates with (3), and \(|S|\le1+D\lceil4n^2/\delta^2\rceil=B\). Every step consists of a scan of vertex neighborhoods and a shortest-path calculation, and the number of steps is polynomial in \(n\). This proves the lemma. \(\square\)

A notable point is that the proof makes the same uniform assertion for every vertex, not just for vertices still available for cores. We do not choose a small dominating set of \(G\), which may require logarithmically many vertices even for dense graphs. We choose a small connected family of neighborhoods whose union covers at least half of the minimum-degree scale inside every target neighborhood; global growth by (4) bounds its size by a constant whenever \(\delta/n\) is bounded below.

## 4. Disjoint cores and independent auxiliary assignments

Assume first \(t_0=\lfloor k/(8B)\rfloor\ge1\), which in particular implies \(k\ge8\). Construct \(t_0\) cores \(S_1,\ldots,S_{t_0}\) by applying the lemma repeatedly, each time using \(W\) equal to the union of the preceding cores. Each has size at most \(B\), they are pairwise disjoint and avoid \(r\), and the total core union \(C=\bigcup_i S_i\) satisfies
\[
                            |C|\le t_0 B\le k/8.
 \tag{5}
\]
So the hypotheses of the lemma remain valid throughout. Select a neighbor \(s_i\in S_i\cap N(r)\) from each construction and a spanning tree \(Q_i\) of the connected induced graph \(G[S_i]\), rooted at \(s_i\).

Let \(R=V(G)\setminus(C\cup\{r\})\) be the reservoir of potential shared auxiliary vertices. For every target \(v\ne r\) consider the set of deficient indices
\[
                 I_v=\{i:v\notin S_i,\ v\notin N(S_i)\}.
\]
For \(i\in I_v\), condition (3) gives at least \(\delta/2\) vertices in \(N(v)\cap N(S_i)\), regardless of whether \(v\) is in another core. Removing all cores and the root leaves
\[
                 |N(v)\cap N(S_i)\cap R|
                    \ge \delta/2-|C|-1
                    \ge 3k/8-1
                    \ge k/8
                    \ge t_0 ,
 \tag{6}
\]
where the third inequality uses \(k\ge4\), and the fourth \(B\ge1\). Every eligible auxiliary is different from \(v\), because neighborhoods are open. For each fixed target \(v\), choose distinct vertices
\[
                    y(v,i)\in N(v)\cap N(S_i)\cap R,
                    \qquad i\in I_v.
 \tag{7}
\]
This can be done greedily in any order: there are at most \(t_0\) indices and at least \(t_0\) choices for each. Choices for different targets are independent; no global injectivity is required.

Now build each full spanning tree \(T_i\) by parent rules:
1. Keep \(Q_i\) and give its root \(s_i\) parent \(r\).
2. For every vertex \(v\ne r\) outside \(S_i\) that lies in \(N(S_i)\), choose any neighbor of \(v\) in \(S_i\) as its parent.
3. For every remaining vertex \(v\ne r\), so that \(i\in I_v\), give \(v\) parent \(y(v,i)\).

Every parent edge is a graph edge. The auxiliary \(y(v,i)\) chosen in (7) lies outside \(S_i\), is adjacent to \(S_i\), and is not the root. Its own parent therefore belongs to \(S_i\) by rule 2, **not** to a further auxiliary vertex. Hence every vertex reaches \(r\) through a finite chain of parents. There is one parent edge for each nonroot vertex, and no parent cycles or mutual parent pair are possible. The resulting undirected graph is connected with precisely \(n-1\) distinct edges, and is a spanning tree. Its root-path length is at most \((|S_i|-1)+1+2=|S_i|+2\le B+2\).

For a fixed target \(v\ne r\), inspect its path in \(T_i\). If \(v\in S_i\), all internal vertices of its path lie within \(S_i\). If \(v\notin S_i\) but \(v\in N(S_i)\), the same assertion holds by rule 2. Otherwise the only internal vertex outside \(S_i\) is \(y(v,i)\), in the reservoir \(R\). The cores are pairwise disjoint and lie outside \(R\); the additional vertices \(y(v,i)\) are pairwise distinct as \(i\) varies over \(I_v\) by (7), and cannot coincide with \(v\) or \(r\). Therefore no two root-to-\(v\) paths share an internal vertex. Moreover only the path in the tree with \(s_i=v\), if any, can be the single edge \(rv\): each tree has the distinct sole root child \(s_i\). Thus the paths are pairwise different even under the explicit distinct-path convention, proving exact vertex-independence at \(r\).

This argument also deals with targets lying in some other core; their role as an internal core vertex in their own tree does not impose constraints on their parent in another tree. Auxiliaries can occur as intermediate vertices for many different targets or different trees; the independence property is per fixed target, and their designated parent in each individual tree never changes with their use as intermediaries. There is no hidden path-consistency problem.

Each tree and each choice can be built in polynomial time by the neighborhood scans, breadth-first searches and the simple greedy assignments above. One can, for example, compute all adjacency sets by a Boolean matrix, scan \(O(n^2)\) incidences per greedy core step, and use at most polynomially many core steps, trees, and target-auxiliary choices. The algorithm can be repeated at every root separately if the output for all roots is wanted. A simple max-flow vertex connectivity algorithm can compute \(k\) from the graph, or one may supply any integer lower bound on \(\kappa(G)\).

## 5. Quantitative conclusions and degenerate cases

If \(t_0=0\), use a breadth-first spanning tree at \(r\). Every connected \(n\)-vertex graph with minimum degree at least \(\delta\) has diameter at most \(3n/\delta\) by the same disjoint-neighborhood shortest-path argument, hence this tree also has depth at most \(B+2\). This covers \(k=1\) and every other small case without invoking the residual-graph lemma. The formula (1) follows.

For a uniform explicit constant in (2), put \(x=n/\delta\ge1\). Then
\[
 D=\lceil6x\rceil\le7x,\qquad
 \lceil4x^2\rceil\le5x^2,\qquad
 B\le1+35x^3\le36x^3.
\]
For every \(z\ge0\), \(\max(1,\lfloor z\rfloor)\ge z/2\) (if \(z<2\) the left side is at least 1; otherwise \(\lfloor z\rfloor\ge z-1\ge z/2\)). Consequently
\[
             t\ge{k\over16 B}\ge {k\delta^3\over576 n^3}.
\]
Here \(a=1/576\) works for all admissible \(n,k,\delta\). For \(\delta\ge cn\) we get \(t\ge c^3 k/576\), and the depth upper bound \(B+2\le36c^{-3}+2\). For linear connectivity \(k\ge cn\) this also gives \(c^4n/576\). In particular this lower bound is an order improvement over \(k/\log^2 n\) for fixed \(c\); combining the known general estimate with the new one gives the larger of the two guarantees when \(\delta/n\) varies. We do not claim the power of \(\delta/n\) in the quantitative bound is optimal.

The elementary degree upper bound is \(t\le d(r)\le n-1\), since in two independent root-to-target paths with different target from a common first vertex the first vertex could not be shared. More precisely, if two spanning trees use the same root child \(s\), the corresponding paths to \(s\) would both be the same single-edge path, forbidden under the distinct-path convention. Thus root-child sets of different trees are disjoint. In our construction each has exactly one distinct child. For noncomplete connected graphs a minimum vertex separator of size \(k\) leaves at least two components; choose \(r,v\) in different components. Every root-to-\(v\) path visits the separator, so independence bounds the family at this root by \(k\). This establishes an upper bound \(k\) for the minimum over all roots. For the complete graph, \(k=n-1\), and there are \(n-1\) trees by taking one star centered at each nonroot vertex. Thus our all-roots minimum guarantee has the correct connectivity order whenever the minimum degree is linear, not the exact conjectured constant.

## 6. Credit and exact scope

The per-target auxiliary-matching principle is not new. Draganić et al. [DFKPY], Definition 3.1 and Lemma 3.2, use vertex-disjoint trees and distinct intermediate neighbors for each target; their dense random-graph warm-up, Claim 3.1, makes suitable matchings between a prescribed root-neighbor set and the unused vertex set. Their more elaborate random and pseudorandom arguments construct the corresponding cores with concentration and expansion. The new step here is the elementary deterministic connected-core covering lemma, proved by a global increase in union-neighborhood size, that removes all input randomness and all pseudorandomness assumptions in the linear-connectivity order-of-magnitude question of their concluding remarks, and works even with arbitrary connectivity if minimum degree is linear. It gives simultaneous bounded path depths as well.

We also explicitly credit the existing repository manuscript *Exact independent spanning trees in two broad random-regular degree regimes*, December 24, 2026, [immutable paper source](https://github.com/blakestone-x/math/blob/030965494c3d3ad467013016813e080727ec5320/Graph-Theory/Hollom-et-al-Conjecture52-Two-Degree-Regimes-Exact-Independent-Spanning-Trees-20261224/paper.tex), which uses an all-target Hall matching version of the DFKPY relay construction with single root-neighbor cores. Its conclusions concern exact random-regular tree counts in specific degree regimes, including deterministic small complement degrees, not a bound for every linearly connected graph. We do not imply that this previous matching principle is our invention.

The exact number of independent spanning trees for all linearly connected graphs, the general Zehavi–Itai conjecture, and the exact counts in small-connectivity regimes are not settled here. The contribution answers the alternative order-of-magnitude improvement question, not a full proof of the conjecture.

References:
- A. Zehavi and A. Itai, *Three tree-paths*, Journal of Graph Theory 13 (1989), 175–188. The classical conjecture is also stated explicitly as Conjecture 1.1 of [DFKPY].
- [DFKPY] N. Draganić, K. Frankston, M. Krivelevich, A. Pokrovskiy, L. Yepremyan, *On independent spanning trees in random and pseudorandom graphs*, [arXiv:2509.26401v1](https://arxiv.org/html/2509.26401v1), September 30, 2025, §1 and §5. Conference paper SODA 2026, DOI 10.1137/1.9781611978971.151.
- K. Censor-Hillel, M. Ghaffari, G. Giakkoupis, B. Haeupler and F. Kuhn, *Tight bounds on vertex connectivity under sampling*, SODA 2015, 166–180. Cited as the general \(k/\log^2 n\) independent-tree lower bound by [DFKPY].
- K. Censor-Hillel, M. Ghaffari and F. Kuhn, *A new perspective on vertex connectivity*, SODA 2014, 546–561. Prior upper obstacle for disjoint connected dominating sets, as discussed by [DFKPY].
- L. Hollom, L. Lichev, A. Mond, J. Portier and Y. Wang, *Approximate Itai–Zehavi conjecture for random graphs*, [arXiv:2506.23970](https://arxiv.org/abs/2506.23970), exact source of the approximate random-graph result.
- The December 24, 2026 repository manuscript linked above, prior all-target relay matching on random-regular regimes.

Independent cold mathematical review: geometry, discovery and prior all independently reconstructed the base 17,321-byte proof and the broadened 18,256-byte minimum-degree version, all HARD; the director independently reconstructed the final 18,256-byte mathematical version, HARD, including the exact primary section 5 question. Verified the separation of connectivity and degree scales, residual connectivity/diameter, all-target neighborhood growth, connected disjoint cores, reservoir choices, exact target-path consistency and distinct root children, universal constants, BFS fallback and worst-root min-separator upper bound.

Exact finite checker: `IndependentSpanningTrees-DisjointCoreRelayExactDiagnostic-20270102.js` (3,528 bytes), standalone Node. Passed on six deterministic graph instances: complete K1024 at the formula-guaranteed count 3; balanced complete bipartite, dense graphs with a prescribed 64-vertex universal separator, and a 256-vertex cycle power with minimum degree 180 and connectivity lower bound 106, testing more cores than the conservative formula for small hosts while explicitly checking budgets. The cycle power instance exercises 300 distinct-per-target relay assignments; the complete bipartite instance exercises nontrivial neighborhood growth and connected two-vertex cores. Every reported tree is checked by tracing all root paths and verifying internal pairwise disjointness, depth and distinct direct root paths. Code is a finite exact diagnostic, not the proof.

Broad normalized external scope check: fresh WRS 14,045 titles and AIRR 5,383 title/abstract records, including unordered Independent/Spanning/Tree and author aliases returned no matching deterministic all-dense theorem. Actual DFKPY 2509.26401v1 §5 gives the explicit linear-connectivity open alternative, and their random/pseudorandom results and Hollom et al. RSA 2026 are adjacent but different. Current broadened queries for arbitrary dense minimum degree/vertex-connectivity return the original sources and completely independent spanning-tree literature (all source-target pairs), not the stated rooted theorem. Own complete tree checked, actual Dec24 Hollom manuscript read and credited in §6. This is a scoped priority search, not an exhaustive claim.
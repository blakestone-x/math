# Clique graph recognition at maximum degree six and bounded density excess

Blake Stone — January 2, 2027.

## Abstract

The bounded-degree complexity question for clique graph recognition, explicitly posed by Alcón, Faria, de Figueiredo and Gutiérrez in 2009, is settled here for maximum degree six. More generally, using our earlier exact triangle-overlap cluster characterization, we prove that recognition is fixed-parameter tractable in the nonnegative density excess
\[
\delta_3(G)=\max_{S\subseteq V(G)}\bigl(|E(G[S])|-3|S|\bigr).
\]
In particular recognition is polynomial for every graph of maximum average degree at most six, including all graphs of maximum degree six, pseudoarboricity at most three, arboricity at most three, or degeneracy at most three. The same argument yields polynomial recognition on graphs excluding either \(K_5\) or \(K_{3,3}\) as a minor. We also improve the previously established bounded Euler-genus cluster-width bound. No unrestricted degree-seven claim is made.

## 1. Primary question and credited antecedent

A clique graph is the intersection graph of the maximal cliques of some graph. Roberts and Spencer's characterization uses a Helly family of cliques covering all edges of the input graph. L. Alcón, L. Faria, C. M. H. de Figueiredo and M. Gutiérrez, *The complexity of clique graph recognition*, Theoretical Computer Science 410 (2009), 2072–2083, explicitly discuss the unsettled maximum-degree range on printed p.2082. The original distinction between recognition and testing whether the family of all maximal cliques is Helly is important. Our earlier result for maximum degree five and the full planar class did not settle maximum degree six; the planar paper's §8 explicitly records that remaining case.

We invoke exactly the algorithmic structural theorem already proved and published in:

[B] Blake Stone, *Clique graph recognition is polynomial on all planar graphs and fixed-parameter tractable by triangle-cluster width*, immutable repository pin
https://github.com/blakestone-x/math/blob/071e67be6e06c4943ab33b57f7a7c1da1fa7f864/Graph-Theory/AlconFariaFigueiredoGutierrez-RobertsSpencer-PlanarCliqueGraphRecognition-PolynomialAllPlanar-BoundedGenusFPT-TriangleClusterDecomposition-20270101/proof.md ,
Theorem 2 and §7.

Given a finite simple graph \(G\), let \(\mathcal{D}\) be the components of the auxiliary graph whose vertices are all four-cliques of \(G\), two being adjacent when they share a triangle. For \(D\in\mathcal D\), let \(W_D\) be the union of their vertices and \(J_D\) their edge-union graph (each of the six edges of each four-clique of \(D\) is present). It need not be the full induced graph \(G[W_D]\). Define \(w_3(G)=\max_D\operatorname{tw}(J_D)\), with the maximum of an empty family zero.

Theorem 2 of [B] gives an exact deterministic algorithm recognizing clique graphs in time \(f(w_3(G))\,|G|^{O(1)}\). It requires neither a supplied decomposition nor a planar embedding. Its proof handles arbitrary maximal cliques, including large ones, clusters that overlap in fewer than three vertices, the mandatory edge coverage within each triangle-overlap cluster, and fixed external constraints. We import this full theorem, not just its planar corollary.

The original maximum-degree-five manuscript is separately credited:
https://github.com/blakestone-x/math/blob/071e67be6e06c4943ab33b57f7a7c1da1fa7f864/Graph-Theory/AlconFariaFigueiredoGutierrez-CliqueGraphRecognition-MaximumDegreeFive-PolynomialSlackClusterDecomposition-20270101/proof.md
(at the same immutable pin as [B]). 

## 2. Exact structural density bound

**Theorem.** For every finite simple graph,
\[
w_3(G)\le 9+\delta_3(G).
\tag{1}
\]
Clique graph recognition is therefore fixed-parameter tractable with parameter \(\delta_3(G)\).

Proof. Fix any nonempty triangle-overlap cluster \(D\) and write \(s=|W_D|\ge4\). Order its four-cliques by starting with any one, then taking the others in a connected-tree traversal of the auxiliary graph, so each successive four-clique shares a three-vertex triangle with a previous one. A successive clique contains at most one vertex not seen earlier. Use these first appearances to order the vertices of \(W_D\), starting with the four vertices of the initial clique in any order. Construct a spanning graph \(T\subseteq J_D\) by taking the six initial edges and, for each new vertex, its three edges to the already present vertices of the common triangle. The three parent vertices do form a triangle in \(J_D\), but need not form one in \(T\); this distinction will matter below. There are exactly
\[
|E(T)|=6+3(s-4)=3s-6.
\]
Let \(F=E(G[W_D])\setminus E(T)\). By the definition of \(\delta_3\),
\[
 |F|=|E(G[W_D])|-3s+6\le\delta_3(G)+6.
\tag{2}
\]
Choose one endpoint of each edge in \(F\), and let \(Z\) be the union of the chosen endpoints. Thus \(|Z|\le|F|\) and the graph induced on \(W_D\setminus Z\) contains no extra edge \(F\). All its edges are exactly surviving \(T\)-edges.

In the original introduction order restricted to \(W_D\setminus Z\), the earlier neighbors of a vertex are a subset of its three parent vertices (or of its earlier initial clique vertices). Moreover they are pairwise adjacent in the surviving induced graph: the parent triangle was present in \(G[W_D]\), and both endpoints of each such triangle edge survive, so that edge cannot belong to \(F\). This is why it suffices to delete just one endpoint per extra edge. Thus the order restricted to the surviving graph is a reverse perfect elimination order of width at most three. Equivalently, each new vertex can be added to a tree decomposition in a bag containing it and its earlier neighbors, which are a clique of size at most three in the preceding graph. A clique belongs to some bag of every tree decomposition, by the Helly property of subtrees of a tree. The empty earlier-neighbor case permits adding a singleton bag to any existing bag, or starting a decomposition if empty. Consequently this graph has treewidth at most three.

Adding all vertices of \(Z\) to every bag gives a decomposition of \(G[W_D]\) of width at most \(3+|Z|\); if the surviving graph is empty, the single bag \(Z\) suffices. Every edge within \(Z\) or from \(Z\) to a surviving vertex is thereby covered. Since \(J_D\) is a subgraph of \(G[W_D]\), it has no larger treewidth. By (2) this proves (1), uniformly over all clusters. The imported algorithm [B] now gives the stated FPT running time. \(\square\)

The same proof with \(F=E(J_D)\setminus E(T)\) gives the stronger local bound
\[
 \operatorname{tw}(J_D)\le 3+\tau\bigl(W_D,E(J_D)\setminus E(T)\bigr),
\tag{3}
\]
where \(\tau\) denotes minimum vertex-cover cardinality of the extra-edge graph. Indeed the parent triangle edges are present in \(J_D\), and the argument simply takes place inside \(J_D\) instead of \(G[W_D]\). No minimum cover needs to be computed for the density bound or the recognition algorithm. Formula (3) shows directly why sparse triangle clusters, rather than globally small treewidth, suffice.

## 3. Computing the parameter

The maximum in \(\delta_3\) is computable by one polynomial-time minimum cut, without enumerating subsets. Construct a flow network with a node for every graph vertex and a node for every graph edge. Include source-to-edge-node arcs of capacity one, an arc from every edge-node to each of its two endpoint-nodes of capacity \(|E(G)|+1\), and vertex-node-to-sink arcs of capacity three.

A minimum cut has capacity at most \(|E(G)|\) (put only the source on the source side), so no large-capacity arc crosses it. Thus if an edge-node lies on the source side, both endpoint-nodes also lie there. For a fixed source-side vertex set \(S\), the cheapest choice includes every edge-node with both endpoints in \(S\), reducing the cut capacity to
\[
|E(G)|-|E(G[S])|+3|S|.
\]
Taking the minimum over \(S\) yields exactly \(|E(G)|-\delta_3(G)\), including the empty graph. This proves the claim with a network of polynomial size and integer capacities. In particular membership in the class of maximum average degree at most six is polynomial-time testable.

## 4. Consequences and boundaries

If \(\operatorname{mad}(G)=\max_{S\ne\varnothing}2|E(G[S])|/|S|\le6\), then \(\delta_3(G)=0\). Thus \(w_3(G)\le9\) and [B] is polynomial. Maximum degree six implies this density inequality on every induced subgraph, proving the promised new bounded-degree case. The pseudoarboricity and arboricity corollaries follow respectively from an orientation of maximum outdegree three and from decomposing the edges into three forests. A three-degenerate graph admits an ordering with at most three earlier neighbors at each vertex, giving the same density bound. None of these statements requires connectedness. The density condition allows globally unbounded maximum degree and treewidth, e.g. arbitrarily large three-degenerate graphs.

For graphs \(G\) of Euler genus at most \(g\), the Euler bound \(|E(G[W_D])|\le3s-6+3g\) for a simple graph on \(s\ge4\) vertices gives \(|F|\le3g\) directly in (2), hence
\[
w_3(G)\le3+3g.
\tag{4}
\]
This improves the \(3+6g\) bound in [B] by deleting just one endpoint per extra edge, not both.

For graphs without a \(K_5\) minor we may use classical Wagner clique-sum decomposition (planar pieces and the eight-vertex Wagner graph, sums along cliques of size at most three), or Mader's elementary-density extremal theorem. The former shows that every nonempty induced subgraph with \(s\ge3\) has at most \(3s-6\) edges: both pieces satisfy the bound, and joining two pieces along a clique of order \(r\le3\) adds their edge counts and subtracts \(\binom r2\). For \(r=0,1,2,3\) the difference between \(3s-6\) and this sum is respectively \(6,3,1,0\) when both pieces have at least three vertices; a piece of one or two vertices is checked with \(|E|\le0,1\) respectively, or absorbed as a trivial sum. Deleting shared edges can only help. Hence \(w_3\le3\) directly by (2), and recognition is polynomial.

For graphs with no \(K_{3,3}\) minor, the classical Wagner decomposition uses planar graphs and \(K_5\), sums along cliques of order at most two and possible deletion of gluing edges. All nontrivial pieces with \(s\ge2\) have at most \(3s-5\) edges: this is the ordinary Euler bound for planar graphs on \(s\ge3\), equality for \(K_5\), and true for two vertices. When \(r=0,1,2\), joining pieces with at least two vertices gives at most \(3s-10+3r-\binom r2\le3s-5\). A one-vertex piece is either an isolated addition or a trivial sum. Thus graphs with no \(K_{3,3}\) minor have \(\delta_3=0\), and the sharper bound \(w_3\le4\) follows again because every cluster has \(s\ge4\) and at most \(3s-5\) edges.

For these classical decompositions a convenient explicit statement of both is in *Flows in One-Crossing-Minor-Free Graphs*, Journal of Graph Algorithms and Applications, https://www.jgaa.info/index.php/jgaa/article/download/paper291/2666/2473 , §2.3 (Wagner decompositions, Fig. 2). They are credited solely as standard structural input, not as new results.

The degree-six conclusion is new relative to the earlier degree-five and planar proofs and to the exact 2009 question. The general parameter result is a direct but substantive density corollary of [B]; it is not a new independent proof of the Roberts–Spencer decomposition theorem. Maximum degree seven alone only gives an extra-edge count potentially linear in cluster size, so (1) does not settle that class. No claim is made about the entire remaining maximum-degree range.


### Scoped prior and audit receipt

Actual 2009 printed p.2082 source and the prior [B] theorem and §8 scope were checked. Current targeted search of maximum-degree-six clique graph recognition, density/average degree and minor-free variants found the original recognition question and unrelated maximum clique-Helly induced-subgraph optimization, not the exact recognition result. Fresh live WRS 14,045 and AIRR 5,340 full title/abstract records at 04:44 UTC reported no matching clique graph recognition or maximum-degree aliases. Prior agent independently cold HARD the entire 11,579-byte proof, including the parent triangle edges surviving deletion, max-flow parameter, and Wagner gluing bounds. An independent V8 regression over all graphs on four to six vertices and a sample of graphs on seven vertices checked 11,251 triangle clusters and 81,397 surviving parent incidences. This is a diagnostic, not a substitute for the proof. Discovery agent and director independently cold HARD the complete 11,579-byte mathematical draft, including all one-endpoint deletion, width, closure, and minor-sum bounds. The two parent links at immutable pin 071e67be6e06c4943ab33b57f7a7c1da1fa7f864 were fetched and checked; the degree-five proof blob SHA is 0bab959f93ed1ae3c37e0e315af042c9fd825542. Final proof frozen.

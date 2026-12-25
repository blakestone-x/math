# Cycle-localized generalized Turán inequalities: both clique-weight conjectures, with exact equality and fractional domination

**Candidate theorem, December 25, 2026.** Independent mathematical audit and priority validation required. The inequalities in Conjectures 22 and 23 of Kirsch–Nir (2024) hold for every meaningful clique size. The equality statements need the connectivity/bridge conventions specified below; the edge case of Conjecture 23 is actually tautological and its printed exclusivity assertion is false.

## 1. Statements and source scope

All graphs are finite simple graphs. Write (n=|V(G)|), (m=|E(G)|), and (b(G)) for the number of connected components, counting isolated vertices. For (t≥3) and a (t)-clique (T) (identified with its vertex set) define
\[
g(T)=\max\{|V(C)|: C\text{ is a simple cycle of }G,\ T\subseteq V(C)\}.
\]
This is exactly the vertex-containing cycle parameter in Kirsch–Nir, Definition 21, not a requirement that the cycle contain all edges of the clique. It is well-defined since a clique of size at least three has a Hamiltonian cycle. Define
\[
a(T)=\frac{\binom{g(T)}2}{\binom{g(T)}t}
=\frac{\binom t2}{\binom{g(T)-2}{t-2}},
\qquad
h(T)=\frac{g(T)-1}{\binom{g(T)}t}=\frac{2a(T)}{g(T)}.
\]

**Theorem 1.** For every (t≥3),
\[
\sum_{T\in\mathcal K_t(G)}a(T)\le m,
\qquad
\sum_{T\in\mathcal K_t(G)}h(T)\le n-b(G). \tag{1}
\]
Equality in either bound holds if and only if every block containing an edge of (G) is a complete graph of order at least (t). Here bridges count as two-vertex blocks, so no bridges are allowed in the equality case for (t≥3); isolated vertices are allowed. For (n≥1), equality in the originally stated weaker (n-1) bound holds exactly when (G) is connected and satisfies that block condition. A one-vertex graph satisfies it vacuously.

These are the two inequalities asked in Conjectures 23 and 22, respectively, in Kirsch–Nir, §6, printed pp. 25–26. The displayed source statement of Conjecture 22 omits connectivity from the equality description. For example two disjoint nontrivial complete graphs of order at least (t) give equality in (n-b(G)), not in (n-1). If “2-connected component” excludes bridges, it also omits a necessary exclusion of bridges. Formula (1) explicitly resolves both conventions.

For each edge (e) let (c(e)) be the longest cycle length containing (e) as an **edge**, with the value 2 for a bridge (this is the established Zhao–Zhang convention). This is not always the same definition as (g(e)), which depends only on the endpoints.

**Theorem 2 (fractional domination).** For every (t≥3) there exists an array of nonnegative real numbers (x_{T,e}), with indices (T\in\mathcal K_t(G)), (e\in E(G[T])), such that
\[
\sum_{e\in E(G[T])}x_{T,e}=a(T),
\qquad \sum_{T:e\in E(G[T])}x_{T,e}\le1. \tag{2}
\]
Every index also satisfies (g(T)≥ c(e)). Consequently for every nonnegative nonincreasing function (f\) on the positive integers,
\[
\sum_T a(T)f(g(T))\le\sum_e f(c(e)). \tag{3}
\]
All these comparisons hold simultaneously for the same array (2). The two weights in the conjectures arise from (f=1) and (f(k)=2/k). This gives a weighted stochastic domination stronger than a single total-mass bound.

## 2. Source inputs

We use exactly two prior mathematical results.

First, Kirsch–Nir Theorem 7 (printed pp. 8–11): for a finite simple graph (L) and (r≥2), let $\beta_L(S)$ be the maximum number of **edges** in a simple path containing every vertex of the (r)-clique (S). Then
\[
\sum_{S\in\mathcal K_r(L)}\frac1{\binom{\beta_L(S)}{r-1}}
\le\frac{|V(L)|}{r}. \tag{4}
\]
For a nonempty graph equality holds exactly for disjoint unions of complete graphs of order at least (r). The (r=2) equality is justified by Kirsch–Nir using Malec–Tompkins' edge-local path theorem; the distinction between an edge and merely its endpoints is explicitly discussed there. Empty (L) contributes zero.

Second, Zhao–Zhang, A localized approach for Turán number of long cycles, J. Graph Theory 108 (2025), 582–607, DOI 10.1002/jgt.23191, proved
\[
\sum_{e\in E(G)}\frac2{c(e)}\le n-1
\]
for (n≥1), with equality precisely for connected graphs whose blocks are cliques. The exact original abstract verifies the inequality; Ai–Chen–Chen–Zhao, arXiv:2603.18536, Theorem 3, states the full attribution and equality characterization, including the value 2 on bridges. Applying the result separately to each nonempty component gives
\[
\sum_{e\in E(G)}\frac2{c(e)}\le n-b(G). \tag{5}
\]
For the new results at (t≥3\) only the inequality (5), not its equality characterization, is needed. The latter is used below only to describe the repaired (t=2) boundary.

## 3. Proof of the edge-resource inequality

Fix a vertex (v), and let (L_v=G[N_G(v)]) be its induced neighborhood graph. Each (t\)-clique (T) containing (v) corresponds bijectively to an (r=t-1\) clique (S=T\setminus\{v\}) in (L_v\). A longest path in (L_v) containing (S\) has $\beta_{L_v}(S)+1$ vertices, all adjacent to (v\); its two distinct endpoints may be joined to (v\). This gives a simple cycle of length $\beta_{L_v}(S)+2$ containing (T\). Hence
\[
\frac1{\binom{g(T)-2}{t-2}}
\le\frac1{\binom{\beta_{L_v}(S)}{t-2}}.
\]
Sum over (T\) containing (v\), then apply (4) with (r=t-1\) to obtain
\[
\sum_{T\ni v}\frac1{\binom{g(T)-2}{t-2}}
\le\frac{d(v)}{t-1}.
\]
Summing over all (v\) counts every clique (t\) times and gives
\[
t\sum_T\frac1{\binom{g(T)-2}{t-2}}
\le\frac{2m}{t-1}.
\]
Multiplication by $\binom t2/t$ yields the first inequality of (1).

## 4. Equality in the edge-resource inequality

Suppose $\sum_T a(T)=m$. Every local inequality in §3 is then equality because all slacks are nonnegative. In particular every nonempty neighborhood graph is a disjoint union of complete graphs each of order at least (t-1\). Each edge (vu\) lies in a unique maximal clique (B\): namely (v\) together with the component of (L_v\) containing (u\). Indeed every clique containing this edge is included in that set, and the set itself is complete. Every maximal clique containing an edge therefore has at least (t\) vertices.

Fix such a clique (B\) and any (t\)-subset (T\subseteq B\). For (v\in T\), the connected component of (L_v\) containing (T\setminus\{v\}\) equals (B\setminus\{v\}\), so the longest path in (L_v\) containing these vertices has exactly (|B|-2\) edges. Equality in the preceding pointwise inequality forces (g(T)=|B|\), since $\binom{k}{t-2}$ is strictly increasing for integers (k≥ t-2≥1\).

There cannot be a path between distinct vertices (x,y\in B\) whose interior is nonempty and disjoint from (B\). If it existed, concatenate it with a Hamiltonian path through (B\) from (y\) to (x\) (possible because (B\) is complete). This gives a simple cycle containing every vertex of (B\) and at least one extra vertex, contrary to (g(T)=|B|\). Now (B\) is 2-connected because (|B|≥3\). If a larger 2-connected subgraph (D\) contains (B\) properly, there is an outside vertex (z\) (since (B\) contains every possible internal edge). The two-path fan lemma (Menger's theorem) gives internally disjoint paths from (z\) to two distinct vertices of (B\), with their interiors outside (B\). To see this directly, add a new target adjacent to every vertex of (B\); no single vertex other than the endpoints separates (z\) from this target because (D\) is 2-connected and (|B|≥3\). Apply Menger and truncate each path at its first vertex of (B\). Joining the paths gives the forbidden external path. Thus (B\) is already an entire maximal 2-connected block. Since every edge lies in such a (B\), there are no bridge blocks.

Conversely suppose every edge-containing block is complete of order at least (t\). Every cycle lies in one block, and every (t\)-clique belongs to a unique such block (use the clique's Hamiltonian cycle and the fact that distinct blocks have at most one vertex in common). A block of order (k\) contributes exactly
\[
\binom kt\frac{\binom k2}{\binom kt}=\binom k2
\]
to the edge-resource sum. Blocks partition all edges, so the sum equals (m\). This proves the first equality characterization including edgeless graphs.

## 5. Simultaneous fractional allocation and vertex-resource inequality

Let (F\subseteq E(G)\) be arbitrary and put (G_F=(V(G),F)\). Its (t\)-cliques are exactly those (T\) all of whose edges belong to (F\). For each such (T\), adding edges cannot decrease the longest vertex-containing cycle, so (g_G(T)≥ g_{G_F}(T)\), and therefore (a_G(T)≤ a_{G_F}(T)\). Applying the first inequality in (1), already proved for every graph, gives the key hereditary capacity condition
\[
\sum_{T:E(G[T])\subseteq F}a_G(T)\le |F|. \tag{6}
\]

Construct a finite bipartite flow network. The source connects to each clique-node (T\) with capacity (a_G(T)\); (T\) connects to each of its edge-nodes with capacity (A+1\), where (A=\sum_T a_G(T)\); each edge-node connects to the sink with capacity 1. For any subset $\mathcal S$ of clique nodes, their combined neighboring edges are (F=\bigcup_{T\in\mathcal S}E(G[T])\). Every clique of $\mathcal S$ belongs to the sum in (6), so its total demand is at most (|F|\). In any source–sink cut either an intermediate arc crosses the cut, with capacity greater than (A\), or all edge neighbors of the clique-side subset remain on the source side. In the latter case the cut capacity is at least (A-\sum_{T\in\mathcal S}a_G(T)+|F|≥ A\). The cut leaving the source alone has capacity (A\), so max-flow/min-cut gives a flow saturating every source-to-clique arc. Its intermediate flow is precisely (2). The case (A=0\) also works, or simply use the empty array.

For (e=xy\subset T\), if (e\) lies in a cycle of length (c(e)\), replace that cycle's edge (xy\) by the path (x,z_1,\dots,z_s,y\), where (z_1,\dots,z_s\) are the vertices of (T\) absent from the cycle, in any order. All these new path edges exist because (T\) is complete; the absent vertices are distinct and not already on the cycle. This produces a simple cycle containing (T\) of length at least (c(e)\). If there are no missing vertices, the original cycle works. If (e\) is a bridge, (c(e)=2≤ g(T)\) holds trivially (in fact such an incidence cannot occur for (t≥3\)). Therefore (g(T)≥ c(e)\) for every incidence. For a nonnegative nonincreasing (f\),
\[
\begin{aligned}
\sum_T a(T)f(g(T))
&=\sum_T\sum_{e\subset T} x_{T,e}f(g(T))\\
&\le\sum_e f(c(e))\sum_{T:e\subset T}x_{T,e}\\
&\le\sum_e f(c(e)).
\end{aligned}
\]
This is (3). Using (f(k)=2/k\) and (5) proves the second inequality of (1).

If equality holds in this second inequality, all the displayed slacks and the slack in (5) vanish. Since (2/c(e)>0\) for every edge, every edge column in (2) is saturated. Summing (2) yields $\sum_T a(T)=m$. By §4 we have the requisite complete-block structure. Conversely, under that structure a block of order (k\) contributes exactly (k-1\) to the vertex-resource sum. The standard block-tree identity says $\sum_B (|V(B)|-1)=n-b(G)$ over all edge-containing blocks; it follows also by attaching blocks one by one at their shared cut vertices inside each component. Thus equality is attained. This argument proves the exact equality statement for the stronger bound without invoking Zhao–Zhang's equality condition.

## 6. The source edge case and conventions

The original printed statements allow (t=2\). Their Definition 21 is then not literally well-defined for an edge in a tree, since there is no simple cycle containing its endpoints. Repair it by setting (g(e)=2\) for a bridge. For any nonbridge edge the endpoint-containing cycle parameter is defined, and (g(e)≥ c(e)\) because every edge-containing cycle contains the endpoints. An edge whose endpoints lie on a common cycle cannot be a bridge.

With this convention (a(e)=1\) identically, so the edge-resource inequality holds with equality **on every graph**, not only clique-block graphs. For example the four-cycle gives equality and is not a complete block. Thus Conjecture 23 has a trivial inequality and false exclusive equality clause at (t=2\). For the other inequality (h(e)=2/g(e)≤2/c(e)\), and (5) proves the stronger (n-b(G)\) bound. Equality at (t=2\) forces equality in Zhao–Zhang within each component, so all edge blocks are cliques, now including bridges. Conversely within such a graph an edge's endpoints belong together only to cycles in its own block, so (g(e)=c(e)=|B|\) when (|B|≥3\), and both are 2 for bridge blocks. Hence the equality description holds. The originally stated equality for (n-1\) again requires connectivity. No novelty is claimed for this edge-case use of Zhao–Zhang.

The two weights are strictly decreasing in (g\) for (t≥3\); at (t=2\) the first is constant, so “decreasing” must be interpreted as nonincreasing there.

## 7. Prior-art and verification boundaries

* Rachel Kirsch and JD Nir, A localized approach to generalized Turán problems, Electronic Journal of Combinatorics 31(3) (2024), #P3.34, DOI 10.37236/12132. Definition 21, Conjectures 22 and 23 (printed pp. 25–26), and Theorem 7 (printed pp. 8–11) directly checked at https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i3p34/pdf/
* D. Malec and C. Tompkins, Localized versions of extremal problems, European J. Combin. 112 (2023), 103715. Prior edge-local path inequality, credited through the exact source Theorem 7. 
* K. Zhao and X.-D. Zhang, A localized approach for Turán number of long cycles, J. Graph Theory 108 (2025), 582–607, https://doi.org/10.1002/jgt.23191 . Primary abstract directly verified.
* Jiangdong Ai, Bin Chen, Ming Chen, Tianxiao Zhao, A weighted cycle-localization inequality, arXiv:2603.18536, https://arxiv.org/pdf/2603.18536 , Theorem 3 restates the Zhao–Zhang result and equality characterization; Theorem 6 gives its prior positive-edge-weight extension. It does not use clique-dependent demands.
* Adak–Chandran, Vertex-Based Localization of Erdős-Gallai Theorems for Paths and Cycles, arXiv:2504.01501, is related vertex-local rather than clique-local work. Classical fractional max-flow/min-cut, Menger's theorem and the block-tree identity are standard credited tools.

The actual new mathematical steps are the neighborhood path closure proving the size-resource cycle inequality from the authors' own earlier path theorem, its equality rigidity, the hereditary capacity condition, and fractional domination transferring edge-local cycle comparisons to clique-local weights. The underlying edge theorem is prior and explicitly credited. Indexed searches December 25, 2026 by exact source and cycle-conjecture phrases returned related localized path, vertex, and edge studies but no matching proof of the two clique-local conjectures. Direct WRS supplementary gate was requested; priority is provisional. No external referee report or Lean formalization is claimed.

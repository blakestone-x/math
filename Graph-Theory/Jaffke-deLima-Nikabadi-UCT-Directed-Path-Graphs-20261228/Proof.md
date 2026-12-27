# Upper Clique Transversal is NP-complete on directed path graphs, even on a shallow oriented star

Independently internally audited mathematical theorem. Resolves the directed-path-graph complexity direction explicitly raised in Jaffke–de Lima–Nikabadi, *Upper Clique Transversal on Interval Graphs and Beyond*, MFCS 2026, LIPIcs386 Art99, DOI 10.4230/LIPIcs.MFCS.2026.99. Direct primary source https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.99/LIPIcs.MFCS.2026.99.html §5 lines350–361: after solving interval and rooted directed path graphs (Theorems 1–2), the authors ask about directed path graphs, leaf powers and strongly chordal graphs. Here directed path means intersection graph of directed paths in an arbitrarily oriented tree, not necessarily rooted consistently; the source cites Gavril, *A recognition algorithm for the intersection graphs of directed paths in directed trees*, Discrete Math.13 (1975), 237–249. The other classes and printed Open Question 1 (permutation/mim-width one), Open Question 2 (simultaneous interval parameterization) are not answered here.

Prior prominently credited: Milanič–Uno, *The Upper Clique Transversal Problem: Hardness and Algorithms*, arXiv:2309.14103v4 (9 October 2026) https://arxiv.org/html/2309.14103v4. Their Theorem 3.2 already proves Spanning Star Forest NP-complete on bipartite graphs of minimum degree at least 2, using Müller–Brandstädt, *The NP-completeness of Steiner tree and dominating set for chordal bipartite graphs*, TCS (1987), DOI 10.1016/0304-3975(87)90067-3. Their Theorem 3.11 proves UCT NP-complete on chordal graphs by a star-forest reduction with **core vertices corresponding to input vertices**, gadgets indexed by input edges; Theorem 3.9 treats line graphs of bipartite graphs, Lemmas 3.4–3.7 and Corollary 3.8 relate minimal edge covers and spanning star forests (Hedetniemi, Manlove). These are genuine earlier conceptual ingredients, not claimed new. The new restriction is realized by reversing the incidence roles: **core vertices correspond to input edges**, hence travel through only two host-tree arms, and the two shore classes give a consistent orientation. This is not the earlier chordal reduction. Gollin–Hanaka–Köhler–Milanič–Uno arXiv:2610.04917v2 (10 Oct 2026) establishes W[1]-hardness in the solution-size parameter on general graphs, not this graph-class result. Current exact searches of title, directed path graphs, author names, recent primary and specialty indexes (AI Proof Watch, Luminary, MathDB, itsdavis) returned these sources but no directed-path hardness theorem. Internal broad GitHub query returned earlier Dec24 simultaneous-interval XP package (different source direction) and unrelated results; no exact directed-path reduction in indexed main at check. Priority remains provisional. No public edits or external communications.

## 1. Statement

For a finite simple graph G, let τ⁺(G) be the maximum cardinality of an inclusion-minimal clique transversal, i.e. a vertex set meeting every maximal clique for which every member is indispensable. The decision problem asks whether τ⁺(G)≥k.

**Theorem.** Upper Clique Transversal is NP-complete for directed path graphs, even with a supplied representation on an oriented tree obtained by subdividing every edge of a star into three edges. The host has diameter six; every representing directed path has at most two edges and at least one edge; the graph is connected.

In fact for every finite nonempty bipartite H of minimum degree at least two, the explicit construction G=G(H) below satisfies
\[
 \boxed{\ \tau^+(G(H))=2|V(H)|-\gamma(H).\ } \tag{1}
\]
Here γ(H) denotes the usual minimum dominating set size. Equivalently, with f(H) the maximum number of edges in a spanning star forest (isolated vertices allowed),
\[
 \tau^+(G(H))=|V(H)|+f(H). \tag{2}
\]
Both graph and representation have polynomial encoding size. The proof is exact and does not rely on any finite enumeration.

A star forest is a graph each of whose connected components is a star K_{1,r}, r≥0, where isolated vertices are allowed as K_{1,0}. We use the elementary classical identity f(H)=|V(H)|−γ(H): any spanning star forest with c components gives a dominating set by choosing one center per component, with c=n−|F|. Conversely from any dominating set D, choose for each x∉D one neighbor d∈D and use exactly these edges. The result is a spanning star forest (centers in D, every outside vertex one incident chosen edge) with n−|D| edges. Thus maximize and minimize respectively. This is the prior bridge in Milanič–Uno Thm3.2 and does not require a minimum dominating set to admit a star-factor with no isolated vertices.

## 2. Dual-incidence directed-path construction

Let H=(A∪B,E) be bipartite, n=|A|+|B|, m=|E|. Create a host tree with central node o, and for each x∈V(H) a three-edge arm
\[
 o-t_x-a_x-b_x .
\]
Orient the entire arm toward o if x∈A, away from o if x∈B. The tree is not necessarily an arborescence rooted at o: both shores are nonempty. Every edge xy∈E with x∈A,y∈B is represented by the directed two-edge path t_x→o→t_y. Denote its corresponding graph vertex by p_{xy}. For each x create two further graph vertices:
- d_x represented by the one-edge path between t_x and a_x, traversed in the arm's given orientation;
- e_x represented by the one-edge path between a_x and b_x, traversed in the arm's given orientation.

Define G(H) as the intersection graph of these host-node sets: vertices adjacent precisely when their paths have a common host node. The representation is explicitly by directed paths in one oriented tree. It uses no singleton paths even under a convention requiring positive path length. It is also an undirected path graph. Its vertices are exactly m+2n, the tree has 1+3n nodes, and the edge list can be output by intersecting all pairs in O((m+n)^2) time.

For clarity G(H) has the following alternative explicit adjacency description. All p_{xy} form a clique P. Each d_x is adjacent to precisely the p-vertices indexing H-edges incident to x and to e_x. Each e_x is adjacent only to d_x. Distinct dummy vertices d_x,d_y are nonadjacent. The p-vertices and all dummies/leaf vertices form one connected graph since H has no isolates and P is nonempty, even if H itself is disconnected.

This is the important incidence reversal relative to Milanič–Uno Thm3.11: there the central clique indexes H vertices and a path representation would have to accommodate a core vertex in every incident edge arm. Here p_{xy} indexes one H edge and visits exactly its two endpoint arms. Bipartiteness is precisely what lets those two-edge paths all be directed.

## 3. Exactly all maximal cliques

The list is
\[
 C=P,\qquad L_x=\{d_x\}\cup\{p_f:x\in f\},\qquad E_x'=\{d_x,e_x\}
 \quad(x\in V(H)). \tag{3}
\]
Proof directly by adjacency (no reliance on a recognition algorithm). Any clique containing e_x is contained in E'_x, which is maximal since e_x has only neighbor d_x. Any clique not containing any e but containing d_x is contained in L_x, which is maximal: d_x's other neighbors are exactly the incident p-vertices, forming a clique, and e_x is not adjacent to any of them. Such incident p-vertices exist since deg_H(x)≥2. Any remaining clique is a subset of P, so its only possible maximal completion without d/e is P itself. P is maximal: for each x, choose a neighbor y of x; since deg(y)≥2, another edge yz with z≠x exists, and p_{yz} is nonadjacent to d_x. No e_x is adjacent to a p-vertex. Thus no vertex outside P meets every p, and P is not contained in any L_x. Every clique in (3) is genuinely maximal, and they exhaust all maximal cliques.

Alternatively the host-node bags at o,t_x,a_x,b_x are respectively P,L_x,E'_x,{e_x}; discard the last singleton. This alternative is useful for independent exact checks. Every pair of intersecting paths is covered by such a bag, and pairwise intersecting subtrees of a tree have the Helly property, so no other maximal clique is possible.

## 4. Upper bound and exact characterization

Recall elementary witness criterion: a clique transversal S is inclusion-minimal iff for every z∈S there exists maximal clique K with K∩S={z}. If such clique does not exist, removing z preserves all hits; conversely a witness precludes removal.

Let S be any inclusion-minimal clique transversal of G(H), and put F={f∈E(H):p_f∈S}. Since C is maximal, F is nonempty. For each x, the transversal must hit E'_x={d_x,e_x}. It cannot contain both: e_x lies in no other maximal clique and hence would have no witness. Thus exactly one of d_x and e_x belongs to S. This gives exact cardinality
\[
 |S|=n+|F|. \tag{4}
\]

If |F|=1, the chosen graph (V(H),F) is trivially a star forest. Suppose |F|≥2. No selected p_f has C as private witness because C contains every selected p. Its only other maximal cliques are L_x,L_y for f=xy, by (3). Thus at least one endpoint, say x, satisfies \(S\cap L_x=\{p_f\}\); in particular d_x∉S and f is the only selected H-edge incident with x. Consequently every edge of F has an endpoint of degree exactly one in (V(H),F).

For completeness this last property implies a star forest: a nontrivial connected component with no vertex of degree greater than one consists of one edge. If a vertex z has degree at least two, all its neighbors must have degree one by the property on each incident edge. Since component connected, there can be no other vertices outside z and those neighbors. Hence each nontrivial component is a star, and any isolates are allowed. Thus in all cases |F|≤f(H). From (4), |S|≤n+f(H).

The argument does not assert that arbitrary optimal transversals must choose e_x whenever x is incident with a selected edge. A dummy may still have a private E'_x witness; it need not be forbidden when x is covered. This flexibility cannot alter the exact one-per-pair contribution n, and private L_x condition still suffices to extract the star forest. The singleton F case is handled separately because its C witness may replace an endpoint witness.

## 5. Matching lower bound

Let (V(H),F) be any nonempty spanning star forest. For every x incident to some f∈F select e_x, not d_x. For uncovered x select d_x, not e_x. Along with all p_f for f∈F, let this be S_F.

Every E'_x hit exactly once. Every L_x is hit: uncovered x by d_x, covered x by at least one selected incident p. C hit by nonempty F. Thus S_F is a clique transversal. Every selected d_x or e_x has E'_x as private witness. Every selected p_f has at least one H endpoint x of degree one in F; by rule d_x not selected, and no other selected incident p lies in L_x. So L_x is private witness for p_f. Therefore S_F is minimal and |S_F|=n+|F|. Since H has at least one edge, a maximum F nonempty. Taking maximum proves (2), hence (1).

In fact the possible chosen edge sets occurring in minimal transversals are exactly the nonempty spanning star forests under the current input assumptions: upper argument extracts one from every minimal transversal, and lower produces a minimal transversal for each. This gives the exact set of attainable cardinalities n+|F| as F ranges over nonempty star forests; in particular contiguous values n+1 through n+f(H) by deleting any number of edges of a maximum forest. This last observation is a consequence, not an additional hardness claim.

## 6. Complexity and scope

By Milanič–Uno Theorem 3.2, Spanning Star Forest is NP-complete on bipartite graphs of minimum degree at least two. Given such H and target ℓ, output G(H) and target n+ℓ. Equation (2) proves an exact many-one reduction. No assumption H connected is required (G(H) connected). Deg≥2 ensures all source endpoint cliques genuine including C; no nonstar preprocessing needed. Trivial input thresholds map correctly as long as H nonempty. If an edge-free/empty graph is part of some formal convention for the prior problem, handle it by a fixed trivial yes/no output; it is not needed for hardness.

Membership NP: directed path graphs are subtree intersection graphs, hence chordal, with at most one maximal clique per graph vertex and polynomial listing (classical chordal fact, also Milanič–Uno Thm3.10). Given a candidate S one checks its size, hits of every maximal clique, and private witness for every member. In supplied-representation setting, listing the distinct maximal host-node bags is already polynomial in representation size, using subtree Helly. If the graph-class language requires recognition rather than a promise, directed path graphs are polynomially recognizable by Gavril's prior algorithm. This establishes NP-completeness, even in the restricted construction family with supplied host.

The exact result concerns arbitrary orientations of the host tree, not the consistently rooted oriented path case. In our construction each A-arm points inward and each B-arm points outward. It does not contradict Jaffke et al.'s polynomial algorithm for rooted directed path graphs. Nor does it assert solutions to the other directions in their §5, to mim-width-one graphs, strongly chordal graphs or leaf powers. 

## 7. Exact finite diagnostic (not a proof)

Independent JavaScript verifier Jaffke-UCT-DirectedPath-Exact-Exhaustive-Checker-20261228.js enumerates all labeled bipartite graphs for shore sizes 1≤a≤b≤3, excluding isolates and stars (as a robustness check allows degree1 otherwise). For each it independently constructs all host bags from path supports, takes inclusion-maximal bags, enumerates candidate sets with exactly one d/e per pair, and directly tests hits and private witness masks. It computes γ(H) by exhaustive dominating-set tests. For n≤5 it additionally enumerates all G(H) vertex subsets and checks agreement with the pair-restricted optimization. Actual exact run: 297 input graphs, 1,044,864 pair-restricted candidate subsets, 522,240 unrestricted candidate subsets; all passed τ⁺=2n−γ. The proof above covers all sizes and needs no computational assumption.

Summary: an elementary dual-incidence reduction answers the directed-path-graph UCT hardness direction of the 2026 source, with the previously known star-forest hardness and chordal reduction fully credited. Exact shallow host representation and all clique witnesses provided. Publication awaits independent audits; no external acceptance or Lean status claimed.

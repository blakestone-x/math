# A complete complexity dichotomy for fixed-multiplicity local partite graph covers

**Goetze–Schwebler Question 47, Schwebler's Conjecture 3.15, and the \(r\)-partite generalization**

## Abstract

For a fixed guest class consisting of all \(r\)-colorable graphs, the local graph covering number is the least number of guest subgraphs in which any one host vertex must occur to cover all host edges. Lucas Schwebler proved in March 2026 that testing whether the local bipartite covering number is at most two is NP-complete, and conjectured NP-hardness for every fixed bound \(k\ge2\). The joint paper of Miriam Goetze and Lucas Schwebler, July 2026, repeats the same open problem as Question 47. We prove the entire conjecture and its partite generalization: for every fixed \(r\ge2\), \(k\ge2\), deciding whether a graph admits a \(k\)-local \(r\)-partite cover is NP-complete. For \(k=1\) the problem is ordinary \(r\)-colorability, so the complete phase diagram has just one polynomial case, \(r=2,k=1\) (besides the trivial one-part cases). Our reduction uses a fixed clique of \(r^k-(r+1)\) universal anchors to leave a complement volume less than \(r^{-(k-2)}\) in a product space of partial color assignments. Every remaining vertex then has at least \(k-1\) fixed anchor coordinates. The remaining at most one private coordinate can be merged into a common coordinate because extra conflicts on nonedges are harmless. This produces a fixed finite loopless homomorphism target containing \(K_{r+1}\), and the Hell–Nešetřil dichotomy supplies hardness. We handle the connected-input issue by a homomorphism-maximal connected component and long paths. The result concerns all \(r\)-partite guest subgraphs, not complete \(r\)-partite guests.

## 1. Definitions and exact questions

All host graphs are finite, undirected and simple. For integer \(r\ge2\), let \(\mathcal B_r\) be the class of graphs admitting a proper coloring with at most \(r\) colors. (The class includes disconnected graphs and graphs with fewer than \(r\) colors.) For a host graph \(G\), a \(k\)-local \(\mathcal B_r\)-cover is a finite family of guest subgraphs \(J_i\subseteq G\), each in \(\mathcal B_r\), such that every edge of \(G\) occurs in at least one \(J_i\) and every vertex of \(G\) belongs to the vertex sets of at most \(k\) members of the family. Guest subgraphs need not be induced. Repeated covered edges are allowed. The class and local covering number are in the framework of Knauer–Ueckerdt [KU].

Write \(\lambda_r(G)\) for the minimum such \(k\). We study, for fixed \(r,k\), the problem of deciding whether \(\lambda_r(G)\le k\).

Schwebler [S, Theorem 3.14] proved NP-completeness for \(r=2,k=2\). His Conjecture 3.15 (restated in §8.1, pp. 55–56) asks for NP-hardness for every fixed \(k\ge2\) at \(r=2\). In the same §8.1, Conjecture 8.2 asks for NP-hardness of the local covering problem for the class of all \(r\)-partite graphs, \(r\ge2\). The later joint paper [GS, §6.2, Question 47] explicitly confirms that the bipartite case remains open for all fixed \(k\ge3\), following its Theorem 4 for \(k=2\). Its adjacent Question 48 concerns complete bipartite guests instead. The variable-\(k\), fixed-\(r\) version is in fact already implied for \(r\ge3\) by \(k=1\), so we address the stronger fixed-\(k\) phase throughout.

**Theorem 1.** For every fixed pair of integers \(r\ge2,k\ge2\), the decision problem \(\lambda_r(G)\le k\) is NP-complete under polynomial many-one reductions. This remains true if the host graph is connected, has diameter at most two, and has a clique of \(r^k-r-1\) universal vertices.

For \(k=1\), deciding \(\lambda_r(G)\le1\) is the usual \(r\)-colorability problem; it is polynomial-time solvable for \(r=2\) and NP-complete for every fixed \(r\ge3\). If one also allows \(r=1\), every guest is edgeless, so only edgeless hosts are representable. If one allows multiplicity zero, the edge-cover condition similarly requires an edgeless host. Thus all nontrivial fixed-parameter combinations are classified.

No exponential dependence on \(r,k\) is claimed uniform when those parameters vary as part of the input. They are fixed constants in the hardness statement.

## 2. Partial assignments: the correct representation

For a finite index set \(I\), a partial word on \(I\) is an element \(a\in(\{*\}\cup[r])^I\), where \(*\) means unspecified and \([r]=\{1,\ldots,r\}\). Its support is the set of specified coordinates, of size denoted \(|a|\). Say that words \(a,b\) **conflict** if some coordinate \(j\) is specified by both and \(a_j\ne b_j\).

Lemma 2. A graph \(G\) has \(\lambda_r(G)\le k\) if and only if there is a finite index set \(I\) and a partial word \(a_v\) of support size at most \(k\) for each vertex \(v\), such that \(a_v\) and \(a_w\) conflict for every edge \(vw\) of \(G\). There is no constraint on nonedges.

Indeed, given a cover, take \(I\) indexing guests. Color each guest with at most \(r\) colors and specify \(a_v(i)\) to be its color in guest \(i\) when \(v\in V(J_i)\); otherwise leave the coordinate unspecified. Every edge is covered and is therefore a conflict in some guest coordinate. The load bound is the support bound.

Conversely, for each coordinate \(i\), let \(J_i\) be the subgraph with vertex set of all vertices specifying \(i\), and with edges precisely those host edges joining two such vertices of different specified colors. Then \(J_i\subseteq G\), is \(r\)-colorable, and the collection covers all edges with vertex-load at most \(k\). Coordinates with no edges can be omitted. Additional conflicts on nonedges produce no guest edges and cause no obstruction.

This representation is closely related to the product color argument and partial-word proof of [S, Theorems 3.6 and 3.14] and to [KU]. It is important that these are arbitrary \(r\)-partite *subgraphs*, not complete multipartite ones. For the latter a conflict on a nonedge would cause a prohibited guest edge and the representation would not be correct.

To see membership in NP directly, a cover may discard guests covering no edges and then retain, for each edge, one guest covering it. Thus at most \(|E(G)|\) guests are needed, each certifiable by its vertex subset and \(r\)-coloring, or equivalently by the partial-word assignments on at most \(|E(G)|\) coordinates. The certificate length is polynomial, and the load and all edge-conflict conditions can be checked in polynomial time. Isolated vertices may specify no coordinates.

## 3. Universal anchors and a finite target

Fix \(r,k\ge2\) for the rest of the proof, and define
\[
 A=r^k-(r+1),\qquad D=kA.
\]
These are positive integers: \(r^k\ge r^2>r+1\) for \(r\ge2\). For any graph \(H\), create the joined host
\[
                       G(H)=H\vee K_A .
\]
That is, add \(A\) vertices inducing a clique, adjacent to every vertex of \(H\). Denote these vertices by \(w_1,\ldots,w_A\).

Consider any representation from Lemma 2 of \(G(H)\), on an arbitrary finite coordinate set \(I\). Let \(I_0\) be the union of the supports of its \(A\) anchor vertices. Then \(|I_0|\le D\). Since the anchors form a clique, their words conflict pairwise, and for each anchor word its associated product cylinder
\[
             C(a)=\{x\in[r]^{I_0}: x_j=a_j
                              \text{ on every specified coordinate }j\}
\]
is disjoint from every other anchor cylinder. We use the uniform probability measure on \([r]^{I_0}\). A cylinder with support size \(s\) has measure \(r^{-s}\); in particular each anchor cylinder has measure at least \(r^{-k}\). Their complement \(R\) therefore satisfies
\[
   \Pr(R)
      =1-\sum_{i=1}^A r^{-|a_{w_i}|}
      \le 1-Ar^{-k}
      =(r+1)r^{-k}.                                                   \tag{1}
\]
By padding with unused coordinates and relabeling \(I_0\), we may use the fixed set \([D]\) as the anchor coordinate set; this preserves cylinder probabilities and conflicts.

Now let \(v\) be any vertex of \(H\). Its word must conflict each anchor. Every such conflict occurs within \(I_0\), because the anchor has no other specified coordinates. The cylinder of the restricted word \(a_v|_{I_0}\) is thus contained in \(R\). Let \(s_v=|\operatorname{supp}(a_v)\cap I_0|\). Then (1) implies
\[
        r^{-s_v}\le (r+1)r^{-k}<r^{-(k-2)}.                    \tag{2}
\]
The strict comparison uses exactly \(r+1<r^2\). Since support size is an integer, \(s_v\ge k-1\).

It follows that each nonanchor vertex specifies at most one coordinate outside the union of all anchor supports. Merge all such outside coordinates into a single new coordinate, denoted \(\diamond\), retaining the color value of the originally specified outside coordinate, when present. A vertex specifying none leaves \(\diamond\) unspecified. This merging never loses an edge conflict:
* a conflict in an anchor coordinate is unchanged;
* a conflict in an outside coordinate must have come from both vertices specifying that same coordinate with different colors; they still specify \(\diamond\) with those different colors.

Two vertices that originally had different outside coordinates may create a new conflict after merging. This is harmless by Lemma 2, since only preservation of conflicts on actual host edges is required. The support size never increases. The anchors leave \(\diamond\) unspecified.

Consequently, every representation of \(G(H)\) can be replaced by one on the \(D+1\) fixed coordinates \([D]\cup\{\diamond\}\), with the anchors supported entirely in \([D]\).

### 3.1 Constructing the target independently of the host

There are finitely many ordered lists \(\mathcal A=(a_1,\ldots,a_A)\) consisting of \(A\) partial words on \([D]\), each of support size at most \(k\), that conflict pairwise. Let \(\mathfrak A\) be the set of all such lists. We consider every such list; no uniqueness or canonical representation assumption is needed.

For each \(\mathcal A\in\mathfrak A\) form a finite simple graph \(T_{\mathcal A}\) as follows. Its vertices are all partial words \(x\) on \([D]\cup\{\diamond\}\) of support size at most \(k\) that conflict with every anchor word \(a_i\), where the latter have unspecified \(\diamond\) coordinates. Two distinct word vertices are adjacent precisely when they conflict. This graph has no loops because no word conflicts with itself.

A graph homomorphism between simple graphs is a map of vertices that sends every input edge to a target edge; there is no requirement on nonedges. By the compression in §3 and the exact representation lemma,
\[
 \lambda_r(G(H))\le k
      \quad\Longleftrightarrow\quad
      H\longrightarrow T_{\mathcal A}
              \text{ for some }\mathcal A\in\mathfrak A.                 \tag{3}
\]
Forward, take the compressed words and their actual anchor configuration. Reverse, use the assigned words from a homomorphism, together with the anchor words; all host edges are conflicts, so Lemma 2 produces the required cover. This reverse direction does not use any probabilistic approximation.

Let \(T\) denote the disjoint union of all graphs \(T_{\mathcal A}\) (with distinct copies even if target words coincide across lists). It is a finite graph depending only on \(r,k\). If \(H\) is connected and nonempty, a homomorphism from \(H\) into \(T\) lands entirely in one connected component and thus in one \(T_{\mathcal A}\). For connected inputs, (3) becomes the exact equivalence
\[
          \lambda_r(G(H))\le k\quad\Longleftrightarrow\quad H\to T.       \tag{4}
\]
We do not assert (4) for arbitrary disconnected \(H\), where components of \(H\) might choose different anchor configurations.

### 3.2 The target is nonbipartite

Consider the \(r^k\) distinct full words on just the first \(k\) anchor coordinates (these coordinates exist, since \(D=kA\ge k\)), all remaining coordinates unspecified. They conflict pairwise. Choose any \(A\) of them as the anchor list \(\mathcal A\). The remaining \(r+1\) words conflict with every anchor and each other, and their support size is exactly \(k\). Therefore they form a clique \(K_{r+1}\) in \(T_{\mathcal A}\), and hence in \(T\). Since \(r+1\ge3\), \(T\) has a nonbipartite connected component.

The existence of a nonbipartite component, not an exact chromatic number of this huge target, is what the complexity proof requires.

## 4. Connected homomorphism hardness and the reduction

For a fixed finite undirected loopless target \(F\), the Hell–Nešetřil dichotomy [HN] states that the problem \(H\to F\) is NP-complete when \(F\) is nonbipartite and polynomial-time solvable when \(F\) is bipartite. We need connected input graphs to apply (4). Here is a direct many-one reduction establishing the exact required version, without relying on a connected-input formulation of the dichotomy.

Choose a nonbipartite connected component \(C\) of \(T\) from any maximal equivalence class, for the relation of mutual homomorphism, in the finite preorder on the nonbipartite connected components in which \(C_1\preceq C_2\) means \(C_1\to C_2\). Such a class exists. No nonbipartite graph maps to a bipartite graph, since a homomorphism into a bipartite graph would pull back a 2-coloring. Thus this choice has the property
\[
 \text{if }C\to D'\text{ for a connected component }D'\text{ of }T,
                        \text{ then } D'\to C.                        \tag{5}
\]
The component \(C\) is fixed once \(r,k\) are fixed. It is nonbipartite and loopless. Ordinary \(C\)-colorability is therefore NP-complete by [HN].

There is an integer \(L\), depending only on \(C\), such that every ordered pair of vertices of \(C\) is joined by a walk of length exactly \(L\). For completeness, fix a vertex \(w\) on an odd cycle of length \(o\) in \(C\). For every ordered pair \(u,v\), pick walks from \(u\) to \(w\) and from \(w\) to \(v\) of lengths \(d_u,d_v\) (for example shortest paths). The concatenation has length \(d_u+d_v\); traversing the odd cycle between the two paths gives length \(d_u+d_v+o\) of the opposite parity. Choose once a common \(L\ge2\max_x d_x+o+2\). Choose the concatenated walk of the same parity as \(L\), and add an appropriate number of two-edge backtracks along an edge incident to \(w\). This yields the required exact length \(L\), including when \(u=v=w\).

Given an arbitrary input graph \(J\) for \(C\)-colorability, add a disjoint dedicated copy of \(C\), with a specified vertex \(c_0\) in it. For every connected component of \(J\), select one vertex and connect it to \(c_0\) by a new simple path of length \(L\), using fresh internal vertices for each such path. Call the resulting graph \(H(J)\). It is simple and connected; it contains \(J\) and the dedicated copy of \(C\) as subgraphs. Its size is linear in the size of \(J\), up to constants depending on \(C\). The same construction with no attached paths works for the empty \(J\).

If \(J\to C\), map the dedicated copy identically into \(C\). The chosen endpoint of every path can be mapped to its prescribed image in \(C\), and the other endpoint to \(c_0\); an exact length-\(L\) walk exists by the preceding argument, extending the homomorphism over that path. Thus \(H(J)\to C\subseteq T\).

Conversely, if \(H(J)\to T\), connectedness implies its entire image belongs to a connected component \(D'\) of \(T\). Its dedicated copy of \(C\) gives \(C\to D'\). Property (5) gives \(D'\to C\). Restricting the original map to \(J\) and composing gives \(J\to C\).

We have proved the polynomial many-one equivalence
\[
                          J\to C\quad\Longleftrightarrow\quad
                          H(J)\to T.                                 \tag{6}
\]
This also proves NP-hardness of \(T\)-colorability on connected input graphs. In particular, there is no need to combine separate oracle calls for separate components of \(J\).

Finally transform \(J\) into the host \(G(H(J))=H(J)\vee K_A\). It is connected and has the required universal clique. By (4) and (6),
\[
        J\to C\quad\Longleftrightarrow\quad
        \lambda_r\big(H(J)\vee K_A\big)\le k.                           \tag{7}
\]
All constants in this reduction depend only on the fixed \(r,k\). The target graphs, a maximal \(C\), and \(L\) can be selected by finite exhaustive calculations independent of the input. Thus (7) is a valid uniform polynomial many-one reduction for each fixed pair. No efficiency of computing \(T\) as \(r,k\) vary is claimed or needed. Membership in NP was established in §2, and Theorem 1 follows.

## 5. The boundary cases and exact implications

If \(k=1\), every vertex incident to an edge must occur in the guest covering that edge. Along a connected component of the host containing edges, the guest index must therefore be the same at every vertex. The component must be \(r\)-colorable. Conversely, an \(r\)-coloring of the host is a single guest covering all edges, giving load one. Isolated vertices cause no difficulty. Thus \(\lambda_r(G)\le1\) is equivalent to \(r\)-colorability. Bipartiteness (\(r=2\)) is polynomial; fixed \(r\ge3\) vertex coloring is NP-complete (also by the fixed-target dichotomy with \(K_r\)). This proves the stated full fixed-parameter phase.

For \(r=2,k=2\), our result recovers the already proved [S, Theorem 3.14], which has the simpler exact 3-colorability reduction. We give no novelty claim for that individual case. For \(r=2,k\ge3\), Theorem 1 gives all cases asked in Conjecture 3.15 and [GS, Question 47]. For each \(r\ge3\), it establishes NP-completeness for every fixed \(k\ge2\), strengthening the variable-\(k\) content of Conjecture 8.2. Both the fixed-\(k\) theorem and the general construction are new scope relative to the actual cited thesis.

The proof does not settle [S, Conjecture 3.16], which asks whether joining two copies of the same graph always increases its local bipartite covering number by one, nor [S, Question 8.1] on a bound in terms of fractional chromatic number. It does not establish a complexity phase for complete multipartite guest classes (including [GS, Question 48]) or for edge-disjoint partitions. In those variants the extra conflicts produced by the coordinate merge could be impermissible. It does not establish the separate open rank-three nondistinct intersection-graph recognition question, which concerns complete graph guests rather than arbitrary \(r\)-colorable guests.

## References and novelty scope

[S] Lucas Schwebler, *Graph Coverings: Algorithms, Complexity and Structural Results*, bachelor's thesis, Karlsruhe Institute of Technology, March 13, 2026. Actual primary PDF directly read: https://i11www.iti.kit.edu/_media/teaching/theses/ba-schwebler-2026.pdf. In Section 3.2, Lemma 3.12 and Theorem 3.14 establish the fixed \(k=2\) bipartite case. The general fixed-\(k\) question is Conjecture 3.15, restated in Section 8.1 (pp. 55–56), and the \(r\)-partite generalization is Conjecture 8.2 in the same section. The earlier product probability/fractional chromatic argument, Theorem 3.6, and the partial words of Lemma 3.12 are explicitly credited. Our different anchor choice and compression leave a finite target without requiring its exact chromatic number.

[GS] Miriam Goetze and Lucas Schwebler, *On the Computational Complexity of Local and Global Covering Numbers*, arXiv:2607.18833v1, July 21, 2026, https://arxiv.org/html/2607.18833v1. Actual primary Section 6.2, Question 47 directly read: the authors explicitly identify the fixed bipartite cases k≥3 as open after Theorem 4 proves k=2. Question 48 is complete-bipartite covering and is not treated by our proof. The product/fractional-color lower-bound mechanism (their Theorem 2) is also credited.

[KU] Kolja Knauer and Torsten Ueckerdt, *Three ways to cover a graph*, Discrete Mathematics 339 (2016), 745–758. The local graph covering framework and terminology are credited.

[HN] Pavol Hell and Jaroslav Nešetřil, *On the complexity of H-coloring*, Journal of Combinatorial Theory, Series B 48 (1990), 92–110. The fixed loopless graph homomorphism dichotomy is the imported classical complexity theorem, not a claim proved here. Our §4 gives the connected-input reduction needed for the particular finite target constructed in §3.

Actual primary direct checks include both [S] and [GS]. Current scoped prior check: fresh full-record WRS 14,045 and AIRR 5,355 (27,800,220 bytes), 06:40 UTC January 2, 2027, broad Schwebler/local partite/bipartite cover/k-local aliases, zero exact matching records. Current focused searches found [S] and [GS] as the exact problem statements, no later solution. Canonical own main tree 2515151ee0d48ee21401bc397996bee5d3dde4c8, broad Schwebler/Local-(Bipartite|Multipartite|Partite)-Cover/GraphCovering-Local aliases, zero relevant folders. Both gates scoped GREEN. Both peer reviewers independently reconstructed the 19,508-byte mathematical core, and the research director independently reconstructed the integrated 21,172-byte version, including exact arbitrary-subgraph conflict representation, complete cylinder and coordinate merge argument, finite nonbipartite target, homomorphism-maximal component and exact-length walk connection, NP membership and all boundary cases, without finding a gap. These are independent internal mathematical reviews, not external peer review or formal verification. The proof is explicitly scoped to the exact guest interpretation in [S].

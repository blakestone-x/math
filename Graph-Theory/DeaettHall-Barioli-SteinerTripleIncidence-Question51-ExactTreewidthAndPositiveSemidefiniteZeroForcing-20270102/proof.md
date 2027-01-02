# Exact treewidth and positive semidefinite zero forcing for every Steiner triple system incidence graph

2 January 2027. Manuscript with independent mathematical reconstruction.

## Abstract

Deaett and Hall, *Discrete Mathematics* 340 (2017), Question 5.1, ask whether the positive semidefinite zero forcing number of the incidence graph of a Steiner triple system of order \(v\) is always \(v-2\), after their computation for all 84 systems of orders 7, 9, 13 and 15. We prove the affirmative answer for every order \(v\ge3\). In fact the treewidth is also exactly \(v-2\). The proof is combinatorial: deleting at most \(v-3\) vertices leaves one connected component containing all but at most one remaining point. Orient the underlying tree of a putative low-width decomposition toward these components. A sink bag forces a small exceptional partition, which the unique-pair property excludes. The upper zero forcing bound is an explicit three-step strategy, and we include the elementary tree-decomposition proof of the known inequality \(\operatorname{tw}(G)\le Z_+(G)\).

## 1. Definitions and statement

A Steiner triple system on a set \(P\) of \(v\) points is a family \(\mathcal B\) of three-element blocks such that each distinct unordered pair of points belongs to exactly one block. Assume \(v\ge3\). Its incidence graph \(G\) has vertex set \(P\sqcup\mathcal B\), with an edge between a point and a block exactly when the point belongs to that block. The number of blocks is \(b=v(v-1)/6\).

A positive semidefinite zero forcing process starts with some blue vertices and all others white. A blue vertex \(u\) may force a white vertex \(w\) if \(w\) is the only neighbor of \(u\) in the connected component of the induced white graph containing \(w\). The least initial number of blue vertices permitting all vertices to turn blue is \(Z_+(G)\).

A tree decomposition consists of a finite nonempty tree \(T\) and bags \(X_t\subseteq V(G)\), \(t\in V(T)\), such that the bags cover the graph's vertices, every edge belongs to a common bag, and for each graph vertex the bags containing it induce a connected nonempty subtree of \(T\). Its width is \(\max_t|X_t|-1\), and treewidth is the minimum width.

**Theorem.** For every Steiner triple system of order \(v\ge3\), its incidence graph satisfies
\[
                     \operatorname{tw}(G)=Z_+(G)=v-2.
\tag{1}
\]
In particular Deaett–Hall Question 5.1 is answered affirmatively. The exact zero-forcing rank bound is \(|V(G)|-Z_+(G)=b+2\); this is weaker by one than their lower bound \(b+3\) for minimum semidefinite rank when \(v\ge7\), and the difference can be unbounded in the affine systems by our separate [projective-cap argument](https://github.com/blakestone-x/math/blob/60fe06b002fc13891444a2e309762eec992dc3ba/Graph-Theory/DeaettHall-HesseSIC-SteinerTripleIncidence-MinimumSemidefiniteRank-Question53ExactOrderNine-ProjectiveCapLowerBounds-20270102/proof.md). The present theorem does not say the actual semidefinite rank is determined by order.

The source is Deaett–Hall, *Orthogonal representations of Steiner triple system incidence graphs*, Discrete Mathematics 340 (2017), 3044–3054, DOI 10.1016/j.disc.2017.07.009, actual author PDF https://arxiv.org/pdf/1708.07741, §5, Table 5.1 and Question 5.1, PDF p. 11. Their exactly stated question follows the enumeration \(Z_+(G)=5,7,11,13\) for respectively all systems with \(v=7,9,13,15\). The inequality \(\operatorname{tw}(G)\le Z_+(G)\) is the classical treewidth/PSD-forcing relationship of Barioli–Barrett–Fallat–Hall–Hogben–Shader–van den Driessche–van der Holst, *Parameters related to tree-width, zero forcing, and maximum nullity of a graph*, J. Graph Theory 72 (2013), 146–177, DOI 10.1002/jgt.21637. We give a short direct proof below, rather than require access to their larger parameter theorem.

## 2. Small separators leave a dominant point component

**Lemma 2.** If \(S\subseteq V(G)\) with \(|S|\le v-3\), let \(W=P\setminus S\), \(w=|W|\), and \(q=|S\cap\mathcal B|\). There is a unique connected component of \(G-S\) containing at least \(w-1\) points of \(W\).

Proof. The size inequality gives \(q\le w-3\), in particular \(w\ge3\). Let \(A,B\) be any partition of \(W\) into unions of the point sets of connected components of \(G-S\). For each \(a\in A,b\in B\), the unique block containing their pair must lie in \(S\). Otherwise the length-two incidence path between \(a\) and \(b\) survives in \(G-S\), contradicting their belonging to different components. Each block in \(S\) contains at most two pairs crossing the partition \(A,B\), because a three-element set has at most two pairs across any bipartition. Consequently
\[
                     |A||B|\le 2q\le2(w-3).
\tag{2}
\]
If \(w\ge4\) and each side has at least two points, then \(|A||B|\ge2(w-2)\), a contradiction. If no connected component has at least \(w-1\) points, then either some component has between two and \(w-2\) points, yielding such a partition immediately, or every component has at most one point, so a partition into two points and the remaining \(w-2\) points is again available. Components containing no points can be ignored. This excludes the assumption for \(w\ge4\). When \(w=3\), \(q=0\); every pair is connected by its surviving block, so all three points belong to one component. Finally two distinct components cannot each contain at least \(w-1\) of \(w\ge3\) points. This proves existence and uniqueness. \(\square\)

## 3. Treewidth lower bound by orienting a decomposition

Suppose for contradiction that a tree decomposition of width at most \(v-3\) exists, so every bag has at most \(v-2\) vertices. If two adjacent bags satisfy \(X_t\subseteq X_u\) (including equality), contract their tree edge and keep the larger bag. Vertex and edge coverage is unchanged, and each occurrence subtree is mapped onto a connected occurrence subtree. Repeat until no adjacent bag contains the other. This terminates in a finite nonempty tree; a single bag is permitted by the following argument.

For each tree edge \(tu\), put \(S_{tu}=X_t\cap X_u\). Its size is at most \(v-3\), because it is a proper subset of each endpoint bag and each bag has size at most \(v-2\). Removing the edge from \(T\) leaves two sides, one containing \(t\) and one containing \(u\). Every graph vertex outside \(S_{tu}\) has its entire occurrence subtree on one side: if it occurred on both, connectedness forces it into both endpoint bags. No graph edge connects vertices assigned to different sides, since both endpoints must occur together in some bag. Thus each component of \(G-S_{tu}\) lies wholly on one side.

Apply Lemma 2 to \(S_{tu}\). Orient the tree edge toward the side with the unique component containing all but at most one of the points not in \(S_{tu}\). The other side contains at most one point outside \(S_{tu}\). This gives an orientation of every edge of a finite tree, hence there is a sink \(t\), a vertex with no outgoing edge (follow any outgoing edges until they terminate; cycles are impossible).

Set \(X=X_t\), \(W=P\setminus X\), \(w=|W|\), \(q=|X\cap\mathcal B|\). We have
\[
                         q\le w-2,\quad w\ge2.
\tag{3}
\]
Every graph vertex outside \(X\) occurs wholly in one branch of \(T-t\) by connectedness; no graph edge outside \(X\) connects different branches, by common-bag coverage. Each such branch contains at most one point of \(W\). Indeed, for its first edge \(tu\), the sink orientation is from the branch toward \(t\), and the branch side has at most one point outside \(S_{tu}\), hence at most one outside \(X\). In particular any two distinct points of \(W\) lie in different branches (if \(T\) consists of only one bag, the existence of even a single point outside \(X\) is already impossible).

Their unique common block must therefore lie in \(X\). Each of the \(q\) block vertices in \(X\) accounts for at most three unordered pairs of \(W\), so
\[
                         \binom w2\le 3q\le3(w-2).
\tag{4}
\]
For \(w=2\) this is impossible, and for \(w\ge5\) it is impossible since \(w(w-1)>6(w-2)\), equivalent to \((w-3)(w-4)>0\). If \(w=4\), equality throughout (4) requires precisely two distinct blocks contained entirely in \(W\), each covering three pairs. But any two three-subsets of a four-set share at least two points, and hence one pair, which violates the Steiner unique-pair property. This excludes \(w=4\).

The only remaining possibility is \(w=3,\ q=1\), and the sole block in \(X\) must be exactly the block \(Q=W\): either (4) is equality, or the three pairs cannot be covered. Pick \(y\in W\), and let \(tu\) be the first edge of the branch in which \(y\) occurs. Let \(S=S_{tu}\subsetneq X\). If any point \(x\in X\cap P\) were omitted from \(S\), then \(x\) lies on the \(t\)-side of this edge, whereas \(y\) lies on the \(u\)-side and neither lies in \(S\). Their unique common block must consequently be in \(S\), just as in Lemma 2. But the only block in \(X\) is \(Q=W\), which does not contain \(x\). This contradiction proves that \(S\) contains every point of \(X\). Since \(S\) is a proper subset of \(X\), it must omit the sole remaining vertex \(Q\). Thus \(Q\) lies on the \(t\)-side outside \(S\), whereas \(y\) lies on the other side outside \(S\). The incidence edge \(Qy\) then crosses the separation, also impossible. This excludes the last case and proves
\[
                              \operatorname{tw}(G)\ge v-2.
\tag{5}
\]
The argument actually uses only exact pair coverage and block size three; neither a classification of designs nor asymptotic regularity is needed.

## 4. Forcing upper bound and the known treewidth inequality

Choose any distinct points \(x,y\), and let \(Q=\{x,y,z\}\) be their unique block. Start with all points except \(x,y\) blue, using \(v-2\) initial vertices. Initially every block is white. The component of the white induced graph containing \(x\) and \(y\) has exactly those two point vertices and all blocks incident to either. The blue point \(z\) is adjacent to just one block in this component, namely \(Q\), by uniqueness of both pairs \(zx,zy\). Hence \(z\) may force \(Q\) blue. In the remaining white graph, \(x\) and \(y\) lie in different components because no other block contains both and there are no other white points. The blue block \(Q\) can force each of \(x,y\) in turn. All remaining white vertices are block vertices and therefore isolated in the white graph, each with a blue point neighbor. These can all be forced. We have proved
\[
                                    Z_+(G)\le v-2.
\tag{6}
\]

For completeness, here is a direct elementary proof of the known general inequality \(\operatorname{tw}(H)\le Z_+(H)\) for any nonempty finite graph \(H\). Take a PSD zero forcing set \(B\) of size \(k\), with a successful chronological list of forces, and make \(B\) the initial bag. For each component \(C\) of \(H-B\), its entire outside neighborhood \(N(C)\) lies in the bag and has size at most \(k\). Recursively consider a not-yet-removed connected component \(C\), whose outside neighborhood \(D=N_H(C)\) lies in its parent bag and has size at most \(k\). Use the earliest force of the chronological list whose target \(w\) is in \(C\); its source \(u\) is outside \(C\), hence in \(D\). Since no vertex of \(C\) yet became blue in the original chronology before this force, all vertices of \(C\) are in the same white component of that chronology. The PSD rule thus implies \(u\) has exactly one neighbor in \(C\), namely \(w\). (Forces outside \(C\) may have occurred before this step in the original chronology; they do not affect the argument.) Attach the bag \(D\cup\{w\}\) of size at most \(k+1\). For each connected component \(C'\) of \(H[C\setminus\{w\}]\), every outside neighbor belongs to
\[
                               (D\setminus\{u\})\cup\{w\}.
\]
The inclusion follows from component separation and the absence of any other \(u\)-neighbor in \(C\). So the child boundary has size at most \(k\) and is contained in the new bag, allowing recursion. The same earliest-target reasoning remains valid at each child, even if unrelated components would be interleaved in the original chronology. Each recursive step removes a vertex, so the procedure terminates.

The bags cover all vertices; every edge is covered when its later removed endpoint is added (if both endpoints are initial, the initial bag covers them). The occurrence bags of any vertex form a connected tree: at its introduction, it appears in the corresponding bag, and it can occur in a child only as a boundary vertex already present in the parent; once it is absent from a branch bag it cannot reappear farther down the branch. Different branches containing it are thus joined through bags containing it. This verifies all tree-decomposition requirements and gives width at most \(k\). Minimizing over initial sets proves the claimed inequality. Apply it to (5) and (6) to conclude (1).

## 5. Scope

This resolves Question 5.1 independently of the semidefinite representation constructions; it neither assumes nor asserts the affirmative answer to Question 5.2 (variation of true minimum semidefinite rank among same-order systems). The inequality between treewidth and PSD forcing is prior, and the explicit initial-point forcing argument is elementary. The crucial structural result is the exact treewidth lower bound for all triple systems, obtained from the small-separator dominance and the exceptional sink-bag analysis. The source's prior finite PSD forcing computations are fully credited. Verification: independent cold reconstructions by the director, prior and combinatorics lanes each passed the complete mathematical draft, including the exceptional sink case and the self-contained inequality between treewidth and PSD forcing. Fresh direct current searches and dual-ranked native WRS (14,045 records) and AIRR (5,391 records) checks on January 2 found no exact antecedent for the stated PSD forcing or treewidth theorem. The closest AIRR December 18 and 19 work on zero forcing and maximum nullity on bipartite graphs with one cubic part concerns ordinary zero forcing and unrestricted symmetric maximum nullity, not PSD zero forcing or treewidth (December 18 primary PDF and December 19 native metadata checked; PDF unavailable for the latter). The own repository at the current gate contained only the separately published Question 5.3 work, not an answer to 5.1. These are scoped prior checks and internal reconstructions, not external peer review.

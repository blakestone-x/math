# Equality in the local-clique-cover/chromatic inequality: the clique-chromatic case and a reduction to small critical cores

Blake Stone, January 2, 2027.

## 1. Statement and exact scope

For a finite simple graph \(G\), let \(\ell(G)\) be its local edge-clique cover number, \(\chi(G)\) its chromatic number, \(\omega(G)\) its clique number, \(\nu(G)\) its matching number, and \(\theta(G)=\chi(\overline G)\) the minimum size of a vertex partition into cliques. A nonempty graph \(H\) is called NG if
\[
\theta(H)+\chi(H)=|V(H)|+1.
\]
Davoodi [D] proved Javadi's inequality \(\ell(G)+\chi(G)\le |V(G)|+1\), and showed that every equality graph has a universal vertex. His concluding §6 explicitly leaves the equality classification open.

We prove the following partial classification and structural reduction.

**Theorem.** Let \(G\) have at least two vertices, and let \(U\) be its set of all universal vertices. Put \(H=G-U\). Then:

1. If \(G\) is complete, it attains equality. If \(U\ne\varnothing\) and \(H\ne\varnothing\) is NG, it attains equality.
2. If \(\chi(G)=\omega(G)\), these are exactly the equality cases.
3. The same exact criterion holds whenever \(U\ne\varnothing\) and \(\chi(H)\le3\).
4. If the general criterion fails, then there is a nonempty, universal-free, vertex-critical graph \(H\) with \(h=\chi(H)\ge4\),
\[
|V(H)|\le 2h-1,\qquad \omega(H)<h,\qquad
\theta(H)\le |V(H)|-h,\qquad \nu(H)<h,
\]
such that \(\ell(K_1\vee H)=|V(H)|+1-h\). If its complement is connected, its order is exactly \(2h-1\).

The general criterion is a conjecture, not a theorem here. No claim is made to solve the remaining critical-core case. The NG sufficient family is immediate from [D], and is credited as such; the restricted converses and critical-core reduction are the new assertions.

## 2. Preliminary facts and the complete clique-chromatic case

We use [D, Theorems 1.1 and 1.2, Corollary 1.3, Lemmas 4.1 and 5.1] in exactly the following forms. With \(r(F)=|V(F)|+1-\chi(F)\), there is an edge-clique cover in which universal vertices have load at most \(r(F)\), all other vertices load at most \(r(F)-1\). For nonempty \(F\),
\[
\ell(K_a\vee F)\le \max(\ell(F),|V(F)|-\nu(F))\quad(a\ge1).
\]
For any nonuniversal vertex \(v\) of a graph \(F\), its open neighborhood admits a vertex clique partition of size at most \(r(F)-1\). Universal vertices in an equality graph necessarily exist.

If \(H\) is nonempty and there are \(a\ge1\) universal vertices, \(G=K_a\vee H\). An edge-clique cover of \(G\), restricted to the cliques containing any fixed universal vertex, gives a clique cover of the vertices of \(H\); hence \(\ell(G)\ge\theta(H)\). Moreover \(r(G)=|V(H)|+1-\chi(H)\). Thus the NG sufficient condition follows immediately from [D]. If \(G\) is complete of order at least two, its one-clique cover attains equality (its nonzero edge set requires at least one clique).

For the converse assume \(\chi(G)=\omega(G)\), \(G\) is noncomplete, and \(U\ne\varnothing\). Choose a maximum clique \(Q\), which necessarily contains all universal vertices. Set \(R=V(G)\setminus Q\), \(t=|R|\ge1\). Thus \(r(G)=t+1\).

Start with the standard covering construction [BDGT; D, Lemma 2.1]: include \(Q\), include all cliques
\[
C_x=\{x\}\cup(Q\cap N(x)),\quad x\in R,
\]
and cover every edge within \(R\) individually. Each vertex of \(R\) has at most \(1+(t-1)=t\) incidences. Each vertex of \(Q\setminus U\) has at most \(t\), because it misses at least one vertex of \(R\). A vertex of \(U\) has \(t+1\).

If \(xy\) is an edge in \(R\), replace \(C_x,C_y,\{x,y\}\) by
\[
\begin{split}
D&=\{x,y\}\cup(Q\cap N(x)\cap N(y)),\\
C'_x&=\{x\}\cup((Q\cap N(x))\setminus N(y)),\\
C'_y&=\{y\}\cup((Q\cap N(y))\setminus N(x)).
\end{split}
\]
Omit singletons when they cover no edge. Internal edges of the original cliques on \(Q\) are already covered by \(Q\); all other removed edges are covered by these three replacement cliques. The two endpoint loads do not increase (each was in its own \(C\) and the edge \(xy\)). Loads on \(Q\) do not increase and those on every universal vertex decrease by one. Hence \(\ell(G)\le t\), strictly below equality.

It remains to consider independent \(R\). Put \(Q_0=Q\setminus U\). If some \(q\in Q_0\) has no neighbor in \(R\), then any vertex clique partition of \(H\) needs \(t\) different blocks for the independent set \(R\), and an additional block for \(q\). Since \(Q_0\) is a clique and the singleton \(R\) vertices complete a partition, \(\theta(H)=t+1=r(G)\). Thus \(H\) is NG.

Otherwise every \(q\in Q_0\) has a neighbor in \(R\). Assign each such \(q\) to one neighbor in \(R\); together with the vertices of \(R\) these form a clique partition, so \(\theta(H)=t\). In the standard cover replace \(Q\) by \(Q_0\), keeping every \(C_x\). Edges from \(U\) to \(Q_0\) are covered because each \(q\in Q_0\) has an outside neighbor. Edges within \(U\) are covered by any \(C_x\) if such edges exist. All other edges keep their original coverage. Every universal vertex now has load \(t\), and no other load increases. This is strict, proving part 2. The case \(Q_0=\varnothing\) is included.

## 3. Low chromatic core

Suppose \(H\ne\varnothing\) has no universal vertex and \(h=\chi(H)\le3\). For \(h\le2\) one has \(\omega(H)=h\); likewise if \(h=3\) and \(H\) contains a triangle. These cases are covered by part 2 after adjoining universal vertices.

In the remaining case \(H\) is triangle-free and 3-chromatic. If \(\nu(H)\ge3\), [D, Lemma 4.1] and the nonuniversal vertex bound on \(H\) give
\[
\ell(K_a\vee H)\le\max(|V(H)|-3,|V(H)|-\nu(H))\le |V(H)|-3<r(K_a\vee H).
\]
If instead \(\nu(H)\le2\), choose a shortest odd cycle. It is chordless and of length at least five; a longer odd cycle gives a matching of at least three edges. So the cycle is \(C_5\). Any edge from outside the cycle to it forms a matching of three edges by adjoining a perfect matching of the other four cycle vertices. Any edge with both endpoints outside also forms such a matching with two disjoint cycle edges. Thus \(H\) consists precisely of this \(C_5\) and isolated vertices. If there are \(c\) isolates, \(\theta(H)=3+c,\ \chi(H)=3,\ |V(H)|=5+c\), and \(H\) is NG. This proves part 3.

## 4. A partition-compatible cover of every NG graph

The next lemma permits the minimal-counterexample reduction without assuming an unrestricted strengthening of Davoodi's theorem.

**Lemma.** Let \(F\) be a nonempty NG graph and \(q=\theta(F)=|V(F)|+1-\chi(F)\). Let \(\mathcal P\) be any fixed minimum vertex clique partition of \(F\). There is a clique cover of \(K_1\vee F\), with apex \(u\), such that:
- \(u\) has load \(q\), and the \(q\) occurrences containing it have a bijection with the blocks of \(\mathcal P\), each occurrence containing its corresponding block;
- each vertex of \(F\) has load at most \(q\), and each nonuniversal vertex of \(F\) has load at most \(q-1\).

Here singleton cliques in \(F\) may be used as an occurrence before adjoining the apex. The distinctness of the selected occurrences refers to the indexed covering family.

**Proof.** Use the exact classical ABC description of NG graphs [CT, Theorem 3.2]: \(A\ne\varnothing\) is a clique, an independent set, or a \(C_5\); \(B\) is a clique; \(C\) is independent; \(B\) is complete to \(A\), and \(C\) anticomplete to \(A\). Edges between \(B,C\) are arbitrary subject to the ABC condition. Write \(c=|C|\).

Case 1: \(A\) is a clique. Then \(q=c+1\), since \(C\) is independent and any vertex of \(A\) requires a distinct block; these bounds are attained by \(A\cup B\) and the \(c\) singletons. Every minimum partition therefore has a distinguished block containing all \(A\), and a block indexed by each vertex \(x\in C\); other vertices in any block belong to \(B\). Use the clique \(A\cup B\) and, for every \(x\in C\), \(\{x\}\cup(N(x)\cap B)\). These are all selected occurrences to which \(u\) is added. They contain the corresponding blocks. Their union covers all edges. A vertex in \(C\) has load one; a vertex in \(A\cup B\) has at most \(q\), strictly less if it misses a vertex of \(C\). Nonuniversal vertices of \(A\cup B\) necessarily miss such a vertex. If \(q=1\), the entire graph is complete and no nonuniversal load bound is needed; otherwise a vertex in \(C\) has load at most \(q-1\).

Case 2: \(A\) is independent. Then \(I=A\cup C\) is independent and \(q=|I|\), because all of \(B\) can be assigned to a single vertex of \(A\). Every minimum partition has one block corresponding to each \(x\in I\). Use precisely the cliques \(\{x\}\cup(N(x)\cap B)\), adjoining \(u\) to all. They cover \(B\) internally, since \(A\ne\varnothing\) and each vertex of \(A\) is complete to \(B\). All other edges are covered. The incidences at a vertex of \(B\) equal its number of neighbors in \(I\), at most \(q\) and at most \(q-1\) if nonuniversal. The vertices of \(I\) have load one. The order-one partition boundary is again complete.

Case 3: \(A=C_5\). Here \(q=c+3\), because any partition of the cycle needs three cliques, which cannot meet \(C\), and \(B\) may all be put in one cycle clique. A minimum partition thus has \(c\) blocks indexed by the vertices of \(C\), and three blocks whose restrictions to \(A\) consist of two disjoint edges and the remaining singleton. Choose these two edges and one of the edges incident with the singleton. These three edges of the cycle are distinct. Use their three unions with \(B\), as well as \(\{x\}\cup(N(x)\cap B)\) for every \(x\in C\), as the \(q\) selected cliques to which \(u\) is added. Use the other two cycle edges as bare cliques, not containing \(u\). The selected cliques contain their assigned partition blocks because all vertices of \(B\) meet all of \(A\). Every edge is covered: in particular \(B\) is covered internally and all edges from \(B\) to \(A\) are covered because the selected edges cover \(A\). Each cycle vertex is in exactly its two cycle-edge occurrences; each \(C\) vertex has load one. A vertex of \(B\) has load \(3+|N(x)\cap C|\), at most \(q\), and strictly less if nonuniversal. This proves the lemma. \(\square\)

## 5. Minimal non-NG equality core is vertex-critical

The following uses the lemma in a one-vertex extension, not an assumption that all graphs have an optimal cover extending an arbitrary vertex clique partition.

If the proposed general criterion fails, choose a nonempty graph \(H\) of minimum order \(m\) such that \(K_1\vee H\) attains equality but \(H\) is not NG. This graph has no universal vertex. Indeed, if it had \(s\ge1\) universal vertices, deleting all of them leaves a nonempty graph \(J\) (otherwise \(H\) is complete and NG). We have \(\chi(H)=s+\chi(J)\), \(\theta(H)=\theta(J)\). Also
\[
\ell(K_{s+1}\vee J)=\ell(K_1\vee J).
\]
The inequality from left to right follows by restricting to an induced subgraph. For the reverse, add all the new universal twins to every occurrence containing the old apex; every required edge is covered, and old loads are unchanged. There is at least one apex occurrence because \(J\ne\varnothing\). Consequently \(J\) would be a smaller non-NG equality core, a contradiction.

Put \(h=\chi(H)\), \(r=m+1-h\). Since \(H\) is not NG, \(\theta(H)\le r-1\). Assume \(v\in H\) is not chromatically critical, and set \(F=H-v\), so \(\chi(F)=h\). By the low chromatic result, \(h\ge4\), and in particular \(F\ne\varnothing\).

If \(F\) is not NG, minimality implies that \(K_1\vee F\) has a cover of load at most \(r-2\): its chromatic bound is \(r-1\) and it is not an equality graph. Insert \(v\) by adjoining it to every block of a minimum vertex clique partition of its open neighborhood in \(K_1\vee H\). By [D, Lemma 5.1] the number of blocks is at most \(r-1\), since \(v\) is nonuniversal. Each old vertex receives at most one new incidence, giving a strict cover of the whole graph.

If \(F\) is NG, then \(\theta(F)=m-h=r-1\). Induced restriction gives \(\theta(H)\ge\theta(F)\), so necessarily \(\theta(H)=\theta(F)=r-1\). Choose a minimum vertex clique partition of \(H\). The block containing \(v\) cannot be singleton: otherwise deleting it would give a partition of \(F\) with \(r-2\) blocks. Delete \(v\) from its nonsingleton block, leaving a nonempty block \(P_0\) of the induced minimum partition \(\mathcal P\) of \(F\). By the preceding lemma choose a cover of \(K_1\vee F\) with its \(q=r-1\) apex cliques assigned bijectively to \(\mathcal P\). Remove the apex \(u\) from the occurrence assigned to \(P_0\), retaining the remaining clique to cover its internal edges. Add the new clique \(P_0\cup\{u,v\}\). Lost edges from \(u\) to members of its old occurrence outside \(P_0\) are still covered, because each such member's own partition block has another assigned occurrence. Add, for every other block \(P\) of \(\mathcal P\), the clique \(\{v\}\cup(P\cap N_H(v))\) if this covers any edge. These cliques exhaust all edges to \(v\).

The apex retains exactly \(q\) incidences. The vertex \(v\) has at most \(q\), one per block. Each old vertex receives at most one new incidence, since the blocks partition \(F\). Nonuniversal vertices of \(F\) initially have load at most \(q-1\) and thus end at most \(q\). Every universal vertex of \(F\) misses \(v\) in \(H\), for otherwise it would be universal in \(H\), contrary to the minimality reduction. Therefore those old universal vertices gain no incidence and also end at most \(q\). This produces a strict cover \(\ell(K_1\vee H)\le q=r-1\), a contradiction.

Thus \(H\) is vertex-critical. It is connected, since a disconnected critical graph could be reduced to a component attaining its chromatic number; it has minimum degree at least \(h-1\), since an \((h-1)\)-coloring after deleting a lower-degree vertex would extend. Finally, two nonadjacent vertices with identical open neighborhoods are impossible, since in a coloring after deleting either one it can reuse the other's color. These elementary facts will be used below.

## 6. Critical core size bound

If \(\nu(H)\ge h\), [D, Lemma 4.1] and Theorem 1.2 imply
\[
\ell(K_1\vee H)\le\max(m-h,m-\nu(H))\le m-h=r-1
\]
because \(H\) has no universal vertex. Thus a minimal counterexample has \(\nu(H)\le h-1\).

Suppose \(m\ge2h+1\). Take a maximum matching of size \(t\le h-1\), and let \(W\) be its unmatched vertices. Then \(|W|\ge3\) and \(W\) is independent. For any matching edge \(xy\), there cannot be edges \(wx,yw'\) with distinct \(w,w'\in W\), as these augment the matching. Therefore either one endpoint has no neighbors in \(W\), so the number of incidences to that matching edge is at most \(|W|\), or both endpoints have exactly the same single neighbor in \(W\), giving two incidences. The degree bound gives
\[
(h-1)|W|\le e(W,V(H)\setminus W)\le t|W|\le(h-1)|W|.
\]
Every inequality is equality. In particular, because \(|W|\ge3\), for each matching edge one endpoint is complete to \(W\) and the other has no neighbors in \(W\). All unmatched vertices thus have the same neighborhood, forbidden by criticality.

If \(m=2h\), the condition \(\nu(H)<h\) says there is no perfect matching. The classical Tutte perfect-matching criterion [T] supplies a vertex set \(S\) of size \(s\) such that \(H-S\) has at least \(s+2\) odd components (the parity of the number of odd components agrees with \(s\) since \(m\) is even). Necessarily \(s\le h-1\), since \(2h-s\ge s+2\). Every component of \(H-S\) has order at least \(h-s\), by the minimum degree \(h-1\). Hence
\[
2h\ge s+(s+2)(h-s)=2h+s(h-s-1).
\]
If \(0<s<h-1\) this is impossible. If \(s=0\), the existence of at least two components contradicts connectedness. If \(s=h-1\), then \(H-S\) has exactly \(h+1\) vertices and at least \(h+1\) odd components, so is independent. Every remaining vertex is adjacent to all of \(S\) by the minimum degree bound, again giving nonadjacent twins. These contradictions establish \(m\le2h-1\).

For a vertex-critical graph with connected complement, Gallai's classical order theorem [G; S] gives \(m\ge2h-1\), hence equality if the complement is connected. The clique-chromatic and low-chromatic cases already proved yield \(\omega(H)<h\) and \(h\ge4\). This finishes the asserted reduction. It does not exclude either the small decomposable or the exact-order indecomposable critical core.

## 7. Sources and current scope

[D] Akbar Davoodi, *Local Clique Covers and Chromatic Number*, arXiv:2609.07988v1, September 7, 2026, https://arxiv.org/html/2609.07988v1 . Actual Theorems 1.1 and 1.2, Corollary 1.3, Lemmas 2.1, 4.1, 5.1 and concluding §6 read. His chromatic inequality, universal-vertex necessity, matching extension, and nonuniversal endpoint bounds are imported in full, not claimed as new.

[BDGT] C. Bujtás, A. Davoodi, E. Győri and Z. Tuza, *Clique coverings and claw-free graphs*, European Journal of Combinatorics 88 (2020), 103114, https://doi.org/10.1016/j.ejc.2020.103114 . Credited through [D] for Javadi's 2012 conjecture, the claw-free result and clique-number upper bound; the latter is the starting cover of §2.

[CT] K. L. Collins and A. N. Trenk, *Nordhaus-Gaddum Theorem for the Distinguishing Chromatic Number*, Electronic Journal of Combinatorics 20(3) (2013), P46, https://arxiv.org/pdf/1203.5765 . Actual Theorem 3.2, §3, PDF pp. 6–7 gives the exact ABC characterization; the authors credit Finck and Starr–Turner for earlier characterizations. Their theorem is used directly; our partition-compatible edge-cover lemma and extension are separate.

[T] W. T. Tutte (1947), *The factorization of linear graphs*, Journal of the London Mathematical Society 22, 107–111. Classical perfect-matching criterion.

[G] T. Gallai (1963), *Kritische Graphen. II*, Magyar Tud. Akad. Mat. Kutató Int. Közl. 8, 373–395. Classical order theorem, as cited in [D].

[S] M. Stehlík (2003), *Critical graphs with connected complements*, Journal of Combinatorial Theory, Series B 89, 189–194, https://pagesperso.g-scop.grenoble-inp.fr/~stehlikm/papers/Ste03.pdf . Actual theorem extends Gallai's bound by producing a coloring of \(H-v\) in which every color class has size at least two; only the order corollary is needed here.

The fresh targeted literature and raw registry checks found [D]'s explicit open classification and the older local-cover and NG results, not the stated partial converse and critical-core reduction. Fresh 08:21 UTC WRS 14,045 and AIRR 5,366 raw records checked; no relevant local-clique-cover/NG equality title. No exhaustive priority claim. This manuscript intentionally does not present the proposed classification as established for arbitrary graphs.

## 8. Final independent verification

The Director, independent prior reviewer and independent discovery reviewer each cold reconstructed the full 18,642-byte mathematical manuscript. The two maximum-clique cover savings, low-chromatic matching/cycle case, arbitrary minimum-partition-compatible ABC cover including the five-cycle singleton, one-vertex critical reduction with formerly universal vertices missing the new vertex, maximum-matching twin argument and Tutte even-order obstruction, and Gallai connected-complement consequence all checked HARD with no gap under the explicitly credited [D] and classical antecedents. The Director independently checked the latest complete canonical repository tree for Davoodi, Javadi and local-clique-cover equality aliases and found no matching result. All reviewers expressly distinguish this partial classification and small-critical-core reduction from the still open unrestricted conjecture. The manuscript is final frozen.

# Odd chromatic numbers of line graphs are logarithmic in the root chromatic number

## 1. Exact scope and theorem

For a graph \(G\), call a vertex partition an **odd colouring** if every nonempty induced part has all degrees odd, and let \(\chi_{\rm odd}(G)\) be its minimum number of parts (infinity if no partition exists). This is the notion of Scott and Belmonte–Harutyunyan–Köhler–Melissinos, and is different from proper odd-neighbourhood colouring.

In the conference-version conclusion of [BHKM], §6, pp. 14–15 (arXiv:2303.03225, WG 2023), the authors explicitly suggest boundedness of the odd chromatic number on line graphs. The journal version [BHKM-J] removes that conclusion: we attribute the prediction to the conference/preprint only. In fact one has an exact logarithmic order, in terms of the ordinary chromatic number of the root graph. The following theorem gives both directions.

**Theorem 1.** Let \(H\) be a finite simple graph with at least one edge, and suppose each connected component with edges has an even number of edges. Write \(r=\chi(H)\ge2\) and \(q=\chi_{\rm odd}(L(H))\). Then
\[
 \left\lceil\log_2 r\right\rceil
 \le q
 \le 12\left\lceil\frac{3\log r+1}{\log(4/3)}\right\rceil. \tag{1}
\]
If \(H\) is regular (or, more generally, all vertex degrees have the same parity), the lower bound improves to
\[
 q\ge 1+\left\lceil\log_2 r\right\rceil. \tag{2}
\]
More precisely, writing \(H_0,H_1\) for the subgraphs induced by its even- and odd-degree vertices, respectively, one always has
\[
 q\ge 1+\max_{\epsilon:\,V(H_\epsilon)\ne\varnothing}
            \left\lceil\log_2\chi(H_\epsilon)\right\rceil. \tag{3}
\]
Isolated vertices of \(H\) may be ignored; the hypothesis includes no restriction on their number. The converse eligibility statement also holds: \(L(H)\) is odd-colourable if and only if each edge-containing component of \(H\) has an even number of edges.

Thus for any class of root graphs satisfying the even-edge eligibility condition, bounded line-graph odd chromatic number is equivalent to bounded ordinary chromatic number of the root graphs. For instance, \(H=K_s\) with \(s\equiv0,1\bmod4\) and \(s\ge4\) gives connected odd-colourable line graphs with
\[
 \chi_{\rm odd}(L(K_s))\ge1+\lceil\log_2 s\rceil
 \quad\text{and}\quad
 \chi_{\rm odd}(L(K_s))=O(\log s).
\]
This disproves the conference prediction, and in particular also rules out a constant bound on odd-colourable claw-free graphs. In terms of the order \(N\) of the line graph, the largest possible odd chromatic number on odd-colourable line graphs is \(\Theta(\log N)\), by the proof below. We make no claim about all claw-free graphs, the rank-width question, or the sharp multiplicative logarithmic constant. Section 7 gives the corresponding exact logarithmic order for arbitrary loopless multigraph roots, with their ordinary chromatic number replaced by that of their simple odd-multiplicity support. Section 8 proves the exact value for every eligible triangular graph, attaining the parity-signature lower bound.

## 2. Parity signatures: lower bound

For \(F\subseteq E(H)\), let \(H[F]\) denote the spanning edge subgraph with edges exactly \(F\). Its line graph is exactly \(L(H)[F]\). For an edge \(uv\in F\), simplicity gives
\[
 d_{L(H)[F]}(uv)=d_{H[F]}(u)+d_{H[F]}(v)-2.
\]
Thus an edge colour class induces an odd graph in the line graph if and only if every edge in its root edge subgraph joins vertices of opposite degree parity. This elementary translation was explicitly observed in [BHKM].

Suppose \(E(H)=F_1\dot\cup\cdots\dot\cup F_q\) is such a partition. Assign to each \(v\in V(H)\) the parity signature
\[
 p(v)=(d_{H[F_1]}(v),\ldots,d_{H[F_q]}(v))\pmod2
       \in\mathbb F_2^q.
\]
For each edge \(uv\), its colour \(i\) guarantees \(p_i(u)\ne p_i(v)\), so this is a proper colouring of \(H\) with at most \(2^q\) colours. Also
\[
 \sum_{i=1}^q p_i(v)=d_H(v)\pmod2.
\]
Since \(q\ge1\), each parity hyperplane in \(\mathbb F_2^q\) has exactly \(2^{q-1}\) vectors. Restricting to \(H_\epsilon\) proves (3), and hence (2). No assumption of properness on the original line-graph colour classes was used.

Every nonempty odd graph has even order by the handshake lemma. Intersecting an odd colouring of \(L(H)\) with any connected component preserves its odd degree property (empty intersections are allowed); consequently each component of \(L(H)\) has even order. Components of \(L(H)\) correspond exactly to edge-containing components of \(H\). This proves necessity of eligibility.

## 3. Even-edge components admit edge partitions into two-edge paths

In each connected edge-containing component \(J\) of \(H\), choose an arbitrary rooted spanning tree and orient all nontree edges arbitrarily. Process nonroot vertices from the leaves upward. For each such vertex, the only unsettled edge incident with it is its edge to its parent; orient that edge so that its total outdegree is even. This is possible because either orientation changes the outdegree at the vertex by exactly one. At the root, the sum of all outdegrees equals the even number \(|E(J)|\); all other outdegrees are even, so the root's is also even.

At every vertex pair its outgoing edges arbitrarily. Each pair is a two-edge path with that vertex as its designated center, because \(H\) is simple, and its two leaves are distinct. These paths partition the edges, though their vertices may overlap. This also proves sufficiency of eligibility by assigning a separate colour to every path: each such colour class induces a single edge in the line graph. This elementary argument avoids any appeal to matching theorems.

## 4. A small family of binary separators

Fix a proper \(r\)-colouring \(\kappa:V(H)\to[r]\). There is a family of binary maps \(f_j:[r]\to\{0,1\}\), \(1\le j\le t\), where
\[
 t=\left\lceil\frac{3\log r+1}{\log(4/3)}\right\rceil,
\]
such that for every triple \((a,b,c)\in[r]^3\) with \(a\ne b\) and \(a\ne c\) (but possibly \(b=c\)), some \(j\) satisfies
\[
 f_j(a)\ne f_j(b)=f_j(c). \tag{4}
\]
Indeed, one uniformly random independent binary assignment has probability \(1/4\) of (4) if the three labels are distinct, and probability \(1/2\) if \(b=c\). For \(t\) independent maps, the probability any one triple fails is at most \((3/4)^t\). There are at most \(r^3\) triples. The union bound is at most \(r^3(3/4)^t\le e^{-1}<1\), so the desired family exists. If given an \(r\)-colouring, the maps can also be found by conditional expectations in polynomial time in \(r\): after each bit is fixed, the expected number of unresolved triples is the sum of their explicit conditional failure probabilities, and at least one bit choice does not increase it. Once all bits are fixed the integer number of failures is below 1. This observation concerns only the separator family, not finding an optimal ordinary colouring.

## 5. Leaf-pair multigraph lifting: upper bound

We use the established odd edge-colouring theorem of Lužar–Petruševski–Škrekovski [LPS]: every finite connected loopless multigraph admits an edge partition into at most six classes, each class having odd degree at every vertex incident with an edge of that class. The same holds for disconnected loopless multigraphs by taking the union of equally labelled colour classes from its components. Parallel edges are permitted and are counted individually; isolated vertices impose no restriction. This is the exact distinction from odd *vertex* colouring in the line-graph problem.

Take the edge-partition into designated two-edge paths from §3. For a path with center \(v\) and leaves \(u,w\), the proper colouring ensures \(\kappa(v)\ne\kappa(u),\kappa(w)\). Choose, for example, its least separator index \(j\) satisfying (4) for these colours, and group the path by the pair \((j,f_j(\kappa(v)))\). This gives at most \(2t\) groups. Every group consists of paths whose centers are in one side \(C\) of the cut defined by that binary map and whose leaves are in the other side \(D\). No vertex can serve as both a center and a leaf in any one group.

For each group create an auxiliary loopless multigraph \(M\) on \(D\): one edge \(uw\) for every designated path \(u-v-w\) in the group. Its leaves are distinct, hence there are no loops. Multiple paths with the same leaf pair give distinct parallel edges, exactly allowed by [LPS]. Apply [LPS] to colour the edges of \(M\) in at most six colours.

Lift each auxiliary edge colour class back to the union of both original edges of all paths which produced those auxiliary edges. In this lifted root edge subgraph:
* every vertex in \(C\) has even degree, being the center of some number of whole two-edge paths;
* every vertex in \(D\) which is incident with a lifted edge has odd degree, because its degree is exactly its degree in the corresponding auxiliary edge colour class;
* all lifted edges have one end in \(C\) and the other in \(D\).

Here exact degree counting uses the original path partition: no edge of \(H\) can be used by two paths. The two sides are disjoint by construction; thus a leaf never has an extra center contribution. By §2, each lifted class induces an odd graph on its line-graph vertices. These classes partition the edges of each group, the groups partition the paths, and the paths partition \(E(H)\). Therefore they yield an odd colouring of \(L(H)\) with at most \(6(2t)\) colours, proving (1).

## 6. Consequences and boundary

For a root with \(r\) ordinary colours, both bounds are \(O(\log r)\) and \(\Omega(\log r)\) with absolute constants. For an eligible line graph of order \(N\ge2\), remove isolated vertices in \(H\). Then \(|V(H)|\le2N\), so \(r\le2N\) and (1) gives \(O(\log N)\). To see that this order cannot be improved, take \(H=K_s\) with \(s\equiv0,1\bmod4\), which has \(\binom{s}{2}\) even and satisfies (2). Hence for the extremal maximum over eligible line graphs with at most \(N\) vertices, one obtains \(\Theta(\log N)\) as \(N\to\infty\). The same order holds at every sufficiently large even order \(N\) if disconnected line graphs are allowed: take the largest such \(s\) with \(\binom{s}{2}\le N\), then add a disjoint union of \((N-\binom{s}{2})/2\) copies of \(P_3\) to its root. The added components have two edges each and do not reduce the lower bound (the restriction to any component is an odd colouring). The size \(s\) grows as \(\Theta(\sqrt N)\).

The theorem does not settle the Scott degree-one-modulo-\(k\) induced-subgraph conjecture in general; that is a different size maximization rather than a partition parameter. Nor does the logarithmic growth of line graphs imply anything about bounded rank-width alone. The conference version prediction is explicitly false, while the journal version of the paper does not repeat it.

## 7. Loopless multigraph roots: the odd-multiplicity support is the exact boundedness criterion

The simple-root theorem extends in a sharper form to all finite loopless multigraphs \(H\). Here \(L(H)\) is the **simple** line graph: distinct edge occurrences are adjacent if they share at least one endpoint, including parallel edge occurrences sharing both. Define \(O(H)\) to be the simple graph on \(V(H)\) with an edge \(uv\) exactly when the multiplicity of \(uv\) in \(H\) is odd. Suppose \(H\) has at least one edge and every edge-containing component of \(H\) has an even number of edge occurrences. Put \(r_o=\chi(O(H))\ge1\). Then
\[
 \max(1,\lceil\log_2 r_o\rceil)
 \le \chi_{\rm odd}(L(H))
 \le 1+12\left\lceil
 \frac{3\log\max(2,r_o)+1}{\log(4/3)}\right\rceil . \tag{5}
\]
If \(O(H)\) is edgeless, one has the exact value 1. In any class of eligible loopless multigraph roots, boundedness of \(\chi_{\rm odd}(L(H))\) is therefore equivalent to boundedness of \(\chi(O(H))\), which can be substantially weaker than bounded ordinary chromatic number of the full simple support.

For a partition into line-graph colour classes with root edge occurrence sets \(F_i\), let \(m_i(u,v)\) be the multiplicity of the pair in \(F_i\). For any occurrence \(e=uv\in F_i\), counting adjacent occurrences without double-counting parallels gives
\[
 d_{L(H)[F_i]}(e)=d_{F_i}(u)+d_{F_i}(v)-m_i(u,v)-1.
\]
Consequently odd induced degree means \(d_{F_i}(u)+d_{F_i}(v)\equiv m_i(u,v)\pmod 2\). If \(uv\) has odd total multiplicity in \(H\), there is at least one \(i\) with \(m_i(u,v)\) odd, for which a parallel occurrence exists and the preceding parity identity applies. The parity signatures from §2 thus properly colour \(O(H)\). Their sum is still \(d_H(v)\bmod2\), so the improvement (3) also holds with \(O(H)\) restricted to the degree-parity subsets of the original multigraph. When \(O(H)\) is edgeless all multiplicities and degrees in \(H\) are even, so the displayed line-degree formula gives odd degree for every line-graph vertex; one class suffices exactly.

We prove the general upper bound. Retain provisionally one occurrence for every odd-multiplicity pair. In each connected component \(J\) of \(H\), contract all the components of \(O(H)[V(J)]\), including isolated vertices; the resulting connected support has edges supplied by even-multiplicity pairs between different components. Choose a spanning tree in this quotient, choosing one actual even-multiplicity pair for each of its tree edges. Mark the quotient nodes corresponding to components of \(O(H)\) that have an odd number of edges. There is an even number of marks: the total number of edge occurrences in \(J\) is even, and modulo two equals the number of odd-multiplicity pairs in \(J\). Select a subset of quotient tree edges whose odd-degree nodes are exactly the marks, by taking those edges whose rooted descendant subtree contains an odd number of marks. The parity criterion follows directly from summing the descendant mark counts at a node and its children; it also holds at the root by the even total mark count. The construction handles a single quotient node, necessarily unmarked, with no selected edges.

For each selected quotient tree edge, retain **two** actual parallel edge occurrences from its designated even-multiplicity pair, orienting one in each direction. They exist because the multiplicity is positive even. Each such pair contributes exactly one outgoing occurrence at either original endpoint. Now orient the retained simple odd-multiplicity support edges so that every vertex has even total outdegree in the retained multigraph, including the forced bridge occurrences. This is possible independently inside each connected component \(K\) of \(O(H)\): the sum of the forced outgoing counts inside \(K\) equals the number of selected quotient tree incidences at its node, which is congruent to \(|E(K)|\pmod2\). Arbitrarily orient its non-tree edges, then process its spanning tree from leaves towards the root to make every nonroot total outdegree even, exactly as in §3. The parity of the entire total outdegree in \(K\), counting the forced outgoing bridge occurrences, is even by the preceding congruence. Hence the last root's total outdegree is even as well. At a singleton \(K\), there are no support edges, and the even congruence says its already forced outdegree is even.

Pair all outgoing retained occurrences at each vertex. Because support pairs retain only one edge and selected bridge pairs retain two oppositely directed edges, a vertex has at most one outgoing occurrence to any given neighbor. Every outgoing pair therefore has distinct leaves, exactly as in the simple-root argument. The underlying simple support of this retained multigraph is \(O(H)\) plus some bridges of the quotient spanning trees. It has an ordinary proper \(r=\max(2,r_o)\)-colouring: root each component of the selected quotient forest, colour its constituent \(O(H)\)-components with at most \(r\) colours, and permute the colours independently in each child component so that the sole connecting bridge has different colours at its endpoints. At least two colours are available, and there is no other previously fixed intercomponent edge to obstruct this permutation.

Use that colouring and the separator family of §4 to assign each paired outgoing path to its group (separator index, center-side bit) as before. Here the key point is that each group is a simple edge subgraph even though the retained overall root is a multigraph. Indeed, if both retained occurrences at a selected bridge \(uv\) lay in the same group, their opposite orientations would make \(u\) and \(v\) both designated centers for paths in that group; but the group's binary partition requires the center of each path to be in its fixed center side and each leaf in the opposite side. Since one occurrence is oriented \(u\to v\) and the other \(v\to u\), these requirements are contradictory. Thus there is at most one occurrence of any pair in the group. Every other retained pair had only one occurrence initially. Within each simple group, form its auxiliary leaf-pair multigraph and apply [LPS] exactly as in §5, so the lifted subgraphs are simple and have opposite endpoint degree parity for every edge. Their line-graph colour classes are odd, whether regarded in the simple line graph of the group or in the original multigraph's simple line graph: an induced line graph on an edge occurrence subset depends only on those occurrences. This colours every retained edge with at most \(12t(r)\) colours.

Finally, every pair of vertices has an even multiplicity of unretained occurrences: an odd pair lost one, a selected even bridge pair lost two, and all other even pairs lost zero. Thus the entire unretained subgraph has even degrees and even pair multiplicities, so every one of its line-graph vertices has odd degree by the formula above. Put all these occurrences in one extra colour class (omitting it if empty). This proves (5). Necessity of the even-edge component hypothesis follows from the same handshake argument as for simple roots, and the construction proves its sufficiency without any further hypothesis. This completes the loopless-multigraph extension; graphs with loops, other definitions of the line graph retaining multiple adjacency edges, and sharp asymptotic constants are not addressed.

## 8. Exact odd chromatic number on every eligible triangular graph

We sharpen the logarithmic theorem to exact equality for every nonempty odd-colourable triangular graph.

**Proposition.** For every integer \(s\ge4\) with \(s\equiv0,1\bmod4\),
\[
                 \boxed{\chi_{\rm odd}(L(K_s))=1+\lceil\log_2 s\rceil.} \tag{6}
\]
For \(s\ge2\) outside those two congruence classes no odd colouring exists by the even-edge eligibility condition. The single vertex \(K_1\) has empty line graph, with zero colours. The lower bound in (6) is (2), since \(K_s\) is regular and its edge count is even in the eligible classes. We construct the matching upper bound.

Call an edge partition of \(K_N\) into \(q\) classes admissible when, for each class, every edge joins opposite degree-parity endpoints. Write \(p_i(v)\in\mathbb F_2\) for the degree parity of vertex \(v\) in class \(i\). By the handshake lemma, the number of vertices with \(p_i(v)=1\) is even. When \(N\) is even, so is the number with \(p_i(v)=0\).

**Base case.** For \(N=4,q=3\), with vertices \(0,1,2,3\), take the classes
\[
 \{02,23\},\qquad \{01,03\},\qquad \{12,13\}.
\]
The signatures, interpreted as integers with the first class the least significant bit, are \(1,2,4,7\) in vertex order. Every listed edge has endpoints differing at its class coordinate, so the partition is admissible.

**Joining two even orders.** Suppose \(N_0,N_1\ge4\) are positive multiples of four, and we have admissible partitions of \(K_{N_0}\) and \(K_{N_1}\), each using at most \(q\) colours. Pad with empty classes so both use the same labels \(1,\ldots,q\). Form \(K_{N_0+N_1}\) on the disjoint root vertex sets indexed by \(a=0,1\). Keep every internal edge in its original class. Introduce a new class \(A\) and initially put all cross edges in it. Every vertex has even incident cross degree, since both side sizes are even.

Choose an old class \(j\) in which the parity bits take both values among the vertices of side 0. Such a class exists: the side 0 graph has at least one edge, and the class containing that edge has opposite parity bits at its endpoints. We impose no nontriviality assumption on class \(j\) in side 1. Our desired final parity bits are
\[
 p_i^{\rm new}(v,a)=p_i(v)\quad(i\ne j,\ 1\le i\le q),
 \quad p_j^{\rm new}(v,a)=p_j(v)+a,\quad
 p_A^{\rm new}(v,a)=a. \tag{7}
\]
We obtain (7) by moving selected cross edges from \(A\) to the old class \(j\). The graph of allowed switches contains precisely the cross edges between vertices with the same old bit \(p_j\); their new \(j\)-bits in (7) would be opposite. For each \(\epsilon=0,1\), select a fixed vertex \(w_\epsilon\) of side 0 with old \(j\)-bit \(\epsilon\), which exists by the choice of \(j\). Switch the edges from \(w_\epsilon\) to **every** vertex in side 1 with old \(j\)-bit \(\epsilon\) (no edges if that set is empty). The number of switched edges at \(w_\epsilon\) is even: the number of side 1 vertices of bit 1 is even by the handshake lemma, and those of bit 0 are even because \(N_1\) is even. Every vertex in side 1 has exactly one switched edge. Thus the switched subgraph has odd degree precisely at the side 1 vertices, as required. All selected edges are distinct.

The removed subset has degree parity exactly \(a\) at vertex \((v,a)\). Thus the remaining cross class \(A\) has parity \(a\), and the old class \(j\) acquires the same extra parity \(a\). This proves (7). Every remaining cross edge in \(A\) joins the two sides, and hence different \(A\)-parities. Every switched cross edge in \(j\) has opposite new \(j\)-bits because its endpoints had equal old \(j\)-bits on different sides. Each internal \(j\)-edge has both ends in the same side, so the common flip in (7) preserves its old opposite-bit property. All other classes retain their original bits and edges. Consequently all \(q+1\) classes are admissible.

**Joining an even and an odd order.** Suppose \(N_0\ge4\) is divisible by four and \(N_1\ge1\) is one modulo four, with admissible partitions into at most \(q\) classes (the singleton uses none). Reuse the old \(q\) labels on internal edges and put all cross edges into one new class \(A\). Each vertex on side 0 has odd cross degree \(N_1\), and every vertex on side 1 has even cross degree \(N_0\). Thus every new edge has opposite degree parity in \(A\). The internal classes are unchanged, so \(q+1\) classes suffice with no further modification.

**Induction over the size.** Take \(s\ge5\) with \(s\equiv0,1\bmod4\) and let \(t=\lceil\log_2 s\rceil\ge3\). Set
\[
             N_0=2^{t-1},\qquad N_1=s-2^{t-1}.
\]
Then \(N_0\) is divisible by four and at least four, and \(1\le N_1\le 2^{t-1}\). If \(s\equiv0\bmod4\), \(N_1\) is also a positive multiple of four; if \(s\equiv1\bmod4\), \(N_1\equiv1\bmod4\). By induction on \(s\), both eligible pieces have an admissible partition into at most \(t\) classes, including the case \(N_1=1\) with no edges. Indeed for each nonsingleton piece \(N\le2^{t-1}\), the induction count is \(1+\lceil\log_2 N\rceil\le t\). Apply the corresponding join construction above to obtain an admissible partition of \(K_s\) into at most \(t+1\) classes. The \(s=4\) base and singleton convention initiate the induction. Together with the lower bound this proves (6) for the entire eligible triangular family.

## References and source scope

[BHKM] Rémy Belmonte, Ararat Harutyunyan, Noleen Köhler, Nikolaos Melissinos, *Odd Chromatic Number of Graph Classes*, WG 2023 / arXiv:2303.03225. Actual author-hosted 15-page conference version, §6, lines 1051–1062 of indexed PDF, states the line-graph bipartite parity translation and predicts bounded odd chromatic number: https://www.lamsade.dauphine.fr/~aharutyunyan/oddColouring.pdf . The prediction is not attributed to the later journal form.

[BHKM-J] Same authors, *Odd chromatic number of graph classes*, Journal of Graph Theory (2025), DOI 10.1002/jgt.23200. Actual author-hosted journal PDF, final page ends Theorem 7 and references rather than the conference conclusion: https://www.lamsade.dauphine.fr/~aharutyunyan/oddColouringJournal.pdf .

[LPS] Borut Lužar, Mirko Petruševski, Riste Škrekovski, *Odd edge coloring of graphs*, Ars Mathematica Contemporanea 9 (2015), 267–277, DOI 10.26493/1855-3974.576.895. Theorem 3.8 (printed p. 276, full text independently reopened at https://www.academia.edu/59624344/Odd_edge_coloring_of_graphs): odd six-edge-colourability for every connected loopless multigraph, where each colour occurs zero or oddly many times at every vertex. Actual PDF https://scispace.com/pdf/odd-edge-coloring-of-graphs-7744rwfaej.pdf ; publication DOI https://doi.org/10.26493/1855-3974.576.895 . This theorem is an essential imported antecedent for the logarithmic upper bound; we make no claim of re-proving it or of discovering its six-colour constant.


## Verification and current-source scope

Primary source checks: the author-hosted conference PDF §6 pp. 14–15 explicitly predicts bounded line-graph odd chromatic number, while the author-hosted journal PDF ends with Theorem 7 and references and omits that prediction. The imported multigraph six-edge theorem is precisely [LPS, Theorem 3.8, p.276] with the finite loopless multigraph conventions stated in its introduction; re-opened independently. A broad live WRS index of 14,045 records and AIRR catalogue of 5,368 records at 08:50–08:57 UTC, January 2, 2027, and targeted current searches for BHKM induced odd-colouring, line graphs, parity signatures, logarithmic root chromatic order and triangular graphs did not identify a matching result. Adjacent proper odd-neighbourhood colouring statements are distinct. The Director's canonical repository path gate at db9a767e found no matching BHKM/line-graph odd-chromatic manuscript. These are scoped checks, not an exhaustive priority assertion.

Independent cold mathematical audits: Director, prior-art and discovery reviewers all HARD on the logarithmic simple-root theorem and on the complete loopless multigraph odd-multiplicity-support extension, including the exact quotient-tree parity argument and simplicity of each lift group. The power-of-two triangular construction was independently reconstructed by all three reviewers. The final stronger full eligible triangular theorem (unequal even joins through switched stars, even-odd joins directly, largest lower power-of-two induction) was reconstructed HARD by the Director and discovery reviewer.

Exact finite diagnostics, run in V8, are independently reproducible standalone JavaScript: the multigraph construction test checks all 4,096 multiplicity vectors in \(\{0,1,2,3\}^{\binom42}\), with 2,035 eligible nonempty roots and 3,048 auxiliary colour groups; it verifies even orientation feasibility, group simplicity, independent auxiliary odd-edge partition, actual line-graph degree parities, edge-occurrence partition and signature lower bound. The exact triangular join checker constructs each eligible \(K_s\), \(4\le s\le257\), and passes all 128 orders and 1,431,040 edges, checking distinct edges, exact prescribed number of classes and actual opposite-bit endpoint conditions. Diagnostics are supplementary, not the proofs.

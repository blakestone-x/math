# Barré's (k,l)-rigidity percolation question: common exact ER threshold and uniformly bounded count-matroid rank differences

Mathematical manuscript, 27 December 2026; two independent cold mathematical and source audits passed. No external acceptance or priority certification.

## 1. Primary source and scope

Julien Barré, Combinatorial models of rigidity and renormalization, arXiv:1109.0719v1 (4 Sep 2011), https://arxiv.org/pdf/1109.0719#page=3, Definition 2.1: for integers k≥1, 0≤l≤2k−1, (k,l)-sparsity means every subgraph on s>1 vertices has at most ks−l edges; tight additionally means total edge count kN−l; spanning means containing a tight subgraph spanning its vertex set. The original framework permits multigraphs but ordinary random graphs referred to in the source's question are the simple Erdős–Rényi model used in citation [23]. Our theorem is explicitly for that model. On PDF p5 §2 item (3) Barré asks whether the random-graph (k,l)-percolation threshold is independent of l throughout 0≤l≤2k−1. Their preceding paragraph specifies monitoring the largest rigid cluster; our definition is the largest vertex set spanning a tight subgraph, i.e. a maximal (k,l)-spanning block in the original Definition2.1. We do not identify pairwise rigid connectivity with an equivalence relation for arbitrary graphs, and make no lattice universality claim (source questions1–2 are separate).

Important prior: Louis Theran, Rigid Components of Random Graphs, CCCG2009, arXiv0812.0872, https://arxiv.org/abs/0812.0872, established size gap (2,3)-components only 2,3 or linear. Kasiviswanathan–Moore–Theran, The Rigidity Transition in Random Graphs, SODA2011 pp1237–1248 DOI10.1137/1.9781611973082.94, arXiv1010.3605v2 https://arxiv.org/pdf/1010.3605, Theorem1.1 proves k=2,l=3 threshold and stronger quantitative component results; Lem2.4 minimal violated sparsity set yields tight after edge removal, Lem4.1 four extra edges obstruct 2-orientability, Lem5.1/5.2 compare the threshold by an independent extra-edge step and the density gap. Our proof explicitly generalizes **their classical planar mechanism**, rather than inventing it. General k-orientability threshold was proved by Fernholz–Ramachandran, SODA2007 pp459–468, direct primary https://www.cs.utexas.edu/~vlr/papers/soda07.pdf p1 Theorem1.1, independently Cain–Sanders–Wormald SODA2007 pp469–476; their known formula and threshold are input, not newly proved here. Barré–Lelarge–Mitsche arXiv1412.1004, Random Structures & Algorithms 52 (2018) 419–453, treats random slider models and generalized orientability for a mix of one/two degrees of freedom, a different exact family.

Important very recent related result: Yuval Peled arXiv2605.25711v3 (24 Aug 2026) https://arxiv.org/pdf/2605.25711, Theorems1.1–1.2, establishes the same threshold for actual Euclidean generic d-rigidity *matroid* and giant clique in its closure for all d≥2; explicitly remarks (p4) that this does not establish an induced giant d-rigid subgraph for d≥3. Euclidean generic d-rigidity is not the (d,l)-count matroid for d≥3. Our theorem concerns count matroids and proves induced giant (k,l)-spanning blocks for every allowable l, not the remaining actual geometric rigidity question. No claim new physical rigidity for d≥3. Peled also supplies asymptotic rank formulas, so no first claim of leading normalized rank. We focus the distinct uniformly bounded additive difference between all count ranks, valid even at c=c_k and over all edge subsets.

Live blakestone-x/math exact source ID1109.0719 search zero before proof. Conventional author/title exact query, (k,l)-percolation random graph threshold, generalized count-matroid phase searches yield original question, KMT, orientability, slider, and Peled papers above, but no exact all-l count block threshold or uniform additive rank comparison identified. Direct conventional source verified, speciality archive coverage incomplete; priority provisional only.

## 2. Statements

Let G_n~G(n,c/n) simple undirected with fixed c>0. For integer k≥1 and l∈{0,...,2k−1}, denote by L_{k,l}(G) the maximum cardinality |S| of a vertex set S with |S|≥2 such that G[S] contains a (k,l)-tight spanning subgraph, or 0 if none. Define r_{k,l}(F) for any graph F with the same ambient vertices as the maximum number of edges in a (k,l)-sparse subgraph of F (known count-matroid rank, no need to assume matroid exchange for the proof). The redundancy count is |E(F)|−r_{k,l}(F).

Let c_k be the known ER k-orientability threshold, c_1=1. For k≥2 its conventional exact value is c_k=λ_k/Q_k(λ_k) where Q_j(λ)=P(Pois(λ)≥j) and λ_k>0 uniquely satisfies λ_k Q_k(λ_k)/Q_{k+1}(λ_k)=2k. This is the known point at which the (k+1)-core crosses mean degree 2k; uniqueness also follows since conditional mean of Pois(λ) given ≥k+1 increases strictly from k+1 to infinity (exponential-family derivative variance/λ). Standard core formula uses largest nonzero solution λ=cQ_k(λ) and gives core mean λQ_k/Q_{k+1}. All this is existing orientability/core theory credited in §1.

**Theorem A (all k,l threshold and jump).** For every fixed k≥1 and all l in full stated range:
* If c<c_k, then L_{k,l}(G_n)=o(n) with probability tending to one. More strongly for k≥2, G_n is itself (k,l)-sparse and L_{k,l}≤3 whp.
* If c>c_k, then L_{k,l}(G_n)≥δn whp for some δ>0. For k≥2 δ can be chosen uniformly over l and c in (c_k,C], any fixed C>c_k; thus the emergence of a giant count-rigid block has a discontinuous positive lower jump, in the precise sense liminf_{c↓c_k} any limiting lower bound for L/n is positive (no assertion existence/exact value of that limit).
* For k≥2,c<c_k, the only possible tight vertex sets of size≥2 are a single edge for l=2k−1, and additionally a triangle for k=2,l=3. For l<2k−1 there are none whp. This convention avoids treating isolated singleton vertices as tight when l differs from k.
No claims about critical-window probability or exact maximal block size at c=c_k. The k=1 case is classical random graph connectivity and unicyclic subgraphs.

**Theorem B (uniform bounded rank gap, all edge subsets).** Fix k≥2 and C>0. There is deterministic K=K(k,C)<∞ such that whp for G~G(n,C/n),

    0 ≤ r_{k,0}(F)−r_{k,l}(F) ≤ K

simultaneously for every spanning subgraph F⊂G (any edge subset, isolated ambient vertices allowed) and every l∈{0,...,2k−1}. Thus for any fixed c≥0, all count-matroid redundancy counts differ by at most a deterministic constant whp, even at c=c_k. This is not a mere average/o(n) estimate and applies uniformly through edge-deletion processes inside the random graph. k=1 is excluded from this bounded deterministic assertion. The same both theorems hold for G(n,m) with m/n→c/2, using standard binomial sandwiches; B holds uniformly over subgraphs of any thicker dominating graph. A uniform random graph process up to m≤Cn/2 also satisfies B whp by domination from G(n,C'/n), C'>C.

## 3. Deterministic counting facts

For simple H all sparsity conditions reduce to induced edge counts e_H(S)≤k|S|−l for |S|≥2. Given k≥1, l in range, if H is not (k,l)-sparse choose an inclusion-minimal violating vertex set S (size s≥2). Every proper subset U of size≥2 satisfies bound. Retain exactly ks−l+1 edges of H[S], which exist by violation, and delete one retained edge. The resulting graph has ks−l edges on S, and every proper subset satisfies (k,l)-sparsity because its edges are a subset of those originally in H. The whole set now satisfies equality, so this is a tight spanning subgraph. This uses no representability or geometric assumptions. For k≥2 and simple graph, a violating s=2 would require ≥2k−l+1≥2 edges on two vertices; s=3 would require ≥3k−l+1≥k+2≥4 edges on three. Both impossible. Consequently every minimal violated set has s≥4. This is the all-(k,l) version of KMT Lem2.4.

For orientability, H is (k,0)-sparse iff it admits an orientation with indegree≤k at every vertex. Necessity count edges in each induced subgraph by heads. Sufficiency Hall in bipartite incidence graph whose left vertices are H-edges and right vertices are k labelled copies of each natural vertex: for any left subset A, its endpoint set S has |A|≤e_H(S)≤k|S|, the size of its right neighborhood. Hall gives assignment of each edge to one endpoint capacity≤k, orient into it. For left-empty trivial and any nonempty left subset has |S|≥2. Thus this matches original source (k,0)-sparsity exactly.

## 4. One high-probability density-gap event

For any fixed k≥2,C>0, there is δ=δ(k,C)>0 such that with probability 1−o(1), G(n,C/n) has no S of size 4≤s≤δn with e_G(S)≥ks−(2k−1). This uniform bound covers all l, any tight or violating vertex set.

Proof: write t_s=ks−(2k−1). For s≥4, t_s−s=(k−1)s−2k+1≥s/4, since worst k=2 gives s−3≥s/4. Also t_s≤ks. If t_s>binom(s,2), event impossible. Otherwise union over s sets and t_s chosen edges gives

    P(exists S size s, e_G(S)≥t_s)
      ≤ (en/s)^s (e s²/(2t_s) · C/n)^{t_s}
      ≤ A^s (s/n)^{t_s−s} ≤ [A (s/n)^{1/4}]^s,

with a finite constant A(k,C), because t_s≥s and t_s≤ks, taking A=e max(1,eC/2)^k. For s≤sqrt(n), bound by [A n^-1/8]^s and sum s≥4, which is o(1). Choose δ∈(0,1) so A δ^1/4≤1/2; for sqrt(n)<s≤δn sum ≤Σ_{s>sqrt(n)}2^-s=o(1). Hereditary over all edge deletions, and uniform all fixed constants c≤C via monotone coupling. Consequently there are no intermediate-size tight blocks for k≥2, regardless of whether graph is sparse or orientable.

## 5. Threshold upper and lower

For c>c_k, known orientability theorem states G_n not k-orientable whp. By §3 it is not (k,0)-sparse, hence not (k,l)-sparse for every l. Each such violation contains a minimal violating set of size≥4 by §3; deleting one surplus edge gives a tight spanning subgraph on it. By density gap §4, its size exceeds δn whp. This works even if G_n itself has many redundant edges. Uniform all l and c≤C by §4; finite l intersection ensures simultaneous conclusion. We do not need high-dimensional geometric rigidity rank or count-matroid exchange.

For c<c_k, assume c>0 and choose c' strictly between c and c_k, construct G_n'~G(n,c'/n) as union of G_n and independent Bernoulli addition to each missing edge with probability q=(c'−c)/(n−c). Fix δ>0 from §4 for cap C≥c'. On event E that G_n has any tight-spanned vertex set with at least δn vertices, choose one deterministically measurably (lexicographic among finite choices suffices). As total edge count m of G_n has mean O(n), m≤n^(3/2) whp by Markov. On this event, there are at least binom(|S|,2)−m≥δ²n²/4 missing pairs inside S for all sufficiently large n. Given original graph, added count in S is Bin(N,q) with mean≥a n for fixed a>0. Probability of fewer than l+1 new edges tends to zero uniformly over original graphs on E∩{m≤n^(3/2)} (e.g. Chernoff or finite l binomial bound). After such addition, induced count inside S at least k|S|−l+(l+1)=k|S|+1 makes G_n' not k-orientable. But c'<c_k and known theorem ensure G_n' k-orientable whp. Thus P(E)=o(1). Combining with hereditary density gap gives no s≥4 tight subset whp. For c=0 trivial empty graph.

Moreover if original graph were itself not (k,l)-sparse, minimal violation argument from §3 produces a tight spanning set of size≥4, now impossible whp. So the entire graph is sparse below threshold. The only tiny tight sets are precisely as listed: for s=2 need ks−l=2k−l≤1, forcing l=2k−1, and must have the edge; for s=3 need 3k−l≤3 but it is ≥k+1, so k=2,l=3 yields exactly the full triangle. No other size≥2 tight sets. We claim possible types only, not that a triangle occurs whp.

For k=1,l=1, tight spanning graph is a tree, so maximum equals largest connected component (size≥2 convention). For k=1,l=0, tight spanning graph is a pseudoforest with all its components unicyclic. If c<1 all components are O(log n) whp, but could a union of many disjoint unicyclic components be tight and large? Standard subcritical ER theorem says total vertices in cyclic components is O_P(1); in particular o(n) whp. One elementary check: expected total number of vertices in cyclic components ≤ expected number of (vertex x, simple path from x to a simple cycle) witnesses. For a cycle length a≥3 and a path length b≥0 meeting cycle only at its endpoint, choose ordered cycle and marked endpoint, and path (including x) with distinct outside vertices, at most n^(a+b) choices. Probability c^(a+b)/n^(a+b). Hence expected count ≤Σ_{a≥3,b≥0}c^(a+b)<∞; every vertex in cyclic component is covered by some witness. For c>1, unique linear-sized giant has more edges than vertices whp (classic ER giant excess), hence contains spanning unicycle: take spanning tree plus one extra internal edge. Any subgraph of connected unicycle is a pseudoforest and hence (1,0)-sparse; whole has exactly |S| edges. Thus giant vertex set qualifies. k=1 threshold c=1 with no positive jump assertion, as ordinary connectivity. Note l=0 spanning tight graph need not be connected, which is why subcritical total-cyclic-vertices bound rather than only largest-component size was needed.

## 6. Uniform deterministic rank-gap transfer

Fix a simple graph G having density-gap property §4, and any F⊂G. Let H⊂F attain maximum (k,0)-sparse edge cardinality r_{k,0}(F). For fixed l, choose any inclusion-maximal (k,l)-sparse J⊂H (not necessarily maximum; cardinality≤r_{k,l}(F)). The following proof bounds |E(H)\E(J)| uniformly, and uses just the face counts, not an unproved exchange property.

For a rejected edge uv∈H\J, maximality means J+uv is not (k,l)-sparse. Therefore there is a vertex set A containing u,v, |A|≥2, such that e_J(A)=k|A|−l (because J itself is sparse and only one edge was added). Extend A to an inclusion-maximal J-tight vertex set B. Such B exists by finiteness. A J-tight vertex set means equality for induced J[B], which itself is a tight spanning subgraph as J is sparse.

Any two distinct maximal J-tight vertex sets B_1,B_2 overlap in at most one vertex. Indeed if |I|=|B_1∩B_2|≥2, then e_J(I)≤k|I|−l. Hence

    e_J(B_1∪B_2) ≥ e_J(B_1)+e_J(B_2)−e_J(I)
                  ≥ k|B_1∪B_2|−l.

The reverse bound is sparsity of J, so union tight, contradicting distinct maximality. If overlap one or zero we do **not** apply the formula with a possibly invalid singleton count (allowed for all l), and no merging claim is needed.

A rejected edge cannot be in a tight vertex set of size two or three. The only possible tiny tight sets, checked above, induce complete simple graphs in J (edge and triangle). Every edge on such a set is already in J, contrary to rejection. Thus the selected maximal B for each rejected edge has size s≥4, and since it is tight and J⊂G, density gap forces s>δn. There are at most binom(n,2)/binom(floor(δn)+1,2) such maximal big sets, since their unordered vertex pairs are disjoint by intersection property; for sufficiently large n this is bounded by 2/δ². Each big B can contain at most l rejected edges: H is (k,0)-sparse, so e_H(B)≤k|B|, while e_J(B)=k|B|−l and J⊂H. All rejected edges are covered by the big blocks and no need to assume a canonical block decomposition. Therefore

    r_{k,0}(F)−r_{k,l}(F)
       ≤ e(H)−e(J) ≤ l·(2/δ²) ≤ (2k−1)·(2/δ²).

Nonnegativity comes from inclusion of sparsity conditions. This is simultaneous for all F⊂G and all l, because every argument after the single hereditary density-gap event was deterministic. It holds at criticality undiminished, though this does not determine exact rank law or critical count-spanning probability there.

## 7. Further scope and standard rank-limit connection

Peled arXiv2605.25711v3 Thm1.1 gives leading Euclidean d-rigidity rank in supercritical ER. For d=k, actual Euclidean-independent edge sets satisfy all count inequalities for allowed l: for s≥k+1 use rank≤ks−k(k+1)/2≤ks−(2k−1); for 2≤s≤k+1 complete graph edges ≤ks−(2k−1), by concavity of difference in s and endpoint checks 0 at s=2 and (k−1)(k−2)/2≥0 at s=k+1. Thus r_Euclidean,k≤r_{k,l}. All count ranks ≤r_{k,0}≤m−[m_core−k n_core]_+ by restricting to (k+1)-core. In regime c>c_k the known sharp Peled leading Euclidean rank matches the upper; hence normalized leading rank for all l is a direct prior-derived consequence of Peled and core theory, not a new asymptotic formula. The present bounded additive comparison is between count ranks only, does not imply O(1) closeness to Euclidean rank. Below threshold all count ranks equal m whp as directly shown; no Euclidean claim beyond Peled's prior.

For G(n,m), m/n→c/2, couple nested uniform random-edge order with binomial samples at (c±ε)/n. Chernoff edge-count concentration yields sandwich whp. Events L≥δn and containing any size≥4 tight vertex set are increasing, so A transfers by choosing constants on correct side c_k. B is a deterministic consequence of a hereditary property that holds at any upper constant cap, so transfers irrespective of critical c. No proof for multigraph configuration model, general bond percolation on fixed-degree graph, noninteger k,l, l≥2k, actual higher-dimensional Euclidean generic rigidity, exact giant fraction/uniqueness, or source lattice critical universality.

All probability assertions are for fixed parameters c. Uniformity of constants over a bounded fixed supercritical c range does not assert a finite-size-window result for c_n approaching the threshold.

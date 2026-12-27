# Every maximum cut of a strongly pseudorandom regular graph is super-connected

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. Prior Norin answer to Delcourt's random-regular existence question fully credited. No general Thomassen conjecture claim.

## 1. Sources and novelty limits

The Barbados Graph Theory Workshop 2017 original question 17, Michelle Delcourt, asks whether for every k there is a degree f(k) such that a random f(k)-regular graph has a spanning k-connected bipartite subgraph with high probability. The HTML list https://web.math.princeton.edu/~pds/barbados17/openproblems2017.html still asks this; **but the updated workshop PDF https://web.math.princeton.edu/~gjg2/barbadosopenproblems2017.pdf printed p7 explicitly contains Sergey Norin's solution f(k)=2k−1 for k≥2** (the displayed argument assumes d≥3; k=1 trivially choose d=3). It uses any maximum cut, local bounded sets inducing at most their cardinality many edges, macroscopic expansion, and flipping a separated component. Therefore the source existence problem is PRIOR SOLVED. Its proof sketch does not characterize the exact actual vertex connectivity/minimum degree or minimum separators. We credit Norin's switch argument throughout.

The underlying full-graph question is Thomassen (1989), *Configurations in graphs of large minimum degree, connectivity, or chromatic number*, Ann. NY Acad. Sci. 555, 402–412. M. Delcourt and A. Ferber, *On a Conjecture of Thomassen*, Electron. J. Combin. 22(3) (2015) P3.2, arXiv:1410.4902, already use maximum cuts for minimum degree and edge connectivity, and prove an n-dependent graph connectivity result. Yuster, *Highly connected graphs have highly connected spanning bipartite subgraphs*, arXiv:2403.15599, EJC31(1) P1.67 (2024), and arXiv:2609.23262 further improve n-dependent general results. None are claimed superseded here. Our result covers a deterministic strongly pseudorandom subclass, and all random simple regular graphs degree ≥3, with the exact actual connectivity of EVERY maximum cut and minimum-cut classification. It does not settle Thomassen's full unweighted arbitrary-graph conjecture. Standard spectral mixing and the host-graph connectivity estimates in Krivelevich–Sudakov *Pseudo-random graphs* (survey, §4.1) concern the host itself; ours concerns generally nonregular, optimization-dependent bipartite spanning subgraphs.

Conventional current searches for maximum cut + vertex connectivity/minimum degree/super-connected random regular graphs and exact Delcourt/Norin source located the prior workshop solution, but no matching full-strength theorem in this note. Targeted Hexagon/certXiv searches returned no relevant matching proof. Priority provisional. Current repository main 6ab47ad792722bdf7264d2f0b159e0be6a744755, code queries Thomassen Delcourt and maximum cut superconnectivity both returned zero matching files. No public edits.

## 2. Statements

Let G be an n-vertex simple d-regular graph, d≥1, A_G its adjacency matrix, and λ=||A_G−(d/n)11^T|| acting on Euclidean space, equivalently the largest absolute adjacency eigenvalue except the designated all-ones eigenvector (including repeated d eigenvalues if disconnected). A maximum cut is a bipartition (L,R) maximizing the total number of crossing edges, and H=(V(G),E_G(L,R)) is the graph of the cut, retaining all crossing edges. We do not mean merely locally optimal cuts.

**Theorem A (finite spectral condition).** If λ≤d/10000, then every maximum cut H satisfies κ(H)=δ(H). Moreover every minimum-size vertex separator S is exactly the H-neighborhood of some vertex of degree δ(H). Equivalently H is super-connected in the standard graph-theoretic sense. In particular κ(H)≥ceil(d/2). These conclusions require no random graph or density hypothesis. The numerical threshold 1/10000 is a convenient explicit sufficient constant, not claimed sharp.

**Theorem B (all degrees of uniform random regular graphs).** Let G_n be uniform over n-vertex simple d_n-regular graphs, where 3≤d_n≤n−1 and n d_n even. With probability tending to one, simultaneously every maximum cut H obeys κ(H)=δ(H)≥ceil(d_n/2). Moreover if d_n≥4, simultaneously every maximum cut is super-connected. In particular for d_n→∞ the full super-connectivity holds whp, uniformly over cuts; for any fixed d≥5 the same holds. The d=3 statement deliberately does not claim super-connectivity for r=2.

We use usual convention κ(K_n)=n−1, disconnected κ=0. The hypotheses of A actually exclude n≤2 (d=1 would λ=d); H under A is not complete, since a bipartite graph on n≥3 is not complete. For B n large. Thus κ≤δ by deleting the neighborhood of a minimum-degree vertex; indeed min degree is strictly less than n−1 for a bipartite graph n≥3, so at least one other vertex survives. If δ attained, that neighborhood is a minimum separator. All probabilistic assertions are along the admissible simple model, no unconditioned configuration-model claim.

## 3. Deterministic cut lemmas

For H a maximum cut set r=δ(H). Flipping a single vertex proves r≥ceil(d/2). Random bipartition gives |E(H)|≥nd/4. For the sign vector x∈{−1,1}^n,
 |E(H)|=(nd−x^T A_G x)/4≤(nd+nλ)/4,
since x^T A_G x≥−λ||x||². Thus
 d/2≤r≤2|E(H)|/n≤(d+λ)/2.                        (1)

Suppose a set S of size s≤r separates H. If H\S has a singleton component v, then N_H(v)⊆S, so r≤degree_H(v)≤s≤r; equality throughout and S=N_H(v). To prove Theorem A it therefore suffices to show no separator s≤r without a singleton component. In fact we will prove something stronger: no connected component X of H\S with 2≤a=|X|≤(n−s)/2 under those conditions. (For a separation always choose a smallest component; if it is singleton, classification is immediate.) Write Y=V\(S∪X), and note b=|Y|≥(n−s)/2.

Because H[X] connected with a≥2, there are vertices u and v in X of opposite cut colors. The H-neighbors of either lie entirely in X∪S; their sets of neighbors are in disjoint cut colors. Consequently N_H(u) and N_H(v) are disjoint subsets of X∪S, each of size ≥r. Hence
 a+s≥2r, so a≥r≥d/2.                              (2)
This uses bipartiteness, not an assumption on common neighbors in G. Note u,v themselves may belong to the respective neighbor sets but are different.

No G edge from X to Y crosses the cut, because any such edge would be in H\S. Flipping all colors on X gains every such X–Y edge, gains every noncrossing X–S edge and loses precisely the currently crossing X–S edges. Optimality implies
 e_G(X,V\X)≤2 e_H(X,S)≤2ds.                        (3)
This is Norin's prior switch observation. Internal X edges unchanged.

For all W⊂V, spectral decomposition of its indicator gives
  e_G(W,V\W)≥(d−λ)|W|(n−|W|)/n,                 (4)
  2e_G(W)≤d|W|²/n+λ|W|,                         (5)
and for disjoint P,Q,
  |e_G(P,Q)−d|P||Q|/n|≤λ√(|P||Q|).              (6)
For the bipartition (L,R), the centered indicators are negatives of one another and have squared norm |L||R|/n; in particular the sharper upper bound
 e_G(L,R)≤(d+λ)|L||R|/n
combined with nd/4≤e_G(L,R) yields, with ε=λ/d,
 min(|L|,|R|)≥n(1−√(ε/(1+ε)))/2.                 (7)
All of these follow directly by projecting off the all-ones vector.

## 4. Exact finite proof of Theorem A

Assume ε≤1/10000. Since a≤n/2, equations (3)–(4) imply a≤4s/(1−ε). Apply (1) to obtain
 a≤2(1+ε)d/(1−ε),  s≤(1+ε)d/2,
hence a+s≤3d. Also b≥(n−s)/2≥(1−(1+ε)/2)n/2>0.249 n. The assumed nonsingleton X must satisfy (2). We give a uniform contradiction across all density ranges p=d/n.

**Sparse p≤1/100.** Let W=X∪S. Each vertex of X has at least r neighbors in H[W], so e_G(W)≥ra/2≥d²/8. Yet (5) and |W|≤3d imply
 e_G(W)≤(9/2)p d²+(3/2)ε d²≤0.04515 d²<d²/8.
Contradiction.

**Intermediate 1/100≤p≤9/10.** Write X_L=X∩L, X_R=X∩R and likewise for Y. Swap names L,R if necessary so |X_L|≥a/2≥d/4≥n/400. There are no G edges X_L–Y_R (otherwise they cross). If Y_R nonempty, (6) with zero edges implies |X_L||Y_R|≤ε² n²; the same conclusion holds if empty. Thus |Y_R|≤400 ε²n. Since b>0.249n, |Y_L|≥b−400 ε²n>n/5. Similarly no G edges Y_L–X_R, so |X_R|≤5 ε²n. Consequently
 |R|=|X_R|+|Y_R|+|S∩R|≤s+405 ε²n
 ≤ [(9/20)(1+ε)+405 ε²]n≤0.45004905 n.
But (7) yields |R|≥0.495n. Contradiction.

**Dense p≥9/10.** Pick u∈X_L and v∈X_R, both exist by connectedness of X. Because there are no G edges from u to Y_R, |Y_R| is at most the number of nonneighbors of u other than itself, namely n−1−d. Similarly |Y_L|≤n−1−d. Hence b≤2(n−1−d)≤n/5, against b>0.249n. Contradiction.

Three overlapping cases cover all admissible p. For any separator s≤r a minimum-size component of H\S must therefore be a singleton and the argument preceding (2) gives s=r and S=N_H(v). Thus no smaller separator, and every minimum separator is exactly the neighborhood of a minimum-degree vertex. If H disconnected, take S=∅; its components cannot be singleton as r≥1, impossible by the same proof. Combined with κ≤δ, Theorem A proved. No conditions on n relative to d except the actual displayed norm inequality and simplicity.

## 5. Fixed-degree random proof (small degrees not covered by spectral threshold)

For fixed d≥3, with high probability the host G_n has the following two events:
(i) an edge-expansion constant h=h(d)>0 satisfying e_G(W,V\W)≥h|W| for every |W|≤n/2;
(ii) for each fixed integer M, no set W of ≤M vertices induces more than |W| edges.
These are precisely the two ingredients of Norin's workshop solution. For an independent justification of (i), Friedman's theorem for random simple d-regular graphs gives λ₂≤2√(d−1)+η whp, where choose fixed η=(d−2√(d−1))/2>0; (4) with λ₂ rather than absolute norm gives h=(d−2√(d−1))/4>0. For (ii), for each fixed m≤M any fixed set of m vertices and m+1 selected distinct edges among them has probability O_d,M(n^{−m−1}) in the configuration model: choose stubs for each edge in at most d^{2(m+1)} ways, and the probability those disjoint prescribed pairs occur is the reciprocal product (nd−1)(nd−3)...(nd−2(m+1)+1). If stub choices collide they cannot realize all distinct edges. Counting O_M(n^m) vertex/edge choices gives O_{d,M}(1/n), and summing over m≤M preserves o(1). Conditioning on simplicity is legitimate for fixed d as its probability tends to exp(−(d²−1)/4)>0 (standard configuration model; see e.g. Bollobás (1980), *A probabilistic proof of an asymptotic formula for the number of labelled regular graphs*, Eur. J. Combin.1,311–316). Each simple graph has exactly (d!)^n configuration realizations, hence the conditional law is uniform. This uses fixed d only, not a dense-model conditioning estimate.

Take M=ceil(2d²/h)+d and work deterministically on this event, which does not depend on the chosen maximum cut. Suppose S separates H with s≤r≤d. If smallest component X of H\S has a≥2, (3) and (i) imply a≤2ds/h≤2d²/h, so U=X∪S obeys |U|≤M; also |X|≤M. In particular e_G(U)≤a+s and e_G(X)≤a. Let e_H(X) denote internal crossing edges and e_H(X,S) crossing cut edges. Since degrees in H of vertices in X total at least ra, and they have no H-neighbors outside U, 
 ra≤2 e_H(X)+e_H(X,S)≤e_H(X)+e_G(U)≤2a+s.       (8)
If r≥4, (8) implies (r−2)a≤s≤r, impossible with a≥r by (2). If r=3, then a≥3 and a≤s≤3, so a=s=3, all inequalities in (8) must be equalities, including e_H(X)=a=3; impossible since a simple bipartite graph on three vertices has at most two edges. Thus for r≥3 every separator of size ≤r has a singleton component, so κ=r and super-connectivity as above.

If r=2, the lower bound r≥ceil(d/2) forces d∈{3,4}. Here refine (3) with local edge count:
 da−2e_G(X)=e_G(X,V\X)≤2 e_H(X,S)≤2(a+s−e_G(X)),
hence
 (d−2)a≤2s.                                     (9)
For s<2, a+s≥4 from (2) would yield a≥3, contradicting (9) for both d3 and d4. Thus again κ(H)=r. For d=4 and s=2, (9) gives a≤2, so a=2. Such a connected bipartite X consists of one edge between opposite colors. Each S vertex can have at most one H-neighbor in X (since the endpoints have opposite colors), so e_H(X,S)≤2. But e_G(X,V\X)=4·2−2=6, violating (3) in its stronger form e_G(X,V\X)≤2e_H(X,S). Thus d4 r2 also super-connected.

For d=3 r=2 and s=2, this proof does not exclude a nontrivial small component; hence only exact κ=δ claimed. Equality in actual min degree improves the source prior ceil(d/2) bound and resolves separator structure whenever d≥4. No claim of first positive original Q17 answer.

## 6. Growing degrees and all sequences

For growing d≤n/2, the direct random regular spectral results are:
* Cook–Goldstein–Johnson, *Size biased couplings and the spectral gap for random regular graphs*, Ann. Probab.46(1) (2018), 72–125, arXiv:1510.06013v4 PDF Theorem1.1 p2: uniformly 1≤d≤C_0 n^{2/3}, λ≤C√d with probability at least 1−n^{−K} for any fixed C_0,K, C depends only on those parameters.
* Tikhomirov–Youssef, *The spectral gap of dense random regular graphs*, Ann. Probab.47(1) (2019), arXiv:1610.01765 PDF Theorem A p2: uniformly n^α≤d≤n/2 for fixed α∈(0,1), λ≤C_{α,m}√d with probability at least 1−n^{−m}.
These ranges overlap, giving λ=O_P(√d) in the entire growing regime d≤n/2. For d>n/2 use the complement graph with degree d'=n−1−d, also uniform simple regular. Nontrivial eigenvalues transform λ_i→−1−λ_i, so λ(G)≤1+λ(complement). If d' grows the same bound applies; if d' is bounded use deterministic λ(complement)≤d'. For d'=0 use λ(complement)=0. These facts are already explicitly stated in CGJ Remark1.3. Thus for every d_n→∞, λ(G_n)/d_n→0 in probability. Apply A, with no conditioning or handling of cut selection needed. If d_n does not tend to∞, subsequence decomposition gives a further subsequence with fixed d≥3 or d→∞. Both cases have the asserted failure probability tending to zero; therefore whole-sequence Theorem B. The super-connectivity portion similarly restricts d_n≥4.

## 7. Scope and audit checklist

Verify exact updated source PDF Q17 p7 Norin prior, not stale HTML. Strong new conclusions are ALL maximum cuts, actual κ=δ, all minimum separators for d≥4, and finite deterministic norm ratio sufficient in every density. No assertion of optimum f(k) (minimum graph degree could be smaller than 2k−1), no claim of exact minimum cut degree of maximum cuts except derived lower bound, no general Thomassen resolution, no merely locally optimal cut guarantee. Independently check distinct-color neighbor disjointness (2), exact flip gain (3), spectral balance (7), dense complement counting, and fixed-degree local U bound especially r=2,d=4. Source primary spectral pages inspected.

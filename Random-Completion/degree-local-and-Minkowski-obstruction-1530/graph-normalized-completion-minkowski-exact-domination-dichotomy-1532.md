# Exact all-graph normalized-completion Minkowski dichotomy
Dec22. Structural result links random completion and the established theory of dominating graphs. This is an exact limitation on the stronger normalized comparison, not a disproof of Zhao–Wang–Zhou Conj6.1 (which concerns a different, additive gain). 

Theorem. For any finite simple graph H with m≥1 edges, ignoring isolated vertices, the following are equivalent:
(i) H is dominating in the sense of Conlon–Lee: for every subgraph F⊂H with k≥1 edges and every graphon W∈[0,1], t(F,W)^(1/k)≤t(H,W)^(1/m).
(ii) For all graphons W and all p∈(0,1), t(H,p+(1-p)W)^(1/m)≤p+(1-p)t(H,W)^(1/m).
(iii) There exists a finite number C_H such that for every graphon W and all p∈(0,1), the left-hand side of (ii) is at most C_H times its right-hand side.
Thus the optimal multiplicative constant is exactly 1 for dominating graphs, and infinity otherwise. No connectivity assumption is necessary.

Proof. For a subset S of edges, let H[S] denote the spanning edge-subgraph. With q=1-p and d=t(H,W)^(1/m), the exact finite expansion is
 t(H,p+qW)=Σ_{S⊂E(H)} p^(m−|S|) q^|S| t(H[S],W).
If (i), each density ≤d^|S| including S empty (factor1), so sum ≤(p+qd)^m. This proves (i)⇒(ii)⇒(iii).

Conversely if not (i), choose a witness F⊂H, k≥1, W with a=t(F,W)>d^k. If d=0, mix W with a small positive constant kernel (e.g. W_ε=(1−ε)W+ε). t(H,W_ε)>0, hom densities continuous finite product polynomials in ε, and strict failure remains for small ε. Also d<1 by a≤1. Thus assume 0<d<1. The product-space tensor-power graphon W_N=⊗_{j=1}^N W is [0,1]-valued symmetric; equivalently transfer the product Lebesgue probability space to [0,1] using its standard atomless isomorphism. Every graph density multiplies by independent integration, t(G,W_N)=t(G,W)^N. Choose p_N=d^N, q_N=1−d^N. The positive term for edge subset F in the expansion gives
 t(H,p_N+q_NW_N)≥d^{N(m−k)} q_N^k a^N.
Meanwhile p_N+q_N t(H,W_N)^(1/m)=(1+q_N)d^N≤2d^N. Hence the ratio of mth powers is at least 2^(−m) q_N^k(a/d^k)^N→∞. Taking mth roots, ratio unbounded, contradicting any finite C_H. This proves (iii)⇒(i).

Equivalent interpretation: even a universal constant-factor normalized random-completion bound on all hosts is no weaker than exact subgraph domination. The implication is fundamentally global; dense-host theorem 1524 is fully compatible with it because tensor powers of any nonconstant rare witness become sparse. Finite-step witnesses suffice, by standard hom-density approximation, or take finite-step W in the proof from the start after approximating strict failure. No unresolved domination classification is asserted solved.

Prior art. Conlon–Lee, “Domination inequalities and dominating graphs,” arXiv:2303.01997v2, published Math. Proc. Cambridge Philos. Soc. 177 (2024), 167–184, defines (i); stars and all even-length paths are early examples and every perfect d-regular tree is dominating (Theorem4.3). Their Proposition2.3 gives the necessary maximum-degree condition on smaller bipartition shore, using rare complete bipartite hosts; this condition is PRIOR for domination, and our companion 1531 shows its exact exponent-level role in completion. Targeted primary literature search December22 on “dominating graphs” + “Minkowski”/random completion located Conlon–Lee but not the exact equivalence (ii) and unbounded-factor converse. Sufficiency by positive expansion is elementary and may be independently known; novelty/priority of converse provisional. Zhao–Wang–Zhou arXiv:2612.25514v1 §6 Conj6.1 asks additive gain for trees, not normalized inequality; do not label it disproved. Independent audit requested.

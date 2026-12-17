# Heterogeneous vector padding and vertex-cover leakage for nonlinear K8 (December 17, 2026)

**Abstract.** In the existing fixed-weight Katz–Tao graph problem, a law of the vertex vector independent of the original anchor channel need not have identical vertex distributions. Arbitrary jointly coupled vector pads synthesize the satellite marginal increments and pay information leakage once per pad vector, not once per edge. For pair-convolution edge laws an explicit graph construction bounds leakage using weighted vertex covers. The result retains the total correlations created by vector padding. This proves the fixed-weight bound for a new nonidentical-law regime, not for unrestricted K8.

## Statement and definitions

Use variables, graph and weights as in the graph extension of [3575](https://github.com/blakestone-x/math/blob/9e91b9527366da7d59335f1431431b9cccfae720/Katz-Tao/k8-nonlinear-conditional-correlation-ledgers-3575/theorem.md), in any fixed log base. Thus vertex Y_i, scalar X, edge fresh coordinates D_e, and W_e=X+D_e. All coordinates have finite rational support. Core tests X, X+Y_i, X+Y_i+Y_j have weights 1,1,c_e, respectively, with 0≤c_e≤1, sum of c_e =3n and weighted edge-hit at least 3|T| for every vertex set T. Every edge has bare, two singleton and pair satellite tests, each of weight 1. Let C be weighted core entropy less 4H(Y)+H(X) and let G be full weighted row entropy less 4H(Y,D)+H(X|Y,D). Assume Y is independent of (X,W). Write S=I(X;W).

Choose any orientation of the edges, with endpoints i(e),j(e). Let P_1,P_2,P_3 be finite rational pad vectors, with each independent of the original law. Their own joint law is immaterial. Demand one-dimensional marginals (P_1)_e ~ Y_{i(e)}, (P_2)_e ~ Y_{j(e)}, (P_3)_e ~ Y_{i(e)}+Y_{j(e)} with the original edge-sum law. Denote delta(P)=H(P−X·1)−H(P). Then

    G ≥ C + TC(W) − 2S + Σ_{r=1}^3 [TC(W+P_r) − delta(P_r)] .     (1)

Thus the total correlation of the padded channel can be profitably used even when the anchor channel starts with small total correlation. A pad vector can be arbitrarily coupled across edges; no edgewise independence is assumed.

**Explicit graph corollary.** Suppose now that each original edge sum has the convolution law of its two vertex marginals (e.g. pairwise independence on edges; not necessarily joint independence of Y). Put b_i=H(A_i−X)−H(A_i) for a fresh A_i distributed as Y_i independent of X. Let B=Σ_i b_i and let alpha be maximum b-weight of an independent vertex set. Let beta be maximum b-weight of the union of two disjoint independent sets. Then

    G ≥ C + TC(W) − 2S − (3B−alpha−beta).                         (2)

In particular the K8 charge in (2) is 3B−2b_(1)−b_(2), where b_(1)≥b_(2) are the two largest vertex weights. At c_e=6/7 this supplies the claimed 4H(Y,D)+H(X|Y,D)≤145 max_row_entropy whenever the displayed lower bound is nonnegative. Corollary (2) omits the nonnegative padded correlations of (1), which can be reinstated for the explicit choices in its proof.

## Proof

All translations by X are coordinatewise. Since Y is independent of (X,W) it is independent of (X,D), so the second ledger of 3575 reads G=C+4TC(W)+M+4S−3J, with J=I(X;D) and M the sum of three nonbare per-edge satellite information terms with Y. Its bare terms are zero. At a given edge and q, this term is H(W_e+(P_q)_e)−H(W_e), by conditioning on Y and using Y independence, hence
M=Σ_q[H(W+P_q)−H(W)+TC(W+P_q)−TC(W)].

For one fresh pad P, put D'=W+P−X. Conditioning on the independent P gives H(D')≥H(D). Data processing and independence give
I(X;D')≤I(X;W,P−X)=S+H(P−X|W)−H(P)≤S+delta(P).
At fixed X, H(D'|X)=H(W+P|X)≤H(W+P). Thus
J=H(D)−H(W)+S ≤ 2S+delta(P)+H(W+P)−H(W).
Sum this over precisely three pads and substitute in the ledger to get (1). There is no assumption that any pad preserves edge contrasts.

For the corollary fix the orientation, and let I,J' be its sets of used first and second endpoints. Take (P_1)_e=A_{i(e)} using independent fresh laws across distinct vertices; analogously take (P_2)_e=A'_{j(e)} with a fresh copy. The source vector A_I maps by repeating coordinates to P_1, and this is an injection both before and after common translation. Subadditivity, and entropy additivity of A_I, give delta(P_1)≤Σ_{i∈I}b_i. Likewise delta(P_2)≤Σ_{j∈J'}b_j. For P_3 use a possibly different orientation e→(u(e),v(e)) and two mutually independent arrays A'' and A'''. Set (P_3)_e=A''_{u(e)}+A'''_{v(e)}; these marginals match by the edge convolution assumption. For U={u(e)}, the pad is the image of A''_U through a channel adding the entire independent second-layer vector; this same channel takes A''_U−X·1 to P_3−X·1. Therefore, by data processing,
delta(P_3)=I(X;P_3−X·1) ≤ I(X;A''_U−X·1) ≤ Σ_{i∈U}b_i.
The equals signs use H(P_3−X·1|X)=H(P_3). Choose U a minimum-weight vertex cover, orienting each edge out of U; the cost is at most B−alpha.

A vertex omitted by I must be a sink, and one omitted by J' must be a source (at nonisolated vertices). The weighted hit assumptions rule out isolated vertices: each weighted incident sum is at least 3. Sources and sinks are disjoint independent sets. Conversely any two disjoint independent sets can be enforced as sources and sinks by orienting their incident edges; directions on an edge meeting both agree. Thus orienting to realize maximum-weight such pair costs at most 2B−beta for the first two pads. All b_i≥0 by conditioning on X. This proves (2).

## Exact illustrative strict expansion

For K8 and integer N≥2, put X a fair bit, take W_e mutually independent fair bits independent of X, and D_e=W_e−X. Let Y_i=U_i + N·3^i B_i for independent uniform U_i∈{0,…,N−1} and fair bits B_i, for i=1,…,8; require all independent of (X,W). These marginal laws are genuinely different, not related by translations. Log base 2. Each H(Y_i)=log₂N+1 and b_i=1/N: the two separated tags stay disjoint after translation by a bit, and the uniform interval convolved with that bit has two probability-1/(2N) endpoints and N−1 probability-1/N interior entries. Reflection yields the same entropy for minus a bit. For distinct i,j, the four tag sums are disjoint and remain disjoint after adding X (the separation is at least 3N); therefore H(X+Y_i+Y_j)≥2+H(U_i+U_j)≥2+log₂N. Since Y is a product, C≥8/N+24: split the edge core baseline as Σ_e c_e(H(Y_i)+H(Y_j))/2=24(log₂N+1), and the singletons contribute their 8/N increments. Here S=TC(W)=0, and the charge in (2) is exactly 21/N (using the upper bound), so G≥24−13/N>0.

For that law, J>0 because H(D_e)=3/2>H(W_e|X)=1. D_e are conditionally independent given X, so TC(D)=Σ I(X;D_e)−J. The first 3575 criterion would demand 0≥3J. Also H(X|Y,W)=1>(1+3H(X|Y,D))/4, 4H(Y)>29H(X|Y), and Σ H(W_e)<Σ H(D_e); the other three 3575 regimes fail. The contrast-padding theorem 3586 assumes all Y_i have one identical law, which fails. This does not rule out all other conceivable proofs for this law.

## Relation to prior work and limits

[3586](https://github.com/blakestone-x/math/blob/e919e5ad3db188c81145f462b01f830d878f2882/Katz-Tao/common-padding-anchor-leakage-3586/theorem.md) preserves scalar contrasts and benefits from replacing a total anchor-information charge by residual contrast information. This theorem loses that advantage but admits heterogeneous correlated full-vector pads, retaining their induced total correlation and explicit common-source costs. Neither claim subsumes the other stated theorem. Context: [Pohoata–Zakharov on generalized arithmetic Kakeya](https://arxiv.org/abs/2411.13395); [Green–Ruzsa for entropic sums-and-differences](https://pmc.ncbi.nlm.nih.gov/articles/PMC6528801/). The calculation uses ordinary Shannon inequalities and data processing. Literature screen is contextual, not a priority claim. No unrestricted or historical priority claim. Main open targets: removing Y independence from (X,W), or forcing the variational right side of (1) nonnegative universally with better pad coupling or true correlation compensation.

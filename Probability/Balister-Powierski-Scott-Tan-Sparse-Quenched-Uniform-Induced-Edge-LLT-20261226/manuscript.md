# Quenched uniform local limit theorem for induced edge counts in bounded-average-degree random graphs

Internally independently audited, 26 December 2026 UTC. Paul Balister, Emil Powierski, Alex Scott, Jane Tan, A local limit theorem for the edge counts of random induced subgraphs of a random graph, arXiv:2503.23164 §1.1 (PDF p4) directly asks for sparse analogues of their dense fixed-size empirical local limit. We prove an explicit uniformly local quenched Gaussian law for both independent-edge and fixed-edge-count models with bounded average degree and diverging edge count, including mean degree tending to zero. This is a substantial sparse-regime result; not all sparse densities (np→∞) nor the source's very-high-probability quantitative error exponent. Classical dependency cumulants, Fourier inversion, conditional Bernoulli sampling and random-graph moment estimates credited; no new general local-limit machinery assumed. Two independent mathematical audits passed on the exact frozen source SHA b35eb77e0c7eebefd68d9e3415c341e372e78b75794eb2ee4fa4ab9cc37c2345; direct source and WRS priority searches found no match, priority remains provisional.

## Theorem

Let G_n~G(n,M_n) with deterministic M_n→∞ and M_n=O(n), or G_n~G(n,p_n) where n²p_n→∞ and np_n=O(1). Let M=e(G_n) denote actual edge count (deterministic in first case). Let k_n/n→α∈(0,1), integers k_n. For fixed graph G, choose a uniform k_n-element subset S and write T=e(G[S]), μ_G= M(k_n)_2/(n)_2. Let b=α²(1−α²)>0, and φ_b(t)=(2π b)^−1/2 exp(−t²/(2b)). Then in probability over the random graph,
   sup_(z∈Z) | √M P_G(T=z) − φ_b((z−μ_G)/√M) | →0.     (1)
Event M=0 in second case has probability o(1), and arbitrary convention there. Moreover the conditional variance is (1+o_P(1))b M and the conditional distribution of (T−μ_G)/√M converges weakly in probability to N(0,b). Thus an equivalent formulation with exact conditional standard deviation is the usual LLT. The result holds throughout bounded-degree-mean sparse regime with enough edges for Gaussian approximation, not for bounded edge count or np→∞. Source dense theorem assumes k/n and edge density bounded away from endpoints and very-high-probability success. Our asymptotic statement is corresponding sparse quenched uniform LLT without claiming the same rate.

## 1. Deterministic host graph reduction

Let α_n=k_n/n→α. For a deterministic simple graph G_n on n vertices with M edges, set w=Σ_v binom(d(v),2), the number of unordered pairs of edges sharing a vertex. Write I number of isolated vertices, J number of isolated edges (components K_2), Δ maximum degree. We establish (1) for deterministic graph sequences satisfying
  M→∞, 2M/n→c∈[0,∞),
  I≥η n, J≥η M for some fixed η>0 eventually,
  w/M→c,
  Δ=O(log n) if c>0.
For c=0 additionally assume J/M→1 and I/n→1 (automatic from random graphs below; I/n→1 already follows 2M=o(n)). These hypotheses specify deterministic graph classes beyond Erdős–Rényi.

Use iid Bernoulli(α_n) variables X_v on vertices. Define U=Σ_v X_v and V=Σ_{ab∈E}X_a X_b. Conditional on U=k_n, the subset is uniformly random k_n-set and V has law T. The joint unconditioned means are α_n n=k_n and α_n² M. Exact covariance formulas (p=α_n):
  Var(U)=n p(1−p);
  Cov(U,V)=2M p²(1−p);
  Var(V)=M p²(1−p²)+2w p³(1−p).
Indeed two disjoint edge indicators independent; sharing one endpoint has covariance p³−p⁴; each edge has covariance p²−p³ with each endpoint indicator. Normalize by √n for U and √M for V. Limiting covariance matrix Σ has
  Σ11=α(1−α),   Σ12=√(2c) α²(1−α),
  Σ22=α²(1−α²)+2c α³(1−α).
Its Schur complement Σ22−Σ12²/Σ11 equals b. Hence positive definite for all c≥0. This exact cancellation is the reason sparsity and graph-degree fluctuations do not change leading variance of fixed-size induced count.

## 2. Joint deterministic CLT

Case c>0. For real fixed A,B consider linear combination
  Z=A(U−p n)/√n+B(V−p² M)/√M.
It is a sum of n vertex-indicator terms and M edge-indicator terms, each centered and bounded in absolute value by C_{A,B,c}/√n. A dependency graph on these terms joins two if their defining sets of independent Bernoulli variables intersect. It has at most n+M=O(n) vertices and maximum degree at most 2(Δ+1)=O(log n). Disjoint index families with no dependency-graph edges are independent because they use disjoint vertex variables.

For completeness classical cumulant argument: r-th cumulant of sum expands multilinearly over ordered r-tuples of summands, allowing repetitions. Joint cumulant vanishes if tuple can be split into independent nonempty subfamilies (log of joint moment generating function splits, coefficient of cross term zero). Thus only tuples connected in dependency graph (count repeats as adjacency/equality) contribute. For fixed r, number is ≤C_r(n+M)(D+1)^{r−1} where D max dependency degree: each connected tuple admits a spanning tree on its r positions, choose one root term then neighbors or equality along tree edges, sum over finite rooted trees. Joint cumulants of r bounded variables each of size ≤C/√n have absolute value ≤C'_r n^{-r/2}, by standard partition moment formula (finite sum products of expectations, total r factors). Therefore every cumulant order r≥3 is O_r(n^{1−r/2}(log n)^{r−1})→0. First cumulant zero; second converges to corresponding Gaussian variance from exact covariance above. Moment-cumulant formula implies convergence of every fixed moment to normal moments; moment determinacy of normal and tightness from variance give distributional convergence. If variance zero, second moment suffices. Cramér–Wold yields joint normal convergence to Σ. This is an elementary proof of dependency-graph CLT in our bounded summand regime, not a citation to an unrestricted CLT.

Case c=0, M=o(n). Separate V into V_J from J isolated edge components and V_R from remaining edges. V_J is Bin(J,p²) since components disjoint. Var(V_R)≤C[(M−J)+w]=o(M) from edge covariance formula restricted to remaining graph. Hence normalized centered V differs from its isolated-edge part by L²-o(1). Similarly U_I from I isolated vertices is Bin(I,p), other terms independent Bernoulli with total variance ≤n−I=o(n), so normalized centered U differs from its isolated-vertex part by L²-o(1). U_I and V_J are independent (disjoint vertices), I/n→1,J/M→1 and M→∞. Binomial CLTs give joint normal with diagonal Σ (c=0). Slutsky proves joint CLT in this case without maximum-degree assumption.

## 3. Uniform bivariate local limit by isolated components

Let ψ_G(s,t)=E exp(i[sU+tV]), with s,t∈[−π,π]. Independence across connected components of G gives product characteristic functions. Remaining components' factors have absolute value≤1. For a single isolated vertex, the vector is (X,0), with modulus squared 1−2p(1−p)(1−cos s). Since p stays bounded away from 0,1 and 1−cos s ≥C dist(s,2πZ)^2, its modulus is ≤exp(−c_0 dist(s,2πZ)^2), uniformly. For an isolated edge component, vector (X_a+X_b,X_aX_b) is supported on (0,0),(1,0),(2,1) with probabilities (1−p)²,2p(1−p),p², all bounded below. For any finite phase mixture |Σ q_j e^{iθ_j}|²=1−2Σ_{j<l}q_jq_l(1−cos(θ_j−θ_l)). Keep differences s between first two outcomes and s+t between latter two; yields modulus ≤exp(−c_1[dist(s,2πZ)^2+dist(s+t,2πZ)^2]). Torus-circle distance satisfies dist(t)≤dist(s)+dist(s+t), so sum of squares ≥dist(t)^2/2. In our fundamental rectangle dist(s)=|s|,dist(t)=|t|. Therefore
   |ψ_G(s,t)|≤exp(−C(I s²+J t²))≤exp(−C' (n s²+M t²)).
This controls every frequency including potential lattice periodicity, using actual isolated components, with no assumptions about other components.

Let centered scaled characteristic Ψ_n(u,v)=E exp(i[u(U−pn)/√n+v(V−p²M)/√M]). On rectangle |u|≤π√n,|v|≤π√M modulus bound exp(−C'(u²+v²)). Joint CLT gives pointwise Ψ_n→exp(−(u,v)Σ(u,v)^T/2). Extend Ψ_n by zero outside expanding rectangle. Dominated convergence yields convergence in L¹(R²) to that Gaussian characteristic function. Integer-lattice Fourier inversion and continuous Gaussian inversion now imply, uniformly over all r,z∈Z,
  √(nM) P(U=r,V=z) − φ_Σ((r−pn)/√n,(z−p²M)/√M) →0       (2)
in absolute supremum, where φ_Σ is bivariate centered Gaussian density; the uniform error bounded by (2π)^−2 times L¹ difference because inversion multiplier modulus one. This is full bivariate local limit with two scales.

At r=k_n=pn, exact binomial probability satisfies √n P(U=k_n)→(2π α(1−α))^−1/2 by Stirling, since p=k_n/n. Divide (2) by that positive factor to obtain uniform over z:
  √M P(V=z|U=k_n) − φ_b((z−p²M)/√M) →0,
using bivariate Gaussian conditional on first coordinate zero, whose mean0 and variance Schur complement b. Exact conditional mean μ_G=M(k_n)_2/(n)_2 differs from p²M by −M p(1−p)/(n−1)=O(M/n)=O(1), negligible scaled by √M. φ_b uniformly continuous so replacement valid uniformly. This proves deterministic LLT (1).

Conditional variance check: for fixed-size subset, denote a_r=(k_n)_r/(n)_r. One edge's inclusion probability a_2, sharing edge pair a_3, disjoint edge pair a_4. Therefore
  Var(T)=M(a_2−a_2²)+2w(a_3−a_2²)+2[binom(M,2)−w](a_4−a_2²).
For fixed r≤4 and k_n/n=p bounded inside (0,1), a_r=p^r−binom(r,2)p^{r−1}(1−p)/n+O(n^−2), uniformly. Thus a_4−a_2²=−4p³(1−p)/n+O(n^−2). Divide variance by M, use w/M→c and 2M/n→c; sharing term contributes +2c α³(1−α), disjoint term −2c α³(1−α), cancelling. Remaining α²(1−α²)=b. Alternatively conditional CLT follows from LLT: sum uniform local error over integer points within any fixed scaled compact interval gives o(1), Riemann sum Gaussian mass tends expected interval, and Gaussian mass approaching one on increasing compacts ensures tightness. Exact variance serves cross-check and normalization.

## 4. Random-graph hypotheses verified

Write N=binom(n,2). For independent-edge graph with p_n=O(1/n), let L=Np_n→∞. Then M/L→1 in probability by binomial variance. For fixed-edge graph M deterministic O(n), use L=M. Along any subsequence with 2L/n→c∈[0,∞), we show deterministic conditions with probability tending one (or convergence in probability as stated).

In G(n,p_n), a prescribed vertex isolated with prob (1−p_n)^(n−1)→e^−c, simultaneous isolation two distinct vertices has prob (1−p_n)^(2n−3)→e^−2c. Thus I/n→e^−c by second moment. A prescribed edge isolated as a component means it present, all 2(n−2) other incident edges absent, prob p_n(1−p_n)^(2n−4); E J∼L e^−2c. For two disjoint edge pairs, required presences independent, absent edges incident to their four distinct vertices number 4n+O(1), so probability p_n²(1−p_n)^(4n+O(1))∼p_n² e^−4c. Two distinct pairs sharing endpoint incompatible. Counting ordered disjoint pairs ~N² gives E[J(J−1)]∼L² e^−4c, hence J/L→e^−2c by variance and L→∞. Thus I≥η n,J≥η M w.h.p. choosing fixed η small depending on upper c bound; c=0 gives both ratios→1.

For G(n,M), analogous estimates explicitly: for disjoint forced-present edge set A of fixed size a=O(1), forced-absent set B of size b=O(n), probability
  P(A⊆E,B∩E=∅)= (M)_a/(N)_a · (N−M)_b/(N−a)_b
  =(1+o(1))(M/N)^a exp(−bM/N).
Indeed M→∞, fixed a gives first asymptotic; second product factors 1−(M−a)/(N−a−j), j=0,...,b−1. Denominators N−O(n), their log sum =−b M/N+o(1) uniformly b=O(n), M=O(n), because second-order sum O(n/n²)=O(1/n) and denominator/exponent changes O(1/n). Thus same isolation and isolated-edge first/second moments with p replaced by M/N, giving same limiting ratios.

Wedge count w: there are n binom(n−1,2) possible two-edge wedges, both edges present with p_n² or (M)_2/(N)_2. E w/L→c along subsequence (if c=0, Markov w/L→0). For c>0, variance ≤O(n³p²+n⁴p³)=O(n), using p=p_n or M/N. Identical wedge terms contribution expectation O(n³p²); distinct wedges sharing edge at most O(n⁴) ordered pairs, each joint event about three edges ≤O(p³). Distinct wedges with disjoint edge sets independent in G(n,p), and nonpositively correlated in G(n,M) since (M)_4/(N)_4≤[(M)_2/(N)_2]² (ratios (M−j)/(N−j) decrease in j). Hence concentration w/M→c since M∼cn/2 for c>0. For c=0 Markov as above and M/L→1.

Maximum degree: at any vertex, union bound over d incident edges gives P(deg≥d)≤binom(n−1,d)p^d≤(e n p/d)^d, with p=p_n or M/N because joint presences ≤p^d for fixed-edge model. Since np bounded, take d=ceil(C log n), union over n gives Δ=O(log n) w.h.p. (not needed c=0).

The random graph conditions are convergences in probability. For each subsequence with c limit, deterministic theorem applies to typical graphs. To formalize, if failure probability for convergence (1) bounded below, choose further subsequence where all graph-stat errors simultaneously tend0 in probability with shrinking deterministic tolerance, then choose deterministic graph in intersection of good-stat event and LLT-error event (exists positive probability), contradiction to deterministic theorem. Likewise for conditional variance and weak convergence. Since bounded 2L/n allows convergent subsubsequence of every subsequence, conclusion holds even when mean degree has no limit. α fixed limit as stated.

## 5. Source and prior scope

Primary arXiv:2503.23164 §1.1 last paragraph, p4, directly: analogous results for sparse graphs and other subgraph counts would be interesting. Their Theorems1–2 dense G(n,M) require fixed positive edge density; source explicitly notes unconditioned random-size graph cannot generally have uniform LLT in dense case. Our approach conditions iid selection on exact size using bivariate local Gaussian, and linear isolated components exist only sparse bounded-degree mean, so no conflict. The proof supplies full conditional uniform LLT and variance/CLT in bounded-mean sparse regime, not sparse np→∞ nor quantitative exp-small failure probability. Primary source title/authors Balister–Powierski–Scott–Tan confirmed. Standard cumulant and Fourier inversion proofs included; no priority claim for those tools. Conventional indexed exact searches 26 Dec 2026 for source ID with sparse local limit, random induced subgraph edge counts quenched sparse LLT, WRS-domain phrase returned primary dense paper and unrelated annealed subgraph count local limits (which average over graph randomness), not exact result. Direct current WRS source, author and relevant phrases gate found no matching result; two independent mathematical audits passed. Priority provisional; no Lean or external review.

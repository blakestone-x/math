# Exact lower threshold for prescribed-parity perfect matchings

27 December 2026. Same program companion to the frozen superlogarithmic and near-complete theorem, SHA256 5696a26e5677498d4b88741ec7ef46c6a657fcb745d5706b33e0bb7bfb87a318. Independent review pending. Source arXiv:2402.17857v1 §11.2 Conjectures 11.6–11.7, https://arxiv.org/pdf/2402.17857. Glock–Kühn–Osthus arXiv:1503.00494v2 Lemma 3.7 fixed-density odd-degree matching and independent one-reserve-vertex conditioning credited. Classical ordinary random-graph matching law credited precisely below. No separate named-problem count or accepted erratum asserted.

## Theorem

Let φ_n be any deterministic parity vector of even sum on n vertices, G=G(n,p), and D its mismatch set as in the parent. Suppose p=o(1), np→∞. Put c_n=np/2−log n. Then:
- c_n→c∈R: P(G[D] has a perfect matching)→exp(−e^(−c)/2);
- c_n→+∞: probability tends to one;
- c_n→−∞: probability tends to zero.
Equivalently the success probability is exp(−(n/2)e^(−np/2))+o(1), uniformly over deterministic φ_n sequences. In the critical window the number of isolated vertices in G[D] converges to Poisson(e^(−c)/2). The assumption np→∞ is needed for the asserted universal low-end failure; no claim at bounded mean degree. In conjunction with the parent, every diverging mean degree sequence is described, including the separate near-complete upper window.

## 1. Relative Fourier parity lemma

For a deterministic host graph J on [n], retain each edge independently with probability p≤1/2. Let X∈F_2^n be its degree-parity vector, in the even-sum subgroup E. For a vertex subset A⊂[n], the character indexed by A evaluates as (−1)^(Σ_{v∈A} X_v), exactly the product of signs of retained host edges crossing the cut (A,A^c). Thus its expectation is (1−2p)^e_J(A,A^c). Characters A and A^c are identical on E. Finite Fourier inversion on E (choose one representative from each complementary pair) gives for each x∈E

P(X=x)=2^(−(n−1)) [1+ Σ_{A nontrivial representatives} (−1)^(Σ_{v∈A} x_v) (1−2p)^e_J(A,A^c)].

In particular the absolute relative error is bounded by the sum over all nonempty A of size at most n/2 of exp(−2p e_J(A,A^c)). Counting both members of some complementary pairs only enlarges this upper bound.

Fix ε∈(0,1). If p≥(1+ε)log n/n and p=o(1), this error is o(1), uniformly for J=K_n and for J=K_{m,n−m} with |m−n/2|≤n^(2/3). Proof for the bipartite host suffices, since K_n has larger cuts. If A has a vertices from the first part and b from the other, k=a+b≤n/2, then e_J(A,A^c)=a(n−m)+bm−2ab≥(n/2−n^(2/3))k−k²/2. Choose fixed δ>0 sufficiently small that (1+ε)(1−δ)>1. For k≤δn, this implies 2p e_J≥(1+η)k log n for some fixed η>0 and all large n. The sum at these sizes is at most Σ_{k≥1} n^(−ηk)=o(1). For δn≤k≤n/2, the same bound gives e_J≥δn²/5 eventually. Summing at most 2^n choices gives 2^n exp(−(2δ/5)pn²)=o(1). Uniformity in arbitrary targets follows by absolute values; signs and even subgroup constraint are fully respected.

For K_n this proves the law of the full parity vector is pointwise relatively uniform over E. Addition of fixed φ preserves E. Therefore |D| has law within o(1) in total variation of Bin(n,1/2) conditional on even parity, and P(||D|−n/2|>n^(2/3))=o(1).

## 2. Conditioning on the actual mismatch set

Fix any even set S with |S| within n^(2/3) of n/2. Expose all within-S and within-S^c edges. The event D=S exactly demands a prescribed cross-edge degree-parity vector x determined by these exposed graphs and the target φ. Its total sum modulo two vanishes: the required full parity vector is φ+1_S, even, and the sum of all exposed internal degree parities is even because each edge contributes twice. Thus x∈E for every internal configuration, regardless of those exposed edges.

The remaining independent cross edges form a thinned K_{|S|,n−|S|}. Section 1 gives P(D=S | both internal graphs) = 2^(−(n−1))(1+o(1)), where the relative error is uniform in S, φ, and the internal graphs. Averaging gives the same relative estimate for the unconditional P(D=S), which is strictly positive eventually. Bayes' formula now gives a Radon–Nikodym derivative 1+o(1), uniformly over the internal configurations, for their conditional distribution given D=S relative to their unconditioned product binomial laws. In particular G[D] conditional on D=S has TV distance o(1) from ordinary G(|S|,p), uniformly throughout the balanced window.

This is much stronger than unconditional parity-bit independence and does not assume that the induced graph is independent of its random vertex set. Relative, rather than absolute, uniformity was crucial because an individual prescribed parity vector has probability exponentially small.

## 3. Sharp critical probability and upper half

For an ordinary binomial random graph on an even m tending to infinity, with mp−log m→z∈R, probability of a perfect matching tends to exp(−e^(−z)); it tends to one if mp−log m→+∞. This is classical, not new. Exact cited primary source: Erdős–Rényi, On the existence of a factor of degree one of a connected random graph (1966), https://combinatorica.hu/~p_erdos/1966-16.pdf pp359–360, Thm1 and following critical-window remark; Bollobás–Frieze, On Matchings and Hamiltonian Cycles in Random Graphs (1985), https://www.math.cmu.edu/users/af1p/Texfiles/MatchHamBoll.pdf, directly states the full G(m,M) matching law in Eq1.1 with M=(m/2)log m+a_m m and critical value exp(−e^(−2a)); Theorem1.2 gives the stronger hitting-time statement. The passage to the binomial graph uses edge-count variance O(m log m) in the critical window, which gives o_p(m) edge-count error; sandwich between the fixed-count laws at shifts ±ηm and let η→0. The above-threshold case follows from monotone coupling of the ordinary graph (not of the random mismatch set). The isolated-vertex Poisson law in the ordinary graph follows directly from the factorial moments: for fixed r, probability that r specified vertices are isolated equals (1−p)^{r(m−r)+C(r,2)}, giving the limiting factorial moment e^(−rz).

If c_n=np/2−log n tends to finite c, p~2log n/n and Section 2 applies. On the balanced size window, mp−log m=c_n+log 2+o(1), uniformly because p n^(2/3)=o(1). Thus conditional PM probability tends uniformly to exp(−e^(−c)/2) (otherwise extract a violating deterministic m sequence), and conditional isolated count tends uniformly to Poisson(e^(−c)/2). The unbalanced size contribution is negligible. This proves both critical limits with the correct factor 1/2.

If c_n→+∞ and p=O(log n/n), the same relative conditioning is available with ε=1/2, and uniformly mp−log m→+∞. For np/log n→∞ the positive conclusion is already established in the parent; more generally split subsequences into bounded or diverging np/log n. Alternatively Section 2 still applies whenever p=o(1), p≥(3/2)log n/n, and for p≫log n/n all balanced m have mp−log m→∞ regardless of the absolute size perturbation. The upper conclusion is thus unconditional throughout the claimed regime.

## 4. Full lower side even when parity is far from globally uniform

Assume np→∞ and c_n→−∞. Eventually p≤2log n/n and p=o(1), so np²→0. Set t=np, A_n=(1−p/2)^(n−1). Then A_n~e^(−t/2) and nA_n→∞. We show by a direct uniform second-moment argument the existence of a mismatch vertex with no mismatch neighbor.

For each v define I_v=1 when v∈D and v is isolated in G[D], otherwise zero. Reveal all edges incident to v, giving its neighbor set N_v, size d_v and the root's parity. If d_v≤Ct (C a sufficiently large fixed constant), then reveal all within-N_v edges. Each neighbor's residual degree parity from edges to the set [n]\({v}∪N_v) is an independent row parity, with Bernoulli probability of either required bit between (1−r)/2 and (1+r)/2, where r=(1−2p)^(n−1−d_v)≤exp(−2t+o(1)). The product of d_v such probabilities is uniformly 2^(−d_v)(1+o(1)), because d_v r→0. The event I_v requires that v has its prescribed mismatch parity and every neighbor has its matching parity. The binomial tail P(d_v>Ct)≤exp(−K t) for arbitrarily large fixed K by taking C large. This is negligible relative to A_n² and hence to A_n. For a Bin(N,p) variable Z, the exact parity-weighted expectation is

E[2^(−Z) 1_{Z has parity σ}] = (1/2)[(1−p/2)^N + (−1)^σ(1−3p/2)^N].

The second term is negligible relative to the first when N=n−O(1), since np→∞. Therefore E I_v=(1+o(1))A_n/2 uniformly over v and φ.

For distinct v,w, I_v I_w=0 if their mutual edge is present. Conditional on its absence, reveal both root stars. Their neighbor sets N_v,N_w in the other n−2 vertices are independent Bernoulli p sets. Both root parities are fixed by these exposures. With both degrees ≤Ct, put U=N_v∪N_w, reveal all edges within U, and use the independent residual parity bits from U to the remaining n−2−|U| vertices. As just shown, the conditional probability that every member of U has its matching parity is uniformly 2^(−|U|)(1+o(1)); no requirements are placed on other vertices. The product indicator additionally requires both exposed roots to have their mismatch parities. The degree-tail contribution is o(A_n²) with sufficiently large fixed C.

It remains to handle the two neighbor sets' possible overlap without a spurious independence hypothesis. Let Z_v=|N_v|, Z_w=|N_w|, J=|N_v∩N_w|. The weighting factor is 2^(−Z_v−Z_w+J). Normalize the product weight 2^(−Z_v−Z_w); under this tilted law the two stars remain independent, the inclusion probability at each of their positions being p/(2−p). Then J is Bin(n−2,(p/(2−p))²), so E_tilt(2^J−1)=(1+(p/(2−p))²)^(n−2)−1=o(1) because np²→0. Multiplying by the original normalization (1−p/2)^(2(n−2)) shows that replacing 2^J by one costs o(A_n²), even if the two parity indicators depend on the sets. With this replacement, the two roots' parity-weighted expectations factor exactly and each is (1+o(1))(1−p/2)^(n−2)/2. The missing mutual-edge factor 1−p tends to one. We conclude

E[I_v I_w]=(1+o(1)) A_n²/4

uniformly over distinct roots and arbitrary deterministic parity signs. Consequently X=Σ_v I_v has E X~nA_n/2→∞ and E X(X−1)~(E X)². Chebyshev's inequality gives P(X=0)→0, which precludes a perfect matching with high probability.

This also proves failure for every diverging mean far below the logarithmic threshold, where conditioning on the entire parity vector need not resemble a uniform experiment. No monotonicity of the actual parity-selected matching event was assumed.

## 5. Scope and priority

The exact source statement and broad priority checks in the parent are unchanged. Current specific queries about degree parity Fourier conditioning and a prescribed-parity random-graph matching threshold found no exact comparable result; ordinary graph matching threshold and Poisson isolates are classical and explicitly credited. The new contributions are the relative parity-cut Fourier control conditional on the actual random mismatch set and the uniform root-star lower bound below global parity mixing. Neither the classical ordinary graph threshold nor the fixed-p odd-degree matching is claimed new. Combining the three sparse subsequence regimes yields the asserted single formula, and the parent gives the distinct complete-end correction. No result concerning bounded mean degree universally over prescriptions is asserted.

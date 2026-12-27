# Second-order one-stable fluctuations of the erased configuration model

Two independent internal mathematical/source audits passed; priority provisional. This is deliberately separate from the existing published Dec26 repository result on the leading n^(2−gamma) log n constant.

## Statement

Let D_i be independent identically distributed nonnegative integer degrees with P(D>x)~C x^(−gamma), C>0, 1<gamma<2, and mu=E D>0. Use degrees D_i, increasing the last by one if their sum is odd. Construct the uniform configuration multigraph, erase loops and retain exactly one edge from each nonempty parallel family. R_n is the number of erased edges, counted once per edge including each loop. Set a_n=n^(1/gamma), s_n=n^(2−gamma), g(x)=x−1+exp(−x), and define the deterministic centering
b_n=binom(n,2) E[g(D_1 D_2/(mu n)) 1_{D_1≤a_n,D_2≤a_n}].
Set K=C Gamma(2−gamma)/[(gamma−1)mu^gamma]. Then
(R_n−b_n)/s_n converges in distribution to K Z,
where Z has characteristic exponent
log E exp(itZ)=C int_0^infty [exp(ity)−1−ity 1_{y≤1}] dy/y².
The statement uses a particular explicit centering depending on the full degree distribution; replacing it by the leading log term alone need not be valid without a quantitative tail hypothesis. The limiting law is totally right-skewed stable of index one with the displayed truncation convention, not a Gaussian. Moreover the degree-sample U-statistic approximation is valid at the entire fluctuation scale:
R_n−sum_{i<j}g(D_i D_j/(mu n))=o_P(s_n).
Thus the leading fluctuations are determined by the input degrees, not the matching randomness. The old result on the leading constant is credited, not re-claimed. No infinite-variance stable law for the individual degree sample is new.

## 1. Conditional matching mean

Write d for the parity-corrected sequence, N=sum d_i. On d_max≤N/4, expose partners of still-unmatched stubs of vertex i until all i stubs are paired. In the event of no hits to j so far, all j stubs remain available; at round k, the conditional hit probability is d_j/(N−2k−1). Compare with d_i independent Bernoulli(d_j/N) trials. Couple each live hit attempt with the corresponding independent trial with mismatch probability at most O(d_i d_j/N²). There are at most d_i attempts. An i-i internal pairing consumes an extra i stub and skips one of the d_i attempts. Expected number of such skips before a j hit (or before termination) is at most O(d_i²/N) by the bound on the conditional i-partner probability. Assign an independent Bernoulli trial to each skipped position, independently of the exposure used to decide that it is skipped; a union bound on hitting any skipped trial contributes O(d_i² d_j/N²). This constructs coupled first-hit indicators (stop at the first hit of either process). Hence
|P(X_ij=0 | d)−(1−d_j/N)^{d_i}|≤O(d_i² d_j/N²).
The elementary product total variation bound against exp(−d_i d_j/N), or simply telescope using |1−p−exp(−p)|≤p²/2, supplies O(d_i d_j²/N²). Summing over pairs gives O(sum_i d_i²/N), uniformly. The exact mean E X_ij=d_i d_j/(N−1), so the summed difference from d_i d_j/N is O(1). Expected loops are sum_i d_i(d_i−1)/(2(N−1)). Consequently
E[R_n | d]=sum_{i<j}g(d_i d_j/N)+O(1+sum_i d_i²/N).
Since sum D_i²=O_P(a_n²) by truncated tail expectation plus maximal bound and N/n→mu, the remainder is O_P(n^(2/gamma−1))=o_P(s_n), using 2/gamma−1<2−gamma.

Replacing N by mu n costs o_P(s_n). Indeed the classical stable domain of attraction for gamma-tail gives N−mu n=O_P(a_n), or this bound follows by truncating at M a_n and using the second moment and truncated expectation. On relative N perturbations less than 1/2, xg'(x)≤2g(x) and hence the absolute summed difference is bounded by O(|N/(mu n)−1|) sum g(d_i d_j/(mu n)). The latter is O_P(s_n log n), as follows directly from the truncation bound in Section 3. Because a_n log(n)/n→0, the error is negligible. Undoing the increment of the last degree in this fixed-denominator sum changes it by at most sum_{i<n}D_i/(mu n)=O_P(1), since g is 1-Lipschitz.

## 2. Conditional fluctuations of the matching

Represent a uniform matching by a uniform permutation of N stubs paired in consecutive slots. A uniform random transposition of distinct slots changes at most two matched edges. The standard random-transposition spectral gap is 2/(N−1), so the permutation Poincare inequality yields Var(R_n|d)≤(N−1)/4 times E[(R_n'−R_n)^2|d]. Only a numerical O(N) factor matters here. If the old and new changed edges are all singleton nonloop edges in their respective matchings, the number of erased edges cannot change: each of the two removed edges contributes one distinct simple edge and each of the two inserted edges creates one distinct simple edge. A random matching edge is a loop or belongs to a multiple family with probability at most 2R_n/(N/2), since a family of m≥2 edges has m≤2(m−1). Each affected old edge is selected by a uniform slot; the transposition is reversible, giving the same upper bound for the affected new edges. Also |R_n'−R_n|≤2. Thus E[(R_n'−R_n)^2|d]≤O(E[R_n|d]/N) and Var(R_n|d)≤O(E[R_n|d]). The preceding conditional mean and the U-statistic first bound below give E[R_n|d]=O_P(s_n log n). Conditional Chebyshev on the event E[R_n|d]≤A s_n log n, then A→infty, yields (R_n−E[R_n|d])/s_n→0 in probability because s_n/log n→infty. This proves the matching approximation.

## 3. Truncated U-statistic

Put H_n(x,z)=g(xz/(mu n)), H_{n,M}(x,z)=H_n(x,z)1_{x,z≤M a_n}, U_{n,M}=sum_{i<j}H_{n,M}(D_i,D_j), beta_{n,M}=E U_{n,M}. Throughout M≥1 is fixed. A global tail bound P(D>x)≤A x^(−gamma) (x>0) and integration by parts show
E g(tD) ≤ A' t^gamma for every t>0,
because g'(u)=1−exp(−u) and int g'(u)u^(−gamma)du finite. As t↓0 the same integral with regular variation and dominated convergence gives
E g(tD)~ C Gamma(2−gamma)/(gamma−1) t^gamma.
Therefore beta_{n,M}≤O_M(s_n log n), using E[D^gamma;D≤M a_n]=O_M(log n). Since P(max_i D_i>M a_n)≤O(M^(−gamma)), and U_{n,M}=U_n on its complement, U_n=O_P(s_n log n).

Let h_{n,M}(x)=E H_{n,M}(x,D). For fixed 0<delta<M and delta a_n≤x≤M a_n, uniformly,
(n−1)h_{n,M}(x)/s_n=K (x/a_n)^gamma+o(1).
The full expectation follows from the preceding small-t limit uniformly because x/(mu n)→0. The removed tail expectation is at most x/(mu n) E[D;D>M a_n]=O_M(a_n^(2−gamma)/n); multiplying by n/s_n gives O_M(n^((2−gamma)(1/gamma−1)))→0. For all x≤M a_n the normalized projection is bounded by A''(x/a_n)^gamma, from the same uniform power bound; it vanishes above M a_n.

Hoeffding decomposition:
(U_{n,M}−beta_{n,M})/s_n = sum_i [f_{n,M}(D_i)−Ef_{n,M}(D_i)] + remainder, f_{n,M}=(n−1)h_{n,M}/s_n.
The canonical degenerate second-order remainder has variance at most binom(n,2) E[H_{n,M}(D,D')²]/s_n². By g(u)≤u this is O_M((a_n^(2−gamma))²/s_n²)=o(1), since gamma>1. This does not require finite second moments of untruncated degrees.

The point process sum_i delta_{D_i/a_n} converges vaguely on (0,infty] to a Poisson random measure Pi with intensity C gamma x^(−gamma−1)dx. This is the usual independent rare-event theorem, directly from nP(D/a_n>x)→C x^(−gamma), with Laplace functional product. For delta≤D/a_n≤M, the uniform projection limit and bounded expected number of such D imply convergence of the centered sum to K int_delta^M x^gamma (Pi(dx)−intensity(dx)). The omitted lower part has variance at most n E f² 1_{D≤delta a_n} ≤ O(delta^gamma), by the truncated 2gamma-moment bound. The compensated Poisson lower integral has the identical order. Consequently for fixed M,
(U_{n,M}−beta_{n,M})/s_n => K int_0^M x^gamma (Pi(dx)−C gamma x^(−gamma−1)dx).

## 4. Deterministic centering difference and final limit

b_n=beta_{n,1}. For fixed M>1, the difference between cutoffs M and 1 has contributions from exactly one endpoint in (a_n,M a_n] and the other ≤a_n, plus both endpoints in (a_n,M a_n]. The latter is negligible after division by s_n: bounded by O(n² H_max P(D>a_n)²)=O(a_n²/n), hence divided by s_n tends to zero since 2/gamma−1<2−gamma. For the first contribution define projection with second cutoff 1 and no first cutoff. The same compact-uniform argument of Section 3 applies on x/a_n∈[1,M]. Thus
(beta_{n,M}−beta_{n,1})/s_n → int_1^M K x^gamma C gamma x^(−gamma−1)dx = KC gamma log M.
Combining, the limit of (U_{n,M}−b_n)/s_n is
K [int_0^1 x^gamma (Pi−intensity)(dx)+int_1^M x^gamma Pi(dx)].
As M→infty, Pi has finitely many points above 1 almost surely. The limit exists almost surely, and under y=x^gamma its intensity transforms to C y^(−2)dy. Since P(U_n≠U_{n,M})≤O(M^(−gamma)) uniformly asymptotically, the converging-together argument proves the full law with displayed characteristic exponent. Sections 1–2 transfer it to the actual erased edge count.

## Source and priority

Primary: van der Hoorn–Litvak, Upper bounds for number of removed edges in the Erased Configuration Model, arXiv:1507.05008, https://arxiv.org/abs/1507.05008. Also van der Hofstad–van der Hoorn–Litvak–Stegehuis, Limit theorems for assortativity and clustering in null models for scale-free networks, arXiv:1712.08097, Adv. Appl. Probab.52 (2020), DOI10.1017/apr.2020.42; §2.3 bounds the actual erased count rather than gives this fluctuation theorem. The earlier repository packet Graph-Theory/VanDerHofstad-VanDerHoorn-Litvak-Stegehuis-Erased-Configuration-Model-Deleted-Edges-Exact-Exponent-Constant-20261226 gives exact first-order constant, explicitly disclaims fluctuations. Current default branch direct source-ID search retrieved this prior packet (commit58ca3d53c4347c8c1125fe06d3bef54adf70a688), not a second-order law. Other related primary prior: Angel–van der Hofstad–Holmgren, limit laws for self-loops and multiple edges in configuration model, 2019, §1.5 p1518, Eq1.50 explicitly discusses actual erased R_n; self-loops and duplicate-pair counts are not the count of removed edges. Stegehuis, Degree correlations in scale-free null models, arXiv1709.01085, low-degree nearest-neighbor stable laws concern different statistics; both stable-law and Poisson kernel techniques are established. Standard Hoeffding decomposition, independent extremes point process, stable domain of attraction, and permutation transposition Poincare are classical; none is claimed new. Conventional current exact searches for erased edges stable fluctuations and erased configuration actual number of removed edges second order returned these adjacent studies but no exact theorem. Specialist direct full-text gate remains not established; priority provisional, no claim of first publication.

Limitations: iid tail approaching a positive constant C exactly, no arbitrary slowly varying normalization asserted; parity correction by last stub; no simple-conditioned ensemble or directed result; no annealed expectation centering claim; no limit without specified deterministic centering. Two independent internal mathematical/source audits passed; specialty priority gate incomplete.

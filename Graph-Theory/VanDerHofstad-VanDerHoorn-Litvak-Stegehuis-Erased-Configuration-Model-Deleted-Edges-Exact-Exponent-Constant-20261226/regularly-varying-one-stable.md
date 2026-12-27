# Full regularly varying tail version of the erased-edge second-order stable law

Two independent internal mathematical audits passed. Companion extending the pure-power manuscript [one-stable fluctuations](one-stable-fluctuations.md); its matching approximation and proof are recalled below. This is one program, not another named open-problem count. The existing Dec26 repository first-order theorem is prior internal work; no first-priority assertion.

## Statement and normalization

Let D_i be iid nonnegative integer degrees, with survival tail U(x)=P(D>x)=x^(−gamma)L(x), 1<gamma<2 and L slowly varying, and mu=ED>0. Choose a_n→infty so n U(a_n)→1, possible by regular variation of the monotone tail. Then a_n=n^(1/gamma+o(1)) and is a generalized asymptotic quantile. Put t_n=n/a_n, s_n=n U(t_n)=n^(2−gamma+o(1)), g(u)=u−1+exp(−u). Build the undirected uniform configuration graph, increasing D_n by one when required for parity. Erase every loop and retain one edge per distinct nonloop pair. R_n counts erased edges.

Define the deterministic exact centering
b_n=binom(n,2) E[g(D_1 D_2/(mu n))1_{D_1,D_2≤a_n}].
Then
(R_n−b_n)/s_n => K Z,
K=Gamma(2−gamma)/[(gamma−1)mu^gamma],
log E exp(itZ)=int_0^infty [exp(ity)−1−ity 1_{y≤1}] dy/y².
In addition R_n−sum_{i<j}g(D_i D_j/(mu n))=o_P(s_n), so pairing randomness is negligible even on this second-order fluctuation scale. There is no assertion that b_n can always be replaced by a fixed leading equivalent, nor any annealed mean centering. The quantile convention fixes both the scale and stable location; any equivalent asymptotic quantile with nU(a_n)→1 yields the same displayed version when its associated centering and scale are used.

## Proof

All regular-variation bounds below follow directly from Potter and Karamata for the monotone survival function. In particular nU(a_n)→1 implies that for fixed M>0,
nP(D/a_n>x)→x^(−gamma) for x>0,
E[D;D>M a_n]=O_M(a_n/n),
E[D²;D≤M a_n]=O_M(a_n²/n).
The same tail truncation shows sum D_i²=O_P(a_n²), max D_i=O_P(a_n), and sum D_i−mu n=O_P(a_n). For the last assertion, truncate D_i at M a_n, use variance O_M(a_n²) for the sum and truncation bias O_M(a_n), and let M grow to control P(max>M a_n). These orders suffice; no appeal to a separate stable limit of the degree sum is needed.

### Uniform matching estimates

For parity-corrected d with total N and d_max≤N/4, the exact conditional mean obeys
E[R_n|d]=sum_{i<j}g(d_i d_j/N)+O(1+sum_i d_i²/N).
Indeed E X_ij=d_i d_j/(N−1), and expose unmatched i-stub partners in order until none remain or a j hit occurs. Given no hit so far, j still has d_j available stubs, and the round-k hit probability is d_j/(N−2k−1). Couple to Bernoulli(d_j/N) at a cost O(d_i² d_j/N²) over at most d_i rounds; an i-i pairing skips one fresh independent Bernoulli with expected skip count O(d_i²/N), included in that bound. Comparing (1−d_j/N)^d_i with exp(−d_i d_j/N) costs O(d_i d_j²/N²) by telescoping. Summing costs O(sum d_i²/N). The exact conditional expected loop count is sum d_i(d_i−1)/(2(N−1)). This gives the display, whose error is o_P(s_n) since a_n²/n=n^(2/gamma−1+o(1)) and 2/gamma−1<2−gamma.

The random-transposition Poincare inequality for a uniform permutation of all N labeled stubs, paired in successive slots, gives Var(R_n|d)≤O(N) E[(R'_n−R_n)²|d]. The transposition can change R only if one of the two affected old or new edges is a loop or belongs to a multiple family in its respective matching; the difference magnitude is at most two. A uniformly sampled edge is bad with conditional probability at most 2R/(N/2), since m≤2(m−1) for m≥2. Reversibility of the transposition handles the new edges. Thus Var(R_n|d)≤O(E[R_n|d]). All constants numerical.

For the random denominator, |N/(mu n)−1|=O_P(a_n/n) and xg'(x)≤2g(x). The fixed-denominator sum is bounded O_P(s_n n^epsilon) for every epsilon>0, proved next. Choose epsilon<min{2−gamma,1−1/gamma}/2. Then replacing N by mu n changes the sum by o_P(s_n), and the parity increment in the last degree changes the fixed-denominator sum by O_P(1) since g is 1-Lipschitz. Also E[R_n|d]=O_P(s_n n^epsilon). Conditional Chebyshev with the variance bound shows matching deviations o_P(s_n), because n^epsilon/s_n→0. This proves the asserted matching approximation once the fixed-denominator bounds are shown.

### Tail transform and truncated projection

Define H_n(x,z)=g(xz/(mu n)), H_{n,M}=H_n 1_{x,z≤M a_n}, U_{n,M}=sum_{i<j}H_{n,M}(D_i,D_j), B_{n,M}=E U_{n,M}, with fixed M≥1. Write h_{n,M}(x)=E H_{n,M}(x,D), f_{n,M}(x)=(n−1)h_{n,M}(x)/s_n. Notice n/s_n=1/U(t_n).

For u→infty,
E g(D/u)/U(u) → int_0^infty g'(v) v^(−gamma)dv = Gamma(2−gamma)/(gamma−1).
Indeed integration by parts gives E g(D/u)=int g'(v)U(uv)dv, g'=1−exp(−v), and Potter dominates on uv≥u_0 by integrable max(v^(−gamma−epsilon),v^(−gamma+epsilon)) times g'(v), taking epsilon<min{gamma−1,2−gamma}. On uv<u_0 the contribution is O(u^−2/U(u))→0. Evaluation by integration by parts uses derivative exp(−v), yielding the gamma formula. This also gives a uniform upper bound by a constant times U(u) for large u.

For fixed 0<delta<M and delta≤x/a_n≤M, take u=mu n/x=mu t_n/(x/a_n). The uniform convergence theorem and preceding transform give
E H_n(x,D)/U(t_n) → K(x/a_n)^gamma
uniformly (the right side is compared pointwise at each x). The discarded D>M a_n tail is bounded by x E[D;D>M a_n]/(mu n) ≤ O_M(a_n²/n²). Dividing by U(t_n)=s_n/n yields O_M(a_n²/(n s_n))→0. Hence f_{n,M}(x) tends uniformly to K(x/a_n)^gamma on this compact annulus. The same conclusion holds if the second cutoff M is replaced by 1, while x/a_n is still in [delta,M] and no indicator suppresses the first argument.

For x≤M a_n, positive x, use the upper transform bound with u=mu n/x→infty uniformly, then Potter comparing U(u)/U(t_n). For every small fixed eta>0 one obtains
0≤f_{n,M}(x)≤C_{M,eta}(x/a_n)^(gamma−eta).
At x=0 it is zero; above M a_n also zero. This bound is uniform for all large n. The beta expectation formula B_{n,M}/s_n=(n/2)E f_{n,M}(D) gives O_M(n/a_n^(gamma−eta))=n^(eta/gamma+o(1)) since E D^(gamma−eta)<infty. Since eta is freely small, this is O_M(n^epsilon) for any epsilon>0. Markov and P(max D_i>M a_n)≤O(M^−gamma) give sum_{i<j}H_n(D_i,D_j)=O_P(s_n n^epsilon) (if necessary first take a smaller exponent to absorb slowly varying factors). This closes the matching proof.

### Projection fluctuations

Hoeffding decomposition yields
(U_{n,M}−B_{n,M})/s_n=sum_i(f_{n,M}(D_i)−Ef_{n,M}(D_i))+E_{n,M}.
By g(v)≤v, Var(E_{n,M})≤binom(n,2) E H_{n,M}²/s_n² ≤ O_M(a_n^4/(n² s_n²))→0 using the truncated second moment and the strict exponent inequality.

The empirical degree point process on (0,infty] converges vaguely to Pi with intensity gamma x^(−gamma−1)dx (iid product Laplace functional from nU(a_n x)→x^−gamma). Restricted to delta≤x≤M, compact uniformity of f gives convergence of the centered sum to K int_delta^M x^gamma (Pi−intensity)(dx), since expected point counts converge and boundaries have zero intensity. The small-degree contribution has variance bounded by
n E f² 1_{D≤delta a_n} ≤ C delta^(gamma−3eta)
in limsup for eta sufficiently small, e.g. eta<gamma/4. To check this explicitly, write p=2gamma−2eta and use tail integration to bound n E[(D/a_n)^p;D≤delta a_n] by p int_0^delta v^(p−1)nU(a_n v)dv. For a_n v≥u_0, Potter bounds by C v^(−gamma−eta). The lower remainder is O(n/a_n^p)=o(1). This gives the bound because p−gamma−eta=gamma−3eta>0. The compensated Poisson integral on (0,delta] likewise has variance O(delta^gamma). Therefore
(U_{n,M}−B_{n,M})/s_n => K int_0^M x^gamma (Pi−intensity)(dx).

### Centering and cutoff removal

The change from B_{n,1}=b_n to B_{n,M} comprises cross terms where exactly one argument is in (a_n,M a_n] and both-high terms where both are in that interval. The both-high contribution is O_M(n² (a_n²/n) U(a_n)^2)=O_M(a_n²/n)=o(s_n). The cross term has prefactor n(n−1) and the uniform transform with second cutoff 1. Integrating against nP(D/a_n in dx) on [1,M] gives
(B_{n,M}−b_n)/s_n → K gamma log M.
Consequently the fixed-M limiting centered variable is
K [int_0^1 x^gamma(Pi−intensity)(dx)+int_1^M x^gamma Pi(dx)].
There are finitely many Poisson points above 1 almost surely, so M→infty yields convergence almost surely of the limiting variables. For each n the untruncated sum equals U_{n,M} except on an event of probability at most nU(M a_n)→M^−gamma. Converging-together now gives the untruncated stable limit. Under y=x^gamma intensity gamma x^(−gamma−1)dx becomes y^−2 dy; its compensated characteristic exponent is exactly the displayed one. Transfer via matching estimate completes the proof.

## Prior and boundaries

Same sources as pure-power candidate: van der Hoorn–Litvak arXiv1507.05008 upper bounds, van der Hofstad et al arXiv1712.08097 §2.3, Angel–van der Hofstad–Holmgren 2019 actual erase count discussion, Stegehuis arXiv1709.01085 distinct stable nearest-neighbor statistics. Existing Dec26 repository first-order manuscript expressly excludes fluctuations. Classical iid regular variation, Poisson extreme process, Hoeffding projection and permutation Poincare credited. Conventional direct current searches returned these related papers rather than the exact erased-count stable fluctuation theorem; specialist full-text priority provisional. No simple-conditioned model, directed, gamma=1 or gamma=2 endpoints, arbitrary quenched deterministic degree arrays, or unverified annealed centering claim. Two internal independent mathematical audits passed; specialist-archive priority remains provisional.

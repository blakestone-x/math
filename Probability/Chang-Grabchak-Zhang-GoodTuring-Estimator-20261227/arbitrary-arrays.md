# Good–Turing on arbitrary evolving alphabets: universal projected root-n CLT and the sparse collision phase

Candidate companion, 27 December 2026. Same source program as the exact dynamic uniform/fixed geometric theorem, not an additional named open problem count. All results apply to fixed-size iid samples, with finite or countably infinite alphabet depending arbitrarily on sample size.

## 1. Source and prior

Chang–Grabchak–Zhang, arXiv:2503.14313v2 (10 July 2026), https://arxiv.org/pdf/2503.14313, Eq.(1)–(9), Eq.(12)–(13), Proposition 2 p.16, Appendix A p.28–29. Their missing positive-load uniform and sparse missing-mass cases, and fixed geometric conjecture, are treated in the separate exact source manuscript 19486 B SHA e7eca4599f4c5db4fc7956b4a7417c3a3b8a153e98d9e2a487fb9ca2565eb30e. The present theorem covers arbitrary triangular arrays at the root-n scale and all genuinely sparse heterogeneous rates. Their dynamic-geometric Proposition 2 proves standard normality when a_n=−1/log(1−p_n)→∞ and a_n/n→0, equivalently p_n→0 and np_n→∞. This prior dense-enough regime is not claimed new. We derive the critical finite np_n regime and the smaller np_n regime, with precise changes of normalization.

Older source and techniques: Esty 1983 and Zhang–Zhang 2009, DOI 10.1214/08-AOS658, already have projected r=0 variance and the nondegenerate root-n triangular-array missing-mass CLT under their normality conditions, including the full nonzero-variance r=0 root-n scope here; this scalar law is prior. Z. Zhang, *A multivariate normal law for Turing’s formulae*, Sankhya A 75 (2013), 51–73, DOI 10.1007/s13171-012-0019-3, §2 and §4 Theorems 4.1–4.2, author preprint https://math.charlotte.edu/wp-content/uploads/sites/909/2024/06/2012_01-1.pdf, already proves fixed-population multivariate normality with adjacent-order covariance, matrix whitening and Poisson conditioning/heavy-light methods. Those results and techniques are prior. Chang–Grabchak 2023 DOI 10.3150/23-BEJ1587 gives necessary/sufficient higher-order normality criteria and scalar Gaussian/shifted-Poisson sparse limits under its conditions; the July 2026 source's Appendix A summarizes the dynamic conditions and explicitly says they miss the positive-load uniform r≥1 and sparse r=0 cases. Holst, J. Appl. Prob. 16 (1979) 154–162, and Janson, J. Appl. Prob. 38 (2001), 421–437, are classical conditional urn limit methods (not a new conditional-inversion technique). General nonuniform allocation Poisson and normal limit theory is longstanding. Wagner–Viswanath–Kulkarni, IEEE TIT 57(6) (2011), 3207–3229, DOI 10.1109/TIT.2011.2137210, author PDF https://www.princeton.edu/~kulkarni/Papers/Journals/j079_2011_WagVisKul_TransIT.pdf, establishes limiting occupancy and strong consistency of Good–Turing in the rare-events scaling (law of n times the probability of a sampled symbol). Their source requires a bounded interval away from zero for normalized probabilities; our compactified size-biased measure formulation includes zero and infinity, the explicit projected statistical covariance and vanishing-root-n sparse scales. Their consistency is prior, not new. The full 2023 Bernoulli body was not directly accessible in the indexed open call, though title, abstract, author source and actual 2026 summary were verified. Direct conventional author and exact theorem searches did not find the theorem in this form. No claim of novelty for elementary Poisson occupancy limits, fixed-population covariance/whitening, the nondegenerate root-n scalar missing-mass law, or the CLT machinery. The potential distinct contribution is the arbitrary compactified triangular-array joint projected covariance, including root-n higher-order positive-load cases and exact degeneration classification, the full sparse-rate coverage and missing-mass collision phase, and the explicit dynamic-geometric critical family. Comprehensive specialist priority remains provisional.

## 2. Theorems

For each n let p_i>0 be a deterministic probability vector over an arbitrary finite or countably infinite alphabet (zero-mass labels omitted). For n iid observations let Y_i be counts, N_j=∑1_{Y_i=j} for j≥1, M_r=∑p_i1_{Y_i=r}, T_r=(r+1)N_{r+1}/n, S_r=n(T_r−M_r), all r fixed. Write x_i=np_i, b_r(x)=e^{-x}x^r/r!, with b_0(0)=1. Define probability measure
\[
\nu_n=\sum_i p_i\,\delta_{x_i}
\]
on the compactified half-line [0,∞]. Let b_r(∞)=0 and x b_r(x) have value zero at both 0 and infinity.

**Theorem A (arbitrary triangular arrays).** Suppose \nu_n⇒\nu on [0,∞]. For any fixed list of distinct r≥0,
\[
(S_r/\sqrt n)_r\Rightarrow N(0,\Sigma),\quad
a_r=\int b_r(x)\nu(dx),\quad c_r=\int x b_r(x)\nu(dx),
\]
where
\[
\Sigma_{rr}=(r+1)a_r+c_r-a_r^2,\qquad
\Sigma_{rs}=-a_ra_s-c_r1_{\{s=r+1\}}\quad(s>r).
\]
The notation N(0,Σ) allows a singular covariance matrix (in particular the point mass at zero when Σ=0); it does not assert a nondegenerate CLT when the variance vanishes. There is no assumption on n max p_i, support size or tails. If \nu((0,∞))>0, the covariance is positive definite for every such list. If \nu is supported on {0,∞}, only r=0 can be nondegenerate, with variance w(1−w), w=\nu(\{0\}); all other entries zero. Every subsequential law follows this rule, by compactness of the space of probability measures, so a full measure limit is not needed to classify subsequences.

The vector and covariance can be normalized using occupancy counts only:
\[
\hat a_r=(r+1)N_{r+1}/n,\quad \hat c_r=(r+1)(r+2)N_{r+2}/n.
\]
Then \hat a_r→a_r, \hat c_r→c_r in probability, hence the above formula with hats estimates \Sigma consistently. In particular the diagonal n\hat\Sigma_{rr} is nonnegative and equals the source's \hat s_r² minus ((r+1)N_{r+1})²/n. At positive diagonal, the corrected CI is asymptotically exact and the original Poissonized-normal CI has limiting coverage 2Φ(z√[((r+1)a_r+c_r)/\Sigma_{rr}])−1. When full covariance is positive definite, empirical matrix whitening is valid with probability tending one (define arbitrary values on the vanishing event of failure of positivity). At a degenerate diagonal this standardization is not asserted.

**Theorem B (all genuinely sparse arrays).** Suppose \delta_n=max_i np_i→0. Write
\[
A=n^2\sum_i p_i^2,\qquad
\mu_j=\frac1{j!}\sum_i (np_i)^j,\quad j\ge1
\]
(so \mu_1=n,\mu_2=A/2). For r=0:
* if A→∞ then S_0/√(2A)⇒N(0,1), and (N_1+2N_2−N_1²/n)/(2A)→1 in probability;
* if A→a∈(0,∞), S_0⇒a−2P with P~Pois(a/2);
* if A→0, S_0→0 in probability, and S_0/A→1 in probability whenever \sum p_i^3/(n(\sum p_i^2)^2)→0. Without the additional hypothesis no relative deterministic law is claimed; exact reduction on no-collision event is S_0=n∑_{k=1}^n p_{X_k}.
In all these sparse cases the uncorrected Normal CI coverage for r=0 tends one; this holds for arbitrary oscillating A too.

For any r≥1:
* if \mu_{r+1}→∞, S_r/((r+1)√\mu_{r+1})⇒N(0,1), and both corrected and uncorrected \hat s_r² are asymptotic in probability to (r+1)²\mu_{r+1};
* if \mu_{r+1}→b∈(0,∞), S_r⇒(r+1)(P−b), P~Pois(b), and nM_r→(r+1)b in probability;
* if \mu_{r+1}→0, S_r→0 in probability, but actual Normal CI coverage tends exp(−d) whenever \mu_r→d∈[0,∞] (exp(−∞)=0), while Poisson CI and source Heuristic CI coverage tend one.

Nothing here asserts that a Gaussian limit exists on the root-n scale when its covariance is zero; Theorem B supplies the correct smaller scale under the explicit sparse hypothesis. Other sparse mixtures, e.g. tiny total mass on heavily occupied cells, need not satisfy that hypothesis.

## 3. Universal covariance proof

Fix a finite set of orders and real Fourier vector t. For Y_i^P independent Pois(x_i) let
\[
f_r(Y_i^P;x_i)=(r+1)1_{Y_i^P=r+1}-x_i1_{Y_i^P=r}.
\]
These variables have mean zero by (r+1)b_{r+1}(x)=x b_r(x). Their unconditioned covariance entries are x b_r(x)(r+1+x) on the diagonal, −x²b_r(x) for adjacent orders (r,s=r+1), zero otherwise. Covariance with Y_i^P is x b_r(x). Total count ∑Y_i^P is Pois(n), and conditioning it to equal n gives the actual multinomial law, including countably infinite alphabets.

First truncate the statistic to labels x_i≤B, for a fixed continuity point B>0 of \nu, and put F_i=∑_r t_r f_r(Y_i^P;x_i) for these labels. Aggregate the omitted Poisson counts into one independent Pois(n−∑_{x_i≤B} x_i) variable. For each retained label E|F_i|^m=O_{B,t,m}(x_i) for m≥1, since the indicator term r+1 has probability O_B(x_i) and the other term has bounded coefficient x_i. Also E|Y_i^P−x_i|³=O_B(x_i). Thus on Fourier scale u=v/√n the product of light characteristic factors has the exact second-order multivariate expansion, with total third-order remainder O_B(n^{-1/2}) and log-linearization error O_B(n^{-1}) for fixed t,v. Indeed ∑x_i≤n and max x_i≤B; each factor differs from one by O_{B,t,v}(x_i/n) (zero mean). The heavy aggregate's centered characteristic is exactly exp[(n−∑light x_i)(e^{iu}−1−iu)], whose expansion contributes only to the total-count variance. By weak convergence at B, aggregate covariances divided by n tend to the same integrals restricted to [0,B] for F and its cross with Y, while the total variance is always n.

It remains to justify conditioning. As in the uniform argument, for each retained factor the independent-pair sine inequality gives
\[
1-|\mathbb Ee^{iF_i/\sqrt n+iu(Y_i^P-x_i)}|^2
\ge \tfrac12[1-e^{2x_i(\cos u-1)}]-C E F_i^2/n
\ge c_B x_i u^2-C E F_i^2/n,\quad |u|\le\pi.
\]
The last constant positive for bounded x_i follows from 1−e^{−z}≥c_B z on 0≤z≤4B. Since E F_i²=O_B(x_i), the product modulus of light factors is ≤exp(C_{B,t}−c_B u²∑light x_i), using 1−z≤e^{-z}. Heavy aggregate modulus ≤exp(−c u²∑heavy x_i). Combined bound C exp(−c_B n u²) suffices after u=v/√n. For countably many factors the result follows by finite partial products and convergence of the Poisson and F sums, which are absolutely integrable at fixed n (∑x_i=n). Fourier inversion at total n followed by dominated convergence of the Gaussian integrals gives the covariance Schur complement: total-count variance after dividing n is one, so subtract the outer product of truncated a's. This proves the truncated CLT even if heavy mass dominates.

Now use a fixed-n omitted-tail estimate. For a single multinomial marginal Y_i~Bin(n,p_i), exact binomial identity for n>r+1 yields
\[
\mathbb E f_r(Y_i;x_i)
=p_i(x_i-r){n\choose r}p_i^r(1-p_i)^{n-r-1}.
\]
For n≥2(r+1) this has absolute value at most p_i(x_i+r)x_i^r e^{-x_i/2}/r!, interpreting 0⁰ by the finite polynomial expression if p_i=1. Therefore the bias of any set of labels is bounded by a constant, independent of the array and n. To bound variance of the sum over x_i>B, apply Efron–Stein to n independent ball labels. Replacing one ball affects at most two cells. For a chosen cell i, the increment of f_r may be nonzero only when the remaining n−1 count is r−1,r,r+1 (negative levels omitted), and has magnitude ≤C_r(1+x_i). Its conditional squared expectation given the chosen label i is at most C_r(1+x_i)^{r+3}e^{-x_i/2} for all large n by the binomial bound. Each old or new label has distribution p_i independently of the remaining balls. Thus
\[
\operatorname{Var}\sum_{x_i>B}f_r(Y_i;x_i)
\le C_r n\sup_{x>B}(1+x)^{r+3}e^{-x/2}=n\,o_B(1).
\]
The omitted error divided by √n is consequently uniformly small in probability as B→∞. The covariance functions b_r, x b_r vanish at infinity, so truncated Gaussian covariances tend to the announced \Sigma along increasing continuity points B. The elementary convergence-together principle proves Theorem A for arbitrary triangular arrays.

For strict positivity, for every x>0 and any nonzero t, f=∑t_rf_r(Y;x) is not affine in Y on the full nonnegative integers: it vanishes above finite order but the highest nonzero coefficient gives a nonzero value at that order plus one. Thus residual variance Var f−Cov(f,Y)²/x>0. The full projected variance dominates the integrated per-cell residual divided by x, by Cauchy–Schwarz under probability \nu (with extension at endpoints; at x=0 the local residual tends zero and at infinity it is zero). Any positive mass on finite x>0 implies positive variance. If only endpoints carry mass, insert b_0(0)=1 and all other b_r and c terms zero; the exact remaining covariance is as stated.

For empirical estimates use
\[
(j/n)\mathbb EN_j=\sum_i p_i\,\Pr(\operatorname{Bin}(n-1,p_i)=j-1).
\]
The binomial probability approaches b_{j−1}(x) uniformly on bounded x and both functions have uniformly exponentially small tails as x→∞ for fixed j (large n). Consequently this expectation tends \int b_{j−1}\,d\nu. Changing one sample affects N_j by at most two, so Efron–Stein gives Var(N_j)=O(n), and the required convergence in probability follows. The identity c_r=(r+1)a_{r+1} gives \hat c_r. The nonnegative diagonal estimator can also be written [(r+1)²N_{r+1}+(r+1)(r+2)N_{r+2}]/n−\hat a_r²; use N_{r+1}≤n. Slutsky and interval clipping yield the claimed inference. For \nu only endpoints and w∈(0,1), even the rare/common mixture r=0 has nonzero root-n variation, an important distinction from entirely sparse mass.

## 4. Sparse collision phase, r=0

Let s_j=\sum p_i^j, C=∑_{a<b}1_{\{X_a=X_b\}}, and define a cell-specific function
\[
h_i(j)=j(j-1)-[j+x_i(j-1)]1_{\{j\ge2\}}.
\]
The exact identity is
\[
S_0=n\sum_{k=1}^n p_{X_k}-2C+R,\qquad R=\sum_i h_i(Y_i).
\]
Indeed n M_0=n−\sum_i x_i1_{Y_i≥1}, and N_1=n−\sum_{j≥2}jN_j, so subtracting the weighted multiplicities of repeated labels gives the formula. The first term has mean A=n²s_2 and variance n³(s_3−s_2²)≤n³s_3=o(A), since n s_3/s_2≤\delta_n. The residual increments are zero at j=0, −x_i at j=1, and O(j+x_i) at j≥2. Given a sampled label i, remaining count Bin(n−1,p_i) has second moment restricted to j≥2 bounded O(x_i²); hence Efron–Stein yields Var R=O(n\sum_i p_i x_i²)=O(n³s_3)=o(A). The exact bias ES_0=\sum_i x_i p_i (1−p_i)^{n-1}≤ns_2=A/n. This is o(√A) when A→∞, because A≤n\delta_n.

For the collision CLT with A→∞, reveal balls successively and define D_j=# earlier matches of ball j minus \sum_{k<j}p_{X_k}. These are martingale differences. Their sum is C−EC minus the linear predictable fluctuation \sum_{k=1}^{n-1}(n-k)(p_{X_k}−s_2); the latter has variance O(n³s_3)=o(A). The conditional variance at step j is
\[
\sum_i p_i Y_i(j-1)^2-\big(\sum_i p_i Y_i(j-1)\big)^2,
\]
where Y_i(m) counts the first m balls. The aggregated first term decomposes into \sum_{k=1}^{n-1}(n-k)p_{X_k} and twice \sum_{j}\sum_i p_i {Y_i(j-1)\choose2}. The base has mean {n\choose2}s_2∼A/2 and variance O(n³s_3)=o(A), so is asymptotic in probability to A/2. The additional nonnegative term has expectation O(n³s_3)=o(A). The total subtracted square has expectation O(n³s_2²+n²s_3)=o(A), since n s_2≤\delta_n and s_3/s_2≤max p_i→0. Thus bracket/(A/2)→1 in probability. Given current label i, the count of matches has Bin(j−1,p_i) distribution; with \delta_n≤1 its fourth raw moment is ≤C(j−1)p_i. Unconditionally E[#matches^4]≤C j s_2. Jensen bounds the fourth moment of its conditional mean by the same quantity. Therefore \sum E D_j^4=O(A), implying normalized martingale Lindeberg. Martingale CLT and the preceding L² errors give S_0/√(2A)⇒N(0,1).

If A→a∈(0,∞), collision factorial moments can again be expanded as lists of distinct unordered pairs. Disjoint pair contribution is (n)_{2k}s_2^k/2^k→(a/2)^k. A connected component with v≥2 vertices imposes event of probability s_v. Its contribution after labeling is at most n^v s_v≤A\delta_n^{v−2}. Any nondisjoint graph has at least one component v≥3; finite graph types and bounded A imply vanishing terms. Thus C⇒Pois(a/2). Also expected triples O(n³s_3)=o(1) and the first term n∑p_{X_k}→a in L². On no triples R=−\sum_{i:Y_i=2}x_i, magnitude ≤\delta_n C=o_P(1), giving the shifted Poisson limit. If A→0, no collision with probability→1. On this event S_0 is exactly the weighted sampled sum; its expectation A→0 implies convergence to zero in probability. Relative concentration follows if n³s_3/A²→0, the stated condition. It is not automatic: one category p=n^{-2}, and e.g. n^6 equally likely other categories sharing 1−n^{-2}, have A∼n^-2 mainly from that category, but it is not sampled with probability→1, on which weighted sampled sum is o(A). This is a valid sparse array with S_0/A→0 in probability, underscoring the additional condition.

For A→∞, expected triple and higher \sum_{j≥3} j²N_j=O(n³s_3)=o(A). Collision CLT implies C/A→1/2, hence N₂/A→1/2 and n−N₁=2N₂+o_P(A). Exactly as in the uniform case, N₁+2N₂−N₁²/n=4N₂+o_P(A). Throughout sparse case repeated-ball fraction tends zero by E(n−N₁)≤2EC=O(A)=o(n). In particular \hat s₀²/n→1 in probability. The derived laws imply S₀/√n→0 since A=o(n), including oscillating A by subsequences. This proves Normal CI coverage→1.

## 5. Sparse higher orders

For r≥1, \mu=\mu_{r+1}. Under \delta_n→0, independent Pois(x_i) statistics f_{r,i} have total variance ∼(r+1)²\mu, total covariance with total count O(\mu), and sum of third absolute moments O_r(\mu): the term r+1 occurs with probability O(x_i^{r+1}), the term −x_i with probability O(x_i^r). Also \mu/n≤\delta_n^r/(r+1)!→0. If \mu→∞, use the conditional Fourier argument with f normalized by (r+1)√\mu and total count by √n. At fixed Fourier coordinates each factor has centered expansion, sum of third remainders O(\mu^{-1/2}+n^{-1/2}) by (a+b)^3 bound on absolute magnitudes; log-linearization error tends zero since individual variance is uniformly o(1) and aggregate bounded. Cross covariance vanishes by O(\mu/√(n\mu))→0. The independent-pair sine bound for each light x_i≤1 aggregates correction O(\sum Ef_i²/\mu)=O(1), while total count gives global exp(−cnu²) domination exactly as §3. Countably many labels cause no difficulty at each fixed n by summability. Conditioning yields standard normal.

For occupancy counts at fixed j≥1, exact factorial moments
\[
E(N_j)_h =\frac{(n)_{hj}}{(j!)^h}
 \sum_{i_1,\dots,i_h\ \mathrm{distinct}}
    \prod_{k=1}^h p_{i_k}^j\,(1-\sum_{k=1}^h p_{i_k})^{n-hj}.
\]
The last factor is 1+o(1) uniformly for fixed h since n∑ chosen p≤h\delta_n→0. Replacing the distinct sum by unrestricted introduces relative error ≤{h\choose2} max_i p_i^j/s_j, where s_j=\sum p_i^j; equivalently ≤{h\choose2}\delta_n^j/(j!\mu_j). This tends zero when \mu_j bounded below by a positive number, including divergence. Hence all factorial moments are ∼\mu_j^h in those cases; if \mu_j→0 the first moment vanishes. It follows that N_j/\mu_j→1 in probability if \mu_j→∞, N_j⇒Pois(d) if \mu_j→d∈(0,∞), and N_j→0 in probability if \mu_j→0. In the diverging-\mu case, \mu_{r+2}≤\delta_n\mu/(r+2)=o(\mu), hence N_{r+2}=o_P(\mu). Thus \hat s_r²∼(r+1)²\mu in probability and its count correction is O_P(\mu²/n)=o_P(\mu), proving studentization.

If \mu is bounded, nM_r=\sum_i x_i1_{Y_i=r} has expectation ∼(r+1)\mu (exact binomial with uniform sparse ratio). Changing one ball changes such a summand only when remaining count r−1 or r; squared magnitude x_i², conditional expectation O(x_i^{r+1}). Efron–Stein gives variance O(n\sum_i p_i x_i^{r+1})=O(\sum_i x_i^{r+2})=O(\delta_n\mu)→0. Thus finite-\mu errors have shifted Poisson law by count convergence and Slutsky. When \mu→0, N_{r+1},N_{r+2} vanish whp, so source Normal CI={0} and coverage differs by o(1) from P(N_r=0). The occupancy limit gives exp(−d) for \mu_r→d. (For divergence use the concentration just proved.) The Poisson CI upper endpoint at zero count is a positive constant/n and E(nM_r)→0 so covers whp; the Heuristic selects it whp. This proves all stated sparse conclusions without requiring \mu to diverge faster than any log power.

## 6. Explicit application: the dynamic geometric family

For source p_i=p_n(1−p_n)^{i-1}, suppose p_n→0.
If np_n→c∈(0,∞), the normalized size-biased measure tends uniform on [0,c]. Indeed for random label J with P(J=i)=p_n(1−p_n)^{i-1}, its x_J=np_n(1−p_n)^{J−1}; the survival P((1−p_n)^{J−1}>y) tends 1−y for 0<y<1 by summing the finite geometric series and noting ratio between consecutive powers tends one. Thus \nu is Lebesgue/c, and Theorem A gives explicit full covariance
\[
a_r=\frac1{c r!}\int_0^c e^{-x}x^r\,dx,\quad
c_r=\frac1{c r!}\int_0^c e^{-x}x^{r+1}\,dx.
\]
(The parameter c and indexed c_r are distinct.) Covariance is positive definite. This is the critical case a_n/n→1/c in the source notation and requires the correction omitted by the source's scalar Eq.(3) normalization.

If np_n→0, then \delta_n=np_n→0 and s_j=p_n^j/[1−(1−p_n)^j]∼p_n^{j-1}/j, giving
\[
A\sim n^2p_n/2,\qquad
\mu_j\sim \frac{n^j p_n^{j-1}}{j\,j!}.
\]
The extra relative concentration condition in Theorem B holds since s_3/(n s_2²)∼4/(3n). Therefore all sparse limits and degenerate interval coverage thresholds follow explicitly from these scales. If np_n→∞ and p_n→0, standard scalar normality is prior Proposition 2; our root-n theorem then yields a degenerate root-n law, as it should, while the earlier nontrivial scale applies. If p_n tends a positive p, the fixed-geometric logarithmic phase law in the previous paper applies only for fixed p itself (varying p_n can move the phase and is not needed here). No claim of universal nondegenerate normalization for arbitrary oscillatory arrays.

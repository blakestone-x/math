# Every nonlinear polynomial removes antipersistence from stationary FARIMA with general iid noise

Independent internal mathematical audits passed; no external peer review. Priority provisional.

## Source question and exact statement
Hailin Sang and Yongli Sang, *Memory properties of transformations of linear processes*, Statistical Inference for Stochastic Processes 20 (2017),79–103, DOI10.1007/s11203-016-9134-4, arXiv:1602.04850v2, https://arxiv.org/pdf/1602.04850. Section2 immediately before Theorem2.4 (preprint p6) asks whether a transformation K of stationary FARIMA(p,d,q), −1<d<0, is LM(0). Theorem2.4 establishes the pure FARIMA(0,d,0) square case only; their proof p20 invokes a numerical positivity assertion. The literal question must exclude constant/affine transformations: nonconstant affine functions preserve antipersistence and constants are degenerate. Dittmann–Granger 2002 J Econometrics110,113–133 DOI10.1016/S0304-4076(02)00089-1 (https://repub.eur.nl/pub/11356) already prove the Gaussian nonlinear case, using Hermite expansions. We give the broad non-Gaussian polynomial class, not arbitrary nonlinear K.

**Theorem.** Let X_t=∑_{j≥0}a_j ε_{t−j}, where iid real innovations have mean0, variance1, E|ε|^{2m}<∞, m≥2. Suppose real a_j satisfy
 ∑_{j≥0} a_j=0, a_j=c j^{d−1}(1+O(1/j)) as j→∞,
with c≠0 and −1<d<0. In particular the sequence is absolutely summable. Let P be any real polynomial of degree exactly m, leading coefficient c_m≠0. Then the stationary transformed process U_t=P(X_t)−E P(X_t) has absolutely summable autocovariances and strictly positive finite spectral density at zero. Thus U is LM(0) in source's low-frequency sense, not just short memory in a weaker summable-covariance sense.

This covers all causal ordinary FARIMA(p,d,q) with −1<d<0, stable real AR polynomial φ(0)=1 without roots in closed unit disk, finite real MA polynomial θ(0)=1 and θ(1)≠0 (uncancelled fractional parameter), with non-Gaussian or Gaussian iid innovations satisfying moment hypothesis. No Gaussian density, positive innovation density, or independent chaos orthogonality of powers at a single coordinate required. For pure FARIMA(0,d,0), there is an especially simple explicit proof of the crucial noncancellation. Constant polynomial degenerate; affine nonconstant yields f_U(0)=0, so degree boundary exact. No claim for polynomial degree m and moments <2m, for arbitrary nonsmooth/nonpolynomial transforms, or for arbitrary finite/short-range filters without the stated tail.

## 1. Summability via one-coordinate replacement
Set a_j=0 for j<0. For p≥2, square summable coefficients w_j, independent centered copies, Rosenthal's inequality gives
 ||∑ w_j ε_j||_p≤C_p||ε||_p (∑w_j²)^1/2,
first finite sums, then L^p Cauchy for infinite. Thus X_t has finite 2m-moment and U_t well-defined in L². Let F_s=σ(ε_i:i≤s), P_sV=E(V|F_s)−E(V|F_{s−1}). For j≥0, replace innovation ε_0 by an independent copy in X_j to obtain X'_j, and put U'_j=P(X'_j)−E P(X_j). Conditional on F_0, integration of all future innovations and fresh independent ε'_0 gives E(U'_j|F_0)=E(U_j|F_{−1}). Hence
 ||P_0 U_j||₂ ≤ ||U_j−U'_j||₂ ≤ C |a_j|.
For the second inequality, |P(x)−P(y)|≤C|x−y|(1+|x|^{m−1}+|y|^{m−1}), x−y=a_j(ε_0−ε'_0), and Hölder with finite 2m moments bounds L² norm. For j<0 the projection vanishes by F_{−1} measurability.

The centered U_t expands as orthogonal martingale projections ∑_{s≤t}P_s U_t in L²; backward tail conditional expectation is zero by Kolmogorov tail triviality (or approximate U_t by functions of finitely many innovations), forward at s=t recovers U_t. For h≥0,
 |Cov(U_0,U_h)| ≤ ∑_{j≥0} ||P_{−j}U_0||₂ ||P_{−j}U_h||₂ ≤ C∑_{j≥0}|a_j a_{j+h}|.
Summing in h gives finite ∑_{h∈Z}|Cov|≤constant times (∑|a|)². Hence f_U(λ)=(2π)^−1 ∑_{h∈Z}Cov(U_0,U_h)e^{-ihλ} is continuous, and
 2π f_U(0)=lim_{N→∞} Var(∑_{t=1}^N U_t)/N,
by dominated convergence in the usual triangular weighted sum. The only genuinely important issue is STRICT positivity; absolute covariance summability alone does not resolve the source question.

## 2. A distinct-innovation shape criterion
Choose fixed distinct integer offsets 0=r_1<r_2<...<r_m. For each s∈Z define W_s=∏_{i=1}^m ε_{s−r_i}. Then E W_s=0, E W_s²=1, and W_s,W_t are orthogonal for s≠t: different translates of a finite nonempty set have unequal supports, and a coordinate in their symmetric difference occurs exactly once in the product, making expectation zero. This uses independence, not single-coordinate polynomial orthogonality or Gaussianity.

For every t,s,
 E(U_t W_s)=m! c_m ∏_{i=1}^m a_{t−s+r_i}.
To see this, first truncate X_t to a finite linear sum, defining absent coefficients as zero. In expansion of P(X_t), a monomial of degree≤m has nonzero expectation against W_s only if it contains every one of m distinct innovation coordinates: otherwise an independent centered factor remains singly. Thus the unique possible degree/configuration uses each exactly once (degree m), with m! multinomial weight and each innovation squared mean1. Pass to infinite X_t via L^{2m} Cauchy, hence P(X_t) L² convergence and W_s L² bound. Centering U_t has no effect.

Suppose for some offsets the shape sum
 κ(r)=∑_{j≥0}∏_{i=1}^m a_{j+r_i}
is nonzero. The sum converges absolutely since a∈ℓ1∩ℓ∞. Write S_N=∑_{t=1}^N U_t. For every 1≤s≤N,
 E(S_N W_s)=m! c_m∑_{j=0}^{N−s}∏_i a_{j+r_i}.
Terms t<s vanish since r1=0. Choose L so partial sums for every upper index≥L have magnitude≥|κ|/2. Bessel's inequality using the orthonormal family W_s,1≤s≤N−L gives
 Var(S_N)≥(N−L)(m! c_m κ)^2/4.
Dividing by N and taking limit proves f_U(0)>0. Importantly, lower-degree terms, complicated non-Gaussian cumulants and signed other chaos contributions cannot cancel this lower bound.

## 3. Noncancellation for regularly varying antipersistent filters
For positive integer R large choose r_i=R+i, i=2,...,m, all distinct. The product A_R=∏_{i=2}^m a_{R+i} is nonzero for large R by asymptotic assumption. Define
 w_R(j)=∏_{i=2}^m a_{R+i+j}/a_{R+i}.
Then
 κ(r)/A_R=∑_{j≥0}a_j w_R(j)=∑_{j≥0}a_j (w_R(j)−1),
using sum a=0. We prove
 R^{-d} κ(r)/A_R → c I,
 I= ∫_0^∞ x^{d−1}[(1+x)^{(m−1)(d−1)}−1] dx .
The integral finite and strictly negative: near0 bracket=O(x), so x^d integrable since d>−1; at∞ bracket bounded, x^{d−1} integrable since d<0; strictly negative all x>0. Thus c I≠0.

Detailed estimates: write a_j=c j^{d−1}(1+e_j), |e_j|≤C/j for all j≥J. For R≥J and sufficiently large, denominators 1+e_{R+i}≥1/2. Uniformly j≥0,
 a_{R+i+j}/a_{R+i}=(1+j/(R+i))^{d−1}(1+O(1/R)).
Every ratio positive (same eventual sign), and bounded by C; hence w_R bounded uniformly. For j≤R, use mean value bound on (1+t)^{d−1} for t≥0 and finite product, giving |w_R(j)−1|≤C(j+1)/R. For any 0<δ<1, after multiplying by R^{-d}, the absolute contribution of 0≤j≤δR is at most
 C R^{-d−1} [1+∑_{1≤j≤δR}j^d] ≤ C R^{-d−1}+C δ^{d+1},
which tends to 0 as first R→∞ then δ↓0, since d>−1. For A>1, |w_R(j)−1|≤C and tail sum ∑_{j≥AR}|a_j|≤C(AR)^d, so normalized tail ≤C A^d→0 as A→∞. On fixed δ≤j/R≤A, the ratio estimate and finite product imply uniformly w_R(j)=(1+j/R)^{(m−1)(d−1)}+o(1), and a_j=cR^{d−1}(j/R)^{d−1}(1+o(1)). Thus normalized middle sum converges by Riemann integration to c∫_δ^A. These three estimates prove the claimed integral limit, so a nonzero shape sum exists for every sufficiently large R.

Special pure FARIMA(0,d,0) case: a_0=1, a_j<0 for every j≥1 since −1<d<0, |a_j| strictly decreases with j≥1 by gamma coefficient ratio (j+d)/(j+1)∈(0,1). Since ∑_{j≥1} |a_j|=1, for any distinct positive r_2,...,r_m the ratios in w(j) all positive and <1 when j≥1; w(0)=1. Therefore κ/A=1−∑_{j≥1}|a_j|w(j)>0 immediately. This supplies an analytic proof for the source's square theorem without its numerical scalar check and establishes all other polynomial degrees for pure filters.

## 4. Application to causal FARIMA(p,d,q)
Let A(z)=θ(z)/φ(z) (1−z)^{-d}, with φ stable and θ finite, θ(1)≠0. The analytic factor θ/φ has coefficients c_k with |c_k|≤Cρ^k for some ρ<1 (Cauchy estimate on circle radius>1). Write q_j=(d)_j/j! and a_j=∑_{k=0}^j c_k q_{j−k}. Since q_j=Γ(j+d)/(Γ(d)Γ(j+1)) for j≥1, q_j=j^{d−1}/Γ(d)(1+O(1/j)), q_0=1, all bounded and summable absolute. The convolution therefore lies in ℓ1 and sum a_j=(θ(1)/φ(1))∑q_j=0, since ∑q_j=lim_{r↑1}(1−r)^(-d)=0 by absolute convergence.

For k≤j/2, q_{j−k}=j^{d−1}/Γ(d)(1+O((k+1)/j)) uniformly, using gamma ratio asymptotics at j−k and first-order bound for (1−k/j)^{d−1} on [0,1/2]. Summing weighted by c_k, and bounding k>j/2 by exponential tail times sup|q|, gives
 a_j=(θ(1)/(φ(1)Γ(d)))j^{d−1}+O(j^{d−2}).
Here leading constant nonzero by φ(1)≠0 and θ(1)≠0. Thus all theorem hypotheses verified, no assumption minimum-phase MA needed beyond θ(1)≠0. Source usual ARFIMA coefficient asymptotic is consistent; this direct argument provides the stronger relative O(1/j) used in Section3.

Affine nonconstant P has spectral f_P(λ)=c_1² f_X(λ) and f_X(0)=0 from lag sum zero and ℓ1. Constants have variance zero. Hence a complete degree classification holds for polynomial transformations of the stated filters.

## Scope and prior
Exact source arXiv and author-hosted copy checked, §2 Theorem2.4 pure square prior; Dittmann–Granger 2002 exact prior Gaussian nonlinear, no novelty claim in that class. Standard martingale/orthogonal innovations projection and summability tools established in Ho–Hsing/Wu and source's Section2. Distinct new candidate is proof of noncanceling m-coordinate shape and consequent positive long-run variance for all nonaffine polynomial transforms with non-Gaussian iid on entire ordinary FARIMA(p,d,q) family −1<d<0, θ(1)≠0, even discrete innovation distributions. General source question for arbitrary K remains open; affine literal exception explained. Conventional author/title, antipersistent nonGaussian polynomial/spectral positivity and aiXiv queries found original and Gaussian predecessor only; live repo exact1602.04850 and Sang FARIMA searches empty before work. No direct specialist/archive guarantee; novelty provisional. No financial forecast claim. Independent audit needed.


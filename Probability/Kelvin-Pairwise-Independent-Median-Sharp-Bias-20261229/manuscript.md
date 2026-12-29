---
title: "Sharp order of median bias under pairwise independence"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For odd n pairwise-independent uniform observations, the supremum of the absolute signed median bias is of exact order n^(-3/4) log n. The upper bound uses a centered empirical-process identity and dyadic L² chaining localized to the median. A multiscale integer occupancy construction with skew 4-adic wavelets matches the logarithm and all pairwise moments exactly. Four-wise independence improves the upper bound by removing the logarithm."
---

# Results and context

Let U₁,...,Uₙ be pairwise independent U[0,1] variables, with odd n, and M their median. Define bₙ as the supremum over all such laws of |E M−1/2|.

**Theorem 1.** As odd n tends to infinity,

$$
b_n=\Theta(n^{-3/4}\log n).
$$

More explicitly there are absolute constants c,C>0 such that c n^(-3/4) log n ≤ bₙ ≤ C n^(-3/4) log n for every sufficiently large odd n. An explicit exchangeable lower-bound construction has signed bias asymptotic to

$$
-\frac{3^{1/4}}{64\sqrt{5}\log 4}\,n^{-3/4}\log n.
$$

Reflection realizes the opposite sign. We do not determine the optimal leading constant.

**Theorem 2.** If the observations are four-wise independent (or higher), |E M−1/2|=O(n^(-3/4)). This is strictly smaller than the pairwise supremum's order. We do not assert a matching four-wise lower bound or a three-wise improvement.

These results address the central signed-bias problem posed by Philip Weiss [1]. The study of order statistics under limited independence goes back at least to Kemperman [2], including the multinomial joint factorial-moment criterion used here. Papadatos [3] gives distribution and expectation bounds and discusses consistency; Okolewski and Blazejczyk-Okolewska [4] give exact finite-dimensional joint-distribution and finite-support expectation bounds. Pointwise sharp CDF bounds do not automatically give sharp expected quantile bias under a single joint law. The construction below uses this distinction. No matching continuous asymptotic signed-bias rate was located in inspected primary sources, but the original Kemperman chapter could not be retrieved in full. We state the mathematics without definitive priority.

# Upper bound by localized empirical-process chaining

Write N(t)=Σ_i 1{U_i≤t} and S(t)=N(t)−nt. Pairwise independence and continuity give no ties almost surely and E S(t)=0. At M, N(M)=(n+1)/2. Therefore

$$
E(M-1/2)=\frac{1}{2n}-\frac{1}{n} E[S(M)-S(1/2)].
$$

We first establish a local maximal estimate. For any interval [a,a+h]⊆[0,1] and dyadic level j, partition it into 2^j equal subintervals. Let D_{j,k} denote each centered count increment. Its variance is at most nh/2^j by pairwise independence, so the L² norm of max_k |D_{j,k}| is at most sqrt(nh), by bounding the square of the maximum by the sum of squares.

For a point t, take its successive left dyadic approximations through depth J=ceil(log₂ n). Each change uses at most one level-j increment. The first step may include the full interval if t is a right endpoint. At the last mesh, monotonicity of N(t) bounds the remainder by the largest centered mesh increment plus twice the deterministic expected mesh count nh/2^J. Minkowski gives

$$
\|\sup_{a\le t\le a+h}|S(t)-S(a)|\|_2
\le C\sqrt{nh}\log(2n)+2nh2^{-J}.
$$

For a leftward interval about 1/2, the same estimate holds by reversing the direction. Restrict to h≥n^(-1/2); the final term is harmless. The bound for the two-sided window is O(sqrt(nh) log n).

Chebyshev at 1/2±h gives P(|M−1/2|≥h)≤C/(nh²) for h≥n^(-1/2), because the count must deviate by at least nh−1/2. Decompose into the central window h₀=n^(-1/2) and dyadic shells h_{j−1}<|M−1/2|≤h_j=2^j h₀, truncating at 1/2. On shell j, Cauchy–Schwarz bounds the expected absolute increment by C sqrt(n h_j) log n · (n h_{j−1}²)^(-1/2), which is O(n^(1/4) 2^(-j/2) log n). Summing this geometric series and the central contribution proves E|S(M)−S(1/2)|=O(n^(1/4) log n). Dividing by n in the identity proves the upper bound of Theorem 1.

# Four-wise improvement

For a centered count increment D over an interval of length u, four-wise independence gives exactly the same fourth-moment expansion as independent Bernoulli variables. Thus E D⁴≤C(nu+(nu)²), uniformly in interval position. At dyadic level j over total length h, the L⁴ norm of the maximum increment is at most C[(nh)^(1/4)+(nh)^(1/2)2^(-j/4)] by summing fourth moments. The same chaining and final mesh bound give O(sqrt(nh)) uniformly for h≥n^(-1/2): the cumulative (nh)^(1/4) log n term is absorbed since nh≥sqrt n. The fourth-moment median tail is O((nh²)^(-2)). Hölder with exponents 4 and 4/3 on the same shells now bounds the expected increments by C sqrt(n h_j)(n h_{j−1}²)^(-3/2), again summable geometrically with central scale n^(1/4). This proves Theorem 2.

# Lower bound overview

To attain the logarithmic factor, we direct the median into one of many narrow bins, using an exact skew-wavelet occupancy correlation between its targeted bin and cumulative count perturbations. The construction below preserves the multinomial moments exactly, rather than using an approximation to pairwise independence.

# Lower bound: 1. Thin band and pairwise count criterion

Set μ=sqrt(3n), B=4^floor(log_4(n)/16), ell=log_4 B. Throughout sufficiently large n, B→∞ and B≤n^{1/16}. Let outer left/right intervals each length (1−μ/n)/2, and split centered middle band length μ/n into B equal contiguous bins of length μ/(nB), indexed i=0,...,B−1. Let M_c have the binomial law Bin(n,μ/n), with realized m. Call m typical if |m−μ|≤n^{5/16}. Probability typical tends1 by Chebyshev (variance≤μ). Conditional on atypical m, use ordinary iid multinomial middle and outer count conditional laws, and their conditional expected median is exactly 1/2 by reflection.

For typical m, construct local counts C_i and outer imbalance X so:
Σ C_i=m, E C_i=m/B, Cov(C_i,C_j)=(m/B)(1_{i=j}−1/B);
E X=0, E X²=n−m, Cov(X,C_i)=0;
L=(n−m+X)/2, R=(n−m−X)/2 nonnegative integers.
These are exactly the conditional first/second moments of the independent multinomial sample, since conditional on M_c=m, middle counts multinomial(m;1/B,...), outer counts binomial split of n−m independent of middle. Given counts, assign categories to n labels uniformly and choose independent uniform positions within assigned bins. Unconditional count means and second moments match original multinomial; hence for any two distinct labels, category pair probabilities equal p_i p_j, using E[C_i(C_j−1_{i=j})]/n(n−1) (include L,R). This gives exactly pairwise independent U[0,1] variables, exchangeable and absolutely continuous.

# Lower bound: 2. Orthogonal 4-adic wavelet matrices

For each 4-adic interval I of size s=4^d, d=1,...,ell, within {0,...,B−1}, take vectors U_I,V_I,W_I supported on I with entries constant on consecutive quarters, respectively
u=(1,−1,−1,1),
v=(1,−3,3,−1),
w=(3,1,−1,−3).
Their norms squared are s,5s,5s. Pairwise orthogonal, all zero total sum. U,V also have zero first moment Σ_i i U_i=Σ_i i V_i=0 (check quarter weights: 1−1−1+1=0 and 0−1−2+3=0; 1−3+3−1=0 and 0−3+6−3=0). Vectors from different intervals are orthogonal: disjoint support, or smaller interval inside a quarter on which bigger vector constant, and smaller sum zero. There are 3 Σ_d B/4^d=B−1 vectors, hence a zero-sum orthogonal basis. Denote normalized vectors e_I=U_I/sqrt s, f_I=V_I/sqrt(5s), g_I=W_I/sqrt(5s).

Define the B-by-B skew matrix

$$
Q=\sum_I(e_I f_I^T-f_I e_I^T).
$$

Then Q·1=Q·j=0 for index vector j=(0,...,B−1), and Q^TQ is orthogonal projection onto span of all e_I,f_I. Also Q_{ji} is sum of integers divided by sqrt5 s over intervals, so sqrt5 B Q is integral. Diagonal Q_{jj}=0.
Exact lower-triangle mass:

$$
\sum_{j>i}Q_{ji}=\frac{B\ell}{4\sqrt{5}}.
$$

Indeed for an interval I, same-quarter pairs contribute zero; the raw 4×4 lower triangular sum Σ_{a>b}(u_a v_b−v_a u_b)=4 (six terms in row-major lower-triangular order: 2,−4,6,2,−4,2, summing to 4). Each quarter pair occurs (s/4)^2 times; divide sqrt5 s yields s/(4sqrt5). Each scale sums s across B/s intervals, giving B/(4sqrt5), then ell scales.

# Lower bound: 3. Integer local count construction with exact covariance

For typical m, write m=Bk+r, k=floor(m/B), 0≤r<B. Choose J uniform {0,...,B−1}. Set
a=sqrt5 B floor(sqrt(Bk/5)/B), eta=a²/B≤k.
We have a/sqrt m→1 uniformly typical because B=o(sqrt m), Bk=m−r. Define Y_i=a Q_{J,i}. Integer since sqrt5 B Q integral; mean zero, sum zero; covariance eta Q^TQ by uniform J. Also E[JY_i]=0 and Y_J=0 exactly.

Independently of J, for every I and every raw wavelet U_I,V_I,W_I choose independent symmetric integer coefficient Z with mean 0 and variance (k−eta)/||U_I||² for U, (k−eta)/||V_I||² for V, k/||W_I||² for W. These arbitrary nonnegative real variances are exact: if prescribed σ²>0, choose T=ceil sqrt(σ²), set probabilities σ²/(2T²) at ±T and remaining at 0; if zero, coefficient identically 0. Let H=Σ Z times raw wavelet. Its covariance, by orthonormal decomposition, is k(I−11^T/B)−eta Q^TQ. Let R_i independently have multinomial(r;1/B,...), also independent J,H. Define
C_i=k+Y_i+H_i+R_i.
These are integers summing m and give required mean m/B, covariance (k+r/B)(I−11^T/B)=(m/B)(I−11^T/B).

Nonnegativity and deterministic bounds (uniform typical m):
|Y_i|≤C a since at each scale max raw product difference≤6 and Σ 1/s≤1/3. For any prefix P_Y(j)=Σ_{i<j}Y_i, each scale contributes ≤C a (one support interval containing J), so |P_Y(j)|≤C aell. For H_i, one support at each scale, coefficient bound ≤sqrt(k/s)+1 and raw entries ≤3, hence |H_i|≤C(sqrt k+ell). For a prefix Σ_{i<j}H_i, only the interval cut by j at each scale contributes (complete wavelets have zero sum), so ≤ C Σ_d(sqrt(k s)+s)≤C(sqrt(kB)+B). Since r<B, each |R_i−r/B|≤B and any prefix deviation ≤B. Writing δ_i=C_i−m/B and P_j=Σ_{i<j}δ_i yields
max_i |δ_i|=O(sqrt m+B+ell)=O(sqrt m),
max_j |P_j|=O(sqrt m ell+B)=O(sqrt m log n).
Here m≈μ≈sqrt n and k≈m/B grows faster than sqrt(m) thanks B≤n^{1/16}. Thus C_i>0 for all outcomes once n large; all bounds uniform in m typical. In particular both δ_i and P_j are o(m/B).

# Lower bound: 4. Exact outer imbalance and its relation to J

Condition on same typical m. Choose even nonnegative integer t=2 floor((sqrt(3(n−m−1)/(B²−1)))/2). Define
V=n−m−t²(B²−1)/3≥1.
By rounding t down by<2, V=O(B sqrt n+B²+1). Let W be independent of J and all local residuals H,R, symmetric integer of parity n−m, mean zero, variance V and |W|≤sqrt V+2. Existence: choose T≥sqrt V least nonnegative integer of desired parity, mix symmetric ±T (if T>0) and symmetric ±p where p=0 or1 is parity, with probabilities giving variance V (since p²≤V≤T²; if T=p choose constant-magnitude distribution). Set X=t(B−1−2J)+W. Since t even, X has parity n−m. Mean 0, variance t² (B²−1)/3+V=n−m, and cross-cov with local counts zero (Y functions orthogonal to J and constant, H,R,W independent). Also |X|=O(sqrt n), so L,R well-defined and nonnegative.

Let z=(m−X+1)/2 be the median rank within the middle band if median falls there. For every J, X differs from (m/B)(B−1−2J) by at most
B |t−m/B|+|W|
= O( B+|m−μ|+1+μ/B²+sqrt(B sqrt n+B²+1)).
Justification: t B differs from sqrt(3(n−m)) by O(B+sqrt n/B²+1); latter differs from μ=sqrt(3n) by O(1) since m=O(sqrt n). Compare m vs μ. All displayed terms are o(m/B): m/B asymptotic at least order n^{7/16}; |m−μ|≤n^{5/16}; μ/B²=o(μ/B) since B→∞; sqrt(B sqrt n)≤n^{9/32}. Therefore z−Jm/B=m/(2B)+o(m/B) uniformly. Together with P_J=o(m/B), δ_J=o(m/B), the median rank lies strictly within the intended bin J (0<z−Σ_{i<J} C_i≤C_J). This also proves median in thin band and z integer (n odd and parity X opposite to m). Works at endpoint bins J=0,B−1.

# Lower bound: 5. Exact logarithmic bias

Put K=m/B and u=(z−JK)/K, so u=1/2+o(1) uniformly. Conditional on all counts, the median mean in bin J, by uniform order-statistic expectation, is

$$
F=\frac{1}{2}-\frac{\mu}{2n}+\frac{\mu}{nB}[J+\frac{z-JK-P_J}{K+\delta_J+1}].
$$

Compare with baseline F0=1/2−μ/(2n)+(μ/(nB))(J+u)=1/2+μ(1−X)/(2nm). Exact difference:
F−F0=−(μ/(nB))(P_J+u(δ_J+1))/(K+δ_J+1).
Replace denominator by K, yielding first term −μ/(nm)[P_J+u(δ_J+1)] and error bounded uniformly by
C μ/(nB) * (|P_J|+|δ_J|+1)(|δ_J|+1)/K²
=O(B log n/n)
since sqrt m fluctuations and μ≈m. This is o(n^{-3/4} log n) because B=o(n^{1/4}).
Conditional on m, E F0=1/2+O(1/n), E[uδ_J]=0: u determined by J,W, local residuals independent and mean zero after subtracting r/B, and Y_J=aQ_{JJ}=0. E u bounded by 1+o(1), so u term contributes O(1/n). Prefix expectation over m,J, residuals satisfies
E[P_J|m]=a/B Σ_{j>i}Q_{ji}=aell/(4sqrt5).
Thus for all typical m, uniformly,
E[F−1/2|m]=−μ aell/(4sqrt5 n m)+O(1/n+B log n/n).
Since a/sqrt m→1, μ/m→1 uniformly and ell∼log(n)/(16 log4), the leading coefficient asymptotic is −3^{1/4}/(64 sqrt5 log4) n^-3/4 log n. Atypical m contributes zero bias by reflection and has probability o(1). This establishes stated full asymptotic for this construction.


# Verification and limitations

Two independent internal auditors reconstructed the skew-wavelet normalization, all conditional integer and parity constraints, exact multinomial covariance, deterministic support/nonnegativity and intended-bin inequalities, the mean order-statistic calculation and the uniform asymptotic error. Both independently derived the dyadic L² upper bound; the four-wise L⁴ argument was also independently checked. The included standard-library Python exact Fraction verifier tests 30,576 covariance entries and 588 worst-case intended-bin inequalities for actual large odd n and 21 representative conditional counts (including boundary typical counts), without sampling. A separate exact BigInt implementation checked 30,576 covariance entries and 588 intended-bin, support and cross-moment checks at distinct large n. These computations supplement, not replace, the general analytic proof. No optimal constant, three-wise sharp rate, four-wise lower bound or external peer review is claimed.

# References

[1] Philip Weiss, How biased can the median of pairwise independent uniform variables be?, MathOverflow 519948 (December 2026). https://mathoverflow.net/questions/519948/how-biased-can-the-median-of-pairwise-independent-uniform-variables-be.

[2] J. H. B. Kemperman, Bounding Moments of an Order Statistic When Each k-Tuple is Independent, in Distributions with Given Marginals and Moment Problems (1997), 291–304. DOI 10.1007/978-94-011-5532-8_34. The original joint factorial-moment framework is credited.

[3] N. Papadatos, Distribution and expectation bounds on order statistics from possibly dependent variates, Statistics & Probability Letters 54 (2001), 21–31. DOI 10.1016/S0167-7152(01)00014-1.

[4] A. Okolewski and B. Blazejczyk-Okolewska, Tight Bounds for Joint Distribution Functions of Order Statistics Under k-Independence, Entropy 27 (2025), 1250. DOI 10.3390/e27121250.


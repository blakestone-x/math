# Exact stationary law and the failure of universal double humps in the generalized run-and-tumble process

Candidate for independent mathematical audit, not an accepted erratum or established first priority. Primary D. S. Dean, S. N. Majumdar and H. Schawe, Position distribution in a generalized run-and-tumble process, Phys. Rev. E 103, 012130 (2021), DOI 10.1103/PhysRevE.103.012130, arXiv:2009.01487. The source Eq. (12) defines the fractional integral with v0/Gamma(n), where sign flips at rate gamma. The discussion of the localized phase (arXiv p4, p8 and conclusion p19; journal Sec. II.B(2) p012130-6 and Sec. IX p012130-14) describes a double-humped stationary distribution for the full 0<n<1/2 range and identifies the exact stationary distribution and its analytic shape as open. Their numerical illustration uses n=1/4 and t=5, which is not contradicted by the present result. Their exact variance Eq. (22), localization threshold, and their nonstationary large-deviation results are credited and not disputed. Source direct: https://arxiv.org/pdf/2009.01487 , author-hosted final publication https://academic.schawe.me/pdf/2021_tele_PRE.pdf .

## Statement

For 0<n<1/2, gamma>0, v0>0, let the source process be X_n(t) = (v0/Gamma(n)) integral_0^t (t-s)^(n-1) S_gamma(s) ds, with stationary fair sign telegraph noise S_gamma switching at rate gamma. It has a stationary-in-law limiting position X_n in the time marginal as t→infinity. Define delta=1-2n, a_n=v0 (2gamma)^(-n)/Gamma(n), and W_n as the L² improper integral of t^(n-1) S(t) over t∈(0,infinity), where S is stationary sign noise switching at rate 1/2. Then X_n has law a_n W_n.

1. The law of W_n has a symmetric real analytic density p_n, in fact extending to an entire function. Every moment is explicit: odd moments zero, for k≥1,
 E W_n^(2k) = (2k)! I_k(n),
 I_k(n) = integral_{0<t1<...<t_(2k)<infinity} product_i t_i^(n-1) exp[-sum_{j=1}^k (t_(2j)-t_(2j-1))] dt_1...dt_(2k).
Set I_0=1. These integrals are finite, satisfy I_k≤I_1^k/k!, and I_1=Gamma(n)^2/(2cos(pi n)). Thus the entire characteristic function is Phi_n(z)=sum_{k≥0}(-1)^k I_k(n) z^(2k), and the exact all-position density is
 p_n(x) = (2pi)^(-1) integral_R e^(-iux) Phi_n(u) du.
This is an explicit convergent integral-series characterization, not a claim of elementary closed form. The Taylor series has absolute remainder at order K bounded by exp(I_1 |z|²)(I_1 |z|²)^(K+1)/(K+1)!, and the Fourier truncation has the super-exponential bound below. Source density is a_n^(-1)p_n(x/a_n).

2. Let Z_n=sqrt(delta/2) W_n. As n↑1/2, its density g_n and every fixed-order derivative converge uniformly on the entire real line to those of the standard Gaussian density g. In particular there is n0∈(0,1/2) such that every n∈(n0,1/2) has p_n''(0)<0 and p_n(0)>p_n(x) for every x≠0. The same is true of the physical source stationary-position density. Thus central double humps cannot persist throughout the localized phase. No claim is made about absence of additional smaller local maxima in the tails, the precise modal transition exponent, or the number of local maxima for other n.

3. For each n∈(0,1/2), constants c_n,C_n>0 give |Phi_n(u)|≤C_n exp(-c_n |u|^(1/(1-n))) for |u|≥1. Uniformly for 1/4≤n<1/2 and |u|≥1, |E exp(iu Z_n)|≤exp(-c |u|^(4/3)) for absolute c>0.

## 1. Stationary limit and exact moments

Stationary two-state symmetric Markov sign is reversible, as is immediate from its uniform stationary law and symmetric rates. Therefore Eq. (12) has the same time marginal as (v0/Gamma(n)) integral_0^t s^(n-1) S_gamma(s) ds. Rescaling time by 2gamma gives the factor a_n above and the unit-rate reset / rate-1/2 flip convention. In this convention E[S(s)S(t)]=exp(-|t-s|). The part s∈(0,1) is bounded deterministically in absolute value by 1/n. On [T,infinity), T≥1, extend f_n(s)=s^(n-1) 1_{s≥T} by zero to the real line. Covariance and Young's convolution inequality give
 E |integral_T^U f_n(s) S(s) ds|² ≤ ||exp(-|.|)||_1 integral_T^infinity s^(2n-2) ds = 2 T^(-delta)/delta.
Hence the improper integral is L² Cauchy, and the claimed limit law follows.

For a fixed ordered sequence of 2k times, use S(t)=S(0)(-1)^(N(t)), where N is rate-1/2 Poisson. Independent increments over the disjoint intervals (t_(2j-1),t_(2j)] imply E product_i S(t_i)=exp[-sum_j(t_(2j)-t_(2j-1))]; every odd correlation vanishes from fair initial sign. Expanding the bounded finite-time integral and sorting all times gives the formula with upper limit T. To control the integral, take k independent ordered pairs (s_j<t_j), with nonnegative weight f_n(s_j) f_n(t_j) exp[-(t_j-s_j)]. The product integral on this domain is I_1^k. The subdomain where the pairs are mutually nonoverlapping and ordered in one specified chronological order has integral I_k. The k! such orders are disjoint up to null sets and have equal integral, proving I_k≤I_1^k/k!. Compute
 I_1 = integral_{u>0} e^(-u) integral_{s>0} s^(n-1)(s+u)^(n-1) ds du
 = Gamma(2n) B(n,1-2n)
 = Gamma(n)^2/(2cos(pi n))
by beta substitution and Gamma reflection (the inner beta is finite because n<1/2). In particular all higher even finite-time moments are bounded uniformly in T. L² convergence gives convergence in probability; bounds of two higher degrees imply uniform integrability for each fixed moment, so monotone convergence of the positive integrals identifies the limiting moments. This independently recovers source variance Eq. (22), since 2a_n² I_1 = v0² (2gamma)^(-2n) sec(pi n).

Symmetry and monotone convergence of the nonnegative cosh Taylor terms yield E cosh(rW_n)≤exp(I_1 r²) for real r, whence E exp(r|W_n|)≤2 exp(I_1 r²). Thus complex exponential moments have absolute convergence locally uniformly and the displayed entire Taylor series follows by termwise expectation. The remainder follows directly by summing exponential series upper bounds.

## 2. Independent reset blocks and Fourier decay

The sign process admits a second representation: take a Poisson process of rate 1 on t>0, choose initial sign fair, and at every reset choose a new independent fair sign. Its Markov flip rate is 1/2, and the finite-dimensional law equals that in Section 1. Conditional on reset times the integral to a deterministic integer T is a sum of independent fair signs times weights a_j=integral over the successive (possibly terminal truncated) reset intervals of f_n(s) ds; thus conditional characteristic function is product_j cos(u a_j).

For each integer k≥1 with k+1≤T, consider the event E_k of exactly one reset in [k,k+1/4], exactly one in [k+3/4,k+1], and none in the middle. These events depend on disjoint Poisson blocks, are independent, and each has probability eta=e^(-1)/16. On E_k there is a unique complete reset interval between the two specified resets, of length between 1/2 and 1. Its weight satisfies
 (1/2)(k+1)^(n-1) ≤ a_j ≤ k^(n-1).
For n in (0,1/2), the lower bound is at least (1/4) k^(n-1). Selected complete intervals lie in disjoint blocks, hence are distinct factors of the same conditional product. All discarded factors have absolute value at most 1. Let K=max(1,ceil((2|u|)^(1/(1-n)))). For k≥K, |u a_j|≤1/2, and the elementary bound |cos x|≤exp(-x²/3) on |x|≤1/2 (e.g. log cos derivative -tan x≤-x for x≥0) gives |cos(u a_j)|≤exp[-(u²/48)k^(2n-2)] on E_k. Consequently
 |E exp(iu W_n(T))|
 ≤ E product_{k=K}^{T-1} exp[-(u²/48) k^(-1-delta) 1_{E_k}]
 = product_{k=K}^{T-1} [1-eta(1-exp(-(u²/48)k^(-1-delta)))]
 ≤ exp[-c0 u² sum_{k=K}^{T-1} k^(-1-delta)],
where c0=eta/96 works because u² k^(2n-2)≤1/4 and 1-e^-x≥x/2 for 0≤x≤1. The event indicators are independent; no independence of the weights across blocks is asserted or needed after replacing them with deterministic lower bounds. Let T→infinity using L² convergence. Integral comparison gives sum_{k≥K} k^(-1-delta)≥K^(-delta)/delta, so
 |Phi_n(u)|≤exp[-c0 u² K^(-delta)/delta].
Since K≤8 max(1,|u|)^(1/(1-n)) uniformly for 0<n<1/2, and delta<1,
 |Phi_n(u)|≤exp[-c1 u² max(1,|u|)^(-delta/(1-n))/delta]
with absolute c1=c0/8. For |u|≥1 the power 2-delta/(1-n)=1/(1-n)>1, yielding fixed-n analytic Fourier inversion. For Z_n substitute u sqrt(delta/2) into this inequality; because sqrt(delta/2)≤1, and for n≥1/4 the exponent delta/(1-n)≤2/3, at |u|≥1 one obtains the uniform bound exp(-c1 |u|^(4/3)/2).

For fixed n the decay power strictly exceeds 1, so the Fourier integral and all x-derivatives are absolutely convergent even at complex x on every compact set, by exp(|Im x| |u|) domination. Fourier inversion gives the smooth probability density and its entire continuation. For numerical truncation at R≥1, the absolute density error is at most (1/pi) integral_R^infinity exp[-c1 u^(1/(1-n))/delta] du; on [-R,R] Taylor remainder is bounded uniformly as in the statement. This is a convergent analytical characterization with explicit residual bounds, not an efficient numerical complexity assertion.

## 3. Critical Gaussian weak convergence without a black-box CLT

Use the actual rate-1/2 flip construction. M_t=S(t)-S(0)+integral_0^t S(s) ds is a martingale: its jumps are -2S(t-) and compensation drift adds +S(t) because jump intensity 1/2. Its predictable quadratic variation is 2t. On [1,T], integration by parts for the deterministic differentiable f_n(t)=t^(n-1) gives
 integral_1^T f_n(t) S(t) dt = integral_1^T f_n(t) dM_t - f_n(T)S(T)+ f_n(1)S(1) + integral_1^T f_n'(t) S(t) dt.
The absolute boundary and derivative error is ≤3 uniformly in T≥1 and n∈(0,1/2), since f_n(1)=1, f_n decreasing and ∫_1^T |f_n'|≤1. Its limit as T→infinity exists: terminal term tends to zero and derivative is absolutely integrable. The initial contribution to W_n from [0,1] is bounded by 1/n. It follows that Z_n differs from the scaled martingale integral Y_n(infinity)=sqrt(delta/2) integral_1^infinity f_n(t) dM_t by a uniformly deterministic O(sqrt(delta)) error for n≥1/4.

For completeness the characteristic functions of Y_n can be evaluated asymptotically directly via compensation. Write w(t)=sqrt(delta/2) f_n(t), Y(t)= integral_1^t w(s) dM_s. Its predictable jump at a flip has size J(t)=-2w(t) S(t-), intensity 1/2. For fixed real u, the finite-time semimartingale exponential compensation identity yields
 b'(t) = -u² w(t)² b(t) + r(t), b(t)=E e^(iuY(t)), b(1)=1,
with |r(t)|≤ (1/2)(|u|³/6)(2w(t))³ = (2/3)|u|³ w(t)³. Indeed the jump drift of the compensated exponential is (1/2)E[e^(iuY(t-))(e^(iuJ(t))-1-iuJ(t))]; its quadratic term has J²=4w² deterministic, and third-order remainder uses the ordinary real-argument Taylor estimate. Integrability is immediate at finite t, and the identity holds in absolutely continuous integral sense. Variation of constants with nonnegative damping gives
 |b(T)-exp(-u² integral_1^T w(t)² dt)|≤(2/3)|u|³ integral_1^T w(t)³ dt.
Here integral_1^infinity w²=(delta/2) integral_1^infinity t^(-1-delta)dt=1/2, and integral_1^infinity w³≤sqrt(delta/2) integral_1^infinity w²=O(sqrt(delta)). The martingale integrals converge in L² by their deterministic bracket, and taking T→infinity proves convergence to exp(-u²/2) with pointwise O_u(sqrt(delta)) error. Adding back the initial interval and deterministic error does not alter this characteristic limit. This is a self-contained martingale central limit proof.

## 4. Smooth Gaussian limit and exact global maximum

The normalized Fourier transforms converge pointwise to exp(-u²/2) by Section 3. Their uniform bound from Section 2, together with |phi|≤1 on |u|≤1, is integrable against every fixed polynomial weight |u|^j. Dominated convergence on the inverse Fourier integrals proves sup_x |g_n^(j)(x)-g^(j)(x)|→0 for every integer j≥0. Explicitly g_n is the density of sqrt(delta/2) W_n, g(x)=(2pi)^(-1/2)exp(-x²/2). This scaling agrees with source exact variance asymptotics: delta Gamma(n)²/(2cos(pi n))→1.

Choose fixed a∈(0,1), e.g. a=1/2. On [-a,a] the Gaussian second derivative (x²−1)g(x) is uniformly strictly negative. Uniform convergence of second derivatives implies the same for g_n for all n sufficiently close to 1/2. Symmetry gives g_n'(0)=0, so 0 is strict unique maximizer within [-a,a]. Outside that interval g(0)-sup_{|x|≥a}g(x)=g(0)-g(a)>0. Uniform convergence of g_n itself gives g_n(0)>sup_{|x|≥a}g_n(x) eventually. This proves unique global maximum at 0, with strict negative second derivative there, and scales back to X_n. It does not rule out additional secondary local maxima outside the interval.

The source's conclusion about double-humped shape needs restriction in n; its localization transition is unchanged. The result is an internally proposed mathematical correction, not a published or author-accepted erratum. It also supplies a full exact convergent analytic density characterization of the open stationary marginal, without a claimed simple special-function formula or full modal phase diagram.

## Priority scope

As of 26 December 2026, exact live internal GitHub search of blakestone-x/math for 2009.01487 gave zero matches before development. Conventional primary/source searches for generalized run-and-tumble stationary law, fractional telegraph stationary density, Dean–Majumdar–Schawe double-humped critical Gaussian, and indexed aiXiv/TrueTuring phrase/source searches returned original source and unrelated stationary harmonic-trap models, not a matching result for the fractional integral. The harmonic-trap RTP model is different (exponential rather than fractional memory). Direct restricted archive access was not attempted. First priority remains provisional; neither absence from these indexed searches nor internal audit guarantees novelty. The elementary telegraph correlation formula, Poisson reset representation, martingale compensation, and Fourier inversion are standard; the specific consequence for this source process is the proposed contribution.

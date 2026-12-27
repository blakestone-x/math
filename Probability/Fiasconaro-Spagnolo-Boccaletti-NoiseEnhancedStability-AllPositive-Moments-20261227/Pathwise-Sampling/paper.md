# Noise-enhanced stability: pathwise growth-rate, lifetime-biased path ensembles and exact empirical rare-event crossover

27 December 2026. Companion to the all-real-positive-moment theorem for the overdamped diffusion in Fiasconaro–Spagnolo–Boccaletti, Phys. Rev. E 72 (2005) 061110, arXiv:cond-mat/0507728. Two independent internal mathematical audits passed. Not a new claim of classical Kramers law or finite-noise extrema.

The parent theorem is frozen at [the parent paper](../paper.md). We retain exactly its hypotheses and notation. In particular, ε is half the source noise intensity D. Let initial points x_ε tend to x∈(b,L), with all points in a compact subset of this interval, τ the first hit of L, H the event of first visiting a before L, p=P(H), M=K exp(Δ/ε), t=t(x). The parent establishes
\[
p\sim C(x_\epsilon)\sqrt\epsilon e^{-A(x_\epsilon)/\epsilon},\qquad
\tau\mid H^c\to t,\qquad
(\tau/M)\mid H\Rightarrow Z\sim\operatorname{Exp}(1)
\]
with convergence of all positive moments on their respective scales. The 2003 precursor cond-mat/0310763 already identifies the scalar mean threshold and qualitative rare capture mechanism, and the 2005 paper Eq.2 gives exact mean via Green integral. We now use these results to characterize the actual path averages and sampling limitations, rather than claiming their ingredients as new.

## Theorem 1. Time averages on the two path branches

For bounded continuous f:(−∞,L]→R set
\[
G_f=\tau^{-1}\int_0^\tau f(X_s)\,ds,\qquad
g_f(x)=\frac{1}{t(x)}\int_x^L\frac{f(y)}{-U'(y)}\,dy .
\]
Then, on H^c, the pair (τ,G_f) tends in probability and all positive joint moments to (t,g_f(x)); on H,
\[
(\tau/M,G_f)\Rightarrow (Z,f(a)),
\tag{1}
\]
again with convergence of all positive joint absolute moments. Here signed mixed moments are interpreted via ordinary products of powers when defined; in particular the result covers polynomial mixed moments and absolute powers.

In the source cubic \(U(x)=0.3x^2-0.2x^3\), the result remains valid for the unbounded linear f(x)=−U''(x)=1.2x−0.6. Its pathwise stopped average is the per-realization growth-rate functional corresponding to Eqs.4–5 of the source, interpreted with the actual trajectory's own stopping time (not a different fixed-mean-time horizon). The exact typical limiting value is
\[
g_f(x)=\frac{\log[-U'(L)]-\log[-U'(x)]}{t(x)}>0,
\]
and the rare-capture limiting value is f(a)=−0.6. In particular the ordinary unweighted mean of this pathwise growth rate converges to g_f(x) for every fixed downhill initial x>b, even in the region where all sufficiently high lifetime moments diverge. The conditional rare-path mean has opposite sign. No claim of finite-noise minimum or monotonicity of the source's full curves is made.

### Proof

Use c∈(b,min x_ε) as in the parent. Until exit from [c,L], path convergence on compact time intervals to the strictly downhill deterministic trajectory and strict crossing of L imply convergence of the stopped additive functional and of time to their deterministic values. Probability of reaching c before L is exponentially small; thus conditional on H^c the typical path average converges in probability to g_f(x), since t(x)>0. Boundedness of f and all lifetime moment convergence give the joint moments. For the cubic f, H^c paths stay between a and L, so f is bounded there and the same proof applies.

For captured trajectories the initial segment from x to first a remains in [a,L] and has all conditional moments at most polynomial in ε^{-1}, by the conditioned Green estimate in the parent. Its time and integral of |f−f(a)| divided by M therefore tend to zero in probability and every positive moment. By strong Markov the remaining segment is the well exit starting at a.

Write T for the parent Green operator and B_f(y)=|f(y)−f(a)|. We show
\[
TB_f(a)=o(M).
\tag{2}
\]
Indeed, in z∈[a,L], y≤z, the region y>b has exponent U(z)−U(y)≤0, hence contributes O(ε^{-1}) because B_f bounded on [b,L]. In the region y≤b dominate by the separable product
\[
\epsilon^{-1}\int_a^L e^{U(z)/\epsilon}dz
\int_{-\infty}^b B_f(y)e^{-U(y)/\epsilon}dy .
\]
The second integral is o(sqrt(ε)e^{-U(a)/ε}) by continuity and B_f(a)=0, quadratic Laplace at a and the unique minimum on (−∞,b]. For bounded f the tail is directly controlled as in parent. In the cubic and linear f case, the far-left potential grows cubically, so the polynomially weighted tail is exponentially negligible as well: e.g. beyond a sufficiently large fixed R, U(y)−U(a)≥c|y|³; integrate |y| e^{-c|y|³/ε} using the elementary tail bound, or split the exponent into two halves at R. The first integral is O(sqrt(ε)e^{U(b)/ε}) by saddle Laplace. This proves (2). The Green expectation identity applies to B_f by nonnegative truncation and monotone convergence.

By Markov's inequality, the total nonnegative integral of |f−f(a)|, normalized by M, tends to zero in conditional probability on H, including the initial segment. Meanwhile τ/M converges to the strictly positive-in-law Z; for every δ>0 the limiting probability τ/M<δ is at most 1−e^{-δ}. Divide and then let δ↓0 to obtain G_f→f(a) in conditional probability and hence (1).

For all joint moments of bounded f, use parent higher lifetime moments. In the cubic linear case, on captured paths the pre-segment is bounded, and the well segment has a uniformly power-integrable supremum of |X|. To see this, from a the probability of ever hitting −R before L is exactly
\[
\frac{\int_a^L e^{U(y)/\epsilon}dy}{\int_{-R}^L e^{U(y)/\epsilon}dy}.
\]
For R sufficiently large and ε≤1, the numerator is at most (L−a)e^{U(b)/ε}; integrating the denominator over [−R,−R+1] bounds it below by e^{cR^3/\epsilon}, with c>0 independent of R. Hence the probability is at most C e^{-c'R^3} for fixed large R. The upper path value cannot exceed L before killing, and this bound holds after capture by strong Markov. Consequently |G_f| has uniformly bounded conditional moments of every order. Hölder together with the higher lifetime moments of τ/M yields uniform integrability of every joint power in (1). Since H probability tends to zero, the unweighted path average converges in all positive moments to the typical value as claimed. For the deterministic growth formula, the integrand −U''/(−U') equals the derivative of log(−U'); for the cubic −U'=.6x(x−1) strictly increases for x>1.

## Theorem 2. Lifetime-size-biased phase

For any fixed q>0, let the tilted probability of a stopped trajectory be
\[
d\mathbb P^{[q]}_\epsilon=\frac{\tau^q}{\mathbb E\tau^q}d\mathbb P_\epsilon .
\]
Define r_ε = p M^q Γ(q+1). Along any subsequence on which r_ε→r∈[0,∞], use interpretation r/(t^q+r)=1 at r=∞. Then the tilted branch probabilities satisfy
\[
\mathbb P^{[q]}_\epsilon(H)\to \frac{r}{t^q+r}.
\tag{3}
\]
On H^c, the tilted law still tends to deterministic (t,g_f(x)); on H, it tends after lifetime normalization M to the independent-of-f choice of pair (Z_q,f(a)), where Z_q has Gamma density z^q e^{-z}/Γ(q+1), z>0. The same positive mixed moment convergence holds within branches.

Indeed tilted conditional expectations are ratios of conditional expectations weighted by τ^q (or (τ/M)^q). Theorem1, its all-order moment bounds and the parent lifetime convergence give limiting tilted conditional test functions by uniform integrability; the Gamma density is exactly the Exp density weighted by z^q and normalized. The deterministic branch stays unchanged. Summing the branch weights yields (3). In the parent's logarithmically shifted window, r=C(x_q)K^qΓ(q+1)e^z, giving an explicit smooth crossover of the fraction of q-moment mass carried by captured trajectories. These are probability laws of a precisely specified mathematical change of measure, not predictions of a different physical noise mechanism.

## Theorem 3. Exact empirical sampling threshold

The source p.3 notes that finite trajectory count and finite integration time can obscure the true divergent mean lifetime. Under the parent asymptotic regime, consider N=N_ε≥1 independent stopped trajectories and their empirical q-moment \(S_N=N^{-1}\sum_i\tau_i^q\). Define the decomposition
\[
B_N=N^{-1}\sum_i\tau_i^q\,1_{H_i^c},\qquad
R_N=\frac{1}{NpM^q}\sum_i\tau_i^q\,1_{H_i}.
\]
Then B_N→t^q in L¹ for arbitrary integer N, and the rare random coefficient has exactly the following three regimes:
\[
\begin{array}{lll}
Np\to0 &: R_N\to0 &\text{in probability},\\
Np\to\lambda\in(0,\infty)&: R_N\Rightarrow\lambda^{-1}\sum_{j=1}^{P_\lambda} Z_j^q, &\\
Np\to\infty&: R_N\to\Gamma(q+1)&\text{in }L^2,
\end{array}
\tag{4}
\]
where P_λ is Poisson(λ), and conditional on it the Z_j are independent Exp(1). Thus the exact empirical decomposition is \(S_N=B_N+pM^qR_N\). This statement does not divide the typical error by a vanishing rare scale. At Np→0 the true mean of R_N still tends to Γ(q+1), despite convergence in probability to zero; these variables are not uniformly integrable in that regime.

Proof: typical L¹ convergence follows by averaging individual first absolute deviations and parent typical moment convergence. Capture count is binomial(N,p). When Np→0 there are no captures with probability tending to one; when Np→λ it converges to Poisson and the iid normalized durations conditionally on capture converge to Exp in all moments. Conditional on capture count, rare durations are iid with this same conditional law independently of count; finite-count truncation proves the compound Poisson limit. When Np→∞, the expectation of R_N tends to Γ(q+1) and its variance is bounded by (Np)^{-1} E[(τ/M)^{2q}|H]→0. No independence between B_N and R_N is claimed or required.

Finite-time censoring has a parallel exact result. Let T_ε→∞ be deterministic, and replace each τ_i by min(τ_i,T_ε). The typical term again tends to t^q in L¹. If T_ε/M→s∈(0,∞], then use M normalization as in (4), replacing the mark Z_j^q by min(Z_j,s)^q and its expectation in the last regime accordingly. Bounded higher moments and weak convergence of τ/M on H prove both weak and all-moment convergence of capped rare marks, including s=∞. If T_ε/M→0, instead normalize the rare term by Np T_ε^q: its conditional marks converge to 1 in all moments because probability τ/M<T_ε/M tends to zero by convergence to Z with no atom at zero, and marks are bounded by 1. Formula (4) then uses mark 1 and last-regime limit 1. In this censored decomposition H is the eventual capture event under the uncensored underlying path, not necessarily observable within T_ε. The conclusion concerns the distribution of the empirical censored lifetime, not an estimator requiring observed H labels. This separately identifies the two source sampling constraints, capture count Np and integration cap relative to M.

## Source and priority

Primary source direct arXiv:cond-mat/0507728v2 p.2–3: Eq4 is the linearized same-noise separation with instantaneous rate −U''(X_t); Eq5 describes the finite-time trajectory growth coefficient and subsequent ensemble average. The source uses 350,000 trajectories for Fig. 2 with target 2.2 and 20,000 trajectories for Fig. 4 with target 20, both with integration cap 20,000; finite limits acknowledged, not a validation of any new simulation here. Conventional exact searches for Fiasconaro small-noise growth-rate and finite-sample rare capture compound-Poisson law located original and colored-noise/damped followups, no matching complete theorem. The weak LLN, binomial-to-Poisson limit, tilt/Gamma identity and Laplace estimates are all classical and credited, not new standalone probability principles. This is a mathematically precise consequence of the same all-moment theorem and one extra occupation estimate, not a separate named conjecture resolution. No physical apparatus or claimed priority. 

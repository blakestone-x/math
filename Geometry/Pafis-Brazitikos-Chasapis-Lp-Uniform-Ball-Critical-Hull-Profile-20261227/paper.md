# Exact Gumbel random-hull mass window in every fixed ℓ_p ball, 1<p<∞

Dual independently audited mathematical refinement, 27 December 2026. Scope: fixed p strictly between 1 and infinity; not p tending to endpoints, cross-polytope p=1, or general convex bodies. The old Euclidean expected-volume window is prior. The affiliated theorem in this repository for all triangular log-concave products shows the different Gaussian window at p=∞ (cube); this is a distinct dependent model.

Primary comparison references: Minas Pafis, *Cramér transform, half-space depth and threshold phenomena for convex bodies*, arXiv:2608.29972, https://arxiv.org/pdf/2608.29972, Theorem4.1 and Corollary8.10. Theorem4.1 shows log depth differs from Cramér transform by at most 1/2 log n+C for every uniform convex body, and Corollary8.10 shows the first-order sharp threshold for all fixed p>1. The source does not identify the precise second-order center or profile. Brazitikos–Chasapis, Adv.Math.478(2025),110407, arXiv:2405.07253, Conjecture1 asks for all-log-concave first-order sharp threshold. Neither first-order threshold nor this general conjecture is claimed new/solved here.

Gilles Bonnet, Zakhar Kabluchko and Nicola Turchi, *Phase transition for the volume of high-dimensional random polytopes*, Random Structures Algorithms58 (2021)648–663, arXiv:1911.12696 https://arxiv.org/pdf/1911.12696, Theorem3.1 and Remark1, already prove the expected normalized Euclidean-ball hull volume limit e^-t at N=(n/(2t)+o(1))^(n/2), and much more generally beta sampling and Lebesgue volume. That is exactly our p=2 limit after reparametrization. No novelty for that prior expectation law. The present extension to all fixed 1<p<∞ and actual all-N pathwise uniform captured mass, via an independent random point's depth asymptotics, is the claimed candidate distinction.

## 1. The theorem and exact constants

Let p∈(1,∞) be fixed. In dimension n let μ_n be normalized Lebesgue measure on the ℓ_p unit ball, X_{n,j} an infinite iid sequence with that law in each row, and M_n(N)=μ_n(conv(X_{n,1},...,X_{n,N})). No interrow independence. Define Z with scalar density
\[
f_p(z)=\frac{e^{-|z|^p/p}}{2p^{1/p}\Gamma(1+1/p)},\qquad E|Z|^p=1.
\]
The variance-one normalization is not intended except p=2. Set
\[
V_p=\log(2\Gamma(1+1/p))+\frac{1+\log p}{p},\qquad
H_p=E\log\left(\frac{p(p-1)}2|Z|^{p-2}\right)
=\log\frac{p(p-1)}2+\frac{p-2}{p}(\log p+\psi(1/p)),
\]
where ψ is the logarithmic derivative of Gamma, and
\[
A_p=V_p-\frac12\log(2\pi e p)+\frac12 H_p,\quad
c_n=\frac n2\log n+nA_p,\quad s_n=\frac n2,\quad
G(t)=e^{-e^{-t}}.
\]
Then for each fixed p,
\[
\sup_{N\ge1}\left|M_n(N)-G\left(\frac{\log N-c_n}{s_n}\right)\right|\to0
\quad\text{almost surely and in every fixed }L^r,\ r>0.\tag{1}
\]
In particular if log N_n=c_n+(n/2)t+o(n), the limiting hull mass is G(t), with 0 and 1 limits when the normalized log N_n tends to -∞ or +∞. The exact coefficient of n log n is 1/2 for every fixed p>1, the explicit O(n) center depends on p, and the logarithmic window is order n. This refines Pafis's known first-order threshold, not a solution of arbitrary log-concave dependence. We do not assert that c_n equals the expectation of the Cramér transform to o(n); the explicit centering in (1) is independent of that additional moment question.

The deterministic core is the half-space depth q_n of an independent X_n with law μ_n:
\[
\frac{-\log q_n(X_n)-c_n}{n/2}\Rightarrow G.\tag{2}
\]
By Pafis's Theorem4.1, this is equivalent to replacing -log q by the Cramér transform. We establish (2) directly via an all-directions local symmetric lower bound and a tangent-direction upper bound.

## 2. Normalization and typical point conditions

Depth and hull mass are unchanged by invertible affine scaling. Work in
\[
K_n=\{y\in\mathbb R^n:\sum_i |y_i|^p\le n\},
\]
with normalized Lebesgue law. Its volume is
\[
|K_n|=\frac{(2\Gamma(1+1/p))^n n^{n/p}}{\Gamma(1+n/p)},
\qquad \log|K_n|=nV_p+o(n)
\]
by the standard Cartesian Gamma integral and Stirling.

For iid Z_i with density f_p above, a uniform point x in K_n has representation
\[
x_i=t_n Z_i,\quad t_n=R_n(n/\sum_j |Z_j|^p)^{1/p},\quad
R_n=U^{1/n},\quad U\sim \mathrm{Unif}(0,1)
\]
independent of Z_i. For completeness the product density is a function only of the ℓ_p norm, hence radial and direction parts independent by polar integration; its normalized direction has cone measure. Multiplying a cone-distributed boundary point by the independent radius with CDF r^n gives normalized Lebesgue law. The law of |Z|^p/p is Gamma(1/p,1) by substitution, yielding the moments and log moment in §1. LLN gives t_n→1 in probability. The slack
\[
b_n=n-\sum_i|x_i|^p=n(1-R_n^p)=n(1-e^{-pE/n}),\quad E=-\log U\sim\mathrm{Exp}(1),
\]
converges in law to pE. We can work uniformly when b belongs to any fixed compact interval [a,A]⊂(0,∞), whose probability can be chosen arbitrarily close to one.

Fix δ=1/(4p). For a realization x with b∈[a,A], all x_i≠0 almost surely. Let I={i:|x_i|≥n^-δ}, J its complement, m=|I|. On t_n≥1/2,
|J|≤#\{i:|Z_i|<2n^-δ\}, with expectation O(n^{1-δ}) by bounded scalar density; Markov gives |J|=O_p(n^{1-δ/2}) and in particular |J| log n=o_p(n). Also
\[
\frac1n\sum_i\log|x_i|\to E\log|Z|,\qquad
\frac1n\sum_{i\in J}|\log|x_i||\to0
\quad\text{in probability}.
\]
Indeed log|x_i|=log t_n+log|Z_i|, the latter integrable both tails, and on t_n near 1 the omitted indices satisfy |Z_i|<2n^-δ. Apply Markov to the expected truncated absolute-log sum, which tends to zero after division by n. Set
\[
g_i=p\,\operatorname{sgn}(x_i)|x_i|^{p-1},\qquad h_i=\frac{p(p-1)}2|x_i|^{p-2}.
\]
Then the full average log h_i tends to H_p and omission on J is o_p(1). In the deterministic estimates below we keep the explicit exceptional-count/log sums, then use these probabilistic properties. Every coordinate of x has |x_i|≤n^{1/p}.

## 3. Upper estimate on minimum cap volume

Write F(y)=sum |y_i|^p, and
\[
d_i(v)=|x_i+v|^p-|x_i|^p-g_i v,\quad D(v)=\sum_i d_i(v).
\]
Strict convexity gives d_i≥0. The halfspace g·(y-x)≥0 contains x (and g≠0 when b≤A<n), and its intersection with K_n is contained in {D(y-x)≤b}. Therefore for λ=n/(2b),
\[
|K_n|q_n(x)\le |\{v:D(v)\le b\}|
\le e^{\lambda b}\prod_i Z_i(\lambda),\quad
Z_i(\lambda)=\int_{\mathbb R} e^{-\lambda d_i(v)}dv.\tag{3}
\]
Here Z_i(λ) is a deterministic integral, not the random generalized Gaussian used earlier.

For good i∈I, substitute v=x_i u (including x_i<0 with absolute Jacobian). Then d_i(x_i u)=|x_i|^p d(u), where
d(u)=|1+u|^p-1-pu, and d(u)=p(p-1)u²/2+o(u²) near zero. It vanishes only at zero, is positive elsewhere, and d(u)≥c_p|u|^p for |u| sufficiently large. The elementary one-dimensional Laplace limit is
\[
\int e^{-L d(u)}du\sim \sqrt{\frac{2\pi}{Lp(p-1)}} \quad(L\to\infty).\tag{4}
\]
To justify it, restrict first to small fixed neighborhood where d(u)/u² is arbitrarily close to the stated quadratic coefficient, squeeze between Gaussian integrals; compact region away from zero contributes exponentially little, and outside a sufficiently large fixed compact use the power lower bound and integrate the exponential. This proves relative convergence with no regularity at u=-1 needed. Since L=λ|x_i|^p≥n^{1-pδ}/(2A)=n^{3/4}/(2A), (4) is uniform in i∈I and b∈[a,A] and gives
\[
Z_i(\lambda)=\sqrt{\pi/(\lambda h_i)}(1+o(1)).
\]
For bad i, simply bound Z_i(λ)≤C_p n^{1/p}+C_{p,A}. Indeed inside |v|≤C_p(1+|x_i|) the interval has that order; outside, homogeneous scaling or the triangle inequality and bound on g_i give d_i(v)≥c_p|v|^p. For λ≥1, the outside integral is bounded. Thus their log contribution to the upper bound is at most O_p(|J|log n)=o_p(n). Restoring omitted good-formula terms incurs o_p(n) from the count and log h sums. Since λb=n/2, (3) implies
\[
\log(|K_n|q_n(x))\le
-\frac n2\log n+\frac n2\log(2\pi e b)-\frac12\sum_i\log h_i+o_p(n)\tag{5}
\]
on b∈[a,A], with the probability statement using only the typical conditions already proved.

## 4. Matching all-directions lower bound

A tangent cap need not be a minimizing cap. Instead establish a large symmetric set centered x inside K_n. For any symmetric measurable S=-S with x+S⊂K_n, each halfspace containing x contains at least half the volume of x+S (reduce to a boundary-through-x halfspace, symmetry, hyperplane zero volume). Thus
\[
|K_n|q_n(x)\ge |S|/2.\tag{6}
\]
We construct S with matching log-volume. This avoids any assumption of spherical symmetry or an asymptotically minimizing direction.

Fix ε∈(0,1/10), b∈[a,A]. For bad coordinates j∈J restrict |v_j|≤n^-L0 with L0=4 (any fixed sufficiently large exponent works). Because |x_i|≤n^{1/p}, the mean-value inequality for |t|^p gives
\[
\sum_{j\in J}|g_j v_j|+\sum_{j\in J}d_j(\pm v_j)
 \le C_p n^{2-L0}=o(1)
\]
uniformly, as derivative magnitude on |t|≤n^{1/p}+1 is O_p(n) where here the constant depends only on p (not probabilistic notation). Product box volume (2n^-L0)^|J| has logarithm o_p(n).

On good coordinates i∈I introduce independent centered Gaussian variables V_i with variances
\[
\sigma_i^2=\frac{(1-\epsilon)b}{n h_i}.
\]
Define E_I(v)=sum_{i∈I}h_i v_i² and W_I(v)=sum_{i∈I}g_i v_i. Restrict v_I to the symmetric set
\[
\mathcal Q=\{(1-2\epsilon)b\le E_I(v)\le(1-\epsilon/2)b,\ 
|W_I(v)|\le\epsilon b/4,\ 
\max_{i∈I}|v_i/x_i|\le n^{-1/8}\}.
\]
Under the Gaussian law the energy is (1-ε)b/n times chi-square_m, so both energy inequalities have probability tending to one uniformly for m/n→1 and b∈[a,A]. Relative variance is
σ_i²/x_i²=C_p(1-ε)b/(n|x_i|^p)≤C_{p,A} n^-3/4,
so Gaussian tails and union bound give probability tending to one for the maximum restriction. The linear slab W_I is a centered Gaussian with variance
\[
\sum_{i∈I}g_i²\sigma_i²=
\frac{(1-\epsilon)b}{n}\frac{2p}{p-1}\sum_{i∈I}|x_i|^p
\le C_p b .
\]
As b≥a, a centered Gaussian with this variance bound has probability at least c_{p,a,A,ε}>0 of the stated slab (including variance zero). Independence of this event and energy is not needed: subtract the two vanishing failure probabilities from its fixed positive probability. Thus P(V_I∈Q)≥c/2 for all sufficiently large n on m/n→1.

For v_I∈Q, each relative increment is small, so Taylor at the nonzero coordinate gives d_i(±v_i)=(1+o(1))h_i v_i² uniformly in i. This follows immediately from homogeneous d(u)/u² near zero; signs and p<2 cause no issue because u→0 uniformly. Combining the energy upper bound, slab, and bad box,
\[
F(x\pm v)=F(x)\pm g·v+\sum_i d_i(\pm v_i)
\le n-b+\epsilon b/4+(1+o(1))(1-\epsilon/2)b+o(1)\le n.
\]
The final slack is fixed positive εb/4 before the o(1) terms, uniformly b∈[a,A]. Hence product S=Q×bad box is symmetric and x+S⊂K_n.

Use the energy *lower* bound on Q to retain the correct volumetric entropy factor. The Gaussian density at v∈Q is at most
\[
\left(\prod_{i∈I}\sqrt{\frac{n h_i}{2\pi(1-\epsilon)b}}\right)
\exp\left[-\frac{n(1-2\epsilon)}{2(1-\epsilon)}\right].
\]
Dividing the positive Gaussian probability of Q by this upper density gives
\[
\log|Q|\ge
\frac12\sum_{i∈I}\log\frac{2\pi(1-\epsilon)b}{n h_i}
+\frac{n(1-2\epsilon)}{2(1-\epsilon)}+O_{p,a,A,\epsilon}(1).
\]
After adding log bad box volume and restoring omitted log h and count terms, (6) yields
\[
\log(|K_n|q_n(x))\ge
-\frac n2\log n+\frac n2\log(2\pi e b)-\frac12\sum_i\log h_i
-C\epsilon n-o_p(n).\tag{7}
\]
A universal C for small ε follows from -log(1-ε)=O(ε) and ε/(1-ε)=O(ε). The lower probabilistic remainder is for each fixed ε and each compact slack interval. Given arbitrary error tolerance in normalized log-volume, take ε sufficiently small, then n large. Equations (5),(7) prove the common approximation with o_p(n) on b∈[a,A]. Since these intervals exhaust (0,∞) and the slack limit p Exp(1) is supported on that interval, the approximation holds in probability without the conditioning. In particular no uncontrolled loss exponential in n from the nonuniform curvature at near-zero coordinates or from the gradient slab.

## 5. Depth law and random-hull window

Subtract log |K_n| and use log h average convergence. Equations (5),(7) establish
\[
-\log q_n(x)=\frac n2\log n+nV_p-\frac n2\log(2\pi e b_n)+\frac n2H_p+o_p(n)
=c_n-\frac n2\log(b_n/p)+o_p(n).
\]
As b_n/p⇒E with E unit exponential, the normalized depth has limit -log E with CDF G(t)=exp(-exp(-t)), proving (2).

For clarity the pathwise all-N transfer can be proved here directly on depth, avoiding the optional Cramér tail estimate. For a fixed target x with q_n(x)>0 define T(x) the first N capturing x in the nested hull sequence. Interior has positive depth; boundary has zero normalized Lebesgue measure. The same two prior fixed-target inequalities used in the log-concave transfer are
P(T≤l)≤lq (union bound requiring a point in every halfspace);
P(T>l)≤2^-floor(l/k), k=ceil(3n/q)≤(3n+1)/q (Hayakawa–Lyons–Oberhauser arXiv:2101.04250v2 Theorem16, independent sample blocks).
Writing omega=-log q, h=10 log(n+1), integer rounding gives
P(log T<omega-h)≤e^-h, and P(log T>omega+h)≤2^-floor[(n+1)^10/(2(3n+1))].
All bounds uniform in target x with positive depth. Let E_n be the normalized Lebesgue mass of targets with |log T-omega|>h, including any zero-depth target. Measurable by finite-hull membership; Tonelli gives E E_n=O(n^-10). Markov and Borel–Cantelli show E_n≤n^-2 eventually a.s., with no interrow dependence condition. For every N at once,
\[
F_n(\log N-h)-E_n\le M_n(N)\le F_n(\log N+h)+E_n,
\]
where F_n is the deterministic CDF of omega(X_n). By (2) and continuity of G, F_n(c_n+s_n t)→G(t) uniformly in t. Since h/s_n→0, G is uniformly continuous, and E_n→0 a.s., we obtain (1) uniformly over the whole infinite sample-size family. The supremum error bounded by 1 gives all fixed L^r. Lower/upper extreme sample sizes follow immediately. 

At p=2, Z standard Gaussian, H_2=0 and V_2=1/2 log(2πe). Hence A_2=−1/2 log2 and c_n=(n/2)log(n/2). Taking t=−log x gives log N=(n/2)log(n/(2x))+o(n), G(t)=e^-x, exactly Bonnet–Kabluchko–Turchi's earlier Theorem3.1 for β=0. This calibrates the constants including the entropy half-energy and the factor p in radial slack. For p≠2 the pointwise depth is not assumed radial; the all-directions lower estimate is essential. The limits p→1 and p→∞ are not interchanged with n→∞.

## 6. Prior scope and checks

Direct Pafis arXiv:2608.29972 physical p.11 Theorem4.1 sharp logarithmic depth–Cramér comparison; physical pp.34–36 Proposition8.9/Corollary8.10 use uniform convexity to show first-order threshold for p>1, with lower coefficient α_p=min(1/2,1/p) in the depth-order argument rather than precise Gumbel scale. Direct Bonnet–Kabluchko–Turchi arXiv:1911.12696 physical p.4 Theorem3.1/Remark1 gives exactly the expected Euclidean profile already, all β≥-1 for Lebesgue volume; this source is credited explicitly. HLO Theorem16 is also prior fixed-target capture bound. Brazitikos–Chasapis arXiv:2405.07253 Theorem2.4 treats independent product laws, not dependent uniform ℓp balls for p finite; Conjecture1 general remains. The same-program BC all-continuous product and arbitrary-logconcave transfer manuscript is credited for stochastic sandwich technique (not an independent novelty count). Repo live main fa0c07c0768d2721a6cfdbf485081d174573ba88 exact Pafis ID and Gumbel depth queries revealed prior simplex/Dirichlet/discrete product work, no matching p-interior profile. Ordinary current source/author/keyword and indexed specialist registry queries gave no matching all non-Euclidean fixed-p result. This negative gate is provisional. No claim of new fixed-d cap asymptotic or all-convex-body threshold; the proof specifically controls changing-dimensional curvature and the all-directions minimum. No GitHub edits or external contact.

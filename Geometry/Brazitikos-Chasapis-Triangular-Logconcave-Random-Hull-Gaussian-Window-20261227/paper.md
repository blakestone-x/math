# Uniform logarithmic random-hull profile transfer and exact Gaussian window for all triangular products of continuous log-concave laws

Dual independently audited prior-derived stochastic refinement, 27 December 2026. Pafis arXiv:2608.29972 §8 also states median fixed-target capture size up to polynomial factors of exp(Cramér transform) for convex bodies; Lemma 8.3 provides the linear mean bound. These prior facts are credited, distinct from the simultaneous all-N mass transfer and triangular continuous-product Gaussian profile here. Primary source: Silouanos Brazitikos and Giorgos Chasapis, *Sharp estimates for the Cramér transform of log-concave measures and geometric applications*, Advances in Mathematics 478 (2025), 110407, DOI 10.1016/j.aim.2025.110407, arXiv:2405.07253, direct PDF https://arxiv.org/pdf/2405.07253. Their Theorem 1.1 provides the depth comparison used here, Theorem 2.4 already establishes a sharp first-order threshold for products of arbitrary one-dimensional log-concave laws, and Conjecture 1, physical p.10, asks for the analogous sharp threshold around mean Cramér transform for every sequence of log-concave measures. Their Lemma 5.5 and proof (physical pp.28–29) give universal upper variance and positive mean bounds for the coordinate Cramér transforms, not the exact Gaussian profile or a uniform positive variance lower bound. We prove an exact second-order Gaussian window for all triangular arrays, with a simultaneous almost-sure random-hull mass approximation. We explicitly do not solve Conjecture 1 for dependent measures; the transfer theorem identifies the remaining deterministic distributional problem.

The pointwise capture inequality is prior Hayakawa–Lyons–Oberhauser, *Estimating the probability that a given vector is in the convex hull of a random sample*, PTRF (2023), arXiv:2101.04250v2, physical p.14 Theorem 16. The finite-support product Gaussian-window theorem in the public repository dated Dec25 (Geometry/DFM-Finite-Support-Product-Uniform-Depth-Gaussian-Hull-Window-20261225) concerns discrete finite-support factors and a different reverse-depth estimate, and is prior within this program. The present scope is all continuous full-dimensional log-concave factors, no symmetry, support bound, fixed marginal law, or uniform covariance normalization. Classical Dyer–Fürédi–McDiarmid and Gatzouras–Giannopoulos product first-order thresholds are also prior.

## 1. Exact statements

For each integer n≥2 let μ_n be any full-dimensional log-concave probability measure on R^n, \(X_{n,1},X_{n,2},\dots\) an infinite iid sequence with law μ_n, and
\[
K_{n,N}=\operatorname{conv}\{X_{n,1},\ldots,X_{n,N}\},\quad
M_n(N)=\mu_n(K_{n,N})\qquad(N\ge1).
\]
All sample-size hulls are nested in a row. No independence between rows is required. Define the log-Laplace transform \(\Lambda_\mu(\theta)=\log\int e^{\langle\theta,x\rangle}\mu(dx)\) (extended real), Legendre transform \(B_\mu=\Lambda_\mu^*\), and \(F_n(t)=\mu_n\{x:B_{\mu_n}(x)\le t\}\).

**Uniform transfer theorem.** For every fixed b>0 there exists a constant \(C_b\) such that with \(h_n=C_b\log(n+1)\), one can construct random errors \(E_n\in[0,1]\) satisfying \(\mathbb E E_n=O_b(n^{-b})\) uniformly over all such measures, and simultaneously for every positive integer N,
\[
\boxed{F_n(\log N-h_n)-E_n\le M_n(N)\le F_n(\log N+h_n)+E_n.}\tag{1}
\]
In particular by choosing b arbitrarily large, the error is a.s. eventually O(n^-2), with no interrow coupling assumption. This bracketing is uniform in all sample sizes, even superexponential ones. It is not an assertion that F_n itself has a universal continuous profile or small centered fluctuations.

Consequently if deterministic \(c_n\) and \(s_n>0\) satisfy \(s_n/\log n\to\infty\) and
\[
\frac{B_{\mu_n}(X_n)-c_n}{s_n}\Rightarrow F
\]
for a random independent target \(X_n\sim\mu_n\) and a continuous CDF F, then
\[
\sup_{N\ge1}|M_n(N)-F((\log N-c_n)/s_n)|\to0
\quad\text{a.s. and in every fixed }L^p,\ p>0.\tag{2}
\]
The same is true for expected masses. This is a theorem about the actual random hull's measure, not its central-limit fluctuations after centering by expected mass. The limit F need not be Gaussian unless a deterministic CLT is available.

**All triangular log-concave products.** Suppose now \(\mu_n=\bigotimes_{i=1}^n\nu_{n,i}\), where every \(\nu_{n,i}\) is any nondegenerate log-concave probability on R (therefore absolutely continuous). None of these laws need be identical, fixed in n, symmetric, or bounded in support. Put
\[
c_n=\sum_{i=1}^n \mathbb E_{\nu_{n,i}}\Lambda_{\nu_{n,i}}^*,\quad
s_n^2=\sum_{i=1}^n\operatorname{Var}_{\nu_{n,i}}(\Lambda_{\nu_{n,i}}^*).
\]
Then uniformly over all such arrays \(c_n\asymp n,\ s_n\asymp\sqrt n\). In fact there exists absolute C such that almost surely, for every sufficiently large n (random cutoff),
\[
\boxed{\sup_{N\ge1}|M_n(N)-\Phi((\log N-c_n)/s_n)|
\le C\frac{\log(n+1)}{\sqrt n}.}\tag{3}
\]
For every fixed p>0, the \(L^p\) norm of the supremum error is \(O_p(\log(n+1)/\sqrt n)\), uniformly in the marginal laws and dependence across dimensions. In particular for any \(N_n\) with \((\log N_n-c_n)/s_n\to z\in[-\infty,\infty]\), the actual μ_n-mass converges a.s., in probability and in every fixed L^p to Φ(z) (with the endpoint values 0,1). This extends source Theorem 2.4's already-known first-order threshold to an exact nondegenerate second-order profile, and removes the fixed sequence versus triangular array distinction without assuming any separate Lindeberg moment or variance hypotheses.

## 2. Prior depth comparison and capture time

For a probability μ on R^n define its Tukey half-space depth \(q_\mu(x)=\inf\{\mu(H):x\in H,\ H\text{ closed halfspace}\}\). Write \(\omega_\mu=-\log q_\mu\). The elementary Chernoff estimate \(q_\mu(x)\le e^{-B_\mu(x)}\) follows by taking each nonzero direction θ: the closed halfspace \(\{\langle\theta,Y\rangle\ge\langle\theta,x\rangle\}\) has probability at most \(\exp(\Lambda_\mu(\theta)-\langle\theta,x\rangle)\); minimize over θ. Thus \(0\le B_\mu\le\omega_\mu\).

Theorem 1.1 of Brazitikos–Chasapis (arXiv:2405.07253, physical p.3, Eq. (4)) gives for all full-dimensional log-concave μ and δ∈(0,1)
\[
B_\mu(x)\ge(1-\delta)\omega_\mu(x)+\log\left(\frac{\delta}{2^{1-\delta}}\right).
\tag{4}
\]
In particular for n≥2, B_\mu(x)≤n², take δ=n^-2 and rearrange:
\[
\omega_\mu(x)-B_\mu(x)\le
\frac{\delta B_\mu(x)+2\log n+(1-\delta)\log2}{1-\delta}
\le8\log(n+1).
\tag{5}
\]
Together with Chernoff, this gives the uniform pointwise bounds
\[
e^{-B_\mu(x)}(n+1)^{-8}\le q_\mu(x)\le e^{-B_\mu(x)}
\quad(B_\mu(x)\le n^2).\tag{6}
\]
The cutoff n² is solely to obtain a uniform polynomial correction, not a restriction on typical target geometry or on N.

For completeness, the negligible exceptional Cramér tail follows directly from prior general moment estimate: Pafis, *Cramér transform, half-space depth and threshold phenomena for convex bodies*, arXiv:2608.29972, Proposition 6.6 (physical pp.24–25), proves for every a∈(0,1/5),
\[
\mathbb E_\mu\exp(a B_\mu(X)/n)\le C(a)n^{3a/2}.
\]
Apply Markov with a=1/10 to obtain
\(\mu\{B_\mu>n^2\}\le C n^{3/20}e^{-n/10}\).
The theorem concerns all log-concave μ and is affine invariant; no centering assumption is needed (if a centered formulation is used, translate first). Any improved moment constant is unnecessary for the transfer.

Define the first capture time \(T(x)=\inf\{N\ge1:x\in K_{n,N}\}\), taking +∞ if the set is empty. The convex hulls are nested. For any integer m≥1, if x is captured then every closed halfspace through x contains some sample point: indeed if all sample points lie in the open complementary halfspace, so does their hull. Taking a depth-approximating sequence of halfspaces and the union bound gives
\[
\mathbb P(T(x)\le m)\le m q_\mu(x).\tag{7}
\]
No simultaneous minimizer of depth is required. It is also enough to take halfspaces containing x, by the same argument. This bound is valid for arbitrary μ.

Conversely Hayakawa–Lyons–Oberhauser, arXiv:2101.04250v2 Theorem 16 physical p.14, states that the least sample size for capture probability at least 1/2 is at most \(\lceil3n/q_\mu(x)\rceil\) when the depth is positive; apply the theorem to X−x. Set \(k(x)=\lceil3n/q_\mu(x)\rceil\le(3n+1)/q_\mu(x)\). If m samples are partitioned into \(\lfloor m/k(x)\rfloor\) disjoint blocks, capture by any block implies capture by the full hull, and independent blocks each miss with probability at most 1/2. Thus
\[
\mathbb P(T(x)>m)\le2^{-\lfloor m/k(x)\rfloor}.
\tag{8}
\]
This use of independent blocks replaces the need for a VC net of all halfspaces and works uniformly at every sample scale. We need only probabilities for each fixed x, subsequently integrated. The capture-time map on the product of sample sequence and x is measurable: membership in each finite hull is a closed condition in x and the point coordinates by compactness of the convex coefficient simplex; hence its first-index map is measurable. B_\mu is lower semicontinuous and q_\mu measurable.

## 3. One exceptional target mass controls every sample size

Fix b>0 and choose \(A=\max(20,b+5)\), \(h_n=A\log(n+1)\). For B_\mu(x)≤n² we bound random discrepancies between \(\log T(x)\) and the deterministic B_\mu(x).

On the early side, (7) and Chernoff give
\[
\mathbb P(\log T(x)< B_\mu(x)-h_n)\le e^{-h_n}.
\]
If the implied integer sample size is zero the event is empty; otherwise use the largest integer strictly below the threshold or its floor, both bounded by exp(B−h). On the late side take \(m=\lfloor e^{B_\mu(x)+h_n}\rfloor\ge\tfrac12 e^{B_\mu(x)+h_n}\). Bound (6) gives
\[
\frac{m}{k(x)}\ge\frac{(n+1)^{A-8}}{2(3n+1)}.
\]
As A≥20, the floor here grows at least as cn² (in fact much faster). Thus (8) bounds the probability \(\log T(x)>B_\mu(x)+h_n\) by \(\exp(-c n^2)\), uniformly over B≤n². These comparisons allow arbitrary x in the interior or at a threshold; the B≤n² cutoff makes depth strictly positive by (6).

Let \(E_n\) be the μ_n-measure of the exceptional target set consisting of all x with B_\mu_n(x)>n², or B_\mu_n(x)≤n² but \(\log T(x)\notin[B_\mu_n(x)-h_n,B_\mu_n(x)+h_n]\). This random mass is in [0,1]. Tonelli and the uniform tail/early/late estimates imply \(\mathbb E E_n=O_b(n^{-b})\). For every x outside this exceptional set, the deterministic implications
\[
B_\mu_n(x)\le\log N-h_n\ \Longrightarrow\ T(x)\le N,
\quad
T(x)\le N\ \Longrightarrow\ B_\mu_n(x)\le\log N+h_n
\]
hold for **all** integers N at once. Integrate over x to prove (1). Markov's inequality with b>4 gives \(\sum_n \mathbb P(E_n>n^{-2})<\infty\), so Borel–Cantelli needs no inter-row independence. For any fixed p, since E_n≤1, taking b sufficiently large gives \(\|E_n\|_p=o(n^{-1})\) (for p≥1 use \(E_n^p≤E_n\); for p<1 use Jensen). Taking expectations in (1) also gives deterministic approximations.

To prove (2), let \(G_n(z)=F_n(c_n+s_n z)\). The assumed weak convergence to the continuous distribution F yields \(\sup_z|G_n(z)-F(z)|\to0\). Every continuous distribution function on the line is uniformly continuous, by continuity on compacts and its vanishing endpoint oscillations at infinity. As h_n/s_n→0, \(\sup_z[G_n(z+h_n/s_n)-G_n(z-h_n/s_n)]\to0\). Therefore (1) gives uniform almost-sure convergence, and the boundedness of all masses and F gives convergence in every fixed L^p. The argument depends only on nested hulls within rows, not on coupling across dimensions or any target sample used to compute B_\mu.

This also gives a precise formulation of the limitation of source Conjecture 1: when \(\mathbb E B_{\mu_n}\gg\log n\), sharp first-order capture around this mean follows if the deterministic Cramér variable divided by its mean tends to 1 in probability. Conversely, if expected hull masses go from 0 to 1 at every fixed multiplicative gap around the mean, the same bracketing (after expectation) forces the Cramér variable divided by its mean to converge to 1. For the converse take sample sizes of logs (1±δ/2) times the mean and compare CDFs at (1±δ) times the mean, accounting for h_n=o(mean). We do not establish this deterministic concentration for all dependent log-concave families.

## 4. Uniform Gaussian profile of all triangular products

For a nondegenerate continuous log-concave scalar law ν and Y∼ν, its CDF H is continuous (in fact strictly increasing over the interior support) and H(Y) is uniform on [0,1]. Its scalar Tukey depth equals \(\min(H(Y),1-H(Y))\) because CDF has no atom. Hence \(\omega_\nu(Y)\) is distributed exactly as \(\log2+\mathrm{Exp}(1)\). This precise distribution is in Brazitikos–Chasapis Remark 3.3, physical p.12; it is prior. In particular \(W=B_\nu(Y)\) lies between 0 and ω almost surely by Chernoff, giving uniform bounds on every fixed positive moment and on its mean and variance from above.

What is additionally needed for a triangular-array CLT is a uniform strictly positive **variance** lower bound, not just a positive mean lower bound. Taking δ=1/2 in (4) gives
\[
W\ge \omega_\nu(Y)/2-\tfrac32\log2.
\]
On event \(\omega_\nu\le\log4\), of probability 1/2, we have \(W\le\log4\). On event \(\omega_\nu\ge8\), of probability \(2e^{-8}\), we have \(W\ge4-\tfrac32\log2>\log4+1\). These are disjoint events. Thus \(E W\) has an absolute positive lower bound. For two independent copies W,W' use \(\operatorname{Var}W=\tfrac12 E(W-W')^2\) and the events W in the high region, W' in low and vice versa. They show
\[
\operatorname{Var} W\ge (1/2)(2e^{-8})\cdot1^2=e^{-8}>0.
\]
The constants are not optimized. The third centered absolute moment is uniformly bounded by the finite third moment of \(\log2+\mathrm{Exp}(1)\) and the bounded mean. This fills the lower-variance requirement without any compactness, nonlocal tilt regularity, or moment assumption on the varying marginal distributions.

For an independent product, the log-Laplace transform is the sum of the marginal log-Laplace transforms, with finite domain the product of their finite domains. The Legendre transform therefore decomposes exactly as the sum, by taking separate suprema (including extended-real cases). At a μ_n-random point all component transforms are finite almost surely because W≤ω<∞ a.s. The coordinate W_{n,i} are independent in each row, the row mean and variance equal the stated c_n,s_n², and the just-proved uniform one-dimensional bounds give \(c_1n\le c_n\le C_1n,\ c_2 n\le s_n^2\le C_2 n\). The classical independent-summands Berry–Esseen inequality then yields
\[
\sup_{z\in\mathbb R}
|F_n(c_n+s_n z)-\Phi(z)|
\le C \frac{\sum_i E|W_{n,i}-E W_{n,i}|^3}{s_n^3}
\le C' n^{-1/2}.
\tag{9}
\]
The normal CDF is globally Lipschitz with constant \(1/\sqrt{2\pi}\). Applying (1) to (9) yields for every n and simultaneously N
\[
|M_n(N)-\Phi((\log N-c_n)/s_n)|
\le E_n+C'n^{-1/2}+(2\pi)^{-1/2}h_n/s_n.
\]
With b=20 this proves (3) by the summable E_n control. For any p>0 select b sufficiently large for the \(L^p\) error of E_n (the h_n constant then depends only on p); take the \(L^p\) norm of the displayed pointwise bound (for p<1 use Jensen or the quasi-triangle inequality). This gives the quantitative claim. Convergence remains uniform even for extreme sample sizes because the first-capture bracketing controlled the entire nested family in one step, not merely a finite collection of sample sizes.

## 5. Prior gate and exact scope

Source arXiv2405.07253 direct physical p.3 Theorem1.1, p.9 Theorem2.4 and p.10 Conjecture1, p.12 Remark3.3 and p.28 Lemma5.5. Their product theorem already covers products of arbitrary one-dimensional continuous log-concave laws and threshold width via variance/mean upper bounds. The lower variance and precise Gaussian second-order profile for all triangular rows, uniform pathwise approximation of random captured mass simultaneously at every N, and general distributional transfer are the present distinct assertions. HLO arXiv2101.04250v2 Theorem16 is the primary fixed-point capture theorem and is credited as an essential input. Pafis arXiv2608.29972 Proposition6.6 uniform exponential moment is also prior and is used for the cutoff only. Giannopoulos–Pafis arXiv2611.29020 Theorem1.3 sharp saddlepoint depth comparison is newer related prior, not needed for this argument. Ordinary indexed prior searches and live repo searches uncovered the Dec25 discrete finite-support Gaussian-window manuscript, but no matching all-continuous-log-concave triangular profile. This is provisional, not exhaustive priority certification. There is no claim to resolve the general dependent-log-concave conjecture, new halfspace theorem, CLT of stochastic hull fluctuations, or unrestricted all-distribution result. No public edits.

---
title: "Quadratic free-energy gap growth for continuous-time Gaussian polymers and the Comets–Cranston conjecture"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

We establish an explicit quadratic growth inequality for the annealed minus quenched free energy of continuous-time directed polymers with stationary independent-increment paths and time-white Gaussian disorder of nonnegative spatial covariance. The result implies strictness of the outward one-sided derivative everywhere in the free-energy-gap phase, including nondifferentiability points. For the continuous-time simple random walk in an independent Brownian environment, it resolves Conjecture 2.1 of Comets and Cranston (2013), asserting that the nonconstant region of the free-energy gap coincides exactly with the closed complement of the high-temperature interval. It further gives a pointwise quantitative lower bound on the limiting mean bulk replica overlap and shows that the mean overlap controls the full free-energy gap without a differentiability hypothesis. As a second result for this Anderson polymer, we prove joint environment–path lower-tail decay for small conditional overlap on every macroscopic interval and a finite favorite-path covering. The proof combines continuous deletion and independent Gaussian completion with a weighted Gaussian integration-by-parts identity.

## 1. Continuous-time Gaussian polymer and statements

Let \(G\) be \(\mathbb R^d\) or \(\mathbb Z^d\), let \(X\) start at zero with stationary independent increments and càdlàg paths, and let \(P\) be its law. Take a continuous positive definite function \(K:G\to[0,1]\) with \(K(0)=1\) (on the discrete group continuity is automatic). Let \(\mathcal H\) be a separable real Hilbert space with a continuous feature map \(\Phi:G\to\mathcal H\) satisfying

\[
\langle\Phi(x),\Phi(y)\rangle=K(x-y),\qquad \|\Phi(x)\|=1.
\]

Such a representation is the canonical positive definite kernel representation, and separability follows from second countability and continuity. Time-white Gaussian disorder is represented by the isonormal Gaussian process \(W\) on \(L^2(\mathbb R_+;\mathcal H)\), with law \(Q\). For a finite time set \(I\) and a path \(X\) put

\[
F_I(X)(s)=1_I(s)\Phi(X_s),\qquad H_I(X)=W(F_I(X)).
\]

In particular write \(H_t=H_{[0,t]}\) and use \(Z_t=P[e^{\beta H_t}]\), \(\mu_t(dX)=Z_t^{-1}e^{\beta H_t(X)}P(dX)\). A jointly measurable Gaussian field in the environment and path may be built by expanding in a countable Hilbert basis, with \(L^2(QP)\) limits over every finite horizon. Equivalently use the standard stochastic integrals for the Anderson model below. All path expectations here use those measurable versions. For every fixed path \(\operatorname{Var}_Q(H_I)=|I|\) since the features have unit norm. Thus \(QZ_t=e^{\beta^2t/2}\) and the Gibbs measure is almost surely well defined.

Let \(p_t=t^{-1}Q\log Z_t\) and \(p=\lim_{t\to\infty}p_t\), \(D_t=\beta^2/2-p_t\), \(D=\beta^2/2-p\). Existence of \(p\) follows by the classical superadditivity argument: use the independent future environment and stationary independent increments of \(X\) to split at time \(s\); Jensen over the first-path Gibbs law lower bounds the expected log of the remaining partition by \(Q\log Z_{t-s}\). Spatial translation preserves the Gaussian law. Consequently \(t p_t\) is superadditive, with \(0\le p_t\le\beta^2/2\) by Jensen and annealing. The continuous superadditive limit is obtained by writing \(t=nh+r\) for fixed \(h>0\) and using the nonnegative mean log over \(r\), followed by the supremum over \(h\). As the pointwise limit of convex functions \(p_t(\beta)\), \(p\) is convex and finite, and it is even by symmetry of the Gaussian field.

For positive-length intervals \(I\subset[0,t]\) define

\[
R_I(X,Y)=|I|^{-1}\langle F_I(X),F_I(Y)\rangle
=|I|^{-1}\int_I K(X_s-Y_s)ds,
\quad r_t=Q[\mu_t^{\otimes2}(R_{[0,t]})].
\]

In particular \(R_I\in[0,1]\) and \(r_t\in[0,1]\).

**Theorem 1 (quadratic gap growth).** For every nonzero \(\beta\),
\[
D'_+(\beta)\ge \frac{2D(\beta)}{\beta}\quad(\beta>0),\qquad
-D'_-(\beta)\ge\frac{2D(\beta)}{|\beta|}\quad(\beta<0).
\tag{1}
\]
Equivalently \(D(\beta)/\beta^2\) is nondecreasing as \(|\beta|\) increases away from zero. Moreover,
\[
\liminf_{t\to\infty}r_t\ge 2D(\beta)/\beta^2,
\tag{2}
\]
with \(r_t\to0\) when \(D(\beta)=0\) and \(\beta\ne0\).

**Anderson model.** For the continuous-time simple nearest-neighbor symmetric random walk on \(\mathbb Z^d\) of total jump rate \(\kappa>0\), take \(K(x-y)=1_{\{x=y\}}\), with \(\mathcal H=\ell^2(\mathbb Z^d)\). Then \(H_t=\int_0^t dW_{X_s}(s)\) with independent standard Brownian environments at every site. This is exactly the model in Comets–Cranston [1], whose notation \(p=\Psi(\kappa,\beta)\) is used here interchangeably. They identify the finite threshold \(\Upsilon_c\) so that \(D=0\) iff \(\beta^2/\kappa\le\Upsilon_c\), and define
\[
NC_\kappa=\{\beta:D\text{ is nonconstant in every neighborhood of }\beta\}.
\]
Their Conjecture 2.1 asks whether \(NC_\kappa=\{\beta:|\beta|\ge\sqrt{\kappa\Upsilon_c}\}\). Theorem 1 proves this exact set equality, including the critical boundary by continuity and positivity just beyond it. In fact it proves the stronger strict outward derivative inequality at all points where \(D>0\). By [1, Proposition 2.3(i), (15)], the limiting endpoint-overlap time average is exactly \(2D/\beta^2\) for nonzero \(\beta\). Thus (2) also proves that the limiting lower mean full-path overlap is at least that limiting endpoint-overlap time average.

**Theorem 2 (Anderson full interval localization).** In the Anderson model at every \(\beta\) with \(D(\beta)>0\), put \(q_I(X)=\mu_t[R_I(X,Y)]\) and \(\bar q_I=\mu_t[q_I(X)]\). There are \(a\in(0,1)\), \(C<\infty\), independent of \(\rho,\delta\in(0,1]\), such that
\[
\limsup_{t\to\infty}\sup_{|I|\ge\rho t}
Q[\mu_t(q_I\le\delta)]\le C\delta^a.
\tag{3}
\]
For each \(\rho>0\), the conditional overlaps \(q_I(X)\) in the joint law \(Q\mu_t\) and the mean overlaps \(\bar q_I\) in environment probability are bounded away from zero simultaneously over all intervals of length at least \(\rho t\): in either case the limiting upper probability that the infimum is at most \(\delta\) tends to zero as \(\delta\downarrow0\). Also for every \(\rho,\varepsilon\in(0,1)\) there are deterministic \(J\in\mathbb N,b>0,t_0<\infty\) such that for every \(t\ge t_0\), with environment probability at least \(1-\varepsilon\), there are \(J\) càdlàg nearest-neighbor paths \(X^1,\ldots,X^J\) starting at zero with
\[
\mu_t\!\left(\bigcup_{j=1}^J\bigcap_{|I|\ge\rho t}
\{X:R_I(X,X^j)\ge b\}\right)\ge1-\varepsilon.
\tag{4}
\]
The same favorite path is used across all the intervals for each covered sample. The favorite paths may be constructed by splicing rather than themselves being Gibbs samples.

## 2. Gaussian interpolation with a missing time slab

Let \(M\) be any fixed probability measure on paths, independent of the Gaussian field to be added inside a time slab \(I\) of length \(h>0\). Let \(W_u\) have \(u\) times the original noise covariance in this slab, \(0\le u\le1\), and define
\[
Y_u(X)=e^{\beta W_u(F_I(X))-\beta^2uh/2},\quad
\mathcal W_u=M[Y_u],\quad M_u=Y_u M/\mathcal W_u.
\]
By Gaussian interpolation of the log partition,
\[
-\frac{d}{du}\mathbb E\log\mathcal W_u=
\frac{\beta^2}{2}\mathbb E M_u^{\otimes2}
[\langle F_I(X),F_I(Y)\rangle]
=\frac{\beta^2h}{2}\mathbb E M_u^{\otimes2}[R_I].
\tag{5}
\]

For completeness (5) can be read in integrated form, verified first for a finite initial path support by differentiating the finite-dimensional centered Gaussian covariance and subtracting the diagonal normalizer. For general \(M\), approximate its integral by the empirical measure of independent paths sampled from \(M\), independently of the Gaussian process. Conditional on the Gaussian field, the normalized empirical partition converges almost surely by the strong law. The normalized Gibbs feature mean converges as well by the Hilbert-valued strong law for the integrable bounded-norm feature times the positive weight. Hence the empirical replica overlap converges for each fixed \(u\); it is bounded by \(h\) in unnormalized form. The log empirical partition has uniformly integrable positive part because its exponential has mean one, and uniformly integrable negative part by Jensen and the uniform second moment of the individual normal log weights. Thus the integrated interpolation identity passes to the limit by dominated convergence. This argument also applies conditionally to a random \(M\) independent of the added field.

Now fill in the missing independent centered Gaussian field of covariance \(1-u\) in the slab, with normalized weight
\[
Y(X)=e^{\beta W_{\rm miss}(F_I(X))-\beta^2(1-u)h/2},\qquad
M_1=Y M_u/M_u[Y].
\]
Conditionally on \(M_u\), for each path \(X\), the log weight has mean \(-\beta^2(1-u)h/2\), and \(\mathbb E Y(X)=1\). Also \(\mathbb E \log M_u[Y]\le0\) by Jensen and annealing. All logarithms are integrable: the positive part of the log of an average is integrable by annealing, and the negative part by Jensen and the individual Gaussian first moment. Applying Jensen to the exponential gives, for \(M_u^{\otimes2}\)-almost every pair,
\[
\mathbb E\!\left[\frac{Y(X)Y(Y')}{M_u[Y]^2}\,\middle|\,M_u\right]
\ge e^{-\beta^2(1-u)h}\ge e^{-\beta^2 h}.
\tag{6}
\]
Here the expectation is over the independent completion, and the use of \(Y'\) as a path variable distinguishes it from the weight notation \(Y(\cdot)\). Since \(R_I\ge0\), integration of (6) against \(R_I(X,Y')M_u(dX)M_u(dY')\) yields
\[
\mathbb E M_1^{\otimes2}[R_I]\ge
e^{-\beta^2h}\mathbb E M_u^{\otimes2}[R_I].
\]
The law of the full field is always the original full-intensity law. Integrating (5) in \(u\) proves
\[
-\mathbb E\log\mathcal W_1\le
\frac{\beta^2h}{2}e^{\beta^2h}\mathbb E M_1^{\otimes2}[R_I].
\tag{7}
\]
Only nonnegativity of the covariance kernel was needed for this last comparison.

## 3. Time deletion and quadratic growth

For horizon \(t=nh\) with \(n\ge2\), delete the environment on any consecutive slab \(I=[s,s+h]\). Let \(W_t=e^{-\beta^2t/2}Z_t\), and let \(W_t^{\setminus I}\) be the normalized partition with the slab disorder omitted and with normalizing factor \(e^{-\beta^2(t-h)/2}\). We claim
\[
Q\log W_t^{\setminus I}\ge Q\log W_{t-h}.
\tag{8}
\]

Indeed \(\Delta=X_{s+h}-X_s\) is independent of all increments before \(s\) and after \(s+h\). Removing the path segment in the slab and shifting the subsequent path by \(-\Delta\) gives an independent new path of duration \(t-h\) with the original increment law. Endpoints at deterministic times are harmless for the time-integrated Gaussian Hamiltonian; for Lévy paths they also have no fixed-time jumps under the standard stochastic continuity assumption, or can be taken consistently in the concatenated version. Given a fixed value \(e\) of \(\Delta\), translate the post-slab Gaussian noise by \(-e\) in space and shift time by \(-h\). By the stationary spatial covariance and independent time slabs, the resulting field has exactly the original law of the shorter horizon. Thus the deleted partition is an average of shorter partitions over the independent law of \(\Delta\); concavity of log gives (8), with no need for independence across translations.

For clarity, the Gaussian shift acts unitarily on kernel features since \(\Phi(x)\mapsto\Phi(x+e)\) preserves all inner products, and hence extends to the closed span. Its time-dependent use before and after the deleted slab maps the Gaussian Hilbert space to the one on the shorter horizon, preserving its isonormal law. The path integral identity holds in the joint law and then after path-law averaging by Fubini. Log integrability follows by the Gaussian Jensen bounds used in §2.

Put \(g(t)=-Q\log W_t=tD_t\). Apply (7) to the Gibbs law with the slab deleted (independent of slab noise). Its normalization when the slab is restored is \(W_t/W_t^{\setminus I}\), and the restored Gibbs law is \(\mu_t\). Thus (8) gives
\[
g(t)-g(t-h)\le
\frac{\beta^2h}{2}e^{\beta^2h}Q\mu_t^{\otimes2}[R_I].
\]
Averaging over the \(n\) disjoint slabs gives
\[
g(nh)-g((n-1)h)\le
\frac{\beta^2h}{2}e^{\beta^2h}r_{nh}.
\tag{9}
\]
For \(n=1\), the same follows directly from (7), taking \(g(0)=0\).

Using the same Gaussian interpolation (5) over the *entire* time horizon, with variance parameter \(\beta^2\), or Gaussian integration by parts, gives the classical identity
\[
D_t'(\beta)=\beta r_t,\qquad \beta\ne0.
\tag{10}
\]
The integrated interpolation formula suffices: the expected replica overlap is continuous at each finite \(\beta\) by continuity of Gibbs integrals and the Gaussian negative-moment Jensen bounds, or by the finite-support approximation in §2 plus dominated convergence. More explicitly, for a compact \(\beta\)-interval, \(\exp(C|H_t|)\) is integrable in the joint law for fixed \(t\), by its Gaussian moment bound. Therefore the path partition and bounded replica overlap integrals vary continuously almost surely, and bounded convergence in environment gives continuity of \(r_t\). For the Anderson model (10) is exactly [1, (31), (33)].

At a nonzero point \(\beta\) of differentiability of \(p\), convex secant inequalities imply \(p_t'(\beta)\to p'(\beta)\). Hence \(r_t\to |D'(\beta)|/|\beta|\). Sum (9) for \(1\le n\le N\) and divide by \(Nh\); then let \(N\to\infty\), using Cesàro convergence:
\[
D(\beta)\le \frac{|\beta|}{2}e^{\beta^2h}|D'(\beta)|.
\]
Let \(h\downarrow0\). This proves (1) at differentiability points. For positive \(\beta\) approach by differentiability points decreasing to \(\beta\), and for negative \(\beta\) by differentiability points increasing to \(\beta\); continuity of convex \(p\) and the respective one-sided convergence of its derivatives prove (1) everywhere off zero. Absolute continuity on compact intervals away from zero then also proves the claimed monotonicity of \(D(\beta)/\beta^2\) on the positive side; use evenness on the negative side.

The secant inequalities at any point give
\[
p'_-(\beta)\le\liminf_{t\to\infty}p_t'(\beta)
\le\limsup_{t\to\infty}p_t'(\beta)\le p'_+(\beta).
\]
Consequently (10) and (1) prove (2): for positive \(\beta\), \(\liminf r_t\ge D'_+(\beta)/\beta\); for negative \(\beta\), \(\liminf r_t\ge -D'_-(\beta)/|\beta|\). If \(D=0\) the convex \(p\) touches its smooth upper bound \(\beta^2/2\), forcing both derivatives to equal \(\beta\); then \(r_t\to0\) by (10). This proves Theorem 1.

For the Anderson conjecture use [1, (13), Corollary 2.1 and preceding definition of \(NC_\kappa\)] for the exact critical interval. In its interior the gap is identically zero; outside its closure (1) makes it strictly monotone in \(|\beta|\), since the gap is positive there. At any critical endpoint an arbitrarily close outward point has positive gap whereas the critical gap is zero. This proves the exact closed set in [1, Conjecture 2.1], also when the critical interval reduces to a point. No assertion about differentiability of \(\Psi\) in the low-temperature region is used.

## 4. Typical local energy in the Anderson model

Here specialize to the continuous-time nearest-neighbor walk of total fixed jump rate \(\kappa>0\). We use the general free-energy facts above and the standard Gaussian concentration of its log partition [1, Lemma 3.2]. The latter is a consequence of the Gaussian Lipschitz bound \(\|\mathcal D\log Z_\ell\|\le |\theta|\sqrt\ell\) for a segment of length \(\ell\) and temperature \(\theta\), whence
\[
Q\big(|\log Z_\ell-Q\log Z_\ell|>v\big)
\le2e^{-v^2/(2\theta^2\ell)}.
\tag{11}
\]
It holds for any starting point by spatial translation; at zero temperature or zero length the log is deterministic. The Lipschitz bound follows directly by differentiating the log partition in a Cameron–Martin direction, as also proved in [1, Lemma 3.2]; finite Gaussian projections and the above bounds give the same concentration by passage to the limit.

Fix \(u\in\mathbb R\) and a deterministic interval \(I\subset[0,t]\). Write \(Z_{t,I}^{(u)}=P[e^{\beta H_t+uH_I}]\). We show uniformly over such intervals that
\[
t^{-1}Q[(\log Z_{t,I}^{(u)}-(t-|I|)p(\beta)-|I|p(\beta+u))_+]\longrightarrow0.
\tag{12}
\]
Split time at the endpoints of \(I\) into at most three segments, of lengths \(\ell_j\) and respective temperatures \(\theta_j\in\{\beta,\beta+u\}\). Let the good paths stay in the ball \(A_t=\{x\in\mathbb Z^d:|x|_1\le t^2\}\); this finite set has \(O((1+t)^{2d})\) elements. The Markov property bounds the good contribution to \(Z_{t,I}^{(u)}\) by the product of the suprema of the single-segment partitions over starts in \(A_t\): integrate the last segment first, and then each earlier one, retaining the restrictions on earlier segments until those integrations. By superadditivity the segment mean log is at most \(\ell_j p(\theta_j)\), so (11), a union bound over \(A_t\) and Gaussian tail integration show
\[
Q\big[(\max_{x\in A_t}\log Z^{\theta_j}_{s_j,\ell_j}(x)-\ell_j p(\theta_j))_+\big]
=O(\sqrt{t\log(2+t)})
\]
uniformly in lengths and starts \(s_j\), with the convention of zero log for a length-zero segment. No independence between starts is needed.

The bad contribution has annealed mean
\[
P(\sup_{s\le t}|X_s|_1>t^2)\,
\exp\{\tfrac12\sum_j\theta_j^2\ell_j\}.
\]
The probability is bounded by the upper tail of a \(\operatorname{Poisson}(\kappa t)\) jump count, hence by \(e^{-c t^2\log t}\) for large \(t\) by exponential Markov. The deterministic comparison level \(L=\sum_j\ell_j p(\theta_j)\) has absolute value \(O(t)\). Combining the positive-log estimates for the good portion, and the inequality \((\log z-L)_+\le ze^{-L}\) for the bad portion, with \(\log(z_1+z_2)\le\log2+\max_j\log z_j\) proves (12).

Let \(s_\beta=\operatorname{sgn}\beta\), \(m=|\beta|\), and
\(G=m-s_\beta p'_{\rm out}(\beta)>0\), where \(p'_{\rm out}\) is \(p'_+\) for positive and \(p'_-\) for negative \(\beta\). This is strictly positive by Theorem 1 in the assumed phase \(D>0\). For \(\mathcal E_I(X)=H_I(X)/|I|\) and each fixed \(\rho>0\), we claim
\[
\epsilon_t:=\sup_{|I|\ge\rho t}Q\mu_t[(s_\beta\mathcal E_I-m+G/2)_+]\longrightarrow0.
\tag{13}
\]
Indeed choose \(v>0\) so small that \([p(\beta+s_\beta v)-p(\beta)]/v<m-3G/4\). Use the exact Gibbs identity \(\mu_t e^{s_\beta vH_I}=Z_{t,I}^{(s_\beta v)}/Z_t\). The inequalities \(x_+\le\log(1+e^x)\le x_++\log2\) and Jensen over the Gibbs law bound the expectation in (13) by
\[
\frac{\log2}{v|I|}
+Q\left[\left(\frac{\log Z_{t,I}^{(s_\beta v)}-\log Z_t}{v|I|}
-m+G/2\right)_+\right].
\]
The uniform limit is zero by (12), \(|I|\ge\rho t\), and \(t^{-1}\log Z_t\to p(\beta)\) in \(L^1(Q)\). The latter follows immediately from the deterministic limit of mean log and (11), whose integrated expected absolute deviation divided by \(t\) is \(O(t^{-1/2})\).

## 5. Exact weighted Gaussian identity

Let \(q_I(X)=\mu_t[R_I(X,Y)]\), \(w=(q_I+\delta)^{-a}\) for fixed \(\delta\in(0,1]\), \(a\in(0,1)\), and denote joint expectation by \(\mathbb E_*=Q\mu_t\). We prove the identity
\[
\mathbb E_*[w\mathcal E_I]
=\beta\mathbb E_*\left[w\left(
1-q_I-\frac{a\operatorname{Var}_{Y\sim\mu_t}(R_I(X,Y))}{q_I+\delta}
\right)\right].
\tag{14}
\]
It holds for either sign and, in fact, for the general Gaussian model of §1 as well.

For a fixed path \(X\), regard its Gibbs density \(G_X=e^{\beta W(F_{[0,t]}(X))}/Z_t\) as a function of Gaussian noise. Its Gaussian gradient, contracted against \(F_I(X)\), is
\[
\langle\mathcal D G_X,F_I(X)\rangle
=\beta G_X |I|(1-q_I(X)).
\]
The same gradient of \(q_I\), which is the Gibbs expectation of a fixed bounded function of a second path \(Y\), is a Gibbs covariance,
\[
\langle\mathcal D q_I,F_I(X)\rangle
=\beta|I|\operatorname{Var}_{Y\sim\mu_t}(R_I(X,Y)).
\]
The latter holds because \(\langle F_{[0,t]}(Y),F_I(X)\rangle=|I| R_I(X,Y)\), and differentiating a normalized Gibbs integral subtracts its mean product. Chain-rule differentiation of \(G_X w\) and Gaussian integration by parts against \(W(F_I(X))\), then integration over \(X\) with its fixed reference law, give (14).

We record a finite-dimensional justification to exclude any issues from infinitely many time-space Gaussian coordinates. Replace \(W\) by its projection onto the first \(m\) elements of a fixed orthonormal basis of \(L^2([0,t];\mathcal H)\), while retaining \(R_I\) in the definition of the bounded function used in \(q_I\). Differentiate these finite Gaussian integrals using the ordinary chain rule and the finite-dimensional normal integration by parts; the two gradient formulas then use the projected-feature inner products in place of the unprojected ones (the first diagonal term need not yet be \(|I|\)). All contracted inner products have absolute value at most \(t\), independently of \(m\), and \(q_I+\delta\ge\delta\). The Gibbs densities and their log denominators have all fixed finite positive and inverse moments uniformly in \(m\): Jensen gives \(Z_m\ge e^{\beta W_m(PF_{[0,t]})}\), and the feature norms are bounded by \(\sqrt t\), so Gaussian exponential moments together with Hölder yield the asserted bounds. The normalized projected density converges in joint probability and in every finite \(L^p(QP)\) by convergence of Gaussian features and uniform moment bounds (for the denominator use Jensen, positivity of its limit, and the same moment bounds). Bounded Gibbs replica functions and their projected-feature contractions converge by this density convergence, dominated convergence on the fixed reference paths, and the boundedness of the inner products. The energy \(W_m(F_I(X))\) also converges in every finite joint \(L^p\). Thus the integrated finite-dimensional identities converge by Hölder to exactly (14). This establishes the claimed Gaussian integration by parts rigorously.

Since \(0\le R_I\le1\), its conditional variance is at most \(q_I\). Therefore (14) gives the sign-unified bound
\[
s_\beta\mathbb E_*[w\mathcal E_I]
\ge m\mathbb E_*w -m(1+a\mathbb E_*w),
\tag{15}
\]
because \(wq_I\le q_I^{1-a}\le1\) (including zero), and \(\operatorname{Var}(R_I)/(q_I+\delta)\le1\). On the other hand (13) implies for \(|I|\ge\rho t\) that
\[
s_\beta\mathbb E_*[w\mathcal E_I]\le (m-G/2)\mathbb E_*w+\delta^{-a}\epsilon_t.
\tag{16}
\]
Choose a fixed \(a\in(0,1)\) so small that \(ma\le G/4\). Combining yields
\[
(G/4)\mathbb E_*w\le m+\delta^{-a}\epsilon_t.
\]
On \(q_I\le\delta\), \(w\ge(2\delta)^{-a}\). With \(\delta\) fixed take the uniform limsup as \(t\to\infty\) and use \(\epsilon_t\to0\). This proves (3) with \(C=4m2^a/G\).

## 6. Simultaneous intervals and favorite paths

Partition time into \(L\ge4/\rho\) equal blocks \(I_j\). Every interval of length at least \(\rho t\) contains a whole block, which by nonnegativity gives \(q_I(X)\ge L^{-1}q_{I_j}(X)\) and the analogous mean bound. Equation (3), applied to these finitely many blocks of relative length \(1/L\), and a union bound prove the simultaneous conditional-overlap assertion. For the mean use \(Q(\bar q_{I_j}\le\delta)\le2Q[\mu_t(q_{I_j}\le2\delta)]\) by conditional Markov, and the same union bound. Infima are measurable since interval integrals of bounded measurable functions depend continuously on endpoints on intervals of length at least \(\rho t\).

For completeness use the sampling and splicing argument of Li et al. [4, §5], which follows Bates–Chatterjee [5, §6.1] and Bates [6, §3]. Sample \(J_0\) independent candidates \(Y^i\) from \(\mu_t\) and a target \(X\). Whenever \(q_{I_j}(X)>2c\) for \(c\in(0,1/2)\), a candidate exceeds block overlap \(c\) with probability at least \(c\) because its overlap lies in \([0,1]\). Consequently the joint probability that any block has no successful candidate is at most
\[
\sum_{j=1}^L Q[\mu_t(q_{I_j}\le2c)]+Le^{-cJ_0}.
\]
Choose first \(c\) sufficiently small by (3), then \(J_0\) sufficiently large, then \(t_0\) sufficiently large, to make this bound smaller than \(\varepsilon^2/2\) for every \(t\ge t_0\). Markov over the environment shows that with probability at least \(1-\varepsilon\) the conditional mean bad mass over the candidate draw is less than \(\varepsilon/2\); hence there exist candidates whose target bad mass is at most \(\varepsilon\). Candidates may be selected with finite jumps and no jumps at the fixed block core endpoints, since this holds almost surely under the reference and therefore Gibbs laws.

Construct \(J=J_0^L\) spliced paths, one for each list of one candidate per block. Copy the selected candidate on the block core after removing two end margins each of length \(ct/(4L)\); connect adjacent core endpoints by an arbitrary finite sequence of nearest-neighbor steps, at strictly increasing times in the intervening gap. Such a connector exists for any two lattice points in every positive time gap, since paths need not have a bounded jump rate as deterministic functions. Connect the origin to the initial core similarly; fill the last margin by a constant path. The resulting paths are càdlàg with nearest-neighbor jumps. In the event that every block has a successful candidate, the target can select the list of those candidates. Each block loses at most \(c/2\) of overlap through the margins, so the resulting single path has block overlap at least \(c/2\), and on every interval of length at least \(\rho t\) overlap at least \(c/(2L)\). Taking \(b=c/(2L)\) proves (4). This completes Theorem 2. \(\square\)

## 7. Scope and attribution

Comets and Cranston [1] provide the original 2013 Anderson conjecture, specify its exact \(NC_\kappa\) formulation, and prove the classical endpoint and bulk-overlap/free-energy identities. The finite-temperature differentiability of the limiting free energy is not established here, and their exact endpoint/bulk identities at differentiability points are not new claims.

Li, Sun, Wei and Zhang [4] recently prove the strict derivative-gap assertion for discrete polymers, by time-layer deletion and other techniques; their paper also uses the negative-power conditional-overlap weighting and finite sampling/splicing arguments from earlier full-path localization literature. Our Poisson companion [2] adapts the deletion to continuous time and resolves the corresponding conjecture of Comets–Yoshida. The argument here supplies the Gaussian missing-intensity analogue for general nonnegative spatial covariance and independent-increment continuous paths. The exact weighted Gaussian identity (14) then gives the full macroscopic-interval localization of the Anderson polymer, using the classical Gaussian concentration and a Poisson jump-count truncation. The weighting and splicing method itself is credited to the discrete sources. The Gaussian theorem does not treat pointwise sign-changing covariance kernels, singular continuum space-time white noise without regularization, or non-independent path increments. The full favorite-path theorem is asserted only for the Anderson continuous-time simple walk.

## References

[1] F. Comets and M. Cranston, *Overlaps and pathwise localization in the Anderson polymer model*, Stochastic Processes and their Applications **123** (2013), 2446–2471. https://arxiv.org/abs/1107.2011. Specifically Proposition 2.3, (13), Corollary 2.1, Conjecture 2.1, Lemmas 3.1–3.2 and (31), (33).

[2] B. Stone, *Strict free-energy derivative gap for Brownian polymers in a Poissonian medium: Comets–Yoshida Conjecture 3.3.2*, January 1, 2027. Companion manuscript.

[3] F. Comets and N. Yoshida, *Localization transition for polymers in Poissonian medium*, Communications in Mathematical Physics **323** (2013), 417–447, https://arxiv.org/abs/1206.1231.

[4] Z. Li, R. Sun, R. Wei and H. Zhang, *Full-path overlap for directed polymers in strong disorder*, arXiv:2612.47175v1, December 29, 2026. https://arxiv.org/abs/2612.47175, especially §3.2, §4.3, §5.

[5] E. Bates and S. Chatterjee, *Localization in Gaussian disordered systems at low temperature*, Annals of Probability **48** (2020), 2755–2806, https://arxiv.org/abs/1906.05502.

[6] E. Bates, *Full-path localization of directed polymers*, Electronic Journal of Probability **26** (2021), article 74, DOI:10.1214/21-EJP641. https://doi.org/10.1214/21-EJP641.

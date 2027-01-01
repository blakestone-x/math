---
title: "Strict free-energy derivative gap for Brownian polymers in a Poissonian medium: Comets–Yoshida Conjecture 3.3.2"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

For Brownian directed polymers in a space-time Poisson environment of every positive intensity, we prove that the outward one-sided derivative of the annealed minus quenched free energy is strictly positive at every nonzero temperature parameter where this gap is positive, in arbitrary dimension. This resolves Conjecture 3.3.2 of Comets and Yoshida (2013), including attractive and repulsive environments, without assuming differentiability of the limiting free energy. More quantitatively, the outward derivative is bounded below by an explicit strictly positive temperature-dependent multiple of the gap itself. The argument adapts Li, Sun, Wei and Zhang's recent discrete time-deletion method to continuous Brownian paths. The crucial replacement for independence across discrete time slices is normalized Poisson intensity interpolation in an arbitrarily short deleted slab, with a uniform conditional comparison of partial and full overlaps.

## 1. Model and statement

We use exactly the model and normalization of Comets–Yoshida [1]. Let \(B\) be standard Brownian motion in \(\mathbb R^d\), starting from zero, with law \(P\). The centered ball \(U(0)\) has volume one; \(U(x)=x+U(0)\). Let \(\eta\) be a space-time Poisson process on \(\mathbb R_+\times\mathbb R^d\) of intensity \(\nu\,ds\,dx\), \(\nu>0\), and let \(Q\) denote its law. Set

\[
V_t(B)=\{(s,x):0<s\le t,\,B_s\in U(x)\},\quad
\lambda=e^\beta-1,\quad Z_t=P[e^{\beta\eta(V_t)}],
\quad W_t=e^{-t\nu\lambda}Z_t.
\]

Every path tube has Lebesgue measure \(t\). The quenched Gibbs law is \(\mu_t(dB)=Z_t^{-1}e^{\beta\eta(V_t(B))}P(dB)\). Put

\[
p_t(\beta,\nu)=t^{-1}Q[\log Z_t],\quad
p(\beta,\nu)=\lim_{t\to\infty}p_t(\beta,\nu),\quad
D_t=\nu\lambda-p_t,\quad
D=\nu\lambda-p.
\]

Existence and finiteness of the limit and convexity of \(p\) in \(\beta\) are the standard facts in [1, Theorem 2.2.1]. Also \(D_t,D\ge0\) by annealing. The localized region \(\mathcal L\) in [1] is exactly \(D>0\). Define

\[
R_t(B,\widetilde B)=t^{-1}|V_t(B)\cap V_t(\widetilde B)|,\qquad
r_t=Q[\mu_t^{\otimes2}(R_t)]
=t^{-1}\int_0^t\int_{\mathbb R^d}Q[\mu_t(\chi_{s,x})^2]\,dx\,ds,
\]

where \(\chi_{s,x}(B)=1_{\{B_s\in U(x)\}}\). Thus \(0\le r_t\le1\) and the last identity is [1, (3.18)].

**Theorem 1 (full strict-inequality conjecture).** For \(\beta\ne0\) define

\[
C_\beta=
\begin{cases}
(e^\beta-1)^2/2,&\beta>0,\\
e^\beta-1-\beta,&\beta<0,
\end{cases}
\qquad
k_\beta=\frac{|e^\beta-1|\min(1,e^\beta)}{C_\beta}.
\]

For every \(d\ge1,\nu>0\), the function \(D\) satisfies

\[
D'_+(\beta,\nu)\ge k_\beta D(\beta,\nu)\qquad(\beta>0),
\quad
-D'_-(\beta,\nu)\ge k_\beta D(\beta,\nu)\qquad(\beta<0).
\tag{1}
\]

Consequently

\[
\{(\nu,\beta): \text{[1, (3.20)] is strict}\}=\mathcal L,
\]

including the one-sided derivatives specified in that equation. This is [1, Conjecture 3.3.2].

Moreover, at every \(\beta\ne0\),

\[
\liminf_{t\to\infty}r_t\ge\frac{e^{-|\beta|}}{\nu C_\beta}D(\beta,\nu).
\tag{2}
\]

Thus the mean bulk overlap is strictly positive throughout \(\mathcal L\), while it vanishes as \(t\to\infty\) if \(D=0\).

Here one-sided derivatives are taken in the temperature parameter at fixed positive \(\nu\). No identification of the martingale strong-disorder region with \(\mathcal L\) for this continuous model is required. The result concerns mean quenched overlap, not concentration in probability of a random quenched overlap.

## 2. Poisson addition lemma

We first establish a general interpolation inequality for an arbitrary initial law \(M\) on continuous paths over a bounded time horizon. The law may itself be random, but is independent of the environment to be added. Fix a time interval \(I\) of length \(h>0\) and let \(\xi\) be an independent Poisson process of intensity \(\nu\) on \(I\times\mathbb R^d\). Write \(V_I(B)=V_t(B)\cap(I\times\mathbb R^d)\) and

\[
\mathcal W=M[e^{\beta\xi(V_I(B))-\nu\lambda h}],\qquad
M^{\mathrm{full}}(dB)=\mathcal W^{-1}e^{\beta\xi(V_I(B))-\nu\lambda h}M(dB).
\]

The expectation here and throughout this section is over the independent Poisson field, conditionally on \(M\).

**Lemma 2.** With \(a_\beta=\lambda-\beta\ge0\),

\[
-\mathbb E\log\mathcal W\le
\nu C_\beta e^{2\nu h a_\beta}
\int_I\int_{\mathbb R^d}
\mathbb E[M^{\mathrm{full}}(\chi_{s,x})^2]\,dx\,ds.
\tag{3}
\]

Integrability is automatic, in particular \(0\le-\mathbb E\log\mathcal W\le \nu h a_\beta\).

**Proof.** For a finite spatial ball \(K\), interpolate intensity \(u\nu\), \(0\le u\le1\), on \(A=I\times K\). Let \(\xi_u\) be the partial process, \(\ell_K(B)=|V_I(B)\cap A|\le h\), and define

\[
Y_u(B)=e^{\beta\xi_u(V_I(B)\cap A)-u\nu\lambda\ell_K(B)},\quad
\mathcal W_u=M[Y_u],\quad M_u(dB)=Y_u(B)M(dB)/\mathcal W_u.
\]

For \(p_u(s,x)=M_u(\chi_{s,x})\), adding one Poisson point at \((s,x)\in A\) changes \(\log \mathcal W_u\) by \(\log(1+\lambda p_u(s,x))\); differentiating the deterministic compensator gives
\(-\nu\lambda M_u(\ell_K)=-\nu\lambda\int_Ap_u\).
The finite-intensity Poisson derivative formula therefore yields

\[
-\frac{d}{du}\mathbb E\log \mathcal W_u
=\nu\int_A\mathbb E[\lambda p_u(s,x)-\log(1+\lambda p_u(s,x))]\,ds\,dx.
\tag{4}
\]

One may differentiate the convergent Poisson series for the total point count on \(A\), and then the compensator. The normalized log is bounded in absolute value by \(|\beta|\xi_u(A)+\nu|\lambda|h\), and its deterministic derivative by \(\nu|\lambda|h\). These bounds justify differentiation and integration even at the endpoints by one-sided limits.

For \(p\in[0,1]\) and \(\lambda=e^\beta-1>-1\) we have

\[
0\le \lambda p-\log(1+\lambda p)
=\lambda^2p^2\int_0^1\frac{v}{1+\lambda p v}\,dv\le C_\beta p^2.
\tag{5}
\]

The identity follows by integrating the derivative of \(x-\log(1+x)\). For \(\lambda>0\) the integral is at most \(1/2\); for \(\lambda<0\) it increases with \(p\), and at \(p=1\) the coefficient is \(\lambda-\log(1+\lambda)=\lambda-\beta\).

Next complete \(\xi_u\) to the full process on \(I\times\mathbb R^d\), with an independent missing Poisson process \(\zeta\) of intensity \(\nu(1-u)\) on \(A\) and \(\nu\) outside \(A\). Denote the missing intensity by the measure \(m\), and use normalized missing weight

\[
Y(B)=e^{\beta\zeta(V_I(B))-\lambda m(V_I(B))}.
\]

For every path, \(\mathbb E[Y(B)]=1\) and
\(\mathbb E[\log Y(B)]=-a_\beta m(V_I(B))\ge-a_\beta\nu h\), since \(m(V_I(B))\le\nu h\).
Gibbs normalization gives \(M^{\mathrm{full}}(dB)=Y(B)M_u(dB)/M_u[Y]\).
Fix a measurable path event \(E\) with \(p=M_u(E)>0\). Condition on the partial field, and let \(M_u^E\) be its restriction normalized to mass one. Then

\[
\begin{split}
\mathbb E\log M_u^E[Y]&\ge M_u^E[\mathbb E\log Y]\ge-a_\beta\nu h,\\
\mathbb E\log M_u[Y]&\le\log \mathbb E M_u[Y]=0.
\end{split}
\]

Both logs are integrable: the negative part is bounded by the path-law integral of \(|\log Y|\) by Jensen, with integrable Poisson first moment; the positive part is integrable since the weights have mean one. Applying Jensen to the exponential now gives

\[
\mathbb E[M^{\mathrm{full}}(E)^2\mid\xi_u]
=p^2\,\mathbb E\exp\{2(\log M_u^E[Y]-\log M_u[Y])\}
\ge e^{-2a_\beta\nu h}p^2.
\tag{6}
\]

When \(p=0\) the inequality is immediate. In particular (6) holds for \(\chi_{s,x}=1\).

Integrating (4), using (5) and (6), and extending the nonnegative integral outside \(A\) gives

\[
-\mathbb E\log \mathcal W_1
\le \nu C_\beta e^{2a_\beta\nu h}
\int_I\int_{\mathbb R^d}\mathbb E[M^{\mathrm{full}}(\chi_{s,x})^2]\,dx\,ds.
\tag{7}
\]

The full law here always has exactly the desired marginal intensity \(\nu\).

Finally take spatial balls \(K\uparrow\mathbb R^d\), coupling the partial processes at \(u=1\) by restriction of the full field. Then \(\mathcal W_1\to\mathcal W\) almost surely. Indeed the weights converge pathwise in the joint law; for \(\beta>0\) they are dominated by \(e^{\beta\xi(V_I(B))+\nu|\lambda|h}\), which is \(M\)-integrable almost surely by annealing, and for \(\beta<0\) by \(e^{\nu|\lambda|h}\). The limits are strictly positive since the full tube count is finite for almost every path in the joint law.

The logs converge also in expectation. Their positive parts are uniformly integrable, since \(\mathbb E\mathcal W_1=1\), so \(\mathbb P(\log^+\mathcal W_1>v)\le e^{-v}\). Jensen bounds the negative part by \(M[\nu|\lambda| h+|\beta|\xi(V_I)]\), whose second moment is uniformly bounded by Jensen and the Poisson second moment for each path. The same integrability holds for the full log. Passing to the limit in (7) proves (3). The separate bound follows directly by Jensen for the normalized full weight. \(\square\)

## 3. Brownian time deletion

For arbitrary horizon \(t=nh\) with integer \(n\ge2\), delete the environment in one of its \(n\) successive intervals \(I=[a,a+h]\), of length \(h>0\); deterministic boundaries have zero Poisson time measure. Set

\[
W_t^{\setminus I}
=P\left[e^{\beta\eta(V_t(B)\setminus(I\times\mathbb R^d))-\nu\lambda(t-h)}\right].
\]

**Lemma 3.** For every such \(I\),

\[
Q[\log W_t^{\setminus I}]\ge Q[\log W_{t-h}].
\tag{8}
\]

**Proof.** Let \(\Delta=B_{a+h}-B_a\). It is independent of the Brownian increments before \(a\) and after \(a+h\). Concatenate the path pieces outside \(I\):

\[
\widetilde B_v=
\begin{cases}
B_v,&0\le v\le a,\\
B_{v+h}-\Delta,&a<v\le t-h.
\end{cases}
\]

They join continuously at \(a\), and \(\widetilde B\) is an ordinary Brownian motion of length \(t-h\), independent of \(\Delta\), by independent increments. The deleted slab contributes no disorder term; the path in its interior need not be retained. Conditional on \(\Delta=e\), the integrand in \(W_t^{\setminus I}\) equals the ordinary length-\(t-h\) normalized partition function with environment \(\eta^e\) formed by retaining \(\eta\) before \(a\), and sending \((s,x)\) after \(a+h\) to \((s-h,x-e)\). For each fixed \(e\), the law of \(\eta^e\) is the original homogeneous Poisson law restricted to the shorter horizon: the two time regions are independent, and translation preserves intensity. No independence among \(\eta^e\) for distinct \(e\) is needed. The conditional decomposition is a path-law average, so, with \(\gamma_h\) the centered Gaussian law of \(\Delta\),

\[
W_t^{\setminus I}(\eta)=\int W_{t-h}(\eta^e)\,\gamma_h(de).
\]

Concavity of log followed by expectation proves (8). The logs are integrable by the same first-moment and Jensen bounds as in Lemma 2 with the tube volume \(t-h\). \(\square\)

Let \(g(t)=-Q[\log W_t]=tD_t\). Conditionally on the retained environment, the Gibbs probability law before restoring the slab is independent of the Poisson process in that slab. Its full normalized weight \(\mathcal W\) from Lemma 2 is exactly \(W_t/W_t^{\setminus I}\). The full restored law is \(\mu_t\). Combining (3) and (8) gives

\[
g(t)-g(t-h)\le
\nu C_\beta e^{2\nu h a_\beta}
\int_I\int_{\mathbb R^d}Q[\mu_t(\chi_{s,x})^2]\,dx\,ds.
\tag{9}
\]

The left side does not depend on \(I\). Averaging (9) over the \(n\) disjoint slabs yields the key finite-volume estimate

\[
g(nh)-g((n-1)h)
\le h\nu C_\beta e^{2\nu h a_\beta}r_{nh}.
\tag{10}
\]

For \(n=1\), (10) follows directly from Lemma 2 with a wholly deleted environment, and \(g(0)=0\).

This is the continuous counterpart of [2, Lemma 3.3 and (3.14)]. The conditional missing-intensity estimate (6) is the essential continuous step, avoiding any assumption of independence between full-path overlaps at different times.

## 4. Strict derivatives and resolution

The exact finite-volume Poisson integration-by-parts identity of [1, Lemma 5.1.2, (5.6)] is

\[
\partial_\beta D_t=
\frac{\nu e^\beta\lambda}{t}\int_0^t\int_{\mathbb R^d}
Q\left[\frac{\mu_t(\chi_{s,x})^2}
{1+\lambda\mu_t(\chi_{s,x})}\right]dx\,ds.
\tag{11}
\]

In particular its sign is the sign of \(\beta\), and its magnitude obeys

\[
\nu|\lambda|\min(1,e^\beta)r_t
\le |\partial_\beta D_t|
\le\nu|\lambda|\max(1,e^\beta)r_t.
\tag{12}
\]

These constants follow simply from \(1+\lambda p\in[\min(1,e^\beta),\max(1,e^\beta)]\). We use the exact original identity (11), not any unproved differentiability of the limiting free energy.

Fix \(\nu>0\) and a nonzero point \(\beta\) where \(p(\cdot,\nu)\) is differentiable. Its finite-volume derivatives converge to the limiting derivative as \(t\to\infty\), by convexity and the secant inequalities around \(\beta\) followed by pointwise convergence \(p_t\to p\). For fixed \(h>0\), sum (10) over \(1\le n\le N\) and divide by \(Nh\). By (12),

\[
D_{Nh}\le \frac{C_\beta e^{2\nu h a_\beta}}{|\lambda|\min(1,e^\beta)}
\frac{1}{N}\sum_{n=1}^N|\partial_\beta D_{nh}|.
\]

Taking \(N\to\infty\) and applying Cesàro convergence gives

\[
D\le \frac{C_\beta e^{2\nu h a_\beta}}{|\lambda|\min(1,e^\beta)}|\partial_\beta D|.
\]

As \(h>0\) is arbitrary, let \(h\downarrow0\). This yields \(D'(\beta)\ge k_\beta D\) for positive \(\beta\), and \(-D'(\beta)\ge k_\beta D\) for negative \(\beta\) at differentiability points.

For a positive \(\beta\) not necessarily differentiable, take differentiability points \(\beta_j\downarrow\beta\). A finite convex function has continuous values and its right derivative at a point equals the limit of derivatives at differentiability points approaching from above. Thus \(D'(\beta_j)\to D'_+(\beta)\). Continuity of \(D\) and \(k_\beta\) proves the positive-temperature assertion of (1). Analogously take \(\beta_j\uparrow\beta\) at negative \(\beta\), to prove the left-derivative assertion there.

Conversely, if \(D=0\), the convex function \(p\) touches its smooth upper bound \(\nu\lambda\). Indeed the two one-sided derivatives of \(p\) satisfy

\[
\nu e^\beta\le p'_-(\beta)\le p'_+(\beta)\le \nu e^\beta
\]

by the respective secant inequalities with that upper bound. Hence \(p\) is differentiable with \(p'=\nu e^\beta\) and both derivatives of \(D\) vanish. At \(\beta=0\) the gap is zero. This proves the exact equality of sets, with strictness in the positive-temperature inequality and in the negative-temperature inequality of [1, (3.20)], respectively. It is the full Conjecture 3.3.2, not just a statement away from exceptional temperatures.

For completeness the same secant inequalities at general \(\beta\) give

\[
p'_-(\beta)\le\liminf_{t\to\infty}p_t'(\beta)
\le\limsup_{t\to\infty}p_t'(\beta)\le p'_+(\beta).
\]

For \(\beta>0\), this implies \(\liminf_t|\partial_\beta D_t|\ge D'_+(\beta)\). For \(\beta<0\), it implies \(\liminf_t|\partial_\beta D_t|\ge-D'_-(\beta)\). Combine with the upper bound in (12) and (1) to establish (2). If the gap is zero, finite-volume derivatives converge to zero by the touching argument; the lower bound in (12) yields \(r_t\to0\). At \(\beta=0\), the Gibbs law is Brownian itself; the probability of two independent Brownian paths being within distance twice the ball radius tends to zero at large times. Bounding the tube intersection by this event and taking time averages gives \(r_t\to0\).

This completes the proof. \(\square\)

## 5. Relation to prior work

Comets and Yoshida's original 2013 paper [1] establishes localization conditional on strictness of the derivative inequality (3.20), and Conjecture 3.3.2 asks whether that strictness holds throughout the free-energy-localized region. Their paper already provides the Poisson integration-by-parts identity (5.6), the comparison with favorite-path overlap in Theorem 3.3.1, and the necessary limit and convexity results. We use those established ingredients directly.

Li, Sun, Wei and Zhang's December 29, 2026 preprint [2] proves strict free-energy derivative gap for discrete polymers with general disorder, and specifically identifies the Brownian Poissonian analogue as [1, Conjecture 3.3.2] in its §1.3. Their discrete Lemma 3.3 removes one time layer and compares the deleted partition function with a shorter horizon. We adapt that idea, not claim it as new. The bridge is the continuous, sign-uniform Lemmas 2 and 3: an intensity derivative of a normalized restricted path weight and its conditional extension to the entire missing Poisson field. An arbitrarily short deleted slab gives the explicit constants in (1).

The theorem does not prove differentiability of the limiting quenched free energy in the localized region. It follows through the actual one-sided formulation of the Poissonian conjecture. Nor is it an assertion about strong disorder defined via the martingale limit rather than gap of free energies, almost-sure full-path bulk overlap, continuum scaling limits, or existence of a single favorite path with a quenched high-probability mass bound.

## References

[1] F. Comets and N. Yoshida, *Localization transition for polymers in Poissonian medium*, Communications in Mathematical Physics **323** (2013), 417–447. arXiv:1206.1231, https://arxiv.org/abs/1206.1231. In particular Theorem 2.2.1, equations (3.18), (3.20), Conjecture 3.3.2, Proposition 5.1.1 and Lemma 5.1.2.

[2] Z. Li, R. Sun, R. Wei and H. Zhang, *Full-path overlap for directed polymers in strong disorder*, arXiv:2612.47175v1 (December 29, 2026), https://arxiv.org/abs/2612.47175. In particular §1.3, Proposition 3.1, Lemma 3.3 and §3.2.

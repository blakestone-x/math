---
title: "Full macroscopic-interval localization for Brownian polymers in a Poissonian medium"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

For a Brownian directed polymer in a space-time Poisson environment in arbitrary dimension, and at every positive or negative temperature parameter in the strict free-energy-gap phase, the conditional overlap of a sampled path with an independent replica is bounded away from zero in the joint environment–path probability, simultaneously on all macroscopic time intervals. More precisely its lower-tail probability on any such interval admits a uniform limiting polynomial bound. Consequently the mean replica overlap in a typical environment is bounded away from zero on every macroscopic interval simultaneously. Furthermore a deterministic finite number of continuous favorite paths captures almost all Gibbs mass in each typical environment, with the same favorite path having significant overlap with the sampled path on every macroscopic interval. The proof builds on the companion resolution of Comets–Yoshida Conjecture 3.3.2 (strict free-energy derivative gap) and adapts the discrete localization approach of Li, Sun, Wei and Zhang (2026). In the continuous setting a weighted Palm formula and a spatial mesh with tube-radius perturbation replace the discrete sitewise tilting and finite reachable set.

## 1. Setup and main theorem

Use the unit-volume tube model of Comets–Yoshida [1], with Brownian motion \(B\) in \(\mathbb R^d\) starting at zero, homogeneous Poisson process \(\eta\) of intensity \(\nu>0\), and inverse temperature \(\beta\in\mathbb R\). Denote the Brownian law by \(P\), the environment law by \(Q\), the unit-volume ball centered at \(x\) by \(U(x)\), and write

\[
V_I(B)=\{(s,x):s\in I,\ B_s\in U(x)\},\quad
Z_t=P[e^{\beta\eta(V_{[0,t]}(B))}],\quad
\mu_t(dB)=Z_t^{-1}e^{\beta\eta(V_{[0,t]}(B))}P(dB).
\]

Endpoints of intervals have no effect on Lebesgue overlaps. In energy statements deterministic endpoints have no effect almost surely. Let \(\lambda=e^\beta-1\) and \(p(\beta,\nu)=\lim_{t\to\infty}t^{-1}Q[\log Z_t]\) be the quenched free energy. The limit also holds almost surely and in \(L^2(Q)\), by [1, Theorem 2.2.1]. For fixed \(\nu\) put

\[
D(\beta)=\nu\lambda-p(\beta,\nu).
\]

We assume \(D(\beta)>0\), which in particular entails \(\beta\ne0\). Our companion [2] resolves [1, Conjecture 3.3.2] and proves the strictly positive derivative gap with the relevant one-sided derivative:

\[
\begin{cases}
G=\nu e^\beta-p'_+(\beta,\nu)>0,&\beta>0,\\
G=p'_-(\beta,\nu)-\nu e^\beta>0,&\beta<0.
\end{cases}
\tag{1}
\]

In fact this is all we need from the companion. We emphasize that the theorem also applies at nondifferentiability points, and the phase referred to here is the strict free-energy-gap phase.

For an interval \(I\subset[0,t]\) of positive length \(|I|\), define

\[
R_I(B,\widetilde B)=\frac{|V_I(B)\cap V_I(\widetilde B)|}{|I|},\quad
q_I(B)=\int R_I(B,\widetilde B)\mu_t(d\widetilde B),\quad
\bar q_I=\mu_t[q_I(B)].
\]

These lie in \([0,1]\), and

\[
q_I(B)=|I|^{-1}\int_{I}\int_{\mathbb R^d}
\chi_{s,x}(B)\mu_t(\chi_{s,x})\,dx\,ds,\qquad
\chi_{s,x}(B)=1_{\{B_s\in U(x)\}}.
\]

**Theorem 1.** For each fixed \(d,\nu,\beta\) satisfying (1), there are constants \(a\in(0,1)\) and \(C<\infty\), independent of \(\rho,\delta\in(0,1]\), such that

\[
\limsup_{t\to\infty}\ \sup_{\substack{I\subset[0,t]\\ |I|\ge\rho t}}
Q[\mu_t(q_I\le\delta)]\le C\delta^a.
\tag{2}
\]

The supremum is over deterministic intervals. For every fixed \(\rho>0\),

\[
\lim_{\delta\downarrow0}\limsup_{t\to\infty}
Q\mu_t\left(\inf_{\substack{I\subset[0,t]\\ |I|\ge\rho t}}q_I(B)\le\delta\right)=0,
\tag{3}
\]

where \(Q\mu_t\) denotes the joint law, and

\[
\lim_{\delta\downarrow0}\limsup_{t\to\infty}
Q\left(\inf_{\substack{I\subset[0,t]\\ |I|\ge\rho t}}\bar q_I\le\delta\right)=0.
\tag{4}
\]

Finally for every \(\rho,\varepsilon\in(0,1)\) there are deterministic \(J\in\mathbb N\), \(b>0\), and \(t_0<\infty\), such that for every \(t\ge t_0\), with environment probability at least \(1-\varepsilon\), there exist \(J\) continuous paths \(B^1,\ldots,B^J\) on \([0,t]\), starting from zero, for which

\[
\mu_t\left(\bigcup_{j=1}^J
\bigcap_{\substack{I\subset[0,t]\\ |I|\ge\rho t}}
\{B:R_I(B,B^j)\ge b\}\right)\ge1-\varepsilon.
\tag{5}
\]

The paths may depend on the environment and on the horizon, and the same path \(B^j\) is used for all intervals for each covered \(B\). This is the continuous Poisson analogue, in the free-energy-gap phase for both signs, of the discrete localization conclusions in [3, Theorems 1.2 and 1.3]. The favorite paths in (5) need not be samples from the Gibbs law; the construction splices fragments of sampled paths.

## 2. Free-energy upper bound for a piecewise perturbation

We first show the continuous counterpart of the upper estimate of [3, Lemma 4.1]. For \(u\in\mathbb R\) fixed, let

\[
Z_{t,I}^{(u)}=
P[e^{\beta\eta(V_{[0,t]})+u\eta(V_I)}].
\]

For every fixed \(\rho>0\),

\[
\sup_{\substack{I\subset[0,t]\\|I|\ge\rho t}}
\frac1tQ\!\left[
\left(\log Z_{t,I}^{(u)}
-(t-|I|)p(\beta,\nu)-|I|p(\beta+u,\nu)\right)_+
\right]\longrightarrow0.
\tag{6}
\]

In fact the same statement holds uniformly even over all intervals, with \(1/t\) normalization. We provide the details to handle the unbounded Brownian state space.

For notation let \(r_0>0\) be the radius of the unit-volume ball. Let \(Z^{\theta,r}_{s,\ell}(x)\) be the Brownian partition function starting at \(x\) at time \(s\), for length \(\ell\), temperature \(\theta\), with the path tube of radius \(r>0\) (not necessarily unit volume). Its expectation of the log depends only on \(\ell,\theta,r,\nu\). Brownian scaling, followed by the homogeneous Poisson change of variables, gives

\[
p_r(\theta,\nu)=c_r^{-2}p(\theta,\nu c_r^{d+2}),
\qquad c_r=r/r_0,
\tag{7}
\]

where \(p_r\) is the limiting pressure for this radius. In particular \(p_{r_0}=p\).

The function \(p(\theta,\nu)\) is locally Lipschitz in \(\nu>0\), uniformly for a fixed \(\theta\). For example, couple two intensities \(\nu_1<\nu_2\) by adding an independent process on the full tube horizon. Conditional on the initial Gibbs measure \(M\), its normalized new partition \(M[Y]\), with \(Y=e^{\theta\xi(V)-(\nu_2-\nu_1)(e^\theta-1)\ell}\), satisfies
\[
-(\nu_2-\nu_1)(e^\theta-1-\theta)\ell
\le \mathbb E\log M[Y]\le0
\]
by the same Jensen argument as in [2, Lemma 2] (or directly by annealing and averaging the log of individual weights). Hence the difference of expected unnormalized log partitions, divided by \(\ell\), belongs to the interval with endpoints
\((\nu_2-\nu_1)\theta\) and \((\nu_2-\nu_1)(e^\theta-1)\).
Taking \(\ell\to\infty\) proves Lipschitz continuity. By (7) the radius-dependent pressure is therefore continuous in \(r>0\).

We also use the known homogeneous concentration estimate [4, Theorem 6.3.1(ii), Eq. (6.3.11)]:
for fixed temperature, intensity and radius there is a constant \(C_0<\infty\) such that

\[
Q\left(\left|\log Z^{\theta,r}_{s,\ell}(x)-
Q\log Z^{\theta,r}_{s,\ell}(x)\right|>v\right)
\le 2\exp\{-c_0\min(v,v^2/\ell)\},\qquad \ell>0,\ v>0,
\tag{8}
\]

where \(c_0>0\) is allowed to depend on the parameters. This is the direct Poisson concentration result for the original model; (7)'s finite-volume Brownian/Poisson rescaling transfers it to every fixed positive radius, and spacetime translation transfers it to every \(s,x\). If \(\theta=0\) the centered log is zero and the bound is trivial. At \(\ell=0\), likewise set the log to zero. The mean satisfies

\[
Q[\log Z^{\theta,r}_{s,\ell}(x)]\le \ell p_r(\theta,\nu)
\tag{9}
\]

by superadditivity in time and existence of the pressure (see [4, proof of Theorem 2.3.1], or concatenate Brownian paths, condition on the first Gibbs measure, apply Jensen to the later partition, and use the independent time increment and translation invariance).

Fix \(h\in(0,r_0/2)\) and take a deterministic mesh \(\mathcal G_t\) of \(O_h((1+t)^{2d})\) points covering \(\{|x|\le t^2\}\) at covering radius \(h\). For \(\theta>0\) put \(r_\theta=r_0+h\), and for \(\theta<0\) put \(r_\theta=r_0-h\); for zero temperature choose either. For any \(|x|\le t^2\), choose a mesh point \(y\) within \(h\). Couple Brownian paths by translation by \(y-x\). The original tube from \(x\) is contained in the enlarged tube from \(y\) when \(\theta>0\); the shrunk tube from \(y\) is contained in the original tube from \(x\) when \(\theta<0\). In both cases

\[
Z^{\theta,r_0}_{s,\ell}(x)
\le Z^{\theta,r_\theta}_{s,\ell}(y).
\tag{10}
\]

For the finite mesh, by (8), (9) and the union bound,

\[
Q\!\left[\left(\max_{y\in\mathcal G_t}
\log Z^{\theta,r_\theta}_{s,\ell}(y)-\ell p_{r_\theta}(\theta,\nu)\right)_+\right]
=O_h(\sqrt{t\log(2+t)}+\log(2+t)),
\tag{11}
\]

uniformly for \(0\le\ell\le t\) and \(s\ge0\). Indeed for positive \(v\) the probability of this nonnegative random variable exceeding \(v\) is bounded by the minimum of 1 and
\(2|\mathcal G_t|\exp[-c_0\min(v,v^2/t)]\). Integrate this bound by splitting at a sufficiently large multiple of \(\sqrt{t\log(2+t)}+\log(2+t)\), using the exponential and Gaussian tails beyond this threshold. This requires no independence across mesh starts.

For a deterministic interval \(I=[a,b]\subset[0,t]\), split time into at most three segments with lengths \(\ell_j\), temperatures \(\theta_j\in\{\beta,\beta+u\}\), starting times \(s_j\). Write \(Z_{\mathrm{good}}\) for the portion of \(Z_{t,I}^{(u)}\) integrated over the event \(\sup_{s\le t}|B_s|\le t^2\), and \(Z_{\mathrm{bad}}\) for the complementary portion. The Brownian Markov property at the splitting times and removal of the subsequent path restriction yield

\[
Z_{\mathrm{good}}
\le \prod_j \max_{y\in\mathcal G_t}
Z^{\theta_j,r_{\theta_j}}_{s_j,\ell_j}(y),
\tag{12}
\]

since on the restricted paths each starting position is in the covered ball and each future segment integral is bounded by (10). This can be iterated backwards from the last segment, retaining restrictions at earlier times until their integrations. A zero-length segment contributes 1.

By the Brownian Gaussian maximal bound, annealing the bad contribution gives

\[
Q[Z_{\mathrm{bad}}]
=P(\sup_{s\le t}|B_s|>t^2)
\exp\{\nu\sum_j\ell_j(e^{\theta_j}-1)\}
\le C e^{-c t^3+C't}.
\tag{13}
\]

The constants may depend on the fixed temperatures and dimension but not on the splitting times. The factorization in this display is exact: every path intersects a unit-volume tube in each time slice, even when restricted to the bad path event.

Let \(L=\sum_j\ell_j p(\theta_j,\nu)\), which has absolute value at most a fixed constant times \(t\). For positive numbers \(z_1,z_2\), \(\log(z_1+z_2)\le \log 2+\max(\log z_1,\log z_2)\), with the usual convention for a zero summand. Also \((\log z_2-L)_+\le e^{-L}z_2\). Thus (11)–(13) imply

\[
\limsup_{t\to\infty}\sup_I
\frac1tQ[(\log Z_{t,I}^{(u)}-L)_+]
\le \max_{\theta=\beta,\beta+u}|p_{r_\theta}(\theta,\nu)-p(\theta,\nu)|.
\]

Letting \(h\downarrow0\) and using pressure continuity proves (6) and its stated uniform stronger version.

## 3. Typical energy on macroscopic intervals

Write \(s_\beta=\operatorname{sgn}(\beta)\in\{1,-1\}\) and \(m=\nu e^\beta>0\). With \(H_I(B)=|I|^{-1}\eta(V_I(B))\) and \(G>0\) from (1), we claim that for every fixed \(\rho>0\),

\[
\epsilon_t:=\sup_{|I|\ge\rho t}
Q\mu_t[(s_\beta(H_I-m)+G/2)_+]\longrightarrow0.
\tag{14}
\]

Choose \(v>0\) so small that
\[
\frac{p(\beta+s_\beta v,\nu)-p(\beta,\nu)}{v}
<s_\beta m-3G/4.
\tag{15}
\]
This is possible by the exact one-sided derivative in (1), since the outward difference quotient has limit \(s_\beta m-G\).

Using \(\mu_t[e^{s_\beta v|I|H_I}]=Z_{t,I}^{(s_\beta v)}/Z_t\), the inequality \(x_+\le\log(1+e^x)\), Jensen's inequality for the concave log and \(\log(1+e^x)\le\log 2+x_+\) give

\[
\mu_t[(s_\beta(H_I-m)+G/2)_+]\le
\frac{\log 2}{v|I|}
+\left(\frac{\log Z_{t,I}^{(s_\beta v)}-\log Z_t}{v|I|}
-s_\beta m+G/2\right)_+.
\]

By (6), \(|I|\ge\rho t\), and \(t^{-1}\log Z_t\to p(\beta,\nu)\) in \(L^1(Q)\), the expectation of the last positive part tends to zero uniformly over these intervals, since its deterministic reference from (15) is strictly negative. This proves (14).

## 4. Weighted Palm comparison and polynomial lower tail

Let \(a\in(0,1)\) be chosen below and \(\delta\in(0,1]\). Fix a deterministic positive-length interval \(I\), and set

\[
w(B)=(q_I(B)+\delta)^{-a}.
\]

For both signs of \(\beta\), this bounded weight suppresses large overlaps relative to small ones. Write \(\mathbb E_* = Q\mu_t\) for joint expectation. We show, with a finite constant \(C_\beta^*>0\) depending only on the temperature and intensity, that

\[
\begin{cases}
\mathbb E_*[w H_I]\ge m\mathbb E_*w-C_\beta^*(a\mathbb E_*w+1),
&\beta>0,\\
\mathbb E_*[w H_I]\le m\mathbb E_*w+C_\beta^*(a\mathbb E_*w+1),
&\beta<0.
\end{cases}
\tag{16}
\]

To see this, express the path expectation explicitly relative to \(P\), and apply the Poisson Mecke formula [1, Proposition 5.1.1] to the count of points \((s,x)\in V_I(B)\). At fixed \((s,x)\), denote \(p_*=\mu_t(\chi_{s,x})\). Adding that point changes the Gibbs path density relative to its value before insertion by

\[
\frac{1+\lambda\chi_{s,x}(B)}{1+\lambda p_*}.
\]

On the counted event \(\chi_{s,x}(B)=1\) the numerator is \(e^\beta\). The new value of \(q_I(B)+\delta\) is

\[
\frac{\mu_t[(R_I(B,\widetilde B)+\delta)(1+\lambda\chi_{s,x}(\widetilde B))]}
{1+\lambda p_*}
=(q_I(B)+\delta)\frac{1+\lambda c_*}{1+\lambda p_*},
\]

where

\[
c_*=
\frac{\mu_t[(R_I(B,\widetilde B)+\delta)\chi_{s,x}(\widetilde B)]}
{q_I(B)+\delta}\in[0,1].
\]

The complete ratio of the weighted Gibbs density after to before insertion on the counted event is therefore

\[
e^\beta T(p_*,c_*),\qquad
T(p,c)=(1+\lambda p)^{a-1}(1+\lambda c)^{-a}.
\tag{17}
\]

This calculation uses the full path densities, so it does not require atoms of Brownian path law. Mecke and Tonelli give the exact identity

\[
\mathbb E_*[w H_I]
=\frac{\nu e^\beta}{|I|}
\int_I\int_{\mathbb R^d}\mathbb E_*[w\chi_{s,x}(B)T(p_*,c_*)]\,dx\,ds.
\tag{18}
\]

All terms are finite: \(w\le\delta^{-a}\), \(T\) is bounded by a temperature-dependent constant independently of \(a\in[0,1]\), and every tube has section volume one. This also justifies the Palm formula directly for nonnegative measurable integrands followed by Fubini.

For \(\beta>0\), \(0<T\le1\); for \(\beta<0\), \(T\ge1\). Indeed both powers in (17) are nonpositive and the bases are correspondingly at least or at most one. Uniformly for \(a\in[0,1]\) and \(p,c\in[0,1]\),
\[
|\log T(p,c)|\le C_\beta(p+a),\qquad
|T(p,c)-1|\le C'_\beta(p+a),
\]
by the elementary bounded derivative of \(\log(1+\lambda x)\) on \([0,1]\) and the uniform bound on \(|\log T|\). From (18), the constant part contributes \(m\mathbb E_* w\), the \(a\) part at most \(mC'_\beta a\mathbb E_*w\), and the \(p_*\) part at most \(mC'_\beta\mathbb E_*[w q_I(B)]\le mC'_\beta\). The last inequality is \(q(q+\delta)^{-a}\le q^{1-a}\le1\), also valid at zero. This proves (16).

Unifying signs in (16) gives
\[
s_\beta \mathbb E_*[w(H_I-m)]\ge-C_\beta^*(a\mathbb E_* w+1).
\tag{19}
\]
On the other hand, (14) implies for every \(|I|\ge\rho t\)
\[
s_\beta\mathbb E_*[w(H_I-m)]
\le -\frac G2\mathbb E_*w+\delta^{-a}\epsilon_t.
\tag{20}
\]
Choose a fixed \(a\in(0,1)\) with \(C_\beta^*a\le G/4\). Combining (19),(20) yields
\[
\frac G4\mathbb E_*w\le C_\beta^*+\delta^{-a}\epsilon_t.
\]
For each fixed \(\delta>0,\rho>0\), take the uniform limsup over the indicated intervals, then \(t\to\infty\). On \(\{q_I\le\delta\}\) one has \(w\ge(2\delta)^{-a}\). Consequently
\[
\limsup_{t\to\infty}\sup_{|I|\ge\rho t}\mathbb E_*1_{\{q_I\le\delta\}}
\le \frac{4C_\beta^*2^a}{G}\delta^a.
\]
This proves (2). The constants depend on \(\beta,\nu\) and the derivative gap, not on \(\rho,\delta\).

## 5. Simultaneous intervals and favorite paths

Fix \(\rho\in(0,1]\) and an integer \(L\ge4/\rho\). Partition \([0,t]\) into \(L\) equal blocks \(I_j\) of length \(t/L\). Every interval of length at least \(\rho t\) contains at least one full block (because its length is at least four block lengths). For any \(B\), nonnegativity of the overlap integrand implies for such an interval \(I\) containing \(I_j\),
\[
q_I(B)\ge \frac{|I_j|}{|I|}q_{I_j}(B)\ge L^{-1}q_{I_j}(B).
\]
Use (2) with \(\rho_0=1/L\), the union bound on these finitely many blocks, and then \(\delta\downarrow0\), to obtain (3). These infima over intervals are measurable: overlaps are integrals of a bounded measurable nonnegative function, hence continuously depend on both endpoints on the compact set of intervals of length at least \(\rho t\). The analogous fact holds for all replica overlaps used below; it also allows reduction to a countable dense set of intervals.

For the quenched mean overlap, the same block lower comparison holds for \(\bar q_I\). If \(\bar q_{I_j}\le \delta\), Markov's inequality under \(\mu_t\) implies \(\mu_t(q_{I_j}\le2\delta)\ge1/2\), whence
\[
Q(\bar q_{I_j}\le\delta)\le2Q[\mu_t(q_{I_j}\le2\delta)].
\]
Apply (2), again to the finite partition, to obtain (4).

Finally fix \(\rho,\varepsilon\in(0,1)\). We use the finite sampling and splicing argument of [3, §5], following [5,6]. Choose the same integer \(L\ge4/\rho\), and let \(J_0\) be the number of independent candidate paths \(\widetilde B^1,\ldots,\widetilde B^{J_0}\), sampled from \(\mu_t\) conditional on the environment. If \(q_{I_j}(B)>2c\) for a sampled target path \(B\) and a number \(c\in(0,1/2)\), the conditional probability that a candidate has overlap at least \(c\) on \(I_j\) is at least \(c\). This follows directly from the bound by one on the overlap variable and its mean \(q_{I_j}(B)\). Therefore

\[
Q\mu_t^{\otimes(J_0+1)}
\left(\exists j\le L:\ \max_{i\le J_0}R_{I_j}(B,\widetilde B^i)<c\right)
\le \sum_{j=1}^L Q[\mu_t(q_{I_j}\le2c)]+Le^{-cJ_0}.
\tag{21}
\]

Choose first \(c>0\) small enough by (2), then \(J_0\) large enough, and finally \(t_0\) so that for all \(t\ge t_0\) the right hand side in (21) is less than \(\varepsilon^2/2\). Let \(A(\eta)\) be the conditional mean, over candidate samples, of the target-path bad mass. Equation (21) states \(Q[A]<\varepsilon^2/2\). Markov therefore gives \(Q(A\ge\varepsilon/2)<\varepsilon\). On its complement there is a candidate realization with bad mass at most \(\varepsilon\), since its conditional mean is strictly smaller than \(\varepsilon/2\). Only existence is needed; this successful environment event is measurable through the conditional mean.

For each of the \(J_0^L\) lists of one candidate per block, form a continuous path that agrees exactly with the listed candidate on the central core of its block, deleting a margin of length \(c t/(4L)\) from each end of the block. Between adjacent cores connect endpoints by straight line segments, and connect the origin to the first core by a straight line segment; after the last core use a constant terminal piece. These are continuous paths starting at zero. No restriction on their speed is asserted or required. For the event in which each target block has a selected candidate with \(R_{I_j}\ge c\), choose that candidate on each block. The loss of overlap due to removing the two margins is at most \(c/2\) after dividing by block length, as the overlap integrand is bounded by 1. Thus the resulting single spliced path has block overlap at least \(c/2\) with the target on every block. On every interval of length \(\rho t\) or more it has overlap at least \(c/(2L)\) by the block inclusion argument. This proves (5) with \(J=J_0^L\) and \(b=c/(2L)\), and clearly is valid for a continuous target sample.

This completes the proof of Theorem 1. \(\square\)

## 6. Scope and antecedents

The original Comets–Yoshida paper [1] proves path localization for mean overlap conditional on a strict free-energy derivative gap and complete localization in certain limits. Our companion [2] establishes the exact one-sided strict inequality conjecture at every point of the free-energy-gap phase. The present result goes beyond its mean overlap bound.

The discrete source [3] establishes the analogous probability lower-tail and favorite-path statements for discrete polymers. We explicitly adopt its negative-power conditional-overlap weighting and fixed-block finite sampling/splicing, rather than claiming those mechanisms as new. Its finite-reachable-set upper bound for a locally perturbed free energy is replaced here by an unbounded-space Brownian truncation, concentration, and fixed-mesh radius inclusion. Its conditional single-site tilted energy comparison is replaced here by the exact weighted Poisson Palm identity (17)–(18). The sign-reversed formulas encompass repulsive Poisson environments as well. The homogeneous concentration theorem and existence of the free energy are classical results used directly, as cited.

We do not assert that martingale strong disorder already implies the strict free-energy gap for every Poisson model, nor that an independently sampled pair has positive overlap with probability tending to one, nor that the conditional overlap converges to a deterministic positive limit. The statement is the precise conditional lower tail and finite continuous favorite-path covering.

## References

[1] F. Comets and N. Yoshida, *Localization transition for polymers in Poissonian medium*, Communications in Mathematical Physics **323** (2013), 417–447. https://arxiv.org/abs/1206.1231.

[2] B. Stone, *Strict free-energy derivative gap for Brownian polymers in a Poissonian medium: Comets–Yoshida Conjecture 3.3.2*, January 1, 2027. Companion manuscript.

[3] Z. Li, R. Sun, R. Wei, H. Zhang, *Full-path overlap for directed polymers in strong disorder*, arXiv:2612.47175v1, December 29, 2026. https://arxiv.org/abs/2612.47175. Specifically Theorems 1.2–1.3, Lemmas 4.1–4.2, Proposition 4.3 and §§4.4,5.

[4] F. Comets and C. Cosco, *Brownian Polymers in Poissonian Environment: a survey*, arXiv:1805.10899. https://arxiv.org/abs/1805.10899. In particular Theorem 6.3.1(ii), equation (6.3.11), and the proof of Theorem 2.3.1.

[5] E. Bates and S. Chatterjee, *Localization in Gaussian disordered systems at low temperature*, Annals of Probability **48** (2020), 2755–2806. https://arxiv.org/abs/1906.05502. Specifically §6.1, proof of Proposition 6.1, as used in [3, §5].

[6] E. Bates, *Full-path localization of directed polymers*, Electronic Journal of Probability **26** (2021), article 74, DOI:10.1214/21-EJP641. https://doi.org/10.1214/21-EJP641. In particular the splicing construction in §3.

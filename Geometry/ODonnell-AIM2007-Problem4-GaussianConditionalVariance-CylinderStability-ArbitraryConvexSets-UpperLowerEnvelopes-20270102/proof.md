# O'Donnell's 2007 AIM Gaussian-cylinder problem: exact rigidity and dimension-free stability for arbitrary convex sets

January 2, 2027.

## 1. The literal question and precise metric

Ryan O'Donnell's Problem 4 in the problem list compiled by Navin Goyal for the American Institute of Mathematics workshop *Algorithmic Convex Geometry*, November 5–9, 2007, San Jose, asks the following. For a Gaussian random vector conditioned to lie in a convex set \(K\), does full directional variance imply that \(K\) is a cylinder in that direction, and does variance \(1-\varepsilon\) imply small symmetric difference from a cylinder? See the actual problem list, p. 1, https://aimath.org/WWN/convexgeometry/convexgeometry.pdf#page=1 and the dated workshop page https://aimath.org/pastworkshops/convexgeometry.html. No central symmetry is assumed in the problem. Standard Gaussian probability is the natural metric for the stability assertion; the distinction from relative symmetric-difference error matters and is treated in §6.

**Theorem 1.** Let \(K\subseteq\mathbb R^n\) be an arbitrary convex set with positive standard Gaussian probability \(p=\gamma_n(K)\), let \(v\in S^{n-1}\), and let \(X\) be a standard Gaussian vector conditioned on \(K\). Then
\[
\operatorname{Var}\langle X,v\rangle\le1.
\tag{1}
\]
Equality implies that \(K\) is a cylinder in direction \(v\) modulo Gaussian-null sets. For closed \(K\) the conclusion is exact, as a set:
\[
K=(K\cap v^\perp)+\mathbb R v.
\tag{2}
\]

There are universal \(C>0,\varepsilon_0>0\) such that whenever \(0<\varepsilon\le\varepsilon_0\) and
\[
\operatorname{Var}\langle X,v\rangle\ge1-\varepsilon,
\]
a convex cylinder \(L=B+\mathbb R v\) (possibly empty, not necessarily symmetric) satisfies
\[
\boxed{\quad
\gamma_n(K\triangle L)\le
C\frac{1+\log\log(1/\varepsilon)}{\sqrt{\log(1/\varepsilon)}}.
\quad}
\tag{3}
\]
The dimension, the conditioning probability, and the location and regularity of \(K\) are unrestricted. More precisely, put \(R=\frac14\sqrt{\log(1/\varepsilon)}\). For all sufficiently small \(\varepsilon\), if \(p\ge1/R\), the central-slice cylinder \(L=(K\cap v^\perp)+\mathbb R v\) can be used and has error
\[
\gamma_n(K\triangle L)\le
C\frac{\log(2/p)}{R}+2\overline\Phi(R/2).
\tag{4}
\]
For arbitrary nonclosed convex \(K\) use the closure as representative when naming its central slice, with the same conclusion modulo null sets. In particular for any fixed positive lower bound on conditioning probability, the rate is \(O(1/\sqrt{\log(1/\varepsilon)})\).

The robust result uses a two-envelope extension of the argument resolving De–Nadimpalli–Servedio's *Convex Influences*, Conjecture 2, in our separate manuscript [DNS-C]. The symmetric question has a direct scalar layer-cake proof; here the marginal is not necessarily even and conditional variance rather than a centered Hermite coefficient is given. We use the classical one-dimensional Caffarelli contraction theorem to bridge that difference. The basic variance bound and Wasserstein splitting mechanism are not new claims.

## 2. Scalar conditional Gaussian and one-dimensional contraction

Rotate so \(v\) is the last unit coordinate. Write points as \((y,t)\), \(y\in\mathbb R^{n-1}\), and write \(\gamma_0\) for the unit point measure if \(n=1\). We can assume \(K\) is closed: its positive Gaussian probability implies nonempty interior, and closure changes it only on its Gaussian-null convex boundary. For the exact set conclusion closure is already part of the hypothesis.

Define
\[
K_t=\{y:(y,t)\in K\},\qquad g(t)=\gamma_{n-1}(K_t),\qquad
p=\int_{\mathbb R}g(t)\phi(t)\,dt,
\tag{5}
\]
where \(\phi\) is the standard one-dimensional Gaussian density. The function \(0\le g\le1\) is log-concave by the ordinary Prékopa marginal theorem. The conditional law \(\mu\) of \(\langle X,v\rangle\) has density
\[
\frac{d\mu}{dt}(t)=\frac{g(t)}{p}\phi(t),\qquad
0\le d\mu/d\gamma_1\le1/p.
\tag{6}
\]
In particular \(\mu\) is 1-strongly log-concave, allowing its log-density minus the Gaussian log-density to take value \(-\infty\) outside its convex support.

The one-dimensional case of Caffarelli's contraction theorem states that the increasing transport map \(S\) taking a standard Gaussian to a measure of density \(e^{-V}\) relative to standard Gaussian, for extended-real convex \(V\) and a probability density, is 1-Lipschitz. We use this standard theorem as such, including its usual convex-support case (alternatively approximate the convex potential by smooth finite convex potentials and pass to the monotone quantile limit). See [C] and [DF]. It applies here with \(V=-\log g+\log p\). In particular \(S\) is absolutely continuous on compact intervals and \(0\le S'\le1\) almost everywhere.

Let \(G\sim\gamma_1\), \(m=\mathbb E S(G)\), and \(\sigma^2=\operatorname{Var} S(G)\). The sharp Gaussian Poincaré inequality and Gaussian integration by parts yield
\[
\sigma^2\le \mathbb E(S'(G))^2\le\mathbb E S'(G)\le1,
\qquad
\operatorname{Cov}(S(G),G)=\mathbb E S'(G).
\tag{7}
\]
Thus (1) follows, and the actual coupling \(S(G),G+m\) satisfies
\[
\begin{aligned}
\mathbb E|S(G)-(G+m)|^2
&=\sigma^2+1-2\,\mathbb E S'(G)\\
&\le 1-\sigma^2\le\varepsilon.
\end{aligned}
\tag{8}
\]
This elementary Wasserstein estimate is in the direction of the earlier strong-log-concavity splitting theory; the new set-theoretic conclusion will come from upper/lower fiber projections. Lipschitz growth of \(S\) guarantees the integration by parts and finiteness of all displayed moments.

In particular for any 1-Lipschitz scalar test function \(F\), with \(N_m\) denoting the \(N(m,1)\) probability,
\[
\left|\int F\,d\mu-\int F\,dN_m\right|\le\sqrt\varepsilon.
\tag{9}
\]
Also if \(\sigma^2=1\), (8) is zero, so \(\mu=N(m,1)\). The density domination in (6) forces \(m=0\), since the ratio of the shifted Gaussian density to \(\phi\) is \(e^{mt-m^2/2}\), unbounded on one half-line if \(m\ne0\).

## 3. Two monotone envelopes and exact equality

For each \(t\) define
\[
A_t=\{y:\exists s\ge t,\ (y,s)\in K\},\qquad
B_t=\{y:\exists s\le t,\ (y,s)\in K\},
\qquad P=\{y:\exists s,\ (y,s)\in K\}.
\tag{10}
\]
Each is convex and Borel: it is a projection of a closed set, exhausted by compact balls and then projected, so it is an F-sigma set. This covers unbounded and nonclosed projections. With
\[
H_+(t)=\gamma_{n-1}(A_t),\qquad H_-(t)=\gamma_{n-1}(B_t),
\]
\(H_+\) is nonincreasing, \(H_-\) nondecreasing, and both are log-concave by Prékopa (their incidence sets in \((y,t)\) are convex projections of the corresponding closed sets in \((y,t,s)\)). Fiber convexity gives the exact identities
\[
K_t=A_t\cap B_t,\quad P=A_t\cup B_t,\quad
g(t)=H_+(t)+H_-(t)-\gamma_{n-1}(P).
\tag{11}
\]
In particular \(g(t)\le H_+(t),H_-(t)\le1\) for all \(t\).

Assume equality \(\sigma^2=1\). By §2, \(\mu=\gamma_1\), so \(g(t)=p\) almost everywhere. It follows from (11) that \(H_+\), \(H_-\) are at least \(p\) almost everywhere; monotonicity extends this lower bound to every \(t\) (for the decreasing envelope choose a later value, and for the increasing envelope an earlier value). Each \(\log H_\pm\) is thus finite, bounded between \(\log p\) and \(0\), and concave on the full real line. A finite concave function globally bounded above and below is constant, since a nonzero secant slope forces unboundedness in one direction. The two families are nested, so equal masses imply \(A_t\triangle A_0\) and \(B_t\triangle B_0\) are null for every \(t\). By (11) and Fubini, \(K\) is almost everywhere the central-slice cylinder.

For a closed convex \(K\), this is equality as sets. One can see this without requiring a slice boundary description: the central slice is closed convex and has positive \(\gamma_{n-1}\)-measure, since all slices have the same mass by (11) and integration gives \(p>0\). Consequently the cylinder is closed convex full-dimensional just like \(K\). Two such closed convex sets agreeing modulo Lebesgue (equivalently Gaussian) null sets are equal: each is the closure of its interior; if a point of one lies outside the other, there is a ball disjoint from the latter containing an interior point of the former and hence a nonempty open subset of their difference, contradiction. This proves (2). Without closedness an arbitrary subset of a convex boundary can change literal cylinder invariance without changing the conditional Gaussian law, so the correct general formulation is modulo null sets.

## 4. Quantitative calibration of the scalar conditional law

Assume henceforth \(0<\varepsilon\) sufficiently small that
\[
R=\tfrac14\sqrt{\log(1/\varepsilon)}
\]
is sufficiently large for the universal inequalities below. If \(p<1/R\), the empty cylinder already gives absolute error \(p<1/R\). We henceforth assume \(p\ge1/R\).

### 4.1. Bounding the scalar mean

We first show
\[
\boxed{\quad |m|\le C_0\log(2/p)/R.\quad}
\tag{12}
\]
By reflecting the scalar law if necessary, it suffices to treat \(m\ge0\); all hypotheses (6), (8) are retained under this reflection. Under the coupling in (8), if \(G+m>R+1/R\) but \(S(G)\le R\), then \(|S(G)-(G+m)|>1/R\). Markov's inequality and density domination (6) give
\[
\overline\Phi(R+1/R-m)
\le \Pr(S(G)>R)+\varepsilon R^2
\le\overline\Phi(R)/p+\varepsilon R^2.
\tag{13}
\]
The standard Mills inequalities, for \(x\ge1\),
\[
c\,\frac{e^{-x^2/2}}{x}\le\overline\Phi(x)
\le C\,\frac{e^{-x^2/2}}{x},
\tag{14}
\]
show that \(\varepsilon R^2/\overline\Phi(R)\le1\) for large \(R\), since \(\varepsilon=e^{-16R^2}\). Consequently (13) implies an upper bound \(2/p\le2R\) on the tail ratio \(\overline\Phi(R+1/R-m)/\overline\Phi(R)\).

If \(m\ge R/2\), that ratio is at least \(\overline\Phi(R/2+1/R)/\overline\Phi(R)\), which exceeds \(2R\) for all sufficiently large \(R\) by (14), contradiction. Thus \(m<R/2\). If \(m\le1/R\), (12) is immediate. Otherwise put \(\beta=m-1/R>0\), so \(R/2\le R-\beta\le R\); again (14) gives
\[
\frac{\overline\Phi(R-\beta)}{\overline\Phi(R)}
\ge c_1 e^{R\beta-\beta^2/2}
\ge c_1e^{3R\beta/4}.
\]
Comparing to \(2/p\) proves (12) after increasing \(C_0\) universally. This argument did not assume a prior bound on \(m\).

### 4.2. Lower bounds on the distant upper and lower projected masses

We do not need any pointwise lower bound on \(g\) at both distant endpoints or quantitative stability of a multidimensional log-concavity inequality. It is enough to show
\[
H_+(R)\ge c_2 p^{C_2},\qquad H_-(-R)\ge c_2 p^{C_2},
\tag{15}
\]
for absolute \(c_2>0,C_2>0\).

Consider the two unit-height-scale tent functions (each of Lipschitz constant one)
\[
\psi_+(t)=\max(0,\min(t-R,R+1-t)),\qquad
\psi_-(t)=\psi_+(-t).
\]
Their supports are respectively \([R,R+1]\), \([-R-1,-R]\). On these intervals the density ratio of \(N(m,1)\) to the standard Gaussian is at least
\[
\exp(-|m|(R+1)-m^2/2)\ge c_3 p^{C_3},
\tag{16}
\]
with universal constants \(c_3>0,C_3>0\). Indeed by (12) the first term in the exponent is at most \(2C_0\log(2/p)\), and \(p\ge1/R\) gives \(m^2\le C_0^2\log^2(2R)/R^2\le1\) for sufficiently large \(R\).

The Gaussian tent integral is bounded below by
\[
\int\psi_\pm(t)\phi(t)\,dt\ \ge\ c_4e^{-(R+1)^2/2};
\tag{17}
\]
restrict the integral to the central half of its unit support, where the tent is at least \(1/4\) and the density at least \(\phi(R+1)\). Applying (9) to \(\psi_\pm\) and using (16)–(17) gives
\[
\int\psi_\pm\,d\mu
\ge c_3 p^{C_3}\int \psi_\pm\,d\gamma_1-\sqrt{\varepsilon}
\ge (c_3/2)p^{C_3}\int\psi_\pm\,d\gamma_1,
\tag{18}
\]
because \(p\ge1/R\) and \(\sqrt\varepsilon=e^{-8R^2}\), whose decay dominates the polynomial factor \(R^{-C_3}\) times \(e^{-(R+1)^2/2}\). This comparison holds for all sufficiently large \(R\), with no dependence on \(n,p,K\).

For \(t\ge R\) we have \(g(t)\le H_+(t)\le H_+(R)\). On the other support \(t\le-R\), \(g(t)\le H_-(t)\le H_-(-R)\). The defining marginal density (6) therefore gives
\[
\int\psi_+\,d\mu\le p^{-1}H_+(R)\int\psi_+\,d\gamma_1,\qquad
\int\psi_-\,d\mu\le p^{-1}H_-(-R)\int\psi_-\,d\gamma_1.
\]
The positive tent integrals cancel against (18), proving (15) with \(c_2=c_3/2,C_2=C_3+1\).

## 5. Concavity turns distant projected mass into slice stability

We now use only nesting and ordinary Prékopa. By (15) the decreasing log-concave function \(H_+\), and the decreasing log-concave function \(J(t)=H_-(-t)\), are both bounded below by \(c_2p^{C_2}\) at \(R\). For either such function \(H\), \(h=\log H\) is finite on \((-\infty,R]\), concave, nonincreasing, and
\[
-\log(1/c_2)-C_2\log(1/p)\le h(t)\le0\qquad(t\le R).
\]
As in the scalar secant argument for [DNS-C], for \(0\le a\le R/2\),
\[
0\le h(-a)-h(a)
\le\frac{2a}{R-a}(h(a)-h(R))
\le C_5\frac{a}{R}\log(2/p).
\]
The exponential is 1-Lipschitz on \((-\infty,0]\), so
\[
H(-a)-H(a)\le C_5\frac{a}{R}\log(2/p).
\tag{19}
\]
This bound holds for both \(H=H_+\) and \(H=J\).

By (11), set intersection and nesting give
\[
\begin{aligned}
\gamma_{n-1}(K_t\triangle K_0)
&\le |H_+(t)-H_+(0)|+|H_-(t)-H_-(0)|\\
&\le H_+(-|t|)-H_+(|t|)+J(-|t|)-J(|t|).
\end{aligned}
\tag{20}
\]
No symmetry of \(K\) was used. For \(|t|\le R/2\) this is at most \(2C_5 |t|\log(2/p)/R\). For larger \(|t|\) bound the disagreement by one. Fubini with \(L=K_0+\mathbb R v\) and \(\mathbb E|G|=\sqrt{2/\pi}\) yields precisely (4) after increasing the universal constant.

If \(p\ge1/R\), \(\log(2/p)\le\log(2R)\), and the Gaussian Chernoff bound gives \(2\overline\Phi(R/2)\le2e^{-R^2/8}=O(1/R)\). If \(p<1/R\) use the empty cylinder as noted. This proves (3) for all sufficiently small \(\varepsilon\). We take \(\varepsilon_0\) accordingly. The proof provides an explicit universal rate, although not an optimal one.

This resolves the absolute Gaussian-set-symmetric-difference formulation for arbitrary convex sets without any central symmetry, regularity, or dimension restriction.

## 6. Why the relative-error interpretation is false without a lower bound on p

The literal AIM statement does not specify absolute versus relative symmetric-difference normalization. The affirmative result above is for absolute Gaussian probability, the metric also used by the subsequent [DNS] conjecture. No dimension-free relative error \(\gamma_n(K\triangle L)/\gamma_n(K)\to0\) follows solely from near-full conditional variance when conditioning probability is allowed to vanish.

For an explicit counterexample, take in two dimensions
\[
K_{\alpha,\beta}=\{|y-\alpha t|\le\beta\},\qquad
0<\beta\ll\alpha\to0,\quad v=e_t.
\tag{21}
\]
In orthonormal coordinates, the slab truncates just a standard normal in direction \((1,-\alpha)/\sqrt{1+\alpha^2}\) to the centered interval of radius \(b=\beta/\sqrt{1+\alpha^2}\). The orthogonal coordinate remains standard and independent. If \(s_b^2\in[0,1]\) is the variance of this truncated standard normal, the conditional \(t\)-variance is
\[
\operatorname{Var}(t\mid K_{\alpha,\beta})
=\frac{1+\alpha^2 s_b^2}{1+\alpha^2}
\longrightarrow1.
\tag{22}
\]
The conditioning probability is \(2\Phi(b)-1\to0\). But for every fixed \(y\), the fiber of allowed \(t\)'s is an interval of length \(2\beta/\alpha\), so the conditional success probability under an independent standard Gaussian \(t\) is at most \(2\phi(0)\beta/\alpha<1/2\) eventually, uniformly in \(y\). The optimal predictor of membership independent of \(t\) is thus the zero predictor everywhere, even allowing arbitrary measurable (not necessarily convex) cylinders. Its absolute disagreement is exactly \(p\); the relative disagreement is identically \(1\). This explains the low-\(p\) cutoff in the positive theorem. When \(p\) has a fixed positive lower bound, (3) also gives relative Gaussian error tending to zero.

Likewise if one interprets the exact equality question literally for nonclosed convex sets without identifying null boundary changes, the answer is negative: the union of the open strip \(\{|y|<1\}\) with the single point \((1,0)\) in \(\mathbb R^2\) is convex, has the same Gaussian conditional law as the strip, and has full conditional \(t\)-variance but is not literally a cylinder. Thus (2) for closed sets and its general almost-everywhere formulation are the meaningful sharp statements.

## 7. References and scope

**[AIM]** *Problems from the AIM Workshop on Algorithmic Convex Geometry*, compiled by Navin Goyal, p. 1 Problem 4 (Ryan O'Donnell), https://aimath.org/WWN/convexgeometry/convexgeometry.pdf#page=1 ; workshop actual November 5–9, 2007, https://aimath.org/pastworkshops/convexgeometry.html.

**[C]** L. A. Caffarelli, *Monotonicity properties of optimal transportation and the FKG and related inequalities*, Comm. Math. Phys. 214 (2000), 547–563. We use the classical contraction of Gaussian transport to a 1-strongly log-concave probability, only in one dimension.

**[DF]** G. De Philippis and A. Figalli, *Rigidity and stability of Caffarelli's log-concave perturbation theorem*, Nonlinear Anal. 154 (2017), 1–17. Their almost-Gaussian splitting theory in Wasserstein distance is earlier work and is conceptually distinct from the required cylinder in Gaussian symmetric difference. In particular the basic directional near-Gaussian coupling mechanism in §2 is not claimed as a new transport theorem.

**[DNS]** A. De, S. Nadimpalli and R. A. Servedio, *Convex Influences*, Discrete Analysis 2026:9, 40 pp. (ITCS 2022 conference version), Definition 9 and Proposition 10 p. 11, literal Conjecture 2 p. 7, https://arxiv.org/pdf/2109.03107. That conjecture concerns centrally symmetric convex sets and the normalized second Hermite coefficient, and is solved by [DNS-C]; the present theorem instead treats arbitrary convex conditioning sets and the centered conditional variance.

**[DNS-C]** *Low convex influence implies dimension-free cylinder stability: a solution of De–Nadimpalli–Servedio Conjecture 2*, January 2, 2027, companion actual main `fc390e5ced598b874bff652a432600bf120ab0b4`, proof blob `879151d9e3b1c1bfb3c40940937ed9ab9a787f5d`. The monotone envelope/concavity argument for symmetric sets is reused here without assuming a symmetric marginal. Its symmetric layer-cake proof is replaced by the shifted one-dimensional conditional-Gaussian mean and distant-envelope bounds, resolving the arbitrary convex-set scope of the 2007 AIM problem.

The qualitative exact variance rigidity is closely related to classical Gaussian variance reduction, strong-log-concavity rigidity, and transport equality. The new theorem here is the dimension-free robust conclusion in absolute Gaussian symmetric difference with an actual convex cylinder orthogonal to the prescribed direction, with explicit logarithmic rate and no symmetry premise. The rate is not claimed optimal; neither total-influence junta theorems nor relative-error robustness for vanishing conditioning probability are asserted.



### Independent checks and prior scope (January 2, 2027)

Discovery, comb, and prior independently reconstructed the complete 18,742-byte mathematical manuscript (HARD), including the classical one-dimensional Caffarelli contraction for convex support, Gaussian Poincaré and integration-by-parts coupling, sharp zero-variance-deficit rigidity, tail domination and mean estimate, distant tent probability bounds, two-envelope scalar concavity and both exact counterexamples. The root independently reconstructed the complete proof (HARD). The literal [AIM] problem text p. 1 and dated November 2007 workshop page were verified. The direct and two normalized statement-only native current searches at 18:44 UTC covered AIRR 5,415 and WRS 14,045 records and found no exact robust arbitrary-convex-set directional cylinder theorem; closest quantitative Brascamp–Lieb/strongly log-concave transport and Testing Convex Truncation results concern different metrics or conclusions. Own canonical full 107,728-path tree at aca9cf2e independently checked the O'Donnell/conditional Gaussian variance/cylinder stability aliases and found no exact work beyond the now-published symmetric DNS parent. This is a scoped prior check, not external review. New scope is the full dimension-free absolute Gaussian symmetric-difference robustness for arbitrary convex sets; the standard variance bound, Wasserstein splitting and classical transport machinery are credited. Exact set equality is for closed representatives; relative error without a positive conditioning mass is expressly false. No optimal rate claim.

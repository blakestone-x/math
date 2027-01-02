# Low convex influence implies dimension-free cylinder stability

## A solution of De–Nadimpalli–Servedio, *Convex Influences*, Conjecture 2

January 2, 2027. The normalized influence in Definition 9 of [DNS] is
\[
\operatorname{Inf}_v[K]=\frac1{\sqrt2}\int_{\mathbb R^n}
(1-\langle x,v\rangle^2)\mathbf 1_K(x)\,d\gamma_n(x).
\tag{1}
\]
Here \(\gamma_n\) is standard Gaussian probability and \(K=-K\) is any symmetric convex set. The exact question, Conjecture 2 of [DNS, §1.5, printed p. 7], asks for a dimension-independent modulus \(\tau(\varepsilon)\to0\) such that whenever \(\operatorname{Inf}_v[K]\le\varepsilon\), a symmetric convex set \(L\), invariant in direction \(v\), satisfies \(\gamma_n(K\triangle L)\le\tau(\varepsilon)\). The authors specifically identify quantitative Ehrhard–Borell stability as a difficulty of previous approaches.

**Theorem 1 (full Conjecture 2).** There exist absolute constants \(C>0\) and \(\varepsilon_0>0\) such that for every \(n\ge1\), every symmetric convex \(K\subseteq\mathbb R^n\), every unit vector \(v\), and every \(0<\varepsilon\le\varepsilon_0\) with \(\operatorname{Inf}_v[K]\le\varepsilon\), there is a symmetric convex cylinder \(L=B+\mathbb R v\) for a symmetric convex \(B\subseteq v^\perp\) (possibly empty) such that
\[
\boxed{\quad
\gamma_n(K\triangle L)\le
C\frac{1+\log\log(1/\varepsilon)}{\sqrt{\log(1/\varepsilon)}}.
\quad}
\tag{2}
\]
If \(\gamma_n(K)\) is sufficiently large relative to \(\varepsilon\), one can take precisely the central slice \(B=K\cap v^\perp\), after replacing \(K\) by its closure if necessary. In particular, for every fixed \(p_0>0\), whenever \(\gamma_n(K)\ge p_0\),
\[
\gamma_n(K\triangle((K\cap v^\perp)+\mathbb R v))
\le \frac{C(1+\log(2/p_0))}{\sqrt{\log(1/\varepsilon)}}.
\tag{3}
\]
The exact zero-influence cylinder characterization of [DNS, Proposition 10] is recovered. No optimal modulus is claimed.

We use only the ordinary Prékopa marginal theorem, also stated as [DNS, Fact 2], a scalar layer-cake identity, and an upper-fiber envelope. In particular, no quantitative stability theorem for the Ehrhard–Borell inequality is assumed.

## 1. Setup: a monotone upper-fiber envelope

We may rotate so that \(x=(y,t)\in\mathbb R^{n-1}\times\mathbb R\), with \(v\) in the last coordinate direction. The notation \(\gamma_0\) means the probability measure concentrated at the sole point of zero-dimensional Euclidean space when \(n=1\).

If \(K\) has zero Gaussian measure, take \(L=\varnothing\). Otherwise \(K\) has full affine dimension and nonempty interior. A full-dimensional convex set differs from its closure by a subset of its boundary, which is Lebesgue null and hence Gaussian null (for example, use countably many local convex graph descriptions). Thus we may take \(K\) closed and full-dimensional, preserving the influence and the approximation question exactly modulo null sets. If the original \(K\) is not closed, use this representative when referring to its central slice in (3); since the central slice contains an open neighborhood in \(v^\perp\), the closed-slice and original-slice difference also has \(\gamma_{n-1}\)-measure zero.

For \(t\in\mathbb R\), define its slice and upper projection
\[
K_t=\{y:(y,t)\in K\},\qquad
A_t=\{y: \exists s\ge t,\ (y,s)\in K\},\qquad
P=\{y:\exists s\in\mathbb R,\ (y,s)\in K\}.
\tag{4}
\]
All these sets are convex and Borel. In particular the projected sets are F-sigma, being countable unions of projections of compact subsets obtained by intersecting the defining closed sets with increasing compact balls. This argument handles unbounded fibers, nonclosed projections, and empty sets without assuming any graph regularity. Symmetry gives \(P=-P\).

For any fixed \(y\in P\), its fiber is a nonempty interval, possibly a singleton, a ray, or the whole line. It contains \(t\) if and only if it contains a point on each side of \(t\), endpoints included. Thus
\[
K_t=A_t\cap(-A_{-t}),\qquad A_t\cup(-A_{-t})=P.
\tag{5}
\]
Indeed, the lower projection \(\{y:\exists s\le t,(y,s)\in K\}\) is \(-A_{-t}\) by \(K=-K\), and the union equality is exact because any real \(s\) satisfies \(s\ge t\) or \(s\le t\).

Set
\[
g(t)=\gamma_{n-1}(K_t),\quad H(t)=\gamma_{n-1}(A_t),
\quad p=\gamma_n(K)=\int g(t)\phi(t)\,dt,
\quad p_P=\gamma_{n-1}(P),
\tag{6}
\]
where \(\phi(t)=(2\pi)^{-1/2}e^{-t^2/2}\) is the standard one-dimensional Gaussian density. From (5), inclusion-exclusion and reflection invariance give the key identity
\[
\boxed{\quad g(t)=H(t)+H(-t)-p_P.\quad}
\tag{7}
\]
In particular \(H(t)\ge g(t)\) and \(0\le H(t)\le p_P\le1\).

By Prékopa's theorem applied to the product of the indicator of the convex set \(K\) and \(\phi_{n-1}(y)\), \(g\) is log-concave. It is even by symmetry and thus nonincreasing on \([0,\infty)\): for \(0\le a<b\) express \(a\) as a convex combination of \(b\) and \(-b\) and use log-concavity and evenness. Likewise \(H\) is log-concave because
\[
\mathcal A=\{(y,t):\exists s\ge t,\ (y,s)\in K\}
\]
is a Borel convex set (again its representation is a projection of a closed set, exhausted by compact sets); apply Prékopa to \(\mathbf 1_{\mathcal A}(y,t)\phi_{n-1}(y)\). Also \(H\) is nonincreasing since \(A_t\) are nested decreasing in \(t\). Unlike the two-sided slices \(K_t\), the upper projected sets really are nested. This is what will turn small variation in a scalar mass into small symmetric difference of the actual slices.

## 2. Influence controls all moderately distant slice masses

Write
\[
I=\sqrt2\,\operatorname{Inf}_v[K]
=\int_{\mathbb R}(1-t^2)g(t)\phi(t)\,dt.
\tag{8}
\]
Every value \(g(t)\) is in \([0,1]\). Since \(g\) is even and nonincreasing on \([0,\infty)\), its superlevel sets \(\{t:g(t)>\alpha\}\), \(0<\alpha<1\), are centered intervals (possibly empty, the whole line, or a singleton; endpoints are irrelevant for one-dimensional integrals). Write \(s_\alpha\in[0,\infty]\) for the interval radius. By layer cake, Fubini and \((t\phi(t))'=(1-t^2)\phi(t)\),
\[
I=\int_0^1 2s_\alpha\phi(s_\alpha)\,d\alpha\ge0,
\tag{9}
\]
with \(2s\phi(s)=0\) at \(s=0,\infty\). Fubini is justified since the absolute integral of \(1-t^2\) under a standard Gaussian is finite.

For every \(T\ge0\) we have the explicit one-sided slice estimate
\[
\boxed{\quad p-g(T)\le e^{T^2/2}I.\quad}
\tag{10}
\]
Indeed,
\[
p-g(T)=\int_0^1\left(\gamma_1([-s_\alpha,s_\alpha])
-\mathbf 1_{\{\alpha<g(T)\}}\right)d\alpha.
\]
When \(\alpha<g(T)\), the integrand is nonpositive. When \(\alpha>g(T)\), monotonicity implies \(s_\alpha\le T\). For finite \(0\le s\le T\),
\[
\gamma_1([-s,s])\le2s\phi(0)
\le e^{T^2/2}\,2s\phi(s).
\]
Integrating and using (9) proves (10). The single level \(\alpha=g(T)\) has no effect.

When \(I=0\), (10) gives \(g(T)\ge p\) for every \(T\). If \(p>0\), then \(H(T)\ge p\) for every \(T\ge0\), and monotonicity gives the same for \(T<0\). As \(H\) is nonincreasing log-concave, its logarithm is a finite concave nonincreasing function on the real line, bounded above by zero and below by \(\log p\). It is necessarily constant: a strictly negative secant slope, by concavity, would continue to bound later slopes above by the same negative number, contradicting the lower bound. The nested \(A_t\) therefore have identical masses at all thresholds, and the symmetric differences \(A_t\triangle A_0\) are null. Equation (5) then implies \(\gamma_{n-1}(K_t\triangle K_0)=0\) for every \(t\). Fubini proves \(\gamma_n(K\triangle(K_0+\mathbb R v))=0\), recovering the already-known exact zero case.

## 3. A quantitative slope bound and the cylinder comparison

Suppose \(T>0\) and \(e^{T^2/2} I\le p/2\). Then (10) implies \(g(T)\ge p/2>0\), and (7) yields \(H(T)\ge p/2\). Since \(H\) is nonincreasing, its logarithm \(h=\log H\) is finite, concave, nonincreasing, and satisfies
\[
-\log(2/p)\le h(s)\le0\qquad(s\le T).
\tag{11}
\]

For \(0<a\le T/2\), the secant-slope inequality for concavity is
\[
\frac{h(a)-h(-a)}{2a}\ \ge\ \frac{h(T)-h(a)}{T-a}.
\]
Consequently
\[
0\le h(-a)-h(a)
\le\frac{2a}{T-a}\bigl(h(a)-h(T)\bigr)
\le \frac{4a}{T}\log(2/p).
\]
On the range \((-\infty,0]\) the exponential function is 1-Lipschitz. Thus
\[
0\le H(-a)-H(a)
\le \frac{4a}{T}\log(2/p)
\qquad (0\le a\le T/2).
\tag{12}
\]
The case \(a=0\) is immediate. No differentiability is used.

Now compare the two-sided slice \(K_t=A_t\cap(-A_{-t})\) with \(K_0=A_0\cap(-A_0)\). For any measurable sets \(A,B,C,D\), \((A\cap B)\triangle(C\cap D)\subseteq (A\triangle C)\cup(B\triangle D)\). With the nesting of \(A_t\), one obtains exactly
\[
\begin{aligned}
\gamma_{n-1}(K_t\triangle K_0)
&\le |H(t)-H(0)|+|H(-t)-H(0)|\\
&=H(-|t|)-H(|t|).
\end{aligned}
\tag{13}
\]
The equality in the last line just uses \(H(-|t|)\ge H(0)\ge H(|t|)\). Notice that no quantitative Ehrhard equality argument is needed; the symmetric-difference bound follows from nesting of the one-sided projected sets.

The desired cylinder is \(L=K_0+\mathbb R v\). Its base is convex and symmetric. Using Fubini, (12)–(13) on \(|t|\le T/2\), and the trivial bound \(1\) beyond that range, we have proved the precise estimate
\[
\boxed{\quad
\gamma_n(K\triangle L)
\le \frac{4\mathbb E|G|}{T}\log(2/p)
+2\overline\Phi(T/2),\qquad
e^{T^2/2}I\le p/2,
\quad}
\tag{14}
\]
where \(G\) is a standard real Gaussian and \(\mathbb E|G|=\sqrt{2/\pi}\).

To obtain a uniform modulus, suppose \(\operatorname{Inf}_v[K]\le\varepsilon\), and write \(\eta=\sqrt2\,\varepsilon\), \(T=\sqrt{\log(1/\eta)}\). Choose \(\varepsilon_0\) sufficiently small that \(T\ge2\) and \(\sqrt\eta\le1/(2T)\). If \(p<1/T\), choose the empty cylinder: its error is \(p<1/T\). Otherwise
\[
e^{T^2/2}I\le e^{T^2/2}\eta=\sqrt\eta\le p/2.
\]
Equation (14) applies with \(\log(2/p)\le\log(2T)\), giving
\[
\gamma_n(K\triangle L)
\le\frac{4\sqrt{2/\pi}\log(2T)}{T}
+2\overline\Phi(T/2).
\tag{15}
\]
The Gaussian Chernoff bound \(2\overline\Phi(T/2)\le2e^{-T^2/8}\) is \(O(1/T)\) as \(T\to\infty\); and \(T\) is comparable to \(\sqrt{\log(1/\varepsilon)}\). This proves (2). If \(p\ge p_0>0\), for sufficiently small \(\varepsilon\) use (14) with the constant \(\log(2/p_0)\). For the remaining \(\varepsilon\le\varepsilon_0\), increase the absolute constant multiplying \(1+\log(2/p_0)\): if the smallness condition fails, then \(p_0\le2\sqrt{\sqrt2\varepsilon}\), so \(1+\log(2/p_0)\ge 1+\tfrac12\log(1/\eta)\), and the claimed right hand side is at least one for a universal choice of constant. This proves (3) in its displayed range. For larger \(\varepsilon\) set the modulus equal to one.

The empty-set case is harmless in the literal conjecture, which asks for a symmetric convex set; if nonempty sets are desired, in \(n\ge2\) a degenerate base \(B=\{0\}\) gives a Gaussian-null cylinder with the same error. In dimension one, the empty cylinder is necessary for the trivial low-mass alternative unless one permits an approximation error of at least \(1-p\).

The proof is completely dimension-independent and establishes the entire conjecture for arbitrary centrally symmetric convex sets, not just compact, unconditional, smooth, polyhedral, or positive-volume bodies.

## 4. Relation to conditional variance and simultaneous fixed-direction removal

When \(p>0\), let \(X\sim\gamma_n\) conditioned on \(K\). Symmetry gives \(\mathbb E\langle X,v\rangle=0\), so
\[
I=p(1-\operatorname{Var}\langle X,v\rangle).
\tag{16}
\]
Thus an almost full conditional Gaussian variance in one direction implies the same explicit cylinder approximation in Gaussian symmetric difference. For fixed positive conditioning probability one can apply (14) with a fixed lower bound on \(p\). This is stronger than merely obtaining a nearby product law in Wasserstein distance: the approximating set here is itself a convex symmetric cylinder and the metric is exactly the probability of set-membership disagreement.

There is also a simple finite-dimensional multi-direction extension. Let \(v_1,\ldots,v_k\) be orthonormal directions, and suppose their individual influences satisfy the hypotheses with errors \(\eta_i\) given by (2) or any available cylinder bound. Then there is a symmetric convex cylinder invariant under the whole span \(S=\operatorname{span}\{v_1,\ldots,v_k\}\) with disagreement at most
\[
2\sum_{i=1}^k \eta_i.
\tag{17}
\]
To see this, write \(f=\mathbf 1_K\). Conditional on all coordinates other than \(v_i\), let the conditional success probability be \(a_i\). Since the approximating cylinder's indicator is a function of the other coordinates only, its disagreement is at least the best conditional Boolean prediction error \(\mathbb E\min(a_i,1-a_i)\). This is at least \(\mathbb E[a_i(1-a_i)]\). Hence the expected conditional variance in the \(i\)-th coordinate is at most \(\eta_i\).

Condition now on the coordinates in \(S^\perp\). Tensorization of variance for the independent remaining standard coordinates (the ordinary Efron–Stein inequality) bounds
\[
\mathbb E\operatorname{Var}(f\mid X_{S^\perp})\le
\sum_{i=1}^k\mathbb E\operatorname{Var}(f\mid X_{v_i^\perp})
\le\sum_i\eta_i.
\]
Here the conditional variance on the right integrates out just the \(i\)-th coordinate. The marginal \(b(y)=\mathbb E[f(X)\mid X_{S^\perp}=y]\) is even log-concave by Prékopa, so \(B=\{y:b(y)\ge1/2\}\) is symmetric convex. Taking \(L=B+S\), its disagreement is \(\mathbb E\min(b,1-b)\le2\mathbb E[b(1-b)]\), giving (17). This is not the dimension-independent junta theorem of [DNS, Conjecture 1] for a bound only on total influence; it is explicitly a bound in terms of the sum of the single-direction moduli for a prescribed finite collection.

## 5. A rate limitation

The logarithmic modulus (2) is not asserted optimal. A slight rotation of a fixed slab already imposes a square-root lower scale. Here is an elementary example. In \(\mathbb R^2\) with coordinates \((y,t)\), use \(v=e_t\) and
\[
K_\alpha=\{|y-\alpha t|\le\sqrt{1+\alpha^2}\},\qquad 0<\alpha<1/10.
\]
It is a symmetric slab of fixed Gaussian mass \(\Pr(|G|\le1)\). In the orthonormal coordinates with first direction equal to \((1,-\alpha)/\sqrt{1+\alpha^2}\), the two coordinates of a standard Gaussian are independent. The \(t\)-coordinate has squared projection \(\alpha^2/(1+\alpha^2)\) on the truncated first coordinate, so (8) or (16) gives
\[
I=\frac{\alpha^2}{1+\alpha^2}\,2\phi(1).
\tag{18}
\]
For every \(y\in[1,1+\alpha/2]\), the conditional membership event in the \(t\) direction is the interval
\[
\frac{y-\sqrt{1+\alpha^2}}{\alpha}\le t\le
\frac{y+\sqrt{1+\alpha^2}}{\alpha}.
\]
Its lower endpoint lies in \([-1/10,1/2]\) and its upper endpoint is at least \(20\), for \(0<\alpha<1/10\). Its Gaussian conditional probability is bounded away from both zero and one by numerical absolute constants (e.g. use the disjoint fixed intervals \([1,2]\) and \([-2,-1]\)). Every set independent of \(t\), convex or not, therefore has conditional disagreement at least a positive constant on this \(y\)-interval, which has Gaussian measure at least \(c\alpha\). Thus no universal cylinder approximation can have modulus \(o(\sqrt{\varepsilon})\) in (1). The upper bound proved here suffices to resolve the qualitative conjecture with an explicit rate; there remains a substantial rate gap.

## 6. Primary source and exact scope

**[DNS]** Anindya De, Shivam Nadimpalli and Rocco A. Servedio, *Convex Influences*, Discrete Analysis **2026**:9, 40 pp.; ITCS 2022 conference version, LIPIcs 215, Article 53. Actual complete published-version PDF https://arxiv.org/pdf/2109.03107 , Definition 9 printed p. 11, Proposition 10 printed p. 11, Fact 2 printed p. 9, and literal Conjecture 2 printed p. 7 (§1.5). The source explicitly records the exact qualitative cylinder characterization and asks for its dimension-free robust extension. It also explicitly describes the independent junta question, Conjecture 1; we do not claim that question here.

The source's open-problem discussion points to stable Ehrhard–Borell as a possible difficult route. Our proof does not assume such stability; the monotone upper projection and identity (7) avoid that issue. The ordinary Prékopa marginal theorem is classical and credited. The variance-drop identity is also classical for Gaussian conditioning on convex sets; the new result is the exact set-symmetric-difference robustness in the specified direction with a dimension-free modulus. Related work by G. De Philippis and A. Figalli, *Rigidity and stability of Caffarelli's log-concave perturbation theorem*, Nonlinear Anal. 154 (2017), 1–17, concerns almost-Gaussian splitting in Wasserstein distance; that metric and conclusion are different and are not the novelty here.


## 7. Companion functional stability for bounded log-concave functions

The same theorem yields a direct \(L^1\) analogue of [DNS, Definition 9] for every even log-concave function \(f:\mathbb R^n\to[0,1]\). If
\[
\operatorname{Inf}_v[f]=\frac1{\sqrt2}\mathbb E[(1-\langle X,v\rangle^2)f(X)]\le\varepsilon,
\]
then its actual perpendicular Gaussian marginal
\[
F(y)=\mathbb E_{G\sim\gamma_1} f(y+Gv),\qquad y\in v^\perp,
\]
is even log-concave by Prékopa, and
\[
\mathbb E_{X\sim\gamma_n}|f(X)-F(X_{v^\perp})|
\le 2\tau(\sqrt{\varepsilon})+2\sqrt{\varepsilon},
\tag{19}
\]
where \(\tau\) is a uniform modulus in Theorem 1, chosen equal to one outside its small-argument range. For zero influence the error is zero.

Indeed the superlevel sets \(K_s=\{f>s\}\) are convex and symmetric. Layer cake and Fubini in the influence definition give
\[
\operatorname{Inf}_v[f]=\int_0^1\operatorname{Inf}_v[K_s]\,ds,
\]
whose integrand is nonnegative by (9). The set of levels with \(\operatorname{Inf}_v[K_s]>\sqrt{\varepsilon}\) thus has Lebesgue measure at most \(\sqrt{\varepsilon}\). At every other level, Theorem 1 supplies a \(v\)-invariant cylinder \(C_s\) whose membership error is at most \(\tau(\sqrt{\varepsilon})\). Couple \(X=Y+Gv\) and \(X'=Y+G'v\) with \(Y\sim\gamma_{v^\perp}\) and \(G,G'\) independent standard normals independent of \(Y\). The indicator of \(C_s\) agrees at \(X\) and \(X'\), so the triangle inequality gives
\[
\mathbb E|\mathbf 1_{K_s}(X)-\mathbf 1_{K_s}(X')|
\le 2\tau(\sqrt{\varepsilon})
\]
at every good level. The quantity on the left is always at most one, and is measurable in \(s\) independently of any choices of approximating cylinders. Therefore no measurable selection of \(C_s\) is required. Integrating the exact level-set identity for \(|f(X)-f(X')|\) yields the right hand side of (19) (even the term \(\sqrt{\varepsilon}\) instead of \(2\sqrt{\varepsilon}\) suffices). Jensen conditional on \(X\) gives
\[
|f(X)-F(Y)|\le\mathbb E[|f(X)-f(X')|\mid X].
\]
This proves (19). For influence zero, all but a null set of levels have zero influence, and the previously proved zero-influence case makes their resampling disagreement exactly zero.

The extension concerns one prescribed direction and bounded symmetric log-concave functions, not the independent junta conjecture or arbitrary unbounded functions.


## 8. Independent proof and primary-source checks

Discovery, comb and prior independently reconstructed the complete 19,004-byte manuscript, including the exact projection-envelope identity, layer-cake tail estimate, scalar concavity slope, cylinder comparison, fixed-direction tensorization, lower-bound slab and functional extension (HARD). Root independently reconstructed the integrated proof (HARD). Actual [DNS] Discrete Analysis 2026:9 full source was inspected: literal Conjecture 2 printed p. 7, normalized influence Definition 9 p. 11 and exact equality Proposition 10, including the explicit statement that quantitative stable Ehrhard–Borell is an obstacle of prior approaches. The exact direct current source and independent statement-only native searches at 18:35–18:39 UTC used AIRR 5,413 and WRS 14,045 records, found no exact robust directional Gaussian-set cylinder result, and distinguished Caffarelli splitting in Wasserstein and recent sparsification/junta work. The own exact canonical main aca9cf2e full tree, 107,728 paths, contained no matching De–Nadimpalli–Servedio/convex-influence/Gaussian cylinder stability result. The claim is precisely the literal Conjecture 2 and its bounded functional/fixed-direction consequences, not the separate Friedgut junta conjecture or an externally refereed result. The rate is not claimed sharp.

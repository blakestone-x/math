# Matching the convex-body exponential integrability bound for every full-dimensional log-concave probability measure

**Prior-derived companion, 2026-12-27.** Two independent internal mathematical/source audits passed. Important later prior: Minas Pafis, *Economic cap coverings for log-concave measures*, [arXiv:2611.29013](https://arxiv.org/pdf/2611.29013), November 2026, Theorem 5.3 proof equations (5.5)–(5.8), already supplies the same layer-cake transfer and fractional integral bound. The bound applies with β=1−a/n, giving a dimension-uniform bound directly via β^(−1−nβ). Corollary 5.6 explicitly states the fixed-dimensional negative-depth exponent and its sharpness. Our dimension-uniform n^a application to the earlier August Remark 6.7 is a straightforward prior-derived connection; no new layer-cake mechanism, priority, or externally accepted resolution claimed.

## 1. Source and precise theorem

Minas Pafis, *Cramér transform, half-space depth and threshold phenomena for convex bodies*, https://arxiv.org/abs/2608.29972, direct PDF physical page 25, Remark 6.7, compares two bounds. For uniform measures on convex bodies, the estimate of Proposition 6.3 gives \(\mathbb E e^{a\Lambda^*/n}\lesssim_a n^a\) for \(0<a<1\); for general log-concave measures Proposition 6.6 yields \(O_a(n^{3a/2})\) only for \(0<a<1/5\). The remark explicitly leaves improvement of the latter exponential integrability open. The following gives the same range and dimension order as the uniform-body estimate for the entire class, by an elementary layer-cake transfer. It proves the stronger depth version.

Let \(n\ge1\), let \(\mu\) be any full-dimensional log-concave probability measure on \(\mathbb R^n\), and write
\[
 q_\mu(x)=\inf\{\mu(H): H\text{ a closed halfspace containing }x\},\quad
 B_\mu(x)=\sup_{\xi\in\mathbb R^n}\{\langle x,\xi\rangle-\log\mathbb E e^{\langle \xi,X\rangle}\},\quad X\sim\mu .
\]
For each \(0<a<1\),
\[
 \boxed{\quad\mathbb E e^{aB_\mu(X)/n}
 \le \mathbb E q_\mu(X)^{-a/n}
 \le C_a n^a\quad}
\]
where one explicit constant is
\[
 C_a=4e^a\,2^a\,\Gamma(1-a)
 \max\{1,[2a/(1-a)]^a\}.
\]
Neither centering, symmetry, smoothness, compact support nor isotropic normalization is required. The estimate is affine invariant. The exponent range \(a<1\) is uniform in every \(n\ge1\); it cannot include \(a=1\) in every dimension (already the one-dimensional uniform interval is a counterexample). We do **not** assert that \(n^a\) is the optimal dimension order; Pafis Remark 6.4 explicitly gives a smaller power for Euclidean balls. Nor do we assert that \(a=1\) is the exact critical exponent in each individual dimension. Section 5 distinguishes the fixed-dimensional sharp exponent, which is a prior-derived consequence.

## 2. A uniform negative-depth estimate for convex bodies

For a full-dimensional compact convex \(K\subset\mathbb R^n\), let \(\mu_K\) denote normalized Lebesgue measure and \(c\) its centroid. The centroid is interior, and Grünbaum's halfspace theorem gives \(q_K(c)\ge e^{-1}\) (the exact known finite-dimensional constant is \((n/(n+1))^n\)). For \(x\in\operatorname{int}K\) set \(r=r_K(x)\in[0,1)\), the gauge of \(x-c\) in \(K-c\). If \(r>0\), write \(x=c+r(z-c)\), \(z\in\partial K\). Convexity gives
\[
 x+(1-r)(K-c)=(1-r)K+rz\subset K.
\]
The containment holds also when \(r=0\). For any halfspace \(H\) through \(x\), its preimage under the displayed homothety is a halfspace through \(c\). Hence
\[
 \mu_K(H)\ge (1-r)^n q_K(c)\ge e^{-1}(1-r)^n .
\]
Taking the infimum proves the bound for \(q_K(x)\), since any halfspace containing \(x\) can be translated inward to its parallel boundary through \(x\). For a uniform point \(X_K\), \(\Pr(r_K(X_K)\le u)=u^n\) for \(0\le u\le1\) by volume scaling. Consequently
\[
 D_{n,a}:=\sup_K\mathbb E q_K(X_K)^{-a/n}
 \le e^{a/n} n\int_0^1 r^{n-1}(1-r)^{-a}\,dr
 = e^{a/n}\frac{\Gamma(n+1)\Gamma(1-a)}{\Gamma(n+1-a)}.
\]
For the gamma ratio take \(G'\sim\operatorname{Gamma}(n+1-a,1)\), with scale one. Then \(\Gamma(n+1)/\Gamma(n+1-a)=\mathbb E (G')^a\le(n+1-a)^a\) by concavity. In particular
\[
 D_{n,a}\le e^a2^a\Gamma(1-a)n^a,\qquad n\ge1.
\]
This is the classical homothetic boundary-depth method; the corresponding uniform-body transform order is already precisely Pafis's result. Our use of a centroid yields a direct negative-depth bound without needing a reverse Chernoff theorem in this step.

## 3. Log-concave layer cake and mixing-density comparison

Use the upper-semicontinuous log-concave density representative \(f\) of \(\mu\). Standard elementary properties of an integrable full-dimensional log-concave density give \(0<M=\max f<\infty\), attained at some \(x_0\); its positive superlevel sets are compact. With the convention \(-\log0=\infty\), let
\[
 V=-\log(f/M),\qquad K_t=\{V\le t\},\qquad t>0.
\]
These are compact convex bodies. To see positive volume even if the mode is on the boundary of the support, mix a small ball on which \(V\) is bounded with the mode using a sufficiently small positive homothety factor. Convexity places this small full-dimensional ball in \(K_t\). The possible lower-dimensional set \(K_0\) is irrelevant for the integral.

Layer cake yields, pointwise,
\[
 f(x)=M\int_0^\infty e^{-t}\mathbf1_{K_t}(x)\,dt .
\]
Thus
\[
 w(t)=M e^{-t}|K_t|,\quad t>0,\qquad
 \int_0^\infty w(t)\,dt=1,\qquad
 \mu=\int_0^\infty w(t)\mu_{K_t}\,dt ,
\]
where normalization and the probability-measure identity follow from Tonelli. Here \(w\) is an ordinary density with respect to \(dt\), not the mass of an individual level. Its value need not be interpreted probabilistically as a single-level mass. For every \(t>0\), the pointwise lower bound \(f\ge M e^{-t}\mathbf1_{K_t}\) gives, for every halfspace \(H\),
\[
 \mu(H)\ge w(t)\mu_{K_t}(H).
\]
Consequently \(q_\mu(x)\ge w(t)q_{K_t}(x)\) for every \(x\), in particular on \(K_t\). Almost every point under \(\mu_{K_t}\) is interior and has positive depth. The positive superlevel mixture also shows \(q_\mu(X)>0\) almost surely. Applying Tonelli to the nonnegative negative-power function gives
\[
 \mathbb E q_\mu(X)^{-a/n}
 \le D_{n,a}\int_0^\infty w(t)^{1-a/n}\,dt.
 \tag{1}
\]
It remains to control this fractional integral of the mixing density uniformly in dimension. This step is what prevents an extra dimension power or a smaller range of \(a\).

For \(0<u<v\), \(V(x_0)=0\) and convexity imply
\[
 K_u\supset x_0+\frac uv(K_v-x_0),\qquad
 \frac{|K_u|}{u^n}\ge\frac{|K_v|}{v^n}.
\]
Let \(g_n(t)=e^{-t}t^n/\Gamma(n+1)\) be the density of \(G\sim\operatorname{Gamma}(n+1,1)\). Then
\[
 \frac{w(t)}{g_n(t)}=M\Gamma(n+1)\frac{|K_t|}{t^n}
\]
is nonincreasing on \(t>0\). Its integral against \(g_n\) is one. Hence for every bounded increasing function \(\phi\),
\[
 \int \phi(t)w(t)\,dt\le \int \phi(t)g_n(t)\,dt .
\]
Indeed the covariance of the decreasing ratio and the increasing function under probability density \(g_n\) is nonpositive, as is evident by taking the product of their differences for two independent points and dividing its expectation by two. Truncation deals with any unbounded increasing nonnegative \(\phi\). In particular for \(\beta=1/(n+1)\),
\[
 \int_0^\infty e^{\beta t}w(t)\,dt\le(1-\beta)^{-(n+1)}
 =(1+1/n)^{n+1}\le4 .
 \tag{2}
\]
The last inequality holds also at \(n=1\), where it is equality in the gamma bound; for \(n\ge1\) the function \((1+1/n)^{n+1}\) decreases.

Write \(s=1-a/n\in(0,1)\). Hölder with conjugate exponents \(1/s\) and \(1/(1-s)\) gives
\[
 \int_0^\infty w(t)^s\,dt
 =\int_0^\infty(w(t)e^{\beta t})^s e^{-\beta st}\,dt
 \le4^s\left(\frac{1-s}{\beta s}\right)^{1-s}.
\]
Since
\[
 \frac{1-s}{\beta s}=\frac{a(n+1)}{n-a}
 \le\frac{2a}{1-a},\qquad 1-s=\frac an\le a,
\]
the result is at most \(4\max\{1,[2a/(1-a)]^a\}\). Substituting this and Section 2 into (1) proves the stated dimension-uniform estimate.

## 4. Transform, tails and moments

Chernoff's elementary inequality gives \(q_\mu(x)\le e^{-B_\mu(x)}\): for each nonzero \(\xi\), the halfspace \(\{\langle \xi,y-x\rangle\ge0\}\) has measure at most \(\exp(-\langle \xi,x\rangle+\log\mathbb E e^{\langle\xi,X\rangle})\); the supremum in \(B_\mu\) includes \(\xi=0\), which incurs no constraint. Therefore \(B_\mu\le-\log q_\mu\) everywhere with finite positive depth. This proves the transform bound without any additional source comparison assumption.

For either \(U=B_\mu(X)\) or \(U=-\log q_\mu(X)\), Markov's inequality now gives
\[
 \Pr\{U/n>\log n+u\}\le C_a e^{-au},\qquad u\ge0.
\]
For \(p\ge1\), integration of this bound yields
\[
 \|U\|_p\le n\bigl(\log n+C_a^{1/p}\Gamma(p+1)^{1/p}/a\bigr).
\]
The known order \(O(n\log(n+1))\) of any fixed moment is not claimed new: see Giannopoulos–Tziotziou, *Moments of the Cramér transform of log-concave probability measures*, J. Funct. Anal. 290 (2026) 111423, DOI https://doi.org/10.1016/j.jfa.2026.111423. The improvement here is the explicit larger exponential range and \(n^a\) dimension exponent of Pafis Remark 6.7, directly for depth as well.

## 5. Fixed dimension: exact exponent, with prior credit

This is a separate, **prior-derived observation**, not a new wet-part theorem. For fixed \(n\), the continuous log-concave upper wet-part estimate reported in Giannopoulos–Pafis, *Wet-part doubling for log-concave probability measures*, https://arxiv.org/pdf/2611.29020, physical page 4 equation (1.9), attributed there to Pafis's companion *Economic cap coverings for log-concave measures* [28] (2026), is \(w_\mu(s)\le D_n (s/t)^{2/(n+1)}w_\mu(t)\) for \(0<s\le t<t_n\). The constants and cutoff depend only on dimension. Taking fixed \(t\in(0,t_n)\) gives \(w_\mu(s)\le C_n s^{2/(n+1)}\). The same power is classical for uniform convex bodies via cap coverings. Integrating the depth tail proves
\[
 \sup_\mu\mathbb E q_\mu(X)^{-\lambda}<\infty
 \quad\text{for }0<\lambda<2/(n+1).
\]
For the uniform Euclidean ball, the halfspace depth at a point of norm \(r\) is the volume fraction of a spherical cap of height \(1-r\), by rotational invariance and monotonicity of the cut position. For \(r\uparrow1\), the elementary cross-section integral gives \(q(r)\asymp_n(1-r)^{(n+1)/2}\), including the interval \(n=1\). The radial density is bounded above and below by positive constants near \(1\). Consequently the negative depth moment diverges whenever \(\lambda\ge2/(n+1)\), including equality. The uniform-body depth-transform comparison in Pafis Theorem 1.1, \(-\log q_K\le B_K+\frac12\log n+C\) on the interior, also gives divergence of \(\mathbb E e^{\lambda B_K}\) in the same example. The exact universal fixed-dimensional exponent is thus \(2/(n+1)\) for both depth and transform, but the constants of this prior wet-part estimate do not provide the uniform dimension bound in Section 1 for the enlarged interval \(1<a<2n/(n+1)\). We do not assert such an enlarged dimension-uniform bound.

## 6. Prior and scope record

- The primary source directly checked is https://arxiv.org/pdf/2608.29972, physical page 25, Remark 6.7: the juxtaposition of the two bounds and the open possibility of improving the general-log-concave one is literal. Proposition 6.3's uniform-body estimate is on physical page 21; Remark 6.4 immediately follows and cautions about smaller lower-bound power for the ball.
- The general log-concave exponential integrability/moment work of Giannopoulos–Tziotziou precedes this, and Pafis Proposition 6.6 supplies the stronger explicit small-exponent bound credited above. 
- The recent Giannopoulos–Pafis 2611.29020 directly reports the general continuous fixed-dimensional wet-part power at Eq. (1.9) and its preprint [28], bibliography physical p. 32. Pafis's recent *Discrete log-concavity: Integrability, half-space depth, and random polytopes*, https://arxiv.org/abs/2612.09896, explicitly refers to this continuous optimal exponent in its abstract; its discrete exponent \(0<\lambda<1\) concerns a different measure class.
- The dimension-specific classical convex-body wet-part power is not new; the centroid bound used here is Grünbaum's classical inequality. This manuscript claims a straightforward general transfer of the dimension-uniform exponential estimate, not a new cap covering theorem.
- Current repo search for source identifiers 2405.07253, 2208.04177, 2608.29972 and later combined keywords Remark 6.7 / Cramér yielded neighboring DFM finite-support product research and unrelated archived index references, no exact prior proof of this transfer. Conventional current searches returned the source and recent related wet-part/discrete articles above, not an equivalent bound with the explicit same \(n^a\) factor for all continuous log-concave measures and every \(a<1\). This remains a provisional negative search, not a priority certificate. The internal review identified the November same-author prior described at the start; that attribution governs this companion.

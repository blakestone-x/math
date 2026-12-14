# Quantitative anisotropic rectangle stability (2611)

## Setting and statements

Let \(Q=(0,a)\times(0,b)\), \(a,b>0\), and let \(W\subset\mathbb R^2\) be a compact convex body with interior, invariant under both coordinate reflections. Its support norm \(H=h_W\) has \(\alpha=H(e_1)>0,\ \beta=H(e_2)>0\); set \(M=|W|\), \(m=\min(\beta a,\alpha b)\), and \(\delta_*=m^2/M\). The relative anisotropic perimeter of a finite-perimeter set \(E\) in \(Q\) is \(P=P_H(E;Q)=\int_{\partial^* E\cap Q} H(\nu_E)\,d\mathcal H^1\). Areas and symmetric differences use two-dimensional Lebesgue measure, so representatives on null sets are immaterial. Work with the smaller phase \(0<\delta=|E|\le ab/2\), taking the complement in \(Q\) if needed. All models chosen below have exactly the compared area; complement the model back if the initial phase was larger. Write
\[
 P_0=\min(m,\sqrt{M\delta}),\qquad \varepsilon=P-P_0 .
\]
We recall directly in §1 why this is the minimal perimeter. The ordinary candidate models are the scaled quarter-\(W\)'s at corners and the cheaper coordinate strips; in a crystalline upper phase, the relevant comparison family includes all admissible Lipschitz graph strips defined below, not just the straight ones.

**Corner estimate.** If \(\delta<\delta_*\), assume \(\varepsilon<m-\sqrt{M\delta}\). If \(\delta=\delta_*\), this estimate instead applies when both constant-coordinate-fiber families have positive measure. In either case, when \(\delta<ab/2\), also assume \(\varepsilon<\sqrt{M(ab-\delta)}-\sqrt{M\delta}\). Then some area-matched corner model \(C\) satisfies
\[
 \frac{|E\triangle C|}{\delta}\le 12\rho^2+5C_2\sqrt{2\rho},\qquad
 \rho=\varepsilon/\sqrt{M\delta}. \tag{C}
\]
Here \(C_2\) is a universal planar quantitative Wulff constant. When \(\delta=ab/2\) the corner model may be complemented. No strict convexity of \(H\) is needed.

**Graph estimate in the upper phase, and one threshold branch.** Take \(\delta\ge\delta_*\), assume \(\varepsilon<m\), and, if the weighted costs differ, assume \(\varepsilon<|\beta a-\alpha b|\). For \(\delta>\delta_*\), assume additionally \(\varepsilon<\sqrt{M\delta}-m\). For \(\delta=\delta_*\), this estimate applies in the branch with at least one constant-fiber family of measure zero. In either case such an absent family exists. For definiteness let it be vertical; then \(\beta a=m\). Other cases interchange the axes. Define
\[
\begin{split}
 \lambda&=\max\{r\ge0:H(r,1)=\beta\},\\
 B&=\int_0^a (N_v(x)-1)\,dx,\qquad
 Z=\int_{\partial^*E\cap Q} (|\nu_x|-\lambda|\nu_y|)_+\,d\mathcal H^1,\qquad
 D=\lambda B+Z,\\
 \Delta&=\delta-\lambda a^2/2 ,
\end{split} \tag{1}
\]
where \(N_v(x)\) is the number of interior jumps in the vertical characteristic-function fiber. A graph model here means a bottom or top region of height \(f:[0,a]\to[0,b]\), where \(f\) is \(\lambda\)-Lipschitz and \(\int f=\delta\). These have perimeter \(m\) in the present regime. Both cheaper orientations are allowed at a weighted tie.

* If \(\Delta>0\) and \(D<\Delta/(2a)\), some graph model \(S\) satisfies
\[
 |E\triangle S|\le 2(aD+b\,\varepsilon/\beta). \tag{G}
\]
This bound also holds without the \(\Delta,D\) condition whenever the one-jump fibers already have a single common top/bottom orientation. If \(\lambda=0\), the comparison is straight and the sharper bound \(2a D\) is available.
* If \(\Delta=0\), this can only happen at the threshold \(\delta=\delta_*\) with \(W\) the axis diamond and \(\lambda=\beta/\alpha>0\). Then \(D=\varepsilon/\alpha\). If \(0<D<\lambda a/32\) and, when \(\delta<ab/2\), \(3aD<ab-2\delta\), either (G) applies or an area-matched corner triangle (possibly complemented at half area) satisfies
\[
 |E\triangle C|\le (18a+17b/\lambda)D. \tag{D}
\]
At \(D=0\) there is an exact model. This treats the endpoint case without assuming a positive graph-height margin or claiming one particular family at a transition.

These estimates are quantitative: for \(0<t\le1\), put
\[
 \underline H=\min_{|\nu|=1} H(\nu)>0,\qquad
 \omega_\lambda(t)=
 \min_{\substack{|\nu|=1\\ (|\nu_x|-\lambda|\nu_y|)_+\ge t}}
       \big[H(\nu)-\beta|\nu_y|\big]>0 .
\]
Then
\[
 D\le\frac{\lambda\varepsilon}{\beta}
       +\inf_{0<t\le1}\left(\frac{t(m+\varepsilon)}{\underline H}
                         +\frac{\varepsilon}{\omega_\lambda(t)}\right). \tag{2}
\]
If the excess of \(H\) bounds \(\kappa (|\nu_x|-\lambda|\nu_y|)_+^p\) for \(\kappa>0,\ p\ge1\) on unit normals, replace the infimum by \((\varepsilon/\kappa)^{1/p}((m+\varepsilon)/\underline H)^{1-1/p}\). In particular polygonal \(W\) gives a linear bound in \(\varepsilon\) in the absent-family branch, with local gap hypotheses as above and comparison to the full saturating graph family. No linear corner-branch rate is asserted. The Euclidean square-root exponent is sharp in the corner and straight-strip regimes; see §5.

## 1. The elementary slicing ledger

The shape contains the four axis points \((\pm\alpha,0)\), \((0,\pm\beta)\) by averaging appropriate reflected supports. Thus \(H(\nu)\ge\alpha|\nu_x|\) and \(H(\nu)\ge\beta|\nu_y|\). The \(x\)-marginal of \(|D_y1_E|\) is \(N_v(x)\,dx\), and the \(y\)-marginal of \(|D_x1_E|\) is \(N_h(y)\,dy\) by [coordinate BV slicing](https://www.cambridge.org/core/books/abs/sets-of-finite-perimeter-and-geometric-variational-problems/slicing-boundaries-of-sets-of-finite-perimeter/A44A73F4AE87AE2B3E6270C8B250F353). Each \(N\) is a nonnegative integer almost everywhere, counting jumps of a binary one-dimensional BV function. In particular \(P\ge\beta\int N_v\), \(P\ge\alpha\int N_h\).

If \(P<m\), both families of constant fibers have positive measure. More generally, if both families have positive measure, their phases agree almost everywhere within both families by Fubini on their product. Choose one good interior cut in each, avoiding the countably many charged coordinate lines and the exceptional slices where either trace disagrees with the slice value. That trace exception has zero measure by one-dimensional BV representatives and Fubini: for almost every perpendicular fiber the left/right limits equal the pointwise representative almost everywhere, and their one-sided averages give measurable trace values. Write \(F\) for the opposite phase to the common cut phase. It splits into four pieces \(F_i\) in open rectangular boxes, of areas \(\mu_i\). The zero cut traces and matching traces under reflections in the two outer walls of each box show that the fourfold reflected piece \(G_i\) has area \(4\mu_i\) and full perimeter four times that box's relative perimeter. To verify the seams, use coordinate slicing and one-dimensional integration by parts: across a cut into the empty phase or across a reflecting seam, the added normal jump is the difference of two equal one-sided traces, hence zero. The directional measures in the open copies simply reflect, and \(H\) is invariant. Corners are isolated seam intersections; ignoring their individual fibers does not change these formulas. Wulff in the plane then gives
\[
 P\ge\sqrt M\sum_{i=1}^{4}\sqrt{\mu_i}\ge\sqrt{M|F|}\ge\sqrt{M\delta}. \tag{3}
\]
This argument needs no signed wall-chain or embedded graph hypothesis and still gives (3) whenever both families exist even for \(P\ge m\).

Thus \(P\ge P_0\) generally. For \(\delta\le\delta_*\), scale \(W\) to \(r=2\sqrt{\delta/M}\) and place its quadrant at a corner. Its fit follows from \(M\ge2\alpha\beta\) (the axis diamond) and \(r\alpha\le a,\ r\beta\le b\). If at threshold an extent is exactly a side length, equality forces the axis diamond and only a point contact along the formerly opposite wall. The model's interior anisotropic length is \(r P_H(W)/4=\sqrt{M\delta}\). For \(\delta\ge\delta_*\), the cheaper coordinate cut has length \(m\) and can be placed for any prescribed area. This proves attainment of the profile used above.

## 2. Corner stability and recentering under reflection

Under the corner hypotheses both cut families are available: below \(\delta_*\) this follows from \(P<m\), at threshold it is assumed. Inequality (3) and the strict complement gap force \(|F|=\delta\) when \(\delta<ab/2\); at half area either phase has this size. Let \(\mu=\max_i\mu_i\ge\delta/4\), \(q=\delta-\mu\le3\delta/4\). By grouping the leftover pieces and using (3),
\[
 \rho\sqrt{\delta}\ge\sqrt{\delta-q}+\sqrt q-\sqrt\delta
 \ge(1-1/\sqrt3)\sqrt q .
\]
The second inequality uses
\(\sqrt\delta-\sqrt{\delta-q}=q/(\sqrt\delta+\sqrt\mu)\le\sqrt q/\sqrt3\).
Since \((1-1/\sqrt3)^2>1/6\), this gives \(q\le6\delta\rho^2\).

Reflect the largest box to a four-copy set \(G\) with area \(V=4\mu\ge\delta\), moving the original corner to the origin. Its Wulff absolute deficit is at most \(4\varepsilon\): the relative deficit in each box beyond its own contribution \(\sqrt{M\mu_i}\) is nonnegative, as is the fragmentation difference \(\sqrt M(\sum\sqrt{\mu_i}-\sqrt\delta)\). Therefore its normalized Wulff deficit is at most \(2\varepsilon/\sqrt{M\delta}=2\rho\). The [Figalli–Maggi–Pratelli quantitative Wulff theorem, Theorem 1.1 and Eq. (1.11)](https://cvgmt.sns.it/document/456/) applied with \(r=\sqrt{V/M}\) gives
\[
 \inf_c |G\triangle(c+rW)|\le C_2 V\sqrt{2\rho}.
\]

One can remove the free translation at cost factor at most five. If \(e=|G\triangle(c+rW)|\), reflection invariance of \(G,W\) gives the same error for a reflected center, so the difference between the two congruent translates is at most \(2e\). For shift in a coordinate direction the difference of a convex body from its translate is nondecreasing in absolute shift, by slicing into intervals with symmetric difference \(2\min(\text{shift},\text{interval length})\). Resetting the first component of \(c\) to zero costs at most \(2e\) by comparison to the reflected center; resetting the second costs at most \(2e\) by the analogous bound and translation invariance. Thus \(|G\triangle rW|\le5\inf_c |G\triangle(c+rW)|\). On the original quadrant the difference is one quarter of the full error. Add \(q\) for \(F\) outside its largest box and another \(q\) for growing the corner Wulff piece from area \(\mu\) to \(\delta\), using nested dilations. This proves (C), also at threshold in its stated slicing case.

## 3. Absent-family stability

For \(\delta>\delta_*\), (3) and the stated perimeter gap rule out having both constant families; at threshold absence is the present branch hypothesis. If the vertical family is absent, \(N_v\ge1\) almost everywhere and \(P\ge\beta a\), so the weighted-cost gap gives \(\beta a=m\). In this case the exact ledger is
\[
 \beta B+\int_{\partial^*E\cap Q}[H(\nu)-\beta|\nu_y|]\,d\mathcal H^1=\varepsilon. \tag{4}
\]
The bad-width set (fibers with \(N_v\ge2\)) has length at most \(B\le\varepsilon/\beta\), and the one-jump set has positive measure since \(\varepsilon<\beta a\).

The equality set of \(H(r,1)=\beta\) is exactly \([-\lambda,\lambda]\) by convexity, reflection and \(H\ge\max(\alpha|\nu_x|,\beta|\nu_y|)\). Thus \(0\le\lambda\le\beta/\alpha\), and
\(H(\nu)-\beta|\nu_y|>0\) whenever \((|\nu_x|-\lambda|\nu_y|)_+>0\), including \(\nu_y=0\) by positivity of the norm. Compactness yields the strict positive modulus in (2). On normals with excess slope at least \(t\), (4) bounds their Euclidean length by \(\varepsilon/\omega_\lambda(t)\); below that threshold the contribution to \(Z\) is at most \(t P/\underline H\). This proves (2). Under the power lower bound, use Hölder to bound \(Z\) by the displayed alternative, with the same Euclidean perimeter estimate. For polygonal \(W\), some vertex \((\gamma,\eta)\), \(\gamma>0\), attains \(\gamma\lambda+\eta=\beta\): in the finite maximum of affine support functions \(r\mapsto rx_i+y_i\), the first positive-slope affine function crossing \(\beta\) attains it at this breakpoint. By reflection,
\[
 H(\nu)-\beta|\nu_y|\ge\gamma (|\nu_x|-\lambda|\nu_y|)_+.
\]
This is the claimed linear bound. For the diamond \(H=\max(\alpha|\nu_x|,\beta|\nu_y|)\), equality holds with \(\gamma=\alpha\), so \(\lambda=\beta/\alpha\) and \(D=\varepsilon/\alpha\) by (4), with no double use of the deficit.

We use a uniform comparison valid on a full-measure set of vertical fibers \(x,x'\):
\[
 \|1_E(x,\cdot)-1_E(x',\cdot)\|_{L^1(0,b)}
 \le \lambda |x-x'|+D. \tag{5}
\]
Indeed horizontal one-dimensional variation bounds the endpoint difference using the good trace representatives (the trace choice from §1 can be made for each of these positions on almost every horizontal fiber). The directional \(D_x\) mass on the closed strip between them is at most \(\lambda\) times its \(|D_y|\) mass plus \(Z\), by the definition of the excess. The \(|D_y|\) marginal is \(N_v\,dx\); integrating over that strip gives at most \(|x-x'|+B\). Any \(D_x\) mass on its endpoint line is included in the excess estimate; it does not require the excess measure to have an atom-free marginal. Thus (5) is valid for all pairs in the selected full-measure set. Height \(h(x)=\int_0^b1_E(x,y)\,dy\) obeys the same bound, as does the complementary height \(b-h(x)\).

If two good one-jump types (top and bottom) occur, there are opposite-type pairs of arbitrarily near distance \(\le B\). In fact the closures of the two nonempty good sets in \([0,a]\) have minimal distance \(d\); if positive, the open interval between a nearest pair contains neither closure, so \(d\) is at most the bad width \(\le B\). The assertion also holds with \(d=0\). The same argument works on any closed subinterval where both good types occur, with bad-width bound still \(B\). By taking near-minimizing pairs the L1 distance of opposite-type fibers approaches a value at most \(\lambda B+D\le2D\).

For any selected trace fiber \(x_0\), (5) and integration over \(x\) give
\[
 |E|\le \frac{\lambda a^2}{2}-\lambda x_0(a-x_0)+a(h(x_0)+D), \tag{6}
\]
and the analogous bound for \(b-h\) uses complementary area. Separately, \(H(\lambda,1)=\beta\) and the two reflections give
\[
 W\subset\{|x|\le\alpha,\ |y|+\lambda |x|\le\beta\},\qquad
 \lambda M\le4\lambda\alpha\beta-2\lambda^2\alpha^2
            =2\beta^2-2(\beta-\lambda\alpha)^2\le2\beta^2.
\]
Therefore \(\lambda a^2/2\le\delta_*\); equality implies \(\lambda\alpha=\beta\) and \(W\) is the axis diamond. If \(\Delta>0\), (6) gives both \(h(x),b-h(x)\ge\Delta/a-D\). The difference of a top interval of height \(h_1\) and a bottom interval of height \(h_2\) is \(\min(h_1+h_2,2b-h_1-h_2)\), so opposite one-jump types would differ by at least \(2(\Delta/a-D)>2D\) under \(D<\Delta/(2a)\). This contradicts the near-pair bound. Hence the good fibers all have a single orientation (up to the discarded null set) in this regime.

**Approximating a common orientation and matching its area.** On the good one-jump set \(G_0\), the heights almost obey a \(\lambda\)-Lipschitz bound with additive \(D\). The function
\[
 f_0(x)=\inf_{x'\in G_0}\{h(x')+\lambda|x-x'|\}
\]
is \(\lambda\)-Lipschitz, and at each good \(x\) it is between \(h(x)-D\) and \(h(x)\). Clip it to \([0,b]\), preserving both the slope budget and the same error bound. Make the graph region \(S_0\) with the common orientation and this height. On good fibers its difference is at most \(D\); on the other fibers it is at most \(b\), giving \(|E\triangle S_0|\le aD+b\varepsilon/\beta\). If \(\lambda=0\), copying a single good fiber and using (5) for all \(x\) instead gives \(|E\triangle S_0|\le aD\).

For area correction take \(f_t(x)=\min(b,\max(0,f_0(x)+t))\), a continuous family in \(t\) of \(\lambda\)-Lipschitz functions, pointwise monotone from zero to \(b\). Choose \(t\) with integral \(\delta\). Monotone nesting, according to the sign of \(t\), makes
\(\|f_t-f_0\|_1=|\delta-\int f_0|\le |E\triangle S_0|\).
This proves the stated factor 2. Finally a \(\lambda\)-Lipschitz height with the matched area cannot be zero at an interior \(x_0\), since then \(\int f_t\le \lambda(x_0^2+(a-x_0)^2)/2<\lambda a^2/2\le\delta_*\) for \(\lambda>0\); use the complement for \(f_t=b\), and the positive areas for \(\lambda=0\). Thus the corrected height has one internal graph and weighted perimeter \(\int_0^aH(-f_t'(x),1)\,dx=m\) as required. This argument also proves (G) at threshold if the one-jump orientation is a single one.

## 4. The zero-gap diamond endpoint

If \(\Delta=0\), necessarily \(\delta=\delta_*=\lambda a^2/2\), \(W\) is the axis diamond, and \(D=\varepsilon/\alpha\). At \(D=0\), (5) gives a true \(\lambda\)-Lipschitz slice map in \(L^1\), and (6) bounds both heights below by \(\lambda x(a-x)/a>0\) in the interior. Such one-jump slices cannot change orientation continuously there (a bottom and a top interval whose heights are away from 0 and \(b\) are separated in \(L^1\)); hence the exact graph model from §3 applies. At positive \(D\) a single good orientation is already settled. Suppose both occur.

Take near-minimizing opposite pairs as above, along a subsequence with first coordinate tending to \(x_0\in[0,a]\). Since their L1 difference tends to at most \(2D\), the formula for top-versus-bottom intervals implies that either their total occupied heights or their total complementary heights is at most \(2D+o(1)\) along a further subsequence. Choose that phase \(F\) (either \(E\) or its complement) consistently. By (5) the height \(h_F\) satisfies
\[
 h_F(x)\le\lambda |x-x_0|+3D
\quad\text{for almost every }x.
\]
This passage uses the pair sequence and a full-measure set of trace fibers; no value or trace at the limiting \(x_0\) is assumed. Integrating yields \(|F|\le\delta-\lambda x_0(a-x_0)+3aD\). Since \(|F|\ge\delta\), the nearer endpoint is within \(6D/\lambda\) of \(x_0\). If \(\delta<ab/2\), the stated strict complement gap enforces \(|F|=\delta\); otherwise both phases already have that size. Reflect the \(x\) coordinate if needed so the near endpoint is zero. We obtain \(h_F(x)\le\lambda x+9D\) almost everywhere. Its exact mean is the same as that of the corner triangle height \(\lambda x\); hence
\[
 \int_0^a |h_F(x)-\lambda x|\,dx
     =2\int_0^a(h_F(x)-\lambda x)_+\,dx\le18aD. \tag{7}
\]
Here \(\lambda a\le b\), because \(\beta a=m\le\alpha b\).

On the central interval \([8D/\lambda,a-8D/\lambda]\) (length \(>a/2\) by assumption), (6) gives
\[
 \min(h_F(x),b-h_F(x))\ge \lambda x(a-x)/a-D\ge3D
\]
at every good fiber there. Opposite good types on that interval would have L1 difference at least \(6D\), contrary to the \(2D\) near-pair bound within the interval. The central interval contains good fibers since \(B\le D/\lambda\) and the interval's length is \(>a/2\). So all its good slices have a common top/bottom orientation. Compare to the corner triangle of height \(\lambda x\) in that orientation, which is exactly a quarter of the properly scaled axis diamond. On those good central fibers its error is bounded by (7); on the two ends and the bad fibers pay at most \(b(16D/\lambda+B)\le17bD/\lambda\). This proves (D). If needed return the complemented model. Neither a positive central height margin around the entire rectangle nor a requirement that every near minimizer be close to the strip family has been assumed.

## 5. Rates and comparison with earlier work

For Euclidean \(H\) and unit normals, \(H(\nu)-|\nu_y|=\nu_x^2/(1+|\nu_y|)\ge\nu_x^2/2\), so the upper estimate is a square-root bound, using \(\lambda=0\). It is optimal even with fixed Euclidean data in each of the two strict phases:

* In the unit square replace a southwest quarter disk of radius \(r=1/4\), area \(\pi/64\), by the quadrant of the ellipse obtained by \(\mathrm{diag}(e^t,e^{-t})\). Its area is unchanged. Its arc length
\[
 r\int_0^{\pi/2}\sqrt{e^{2t}\sin^2\theta+e^{-2t}\cos^2\theta}\,d\theta
\]
has derivative zero at \(t=0\) by symmetry, hence deficit \(O(t^2)\). Its radial squared boundary \(r^2/(e^{-2t}\cos^2\theta+e^{2t}\sin^2\theta)\) gains at least \(c t\) for small \(t>0\) on \([0,\pi/8]\), by its uniformly positive derivative there at zero. Polar area comparison gives a symmetric difference at least \(c't\) from the southwest model. The other three fixed corner models are disjoint from this small perturbation.
* In the unit square take \(\delta=2/5>1/\pi\) and \(E_t=\{y<\delta+t\sin(2\pi x)\}\) for small \(t>0\). Its relative perimeter is \(1+O(t^2)\) by integrating the graph's Euclidean arclength, its area is unchanged, and its difference from the bottom strip is \(t\int_0^1|\sin(2\pi x)|\,dx\). The other three strips remain at fixed positive distances as \(t\to0\).

The Euclidean square and isotropic rectangle profiles are classical (e.g. [Brezis–Bruckstein](https://www.numdam.org/articles/10.5802/crmath.243/) and [Altshuler–Bruckstein](https://arxiv.org/abs/1011.5920)). The general anisotropic flat-torus Wulff profile and its equality/nonuniqueness criterion are proved in [Bonacini–Fiorini, arXiv:2609.06584v2, Theorems 4.6–4.7](https://arxiv.org/abs/2609.06584v2); fourfold rectangle reflection gives the same profile value. That result is static classification, not a quantitative deficit hypothesis used here. Related toroidal quantitative regularity includes [Arya–De Gennaro–Kubin's quantitative Alexandrov and flow estimates on the flat torus](https://arxiv.org/abs/2503.05399), which address curvature/control rather than the explicit rectangular fiber budget above. The planar quantitative Wulff theorem is the essential external input for the corner stability. A literature scan was performed Dec 14, 2026; no priority or novelty assertion is made. This is not a claim about arbitrary torus near-minimizers or about multi-label square minimizers.

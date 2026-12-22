# A one-step fine-scale projection-angle correction from rare states

Use the [full selected stationary rare measure](../4355-full-stationary-rare-law/theorem.md), [actual terminal Palm transfer](../4354-actual-terminal-palm/theorem.md), and [exact Jensen/trim expectation split](../4350-leading-speed-exact-split/theorem.md). This theorem isolates one contribution of moving-frame projection drift, at order \(L^{-3}\) per generation. It concerns the linear logarithmic mass center \(h(W)=\log_2(CW/(NL^2))\), \(C=4\pi^2/3\), not the adaptive conditional trim centroid. The two centers differ typically by a bounded periodic offset, but their individual per-step drift pieces need not coincide. The total fine speed remains open.

Let \(W\) and \(W'\) be current and next absolute additive masses, \(R=W'/W\), \(l=\ln R\), and \(\theta=\theta_N\) with \(L\theta\to\pi\). Define normalized sine and cosine projections in the current or next linear frame:
\[
 G=\frac1W\sum 2^X\sin(\theta(X-h(W))),\qquad
 C=\frac1W\sum 2^X\cos(\theta(X-h(W))),
\]
and \(G',C'\) at the next cloud with center \(h(W')\). Write \(\widetilde G'\) for the next normalized sine projection evaluated instead at the old center \(h(W)\). Then
\[
 \boxed{\quad
 \lim L^3 E_{\rm stat}(G'-\widetilde G')
 =\frac{\pi c_i}{\ln2}\,
     E\left[\widetilde A\,\operatorname{Li}_2(1-A/\widetilde A)\right],
 \qquad
 c_i=\frac{3\kappa D_i}{8\ln2}.
 \quad}
\tag{1}
\]
Here \(A=\widehat A_i\) is tip-decoration raw mass from the terminal occupation law and \(\widetilde A=\sum w_j Y_j\) its independently freshly marked additive mass. The argument of \(\operatorname{Li}_2\) lies in \([-1,3/4]\), since \(\widetilde A/A\in[1/2,4]\). The right side is interpreted as \(E_P E_Y[\widetilde A\,\operatorname{Li}_2(1-A/\widetilde A)\mid P]\); the separate positive/negative expectations need not both be finite. This is a normalized **projection angle-motion term**, not the one-step log speed.

## 1. Enrich the compact-start actual terminal Palm with cosine of dust

In the compact-typical-start actual terminal Palm proof, the other-root raw mass comparison via narrow/wide killed forests in fact bounds total variation of their *additive-weighted empirical position measures*, normalized by the initial W: both the true other-label measure and the cap-N root-deleted comparison measure are between the same narrow/wide subset measures on the good retention/upper event, apart from nonnegative deep-lower errors with small total mass. Thus the sum of weighted TV differences is bounded by the wide-minus-narrow raw mass plus those errors. The root-deleted and the nominal ordinary process measures are likewise close by the same bracket plus the negligible omitted root's raw mass; the rare conditional transfer multiplies other-root tests by independent designated-root terminal success probabilities exactly as in that proof.

For the ordinary stationary cloud at deterministic terminal time \(T\sim bL^2\), with initial tip zero, the raw mass ratio tends to \(e^{-\kappa b}\), its terminal rightmost-relative mass divided by \(L^2\) is reciprocally tight, and initial mass similarly. Thus ordinary absolute terminal tip is \(O_P(1)\) by the mass ratio identity. Its terminal additive-weighted depth profile tends to sine, and the initial mass center satisfies \(c_0=-L+O_P(1)\). Consequently the ordinary terminal **weighted cosine numerator** in old mass frame c₀, divided by initial W, tends to zero: the cosine test converges uniformly on compact scaled depths to \(\cos(\pi y)\), which has zero integral against \((\pi/2)\sin(\pi y)\,dy\), and is bounded. This is a nominal unconditional typical statement, whose quenched failure probability tends to zero in stationary probability. Root deletion and the independent-test transfer just described apply to this bounded test, so it also holds for the actual *other-root* cosine numerator under the rare terminal Palm. This is stronger than merely knowing total background mass.

On a compact-start rare event \(F_T\ge K\), \(K=2\log_2L+O(1)\), the full raw ratio \(W_T/W_0\) is tight and reciprocal tight in the conditional probability sense, by the actual background limit \(e^{-\kappa b}>0\) and the finite winning packet mass in units \(2^K\). Thus \(h(W_T)-c_0=O_P(1)\) under this conditioning, so replacing the cosine origin c₀ by \(h(W_T)\) changes the normalized test by \(o_P(1)\). The entire winning packet has cosine asymptotically −1 on every fixed gap from its threshold (its height relative to c₀ is \(L+O(\log L)\)); the remainder is small by packet weighted-norm tightness. Consequently the terminal observable C in this frame converges jointly with the rare mass state to \(-A/(B+A)\) on the exact-terminal-tip K event, where A is tip packet mass and B the ordinary dust mass in units of that tip.

The same enrichment extends to the next reproduction outcome. For the dust, its maximum individual normalized weight vanishes under compact-start Palm (independent distinct-root terminal high comparison), so its fresh weighted multiplier sum converges to its total B and its fresh weighted cosine numerator stays at zero in the same raw units: independent bounded families give variance bounded by a constant times maximum dust weight times total dust, and the ±1 jump changes the cosine test by \(O(\theta)\). For the packet, fresh family multipliers produce \(\widetilde A\) with weighted-norm convergence, and terminal cosine stays −1 up to \(o_P(1)\).

The actual next trim has normalized mass \(r\) with \(L^2r\) UI. On any bounded-relative-mass rare event the unscaled ordinary probability tends to zero, so \(L^2 E[r\,1_{\{W_{\rm rel}\le M\}}]\to0\) for fixed M. Equivalently its contribution vanishes in the finite rare measure restricted to bounded Wrel. On the verified compact-start Palm windows used to construct that measure the same is true since they are subsets of the bounded-mass event when imposing the test support. Thus removal of actual next trimmed particles does not change any bounded normalized projection/mass observable in this rare measure. Also \(R\in[1/2,4]\) deterministically, so the next shift \(h(W')-h(W)=\log_2 R\) causes only \(O(\theta)\) cosine change. Hence on exact terminal tip events the jointly marked next observables are
\[
 R\ \Rightarrow\frac{B+\widetilde A}{B+A},\qquad
 C'\ \Rightarrow-\frac{\widetilde A}{B+\widetilde A}.
\tag{2}
\]

The full rare measure saturation argument extends these compact-start enriched bounded tests to any test supported on bounded \(W_{\rm rel}\): its magnitude is dominated by a constant times the reproduction Jensen gap there, and the missed good-start/tip-window Jensen measure tends to zero by the exact budget saturation. This applies to bounded functions of the phase, C, and next reproduction outcomes as well, since the bound is imposed pointwise by the old state's Jensen functional and conditional fresh-family draws do not alter the old-state measure. For the test \(\ln R\, C'\), bounded because \(|C'|\le1\), \(1/2\le R\le4\), we obtain at any finite \(M>0\),
\[
 \lim L^2 E[\ln R\,C'\;1_{\{W_{\rm rel}\le M\}}]
 =-c_i\int_0^\infty E\left[
   1_{\{A+B\le M\}} \frac{\widetilde A}{B+\widetilde A}
          \ln\frac{B+\widetilde A}{B+A}\right]\,dB .
\tag{3}
\]
The indicator discontinuity causes no problem because the limiting rare mass has Lebesgue dust and therefore no atom in its total mass at M. The compact-start limit followed by saturated expectation also avoids assuming that the ordinary sine profile holds on arbitrary exceptional starting clouds.

## 2. Control the complementary states in the signed expectation

Let \(p_i=2^{X_i}/W\), \(V=\sum p_i^2\), and \(r\) be actual next critical discarded fraction relative old W. Write \(U\) for untrimmed candidate additive mass divided by W (mean1). Conditional variance \(\operatorname{Var}(U\mid{\rm cloud})\le C_0 V\), and \(R=U-r\) implies, since R is uniformly bounded away from zero,
\[
 E[l^2\mid{\rm cloud}]\le C_1(V+E[r^2\mid{\rm cloud}]).
\tag{4}
\]
We have \(L^2 EV=O(1)\) and \(L^2 E r^2\to0\): the first by the earlier Jensen-gap comparison, the second by UI of \(L^2r\), bounded r, and \(r\to0\) in probability. Furthermore the rare Jensen measure is tight in relative total mass, and \(J_N\ge(3/64)V\); hence
\[
 \lim_{M\to\infty}\limsup_{N\to\infty}
    L^2 E[V1_{\{W_{\rm rel}>M\}}]=0 .
\tag{5}
\]
We first bound the part with current cosine \(C\). Conditional \(E l=-(J_N+Q_N)\), where \(Q_N\) is conditional log trim. Then
\[
 L^2E[l C\,1_{\{W_{\rm rel}>M\}}]
 =-L^2 E[(J_N+Q_N) C\,1_{\{W_{\rm rel}>M\}}].
\]
The Jensen component is negligible after \(M\to\infty\) by its finite rare-measure tightness. The trim component is \(o(1)\) even without the indicator: \(L^2Q_N\) is UI (conditional expectation of the realized log trim) and current normalized cosine \(C\to0\) in probability under ordinary stationary sine shape and mass frame. Therefore the displayed expectation tends to zero in the iterated limit.

Next replace \(C\) by \(C'\). In the old center let \(V_{\cos}\) be the untrimmed candidate weighted cosine numerator divided by old W. The exact tilted symmetric mean calculation gives
\[
 E[V_{\cos}\mid{\rm cloud}]=\cos\theta\,C,\qquad
 \operatorname{Var}(V_{\cos}\mid{\rm cloud})\le C_2 V
\]
by independent bounded offspring families. Subtracting \(UC\), the centered part has conditional second moment at most \(CV\) and the conditional mean is \((\cos\theta-1)C=O(\theta^2)\). The old-frame next normalized cosine differs from \(V_{\cos}/U\) by \(O(r)\), because removing a fraction whose weighted numerator is bounded by r and renormalizing denominators in \([1/2,4]\) changes the cosine by at most a constant multiple of r. Finally replacing the old origin by \(h(W')\) changes that cosine by at most \(\theta |l|/\ln2\). It follows by conditional Cauchy–Schwarz and (4) that
\[
 E[|l(C'-C)|\mid{\rm cloud}]
 \le C_3(V+E[r^2\mid{\rm cloud}])
          + C_4\theta^2 E[|l|\mid{\rm cloud}]
          + C_5\theta E[l^2\mid{\rm cloud}].
\tag{6}
\]
Here it is important that the non-centered cosine reproduction drift is \(O(\theta^2)\), not merely a deterministic jump bound \(O(\theta)\). Multiplying (6) by \(1_{\{W_{\rm rel}>M\}}\) and scaling \(L^2\), the first term vanishes in the iterated limit by (5) and \(L^2 E r^2\to0\); the second and third terms vanish globally because \(E|l|=O(L^{-1})\) and \(El^2=O(L^{-2})\). Thus
\[
 \lim_{M\to\infty}\limsup_{N\to\infty}
   |L^2 E[l C'\,1_{\{W_{\rm rel}>M\}}]|=0.
\tag{7}
\]

## 3. Integral evaluation and sine rotation

For a fixed packet A and B≥0, define
\[
 F_B(t)=\frac{t}{B+t}\ln\frac{B+t}{B+A}.
\]
It vanishes at t=A. On \(A/2\le t\le4A\), \(|F_B''(t)|\le C/(B+A)^2\) by differentiating \(t/(B+t)\) and the log, all ratios bounded. Because \(E_Y\widetilde A=A\), Taylor gives
\[
 |E_Y F_B(\widetilde A)|\le C\operatorname{Var}_Y(\widetilde A)/(B+A)^2
 \le C'\mathcal J(P,B),
\]
the latter from the uniform lower quadratic log-Jensen bound on \([1/2,4]\). The exact entropy normalization shows the \((P,B)\)-integral of \(\mathcal J\) is finite. The restriction \(1_{\{A+B\le M\}}\) does not depend on the fresh multipliers, so we may use this signed conditional expectation bound to send \(M\to\infty\) in (3), then use (7). We do not assert absolute integrability over fresh multipliers before taking their conditional expectation.

For fixed positive A,t,
\[
 \int_0^\infty \frac{t}{B+t}\ln\frac{B+t}{B+A}\,dB=t\,\operatorname{Li}_2(1-A/t).
\]
Indeed \(y=t/(B+t)\) transforms the integral into \(-t\int_0^1 \ln(1+(A/t-1)y)\,dy/y\), the real integral definition of the dilogarithm at \(1-A/t<1\). For a fixed packet A finite, fresh t is between A/2 and 4A, so conditional integration and expectation can be interchanged (absolute tail bound \(O(A^2/B^2)\) for B≥8A and bounded integrand near zero). The subsequent packet expectation of the conditional integrated signed quantity is finite by the preceding Jensen domination. Therefore
\[
 L^2 E[l C']\longrightarrow
 -c_i E_P E_Y[\widetilde A\,\operatorname{Li}_2(1-A/\widetilde A)\mid P].
\tag{8}
\]

Finally \(\Delta h=h(W')-h(W)=l/\ln2\). Exact sine rotation expanded about the next center gives
\[
 G'-\widetilde G'=-\theta(l/\ln2)C'+O(\theta^2 l^2).
\]
By (4) global expectation of \(l^2\) is \(O(L^{-2})\), so the error multiplied by \(L^3\) tends to zero. Insert (8) and \(L\theta\to\pi\) to obtain (1).

This calculation isolates center motion for the chosen *linear* mass reference and normalized sine projection. Moving instead a nonlinear canonical or adaptive center changes individual drift pieces, and converting projection mean motion into the full logarithmic stationary speed still requires the high-end correction and sufficiently precise other projection terms. No fine speed constant or A/B speed difference is concluded here.

## 4. Positive sign and universal coefficient bounds

For fixed A>0 put \(f_A(t)=t\operatorname{Li}_2(1-A/t)\) and \(r=t/A\). Direct differentiation (with continuous value \(1/2\) in the bracket at r=1) gives
\[
 f_A''(t)=\frac1t\,\frac{r-1-\ln r}{(r-1)^2}
         =\frac1t\int_0^1\frac{s}{1+(r-1)s}\,ds .
\]
Indeed the derivative of \(\operatorname{Li}_2(1-1/r)\) is \(\ln r/[r(r-1)]\); differentiating \(r\operatorname{Li}_2(1-1/r)\) twice gives the stated expression. The integral bracket is decreasing in r. On \(1/2\le r\le4\) it is bounded below by \(c_-=(3-\ln4)/9>0\) and above by \(c_+=4(\ln2-1/2)\). Compare with the second derivative of \(t\ln t\), equal to \(1/t\). Since \(\widetilde A/A\in[1/2,4]\), \(E_Y\widetilde A=A\), \(f_A(A)=0\), Taylor's theorem or convex tangent-line bounds yield
\[
 c_-\left(E_Y[\widetilde A\ln\widetilde A]-A\ln A\right)
 \le E_Y f_A(\widetilde A)
 \le c_+\left(E_Y[\widetilde A\ln\widetilde A]-A\ln A\right).
\]
The conditional first-order terms vanish exactly. Integrating over packets and using the exact entropy normalization \(c_iE H(P)=\kappa/2\), the coefficient in (1) is strictly positive and belongs to the universal interval
\[
 \frac{\pi\kappa}{2\ln2}\,[\,c_-,c_+\,].
\]
This does not identify whether the two models' coefficients differ.


The rare cosine enrichment, weighted brackets, bounded-state saturation, complement bounds, conditional signed dilogarithm integral and positive Hessian comparison were cold-audited. This is exactly a fine-scale term for normalized projection motion in a linear frame; it does not settle the nominal width offset.
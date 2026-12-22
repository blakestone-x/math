# Exact finite-order variation of actual candidate log-center motion with near-critical angle

Dec22. Use deepest static/entropy saturation and exact projected Jensen coefficient from [4376](../4376-exact-shrinking-static-law/theorem.md), and all deterministic positive-ratio and weighted-tail estimates of [4373 §8](../4373-fine-projection-order/theorem.md). Fix any two \(\alpha,\beta>2\), same linear center \(h(W)=\log_2(C_0W/(NL^2))\), \(C_0=4\pi^2/3\), angles \(\theta_i=\pi/(L+i l)\), \(i=\alpha,\beta\), \(a=l/L\). Write \(G_i,C_i\) normalized actual sine/cosine in these frames, \(S_i,C_i^{\rm cand}\) the corresponding fresh candidate old-frame raw projection numerators divided by old W, and \(M_i\) the exact candidate's own-frame logarithmic sine motion as before. For clarity call the conditional raw candidate additive multiplier U and \(u=\ln U\). Then
\[
\boxed{\ \lim_N L^3 E_{\rm stat}(M_\alpha-M_\beta)
       =2\kappa \log_2\frac{\beta-2}{\alpha-2}.\ }
\tag{1}
\]
This is the finite \(L^{-3}\) variation of the actual center-motion term, universal between the two models. It does not assert either absolute residual fine constant, trim variation at this finer scale, or full speed coefficient.

## 1. Signed difference bound and small Taylor remainders

Let \(g=\min(G_\alpha,G_\beta)\ge c_{\alpha,\beta}a\). The two G's and the two candidate sine ratios S are pairwise comparable to g (deterministic sine-angle difference O(a), floors and compact projected ratios). Indeed for cloud or candidate positions \(x\le\log_2W+1\), compare the sine/cosine angles on \(x\ge h-L\), where \(|x-h|=O(L)\) and \(|\theta_\alpha-\theta_\beta|=O(a/L)\); the excluded weight ≤\(8N2^{h-L}/W=O(L^{-2}2^{-L})\). Consequently differences of current G,C and fresh raw sine/cosine numerators are uniformly O(a). Conditional means \(\mu_{s,i}=\cos\theta_i G_i,\ \mu_{c,i}=\cos\theta_i C_i\) also have difference O(a), with \(\mu_{s,i}\asymp g\).

For the fresh candidate \(\Delta S=S_\alpha-S_\beta,\Delta C=C_\alpha^{cand}-C_\beta^{cand}\), independent bounded families and the same angle comparison at all child positions \(x\ge h-L\) (children at x±1) give conditional variance bounds \(C a^2 P_2+\eta_N\), where η exponentially small in L. Parents below h−L−1 have total squared raw weights exponentially small, so allowing that error is valid. Individual candidate cosine variances ≤C P2. Furthermore conditional sine variances
\[
\operatorname{Var}(S_i|cloud)\le C a^2P_2+\eta'_N
\]
because for high parents \(x\ge\log_2 W-K l\) (K fixed, e.g. 30), their child sine magnitude is O_{\alpha,\beta,K}(a) by tip slack; all other p_i≤L^{-K} hence total P2 there ≤L^-K. We may take \(\eta'_N=CL^{-K}\) with any fixed K by adjusting constants. Raw candidate log has \(|E[u|cloud]|\le CP_2,\ E[u^2|cloud]\le CP_2\).

Put \(H=C_\alpha^{cand}/S_\alpha-C_\beta^{cand}/S_\beta\) and \(H_0=C_\alpha/G_\alpha-C_\beta/G_\beta\). The latter is ratio difference at the conditional means (cosθ cancels individually), and \(|H_0|\le C a/g^2\). Expand
\[
H=\frac{\Delta C}{S_\alpha}
 -\frac{C_\beta^{cand}\Delta S}{S_\alpha S_\beta}.
\]
For the first term minus its mean-point expression, write \((\Delta C-E\Delta C)/S_\alpha+(E\Delta C)(1/S_\alpha-1/\mu_{s,\alpha})\). For the second, separate deviations of \(C_\beta^{cand}\), then \(\Delta S\), then the reciprocal product, using the deterministic \(|\Delta S|\le Ca\), \(|E\Delta S|\le Ca\), and bounded cosine means. All denominators are \(\asymp g\); a reciprocal-product difference is bounded by \(C(|S_\alpha-\mu_{s,\alpha}|+|S_\beta-\mu_{s,\beta}|)/g^3\). Conditional Cauchy-Schwarz with \(E u^2\le CP_2\) bounds the expectation of |u| times each cosine deviation by CP2, each sine deviation or angle-difference deviation by \(Ca P_2+C\sqrt{\eta'_N P_2}\). Therefore the signed conditional expectation satisfies
\[
|E[uH\mid cloud]|
 \le C a P_2/g^2+C a^2 P_2/g^3+\eta''_N
 \le C a P_2/g^2+\eta''_N,
\tag{2}
\]
including H0 E u contribution. Here \(\eta''_N\) can be arbitrarily inverse polynomial by choosing K large, because g≥ca, and similarly all factors \(a,g^{-1}\) are at most polynomial in L. This bound does not replace fresh denominators by means, which would cost at the desired constant order.

The weighted-tail theorem (19), with G's comparable and deterministic floor, implies
\(E[P_2/g^2]=O(1/(a L^2))\) by Stieltjes integration splitting at \(A_0 a\). The exact Taylor identity for M_i thus has individual remainder \(O(\theta_i^2 E P_2/G_i^2)=O(L^{-3}/l)\). Replacing \(\theta_\beta\) by \(\theta_\alpha\) in the *expected* first-order term costs o(L^-3), because \(|\theta_\alpha-\theta_\beta|=O(a/L)\) and \(|E[u C_\beta^{cand}/S_\beta]|\le C E[P_2/G_\beta]\le C l/L²\) by the signed ratio estimate (6), conditional high-location sine variance ≤C a²P2 plus η, and G≥ca. Therefore
\[
L^3 E(M_\alpha-M_\beta)
=-\frac{L\theta_\alpha}{\ln2}\frac{L^2}{a} E[a uH]+o(1).
\tag{3}
\]
The scaled term a uH is bounded uniformly (g≥ca and raw logs/cosines bounded); its signed conditional expectation is dominated pointwise by \(C D_\alpha+\eta_N'''\), after multiplication by a in (2) and using the high-sine mark lower bound \(P_2/G_\alpha^2\le C a^{-2}(D_\alpha+\eta)\).

## 2. Deepest adaptive event and entropy saturation transfer

At shrinking adaptive event \(U^{(a)}=W_0 2^{-F_T}/a\) in a compact positive window and compact typical starts, use 4361's absolute weighted sine convergence and its unconditional mixture. On exact terminal high height K, write \(A=Z(P_{\rm pkt})\) for tip packet mass, \(\widetilde A\) freshly marked mass, and \(v=e^{-\kappa b}U^{(a)}\) for limiting other-root raw background in units a times tip weight. The winner's fresh candidate sine numerator, in units \(a2^K\), tends to \(\pi(i-2)\widetilde A\) for each i; the ordinary other-root fresh sine in the same units tends to \(cv\), \(c=\pi/4\), by the absolute weighted closeness, ordinary background sine and fresh variance argument of §6 positive-projection theorem. Joint convergence holds for the two angles with shared marks, because each winner signed jump sine term θ_i/a=O(1/l), and background max/W0→0. Candidate cosine numerator in units \(2^K\) tends to \(-\widetilde A\) for both angles; raw additive multiplier \(U\Rightarrow\widetilde A/A\). Ratios cancel old W. Thus
\[
a uH \Rightarrow
 -\widetilde A\ln(\widetilde A/A)\left[
 \frac1{\pi(\alpha-2)\widetilde A+c v}
 -\frac1{\pi(\beta-2)\widetilde A+c v}\right]
\]
under the compact adaptive rare tested law. Boundedness of a uH from §1 justifies limit of its fresh expectation. All-start rare probability bound and exact even-height Haar mixture give intensity \(c_i\,dv\,\mu_i(dP_{\rm pkt})\) after scaling \(L^2/a\), with compact old adaptive windows transferred by the v change of variable.

Deepest projected Jensen saturation in fixed-pad trim note states \((L^2/a)ED_\alpha\to2\kappa(\alpha-2)\); the entire adaptive-window integral of this nonnegative D_\alpha has this same total limit by \(\int j(P,s)ds=H(P)\), so the scaled missing D_\alpha outside exhausting compact old adaptive windows tends to zero. The conditional domination after (3) by C D_\alpha plus arbitrary inverse-polynomial η therefore removes all missing-window contributions to the signed \(a E[uH|cloud]\). This transfers the full limiting integral for (3); no rate of Palm convergence is used.

## 3. Exact reciprocal integral and conditional domination

For each packet A and fresh t=\(\widetilde A\in[A/2,4A]\),
\[
\int_0^\infty
\left[\frac1{\pi(\alpha-2)t+c v}
 -\frac1{\pi(\beta-2)t+c v}\right]dv
=\frac1c\ln\frac{\beta-2}{\alpha-2}.
\]
For each fixed A, conditional fresh expectation may be exchanged with the integral: t/A uniformly bounded and reciprocal difference has a finite absolute v integral independent t. To justify subsequent packet expectation without assuming EA finite, put \(b_\alpha=\pi(\alpha-2),b_\beta=\pi(\beta-2)\). For fixed A,v the t-function
\(f(t)=t\ln(t/A)[(b_\alpha t+c v)^{-1}-(b_\beta t+c v)^{-1}]\)
vanishes at A, and \(\sup_{A/2\le t\le4A}|f''(t)|\le C_{\alpha,\beta}/(A+v)^2\): the denominator difference is \((b_\beta-b_\alpha)t/[(b_\alpha t+c v)(b_\beta t+c v)]\); differentiate \(t^2\ln(t/A)\) (sizes \(O(A^2),O(A),O(1)\)) times the reciprocal product (sizes \(O((A+v)^{-2-j})\) up to derivative j=2). Since \(E t=A\), conditional Taylor bound gives \(|E f(t)|\le C \operatorname{Var}(t)/(A+v)^2\), dominated by \(C j(P_{\rm pkt},v)\), integrable over v and packets by entropy. It is the signed conditional integral that is controlled, not a possibly infinite absolute fresh-mark integral over all packets.

Thus the scaled a uH limit is \(-c_i EH(P_{\rm pkt})\, c^{-1}\ln[(\beta-2)/(\alpha-2)]\), and (3), \(L\theta_\alpha\to\pi\), \(c_i EH=\kappa/2,\ c=\pi/4\), give (1). No external priority claim; Independent cold reconstructions verified the signed conditional ratio expansion, angle and remainder errors, Dα-weighted saturation, conditional fresh-mark Fubini bound, sign and exact logarithmic integral. This is a difference of motion terms for two fixed angles, not the model-specific speed difference.
# One-step fine-scale nonlinear canonical center motion

Use twins and notation of 4359, 4349 and 4355. Write \(h(W)=\log_2(C_0W/(NL^2)), C_0=4\pi^2/3,\ L=\log_2N,\ \kappa=\pi^2/2\). The old and next raw weights are W,W', ratio R, log l, and integer tip F. The canonical center proposed by the exact local wave is
\[
\ell(W)=h(W)+g(h(W)),\qquad
g(x)=5/3-2\,2^{-\{x\}}-\{x\}.
\]
This is a bounded periodic Lipschitz offset (even at integer phase boundaries). More generally allow any fixed real-valued periodic Lipschitz g of period 1. Let \(\theta L\to\pi\). For current normalized sine and cosine \(G,C\) in linear h-frame, denote next own h-frame cosine by \(C'\). Define \(G_\ell'\) as the next normalized sine in the recomputed \(\ell(W')\) frame, and \(\widetilde G_\ell'\) as next normalized sine still in the old \(\ell(W)\) frame.

Set \(\alpha_N=\log_2[C_0/(NL^2)]\pmod1\). Along any subsequence with \(\alpha_N\to\alpha\) on the circle, define
\[
I_g(\alpha)=c_i\int_0^\infty E_P\left[
g(\alpha+\log_2(A+B))\,B
\left(E_Y\frac1{B+\widetilde A}-\frac1{B+A}\right)
\right]dB,\quad c_i=3\kappa D_i/(8\ln2).
\]
As in 4359 A is the terminal Palm tip decoration mass, \(\widetilde A\) its freshly marked total mass, and B the diffuse background. This integral is absolutely convergent as a signed conditional marked quantity; no finite ordinary E[A] is assumed. Then the exact fine-scale canonical rotation limit is
\[
\lim L^3 E(G_\ell'-\widetilde G_\ell')=
\frac{\pi c_i}{\ln2} E_P E_Y\left[\widetilde A\,\mathrm{Li}_2(1-A/\widetilde A)\right]
+\pi\left(I_g(\alpha)-\frac\kappa2\int_0^1g(u)\,du\right).
\tag{1}
\]
This is an actual stationary one-step result, for arbitrary bounded periodic Lipschitz offsets, including the nonlinear canonical center. It does not require differentiating the center through a kink, or a new fine-scale Palm convergence rate. It is a normalized projection-angle term only, not a full velocity correction.

## 1. Cancellation of random phase motion by stationarity

Let \(a=h(W), a'=h(W')\). Both \(|a'-a|=|l|/\ln2\) and \(|\ell(W')-\ell(W)|\le C_g|l|\). Taylor sine rotation about new center gives
\[
G_\ell'-\widetilde G_\ell'
=-\theta(\ell(W')-\ell(W))C'+O_g(\theta^2[l^2+|l|]).
\]
The crude extra \(\theta^2|l|\) here would only give O(L^-3), so we need a signed refinement for changing C' from linear to canonical. More exactly,
\[
C_\ell'=C'\cos(\theta g(a'))+G'\sin(\theta g(a')),
\]
where \(G'\) is the new linear sine. Then the extra error in replacing \(C_\ell'\) by C' is bounded after expectation by \(O_g(\theta^3 E|l|)+ O_g(\theta^2|E[\Delta\ell\,g(a')G']|)\). We prove below \(E[\Delta\ell\,g(a')G']=O(L^{-2})\); hence all errors are o(L^-3). Also \(E l^2=O(L^{-2})\) by 4359 and \(E|l|=O(L^{-1})\).

The main offset identity is exact:
\[
E[(g(a')-g(a))C']=E[g(a)(C-C')].
\tag{2}
\]
Indeed \(g(a')C'\) and \(g(a)C\) have equal means by stationary cloud shapes: a modulo 1 is a function of relative mass, because tip F is integer. Thus the potentially nondifferentiable random phase displacement contributes through the signed conditional cosine drift. This avoids needing a quantitative probability of being near canonical phase boundaries.

For the needed signed refinement, write \(G'\) and G for own-frame linear normalized sine. The same Taylor/variance bounds as 4359 imply
\[
E|l(G'-G)|=O(L^{-2}),\qquad E|\Delta g|^2=O(L^{-2}).
\tag{3}
\]
For the first, conditional untrimmed normalized sine minus \(G\) is controlled in second moment by \(C(V_2+\theta^4)\), raw trim changes by O(r), frame rotation by O(\theta|l|). Conditional Cauchy-Schwarz with \(E l^2=O(L^{-2})\), \(E V_2=O(L^{-2})\), \(E r^2=o(L^{-2})\) gives (3). Consequently replacing \(G',g(a')\) by G, g(a) in \(E[\Delta\ell g(a')G']\) costs O(L^-2). The linear part is \(E[(a'-a)g(a)G]=O(L^{-2})\) by conditional mean log loss. The periodic offset part is
\[
E[(g(a')-g(a))g(a)G]
=\tfrac12 E[(g(a')^2-g(a)^2)G]-\tfrac12 E[(g(a')-g(a))^2 G].
\]
The second term is O(L^-2). Stationarity changes the first to \(-\tfrac12 E[g(a')^2(G'-G)]\). Replacement of \(g(a')^2\) by \(g(a)^2\) costs O(L^-2) by (3), and conditional mean sine drift in own linear frame is O(V_2+E[r|cloud]+\theta^2) in expectation. Specifically normalized candidate mean compared to \(\cos\theta\,G\) is O(V_2) via smooth ratio Taylor; trim contributes O(E[r|cloud]); center shift \(\theta l\) has conditional signed effect O(\theta E[J+Q]+\theta E|l(G'-G,C'-C)|+\theta^2 E l^2)=O(L^-3) globally by 4359's cosine version of (3). Therefore the first term is O(L^-2), establishing the claimed signed correction. This argument applies to both typical and rare states and does not use smoothness of g.

It follows that
\[
E(G_\ell'-\widetilde G_\ell')=
-\theta E[(l/\ln2)C']+\theta E[g(a)(C'-C)]+o(L^{-3}).
\tag{4}
\]
The first term is the linear-center result 4359. It remains to evaluate the second.

## 2. Weighted conditional cosine drift

Let \(C_U\) be normalized cosine of all candidates in old h-frame, \(C_T\) that of postselected candidates still in old h-frame. Split \(C'-C=(C_U-C)+(C_T-C_U)+(C'-C_T)\). The last rotation contributes \(o(L^{-2})\) even after bounded old-state weight g(a): its first-order expression is \(\theta(l/\ln2)G_T\) with remainder O(\theta²l²), and replacing \(G_T\) by G costs O(\theta L^-2) by (3) and the own-frame shift. The conditional mean l part is O(\theta L^-2). Thus only reproduction and trim contribute.

Reproduction: write U for candidate mass/old W and \(V_c\) for candidate cosine numerator/old W. Both are in compact domain \(1/2\le U\le4, |V_c|\le U\), and have conditional means \(1,\cos\theta C\). Taylor of smooth ratio \(v/u\) around the mean with conditional coordinate variance O(V_2) gives
\[
|E[C_U-C\mid cloud]-(\cos\theta-1)C|\le C V_2.
\]
The deterministic eigenvalue term has weighted expected magnitude o(L^-2) since \(C\to0\) in ordinary stationary probability and \(|C|\le1\). The V_2 term outside bounded \(W_{rel}\) is negligible in the iterated sense by 4353. On \(W_{rel}\le M\), 4359's enriched full rare law gives jointly
\[
C\to-A/(A+B),\quad C_U\to-\widetilde A/(\widetilde A+B).
\]
The old phase in g is exactly \(a=F+\alpha_N+\log_2 W_{rel}\pmod1\), so the continuous phase factor transfers to \(g(\alpha+\log_2(A+B))\). The bounded test on this range is dominated by \(C_M J_N\) via \(J_N\ge 3/(64 W_{rel}^2)\). Its scaled limit is the integral defining \(I_g\) but restricted to \(A+B\le M\), because the difference of cosine limits equals \(B[(B+\widetilde A)^{-1}-(B+A)^{-1}]\). The absence of atoms of A+B under the rare measure allows this restriction. For each fixed A,B, mean-one fresh mark gives \(E\widetilde A=A\), so the conditional reciprocal difference is nonnegative and bounded by \(C\operatorname{Var}(\widetilde A)/(B+A)^3\) using a Taylor remainder about A and the ratio bounds \(\widetilde A/A\in[1/2,4]\). Multiplication by B bounds this by \(C\operatorname{Var}(\widetilde A)/(B+A)^2\le C'\mathcal J(P,B)\). Entropy saturation gives finite integral of \(\mathcal J\). Thus the reproduction term tends to \(I_g(\alpha)\) as M tends to infinity, with no absolute marked Fubini premise.

Trim: \(C_T-C_U=(r C_U-d_c)/(U-r)\), with discarded real cosine numerator \(d_c\), \(|d_c|\le r\). Thus pointwise magnitude ≤4r. In ordinary stationary probability \(C_U\to0,\ U-r\to1,\ d_c/r\to1\) on nonzero trim, by the local weighted-cutoff law (same as 4360). With scaled raw trim UI this gives \(L^2 E[g(a)(C_T-C_U)]=-L^2E[g(a)r]+o(1)\). By 4349, the phase \(f=a\bmod1\) converges to Haar, and conditional on f the two stationary phases are equiprobable with limiting scaled trim values \(Y=\kappa/B_0,\ \kappa(1-1/B_0)\), \(B_0=(3/2)2^f\). Hence the conditional mean of Y is exactly κ/2 independent of f. The joint law and UI (4350) give \(L^2E[g(a)r]\to(\kappa/2)\int_0^1g(u)\,du.\) This establishes
\[
L^2 E[g(a)(C'-C)]\to I_g(\alpha)-(\kappa/2)\int_0^1g.
\]
Insert into (4) and use 4359 to prove (1).

## 3. Checks and scope

If g is constant the correction must vanish exactly; the formula gives \(I_1=\kappa/2\) since \(E(C'-C)=0\). Directly, for fixed A,t, the integral of \(B[(B+t)^{-1}-(B+A)^{-1}]\) over [0,R] equals \(A\ln((R+A)/A)-t\ln((R+t)/t)\). Conditional expectation kills the \(\ln R\) term (E t=A), leaving \(E[t\ln t]-A\ln A=H(P)\). Thus \(I_1=c_i E H(P)=\kappa/2\), consistent. For arbitrary g, \(|I_g-\kappa/2\int g|\le(\kappa/2)\operatorname{osc}(g)\) since the positive conditional kernel has integral κ/2. For the canonical g, mean \(5/3-1/\ln 2-1/2=7/6-1/\ln2\). The endpoint value is −1/3 and maximum reached at \(f=\log_2(2\ln2)\); thus the correction is uniformly small but not asserted zero or phase-independent.

Prior-art gate (Dec22, targeted primary-source search): Brunet–Derrida–Mueller–Munier 2007 phenomenological finite-population front corrections, https://www.phys.ens.fr/~ebrunet/Papers/BrunetDerridaMuellerMunier.07.pdf, and Mallein leading speed https://arxiv.org/abs/1503.03762 are not a result about signed nonlinear reference rotation in a stationary marked-packet measure. No matching canonical-angle identity was found in the targeted search. Novelty not independently certified. This advances center motion from linear to nonlinear canonical frame; adapting centroids to exact cloud still requires control beyond convergence in probability. In particular equation (1) does not by itself remove the rate issue in near-critical logarithmic complex projection.

## 4. Uniform strictly positive canonical rotation

For canonical \(g\), its minimum on [0,1] is \(-1/3\) at the endpoints and its unique maximum occurs at \(f_*=\log_2(2\ln 2)\), by \(g'(f)=2(\ln2)2^{-f}-1\), \(g''(f)<0\). Thus
\[
\operatorname{osc}g=2-\frac1{\ln2}-\log_2(2\ln2).
\]
Use elementary \(69/100<\ln2<7/10\); for instance \(\ln2=2\sum_{k\ge0}3^{-2k-1}/(2k+1)\), where the first three terms alone exceed .69 and the sum of first two plus geometric tail is below .70. Then \(\ln(2\ln2)\ge\ln(1+.38)\ge .38-.38^2/2>.28=(2/5)(7/10)\), hence \(\log_2(2\ln2)>2/5\) and \(1/\ln2>10/7\). Consequently \(\operatorname{osc}g<6/35\). Meanwhile \(c_-=(3-2\ln2)/9\) from 4359 satisfies \(c_-/\ln2>16/63\). Since \(I_g\) is \(\kappa/2\) times a positive-weight average of g, its deviation from \((\kappa/2)\int g\) is at most \((\kappa/2)\operatorname{osc}g\). Equation (1) therefore proves for every phase \(\alpha\)
\[
\text{canonical limit in (1)} >
\frac{\pi\kappa}{2}\left(\frac{16}{63}-\frac6{35}\right)
=\frac{\pi\kappa}{2}\frac{26}{315}>0 .
\]
In particular the canonical one-step normalized sine rotation has a strictly positive liminf on the full sequence N, even if the periodic coefficient need not converge. Compactness of the phase circle gives this immediately from every phase-convergent subsequence. This sign is universal for the two marked twin models and remains a rotation term, not a sign for velocity difference.

Independent cold reconstruction passed the sine signs, Taylor error including the periodic g² identity, compact rare transfer, and trim uniform-integrability step; a second independent audit reconstructed the conditional second-moment and signed mean-drift estimates and the strict positive canonical bound.

Sharper simpler estimate: \(-1<g''(f)<0\) on [0,1] because \(2(\ln2)^2<.98\), equal endpoints imply \(0\le g(f)-g(0)\le f(1-f)/2\), by comparing with the parabola of curvature −1 and the same endpoints. Hence \(\operatorname{osc}(g)\le1/8\). Since \(c_-/\ln2>1/4\) by \(\ln2<.7\), the uniform lower bound for the canonical coefficient improves to \(\pi\kappa/16>0\).

## 5. Canonical center motion at a fixed diffusive endpoint


The limiting effective-zero coordinate suggests a canonical deterministic function of actual raw mass:
\[
 a(W)=\log_2[(4\pi^2/3)W/(NL^2)],\quad p=\lfloor a(W)\rfloor,\quad f=a(W)-p,\qquad
 \ell_{\rm can}(W)=p+\frac53-2\,2^{-f}.
\]
Indeed the slope law gives smaller absolute support minimum \(p=c+m\), \(b=(3/2)2^f\) and \(r_*=(9/b-5)/3=2\,2^{-f}-5/3\). Thus \(\ell_{\rm can}=p-r_*\) agrees with the effective affine zero of the limiting profile. It is continuous at every integer phase boundary (the adjacent values coincide), differs from \(a(W)\) by a bounded periodic continuous function, and is Lipschitz as a function of \(a\), with derivative in \([\ln2,2\ln2]\) at interior phases.

Let \(T/L^2\to b_0>0\) be a fixed deterministic diffusive block, and let \(R_T=W_T/W_0\) be the original-frame actual raw ratio in the stationary cloud. Its logarithm converges in probability to \(-\kappa b_0\), and its expectation converges to the same constant by stationarity and the leading speed. The positive logarithms are uniformly integrable by \(ER_T\le1\) (nonnegative additive supermartingale); since expectations converge to the finite limit, the negative logarithms are also uniformly integrable. Thus \(\ln R_T\) is UI, and the displacement
\(\Delta\ell=\ell_{\rm can}(W_T)-\ell_{\rm can}(W_0)\) is UI by its Lipschitz bound \(C|\ln R_T|\).

Let \(\theta L\to\pi\). The normalized terminal cosine in its own canonical frame,
\[
 C_T=W_T^{-1}\sum_{\rm selected}2^X
               \cos[\theta(X-\ell_{\rm can}(W_T))],
\]
tends to zero in probability by stationarity, the sine law and \(\ell_{\rm can}-F_T=-L+O_P(1)\). Let \(G_T^{\rm new},G_T^{\rm old}\) denote normalized terminal sine projections at the new and old canonical centers. The exact rotation and simple trigonometric remainder imply
\[
 L\,|G_T^{\rm new}-G_T^{\rm old}|
 \le C|\Delta\ell|\,|C_T|
       +C|\Delta\ell|\min(|\Delta\ell|/L,1).
\]
Both expectations tend to zero by tightness and UI of \(\Delta\ell\) and \(C_T\to0\). Hence changing the canonical reference only at the end of one fixed diffusive block has expected normalized projection difference \(o(1/L)\). The same follows after any fixed-positive-floor regularized logarithm by global Lipschitz continuity of that function. This statement concerns the total endpoint reference change, not the sum of separate phase-motion and stochastic projection updates inside that block, and does not justify exchanging the adaptive conditional centroid and canonical center at each step.


An independent cold audit verified the endpoint UI and rotation estimate. This does not estimate a telescoped sum of single-step logarithmic projection changes.

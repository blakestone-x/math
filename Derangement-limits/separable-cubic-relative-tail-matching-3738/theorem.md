# Cubic-relative exterior matching for the separable harmonic prefactor

**Theorem.** Use the notation of [3692](https://github.com/blakestone-x/math/tree/ffa0d2c5a357b7894ddee42f6d7be6216094bb17/Derangement-limits/separable-second-order-matching-3692): \(A(r)=\sum_{|j|>r}W(j)\), \(c=2\kappa c_G^2\), \(d=-\pi-4\log2\), and
\[
F(r)=1/[cA(r)],\qquad U(r)=c\sqrt r\,h_-(r)/c_G,\qquad
k_1=\int_0^\infty K(u)\log u\,du/u,
\]
where \(K(u)=2\mathbf 1_{u<1}-|1-u|^{-1/2}-(1+u)^{-1/2}\). Define \(C_* = d^2/4-k_1=5\pi^2/12+4\pi\log2+8(\log2)^2\). The exact normalized killed-spine harmonic function of 3663 satisfies
\[
 V(x)=F(|x|)^2+C_*+O(1/\log|x|).
\]
This replaces the squared-log \(O((\log\log |x|)^2)\) exterior error of 3692 by a remainder that tends to zero, tracking the actual occupation tail. A one-radius finite Dirichlet approximation needs only one calibration \(F(R)\), even though the jumps overshoot the boundary. Put
\[
 \Phi_R(y)=\left[F(R)+(1+d/F(R))\log(|y|/R)\right]^2+C_*\quad (|y|\ge R).
\]
Then \(V(x)=\mathbb E_x[\Phi_R(X_{T_R});T_R<\infty]\,[1+O((\log R)^{-3})]\) uniformly for \(|x|<R\). Sufficient calibration precision is an absolute \(O((\log R)^{-2})\) for \(F(R)\). Instead of summing a near-canceling total \(A(R)=2p_0-\sum_{|j|\le R}W(j)\), one may obtain it from just one local \(h_-(R)\):
\[
 F(R)=\left[U(R)-(d/2)U(R)^2+k_1U(R)^3\right]^{-1}
      +O((\log R)^{-2}).
\]
These claims are asymptotic and do not instantiate a practical certified radius or give a numerical \(C_{\rm sep}\).

## 1. Third-order occupation closure

Abbreviate \(F_r=F(r),U_r=U(r)\). The existing 3692 estimate gives \(F_r\asymp\log r\), \(U_r=F_r^{-1}+(d/2)F_r^{-2}+O(\log F_r/F_r^3)\), and \(j(F_j-F_{j-1})=1+O(F_j^{-1})\). Use the same Green cancellation as in 3692, with one extra order kept:
\[
 U_r=\frac1{F_r}+\frac12\sum_{k\ge1,\ k\ne r}\frac{U_k^2}{k}K(k/r)+O(r^{-\eta})
 \tag{1}
\]
for some fixed \(\eta>0\). Indeed \(h_+=GA+\sum W(k)[2G(r)\mathbf1_{k\le r}-G(r-k)-G(r+k)]\); the \(G\) replacement and exclusion of \(k=r\) cost \(O(1/r)\) before multiplying by \(\sqrt r\), exactly by the estimates in 3692 section 1. The term \(h_--h_+=W\) and the replacement of \(W(k)\) by \(\kappa h_-(k)^2\) have power-saving error: in the latter use \(h_-(k)^3=O(k^{-3/2})\); on \(k\ge\sqrt r\) take out \(r^{-1/4}\) from \(k^{-1/2}\) and sum \(|K(k/r)|/k\), and on \(k<\sqrt r\) use \(K(k/r)=O((k/r)^2)\). The coefficient is \(c\,\kappa c_G^2/c^2=1/2\). Replacing \(G(r)A(r)\) by its leading Green coefficient likewise gives power-saving.

For \(\xi=\log(k/r)\) in \(\sqrt r\le k\le r^2\), sum the first-order reciprocal differences, using \(F_k\asymp F_r\), to get \(F_k-F_r=\xi+O(|\xi|/F_r+r^{-\eta})\). Thus
\[
 U_k^2=F_r^{-2}+(d-2\xi)F_r^{-3}
       +O((1+\xi^2+\log F_r)F_r^{-4}).
\]
The sums of \(|K(k/r)|(1+|\xi|^2)/k\) are bounded uniformly by elementary integrals (small range behaves as \(u(1+|\log u|^2)\), near one as \(1+|u-1|^{-1/2}\), large range as \(u^{-3/2}(1+\log^2 u)\)). Outside \([\sqrt r,r^2]\) the \(K=O(u^2)\) and \(K=O(u^{-1/2})\) bounds and \(U_k=O(1)\) give power savings. For \(K/u\) and \(K\log(u)/u\), replace the discrete sums by their integrals with power-saving errors by exactly the three removed neighborhoods in 3692; the additional logarithm costs only a fixed log power on the retained derivative bounds and keeps discarded masses power-small. Equation (1) therefore yields, initially with an \(O(\log F_r/F_r^4)\) error,
\[
 U_r=F_r^{-1}+\frac{d}{2}F_r^{-2}+u_3F_r^{-3}+O(F_r^{-4}),
 \qquad u_3=d^2/2-k_1. \tag{2}
\]
To justify the stated error without the log, the initial conclusion gives
\(U_k=F_k^{-1}+d/(2F_k^2)+O(F_k^{-3})\) uniformly; rerun the preceding square comparison, which now has \(O((1+\xi^2)F_r^{-4})\). This closes the bootstrap at the asserted precision.

For computing \(k_1\), the Mellin integral of \(K\) is
\[
 \frac2z-\mathrm B(z,1/2)-\mathrm B(1/2,1/2-z)
          -\mathrm B(z,1/2-z)\quad(0<z<1/2).
\]
Use the cancellation at zero and differentiate there, justified by the same three-range logarithmic majorants. The \(z\) coefficients of the beta terms are respectively \(2(\log2)^2-\pi^2/6\), \(2\pi\log2\), and \(2(\log2)^2+\pi^2/3\). These follow immediately from the gamma duplication identity or the logarithmic gamma Taylor coefficients at \(1\) and \(1/2\). Thus \(k_1=-4(\log2)^2-2\pi\log2-\pi^2/6\).

## 2. Reciprocal drift and the universal additive term

Using \(A(j-1)=A(j)+2W(j)\), \(2c j W(j)=U_j^2+O(j^{-\eta})\), and \(A(j)/A(j-1)=1+O((jF_j)^{-1})\), (2) gives
\[
 j(F_j-F_{j-1})=1+\frac d{F_j}+\frac e{F_j^2}+O(F_j^{-3}),
 \qquad e=d^2/4+2u_3 .
\]
Interpolate linearly as a function of \(t=\log r\), so almost everywhere \(F_t'=1+d/F_t+e/F_t^2+O(F_t^{-3})\); this follows since \(j\log(j/(j-1))=1+O(1/j)\). For \(|v|\le t/2\), integrate to obtain \(F_{t+v}=F_t+(1+d/F_t)v+O((|v|+v^2)/F_t^2)\). Writing \(f=F_t\) and then integrating the derivative of the square gives
\[
 F_{t+\Delta}^2-F_t^2
  =(2f+2d+2e/f)\Delta+(1+d/f)\Delta^2
    +O((|\Delta|+\Delta^2+|\Delta|^3)/f^2)
 \quad (|\Delta|\le t/2).
\]
Indeed \((F_t^2)'=2F_t+2d+2e/F_t+O(F_t^{-2})\) and the preceding first-order expansion makes its linear change in \(v\) equal to \((2+2d/f)v\) up to the required error. At integer positions define \(t(y)=\log(\max(1,|y|))\) and \(\Delta=t(r+J)-\log r\); the choice at zero adds only finite-core terms. The drift and second-moment of 3692 still hold with this convention: the differences from \(\log(2+|y|)\) increments have first absolute moment \(O(r^{-1})\) (near \(y=0\) sum \(O(r^{-3/2}/(1+|y|))\), elsewhere use \(O(1/r)\)), and square moment \(O(r^{-3/2})\). The corresponding cross error for the second moment is \(O(r^{-1})\) by Cauchy–Schwarz. Also \(\sqrt r\,\mathbb E|\Delta|^j=O(1)\) for \(j=1,2,3,4\) by the split in 3692 section 3: \(|\Delta_\pm|\ll k/r\) for \(k\le r/2\), the middle rank sum of \(1+\log^j(r/\max(1,|r-k|))\) is \(O(r)\) by integrability, and the remaining tail is dominated by \(k^{-3/2}(1+\log^j(k/r))\). Thus truncation to \(|\Delta|\le t/2\) and restoring the missing contributions costs \(O(1/f^2)\) after multiplication by \(\sqrt r\) since \(F_{t+\Delta}^2\ll(1+t+|\Delta|)^2\) and \(|\Delta|^4\) bounds their large-increment tails.

With \(m_2/b=-d\) from 3692, we conclude
\[
 \frac{\sqrt r}{b}\mathbb E[F(|r+J|)^2-F_r^2]
   =2f+d+(2e-d^2)/f+O(f^{-2}).
\]
The normalized killing of \(F_r^2+C_*\) is
\[
 \frac{\sqrt r}{b}(P(r)^{-1}-1)(f^2+C_*)
 =2f+d+(2u_3+2C_*)/f+O(f^{-2})
\]
because \(P^{-1}-1=2\kappa h_-+O(h_-^2)\), \(2\kappa c_G/c=2b\), and (2). These coefficients match precisely when \(C_*=e-d^2/2-u_3=d^2/4-k_1\).

For \(1/F_r\), the same increment bounds give
\(\sqrt r\,\mathbb E[1/F(|r+J|)-1/F_r]=-b/f^2+O(f^{-3})\), while normalized killing equals \(2b/f^2+O(f^{-3})\). Here one can use fifth absolute log moment, still \(O(r^{-1/2})\), to bound the contribution of \(|\Delta|>t/2\) where the reciprocal is bounded. Thus adding/subtracting \(D/F\) with a sufficiently large constant \(D\) makes \(F^2+C_*\) a super/subsolution off a finite core. To maintain the vanishing error at infinity **do not add permanent constants on the finite core**. Instead let \(\chi=G*\mathbf 1_{\mathrm{core}}\). This is positive, \(O(r^{-1/2})\) outside, and
\[
 (\nu*-I-(P^{-1}-1))\chi
 =-\mathbf 1_{\mathrm{core}}-(P^{-1}-1)\chi\le0.
\]
Adding/subtracting a sufficiently large positive multiple of \(\chi\) enforces the correct finite-core inequalities, while retaining exterior error \(O(F^{-1})\). Both global barriers are normalized by \(L^2\); multiply by \(1\pm\varepsilon\) and stop at finite alive exit as in 3692, then send \(\varepsilon\) down to zero. This yields \(V=F^2+C_*+O(F^{-1})\).

## 3. One-radius evaluation and scope

Write \(\lambda=\log R\), \(Z=\log(|X_{T_R}|/R)\ge0\). The uniform exponential conditional overshoot of [3731](https://github.com/blakestone-x/math/blob/49844ad13364cb92217d64652455f993d222b074/Derangement-limits/separable-exterior-bias-two-radius-3731/theorem.md) applies equally to \(Z\) (it is no larger than the regularized one). On \(Z\le\lambda/2\), the interpolated drift gives
\[
 |F(|X_{T_R}|)-F_R-(1+d/F_R)Z|=O((Z+Z^2)/F_R^2).
\]
Squaring and using \(F_R\asymp\lambda\) bounds the profile discrepancy by \(O((1+Z+Z^2)/F_R)\). On the complementary event use \(F(|X_T|)\ll1+\lambda+Z\) and the exponential overshoot. Thus the mean absolute discrepancy given exit is \(O(1/F_R)\), while the mean true exit profile is bounded below by a positive multiple of \(F_R^2\). The exact alive-exit harmonic identity proves the claimed uniform relative error. An \(O(F_R^{-2})\) perturbation of \(F_R\) changes the quadratic payoff by \(O((1+Z)^2/F_R)\), hence is allowed. Series reversion of (2) gives \(U-(d/2)U^2+k_1U^3=F_R^{-1}+O(F_R^{-4})\), proving the local occupation calibration assertion.

All bounds can be made effective using the explicit starting norms of 3679 and the power/logarithmic Riemann estimates of 3692. The argument improves the error order and removes the need to estimate \(B\). It does not establish an instantiated small threshold: explicit constants in the nonlinear occupation control remain a practical obstacle, as does a sufficiently precise evaluation of \(h_-(R)\) via the finite spatial scheme. No numerical \(C_{\rm sep}\), no matching finite second-order derangement law, and no external priority claim.

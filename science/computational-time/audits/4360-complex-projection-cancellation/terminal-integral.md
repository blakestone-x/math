# Exact complex terminal-entropy cancellation and angular response

This is an analytic identity for the already proved terminal decoration and rare-state measure. It explains a candidate cancellation mechanism in complex eigenprojection speed identities, but does not assert the fine-speed asymptotic: a quantitative estimate of the actual packet/dust angle and control of logarithmic normalization across rare exceptional states are additional dependencies.

Let \(P=\widehat P_i\) be the canonical tip-centered terminal occupation packet, with weights \(w_j\), total \(A=\sum w_j>0\), and fresh independently marked additive mass \(S=\sum w_jY_j\) (same multiplier law for the twins, \(E[S\mid P]=A\), \(A/2\le S\le4A\)). Put \(H(P)=E[S\ln S\mid P]-A\ln A\ge0\), finite for every fixed packet, and \(c_i=3\kappa D_i/(8\ln2)\). The exact entropy normalization proved earlier gives \(c_i E H(P)=\kappa/2\).

For any \(c>0\) and angle \(\phi\) with \(\sin\phi>-1\) (in particular any neighborhood of \(\pi\)), define the complex logarithm-of-modulus conditional difference between a packet at angle φ and a background at angle \(\pi/2\):
\[
 I(P,B,\phi)=E_Y\big[\ln|i c B+S e^{i\phi}|-\ln|i c B+A e^{i\phi}|\big],\qquad B\ge0 .
\]
Then the exact signed integral is
\[
 \boxed{\quad
 \int_0^\infty I(P,B,\phi)\,dB
       =-\frac{\sin\phi}{c}\,H(P).
 \quad}
\tag{1}
\]
The integration after conditional expectation is absolutely convergent for every P; also its absolute value integral over P is finite. In particular
\[
 c_i\int_0^\infty E_P I(P,B,\phi)\,dB
       =-\frac{\kappa\sin\phi}{2c}.
\tag{2}
\]
At \(\phi=\pi\), the leading terminal-packet complex log-modulus reproduction correction integrates to zero **exactly**. At \(\phi=\pi+\varepsilon\), the angular response in (2) is \(+\kappa\varepsilon/(2c)+O(\varepsilon^3)\). The sign convention here is packet at \(e^{i\phi}\), dust at \(+i c\). For the usual sine profile \(c=\pi/4\). Multiplication by \(L^{-2}\) would convert this rare-measure integral to a per-step leading rate when a justified selected projection approximation applies.

**Proof.** For fixed B and \(t>0\) write \(F_B(t)=\ln|i c B+t e^{i\phi}|\). On \(A/2\le t\le4A\), the denominator modulus is bounded below by \(c_{\phi,c}(A+B)>0\), since \(\sin\phi>-1\) and the only possible vector cancellation would be antiparallel. Then
\[
 F'_B(t)=\operatorname{Re}\frac{e^{i\phi}}{i c B+t e^{i\phi}},\qquad
 F''_B(t)=-\operatorname{Re}\frac{e^{2i\phi}}{(i c B+t e^{i\phi})^2},
 \quad |F''_B(t)|\le C_{\phi,c}/(A+B)^2 .
\]
In particular subtracting the affine tangent at A makes the difference integrable in B absolutely for every t in this interval. A direct antiderivative, with the complex denominator nonzero throughout the integration,
\[
 \int_0^\infty F''_B(t)\,dB
 =-\operatorname{Re}\frac{e^{i\phi}}{i c t}
 =-\frac{\sin\phi}{c t}.
\]
Indeed \(\int_0^\infty(i cB+t e^{i\phi})^{-2}dB=1/(i c t e^{i\phi})\). Taylor's formula integrated along the interval from A to t, and Fubini using the displayed uniform integrable second-derivative bound, give
\[
 \int_0^\infty
   [F_B(t)-F_B(A)-F'_B(A)(t-A)]dB
 =-\frac{\sin\phi}{c}\left[t\ln t-A\ln A-(1+\ln A)(t-A)\right].
\]
Conditional expectation over \(t=S\) cancels the affine tangent term for every B. This proves (1); there is no assertion that the undifferenced logarithms, or the unconditional absolute difference before conditional averaging, are integrable. For conditional mean signed differences,
\[
 |I(P,B,\phi)|\le C_{\phi,c}\operatorname{Var}(S\mid P)/(A+B)^2
 \le C'_{\phi,c}\mathcal J(P,B)
\]
by the same log Jensen quadratic lower bound for ratios in \([1/2,4]\). The exact integrability of this Jensen functional proves absolute integrability of the conditional difference over P,B, justifies (2), and makes the angular statement a mathematical operation on the displayed limit decoration law without extrapolating finite-N stationarity.

## Relevance to the actual selected eigenprojection and remaining gap

On compact-start rare terminal events of the selected process, the enriched Palm law identifies packet/dust complex vector in a linear mass frame: for wavenumber \(\theta L\to\pi\), the ordinary weighted sine/cosine dust projection tends to \(+i(\pi/4)B\), and the terminal packet tends to \(-A\); after fresh marks, the packet tends to \(-S\), dust unchanged. Hence (1) is precisely the *leading-law* integral obtained from a complex log-modulus reproduction difference in that rare limiting state. One can also formulate the finite-N exact stationary logarithmic identity using a smooth radial regularized function of the normalized complex projection instead of its true modulus, to avoid zeros outside typical profiles. Turning the rare leading cancellation into an actual fine stationary coefficient requires a rate for the angle and for replacement errors, not just convergence in distribution; the possible deterministic regularization errors outside typical states also need quantitative control. The identity alone neither yields the \(3\log L\) width shift nor distinguishes the twins' next-order speeds.

## Addendum: full complex Log identity on a common branch

For \(\phi\) in any sufficiently small fixed neighborhood of \(\pi\), the two rays \(icB\) (B≥0) and \(t e^{i\phi}\) (t>0) lie in a sector of angular width strictly less than \(\pi\) (including their positive linear combinations); choose a single continuous holomorphic Log branch on a slightly larger sector avoiding zero. Then the same fixed-packet analytic calculation is valid with \(F_B(t)=\operatorname{Log}(icB+t e^{i\phi})\) instead of its real part. In particular \(F_B''(t)=-e^{2i\phi}/(icB+t e^{i\phi})^2\), and direct integration gives
\[
 \int_0^\infty F_B''(t)\,dB=\frac{i e^{i\phi}}{c t}.
\]
The conditional-affine-tangent subtraction and absolute integrable second-derivative bound remain valid in complex modulus, exactly as in the proof of (1). Therefore, conditionally on each finite packet,
\[
 \int_0^\infty E_Y[
    \operatorname{Log}(icB+S e^{i\phi})
   -\operatorname{Log}(icB+A e^{i\phi})\mid P]\,dB
 =\frac{i e^{i\phi}}{c} H(P).
\]
Its conditional signed complex integrand is absolutely bounded by a constant times \(\mathcal J(P,B)\) after averaging marks; hence packet averaging is justified by the entropy normalization. The real part is (1); the imaginary part is \(\cos\phi\,H(P)/c\), in particular \(-H(P)/c\) at \(\phi=\pi\). With rare-measure normalization its value is \(-\kappa/(2c)\) there. This is an exact angular identity for the limiting terminal packet and fixed dust direction on the stated branch. It is not an unregularized complex-log/phase identity for all actual finite-N clouds, which may approach zero or cross branch cuts; nor does it supply rates for a fine speed computation.


Independent cold checks cover the signed conditional modulus integral and the common-branch complex extension; no finite-N global phase claim is made.
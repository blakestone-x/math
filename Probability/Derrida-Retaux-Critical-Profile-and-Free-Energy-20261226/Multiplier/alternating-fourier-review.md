# Independent audit of the Fourier asymptotics at the two-cycle

26 December 2026. I checked alternating-fourier.tex, including the scale normalization, the non-entire limiting amplitude, the contour orientation, the gamma factor and the count of vanishing coefficients. I found no gap. All rates and implicit constants here may depend on the fixed sufficiently large \(m\).

## Convergence of the rescaled charts

For odd \(n\) we have \(B_n=B_1r^{n-1}>0\), and the two inverse branches in their order of composition tend to \(H_2\circ H_1\). Their fixed cycle point is \(\zeta_1\) with derivative \(r^2>0\). By the preceding graph estimates, \(q_0=O(m^{-2})<r\), and \(\|K_n-K\|=O_m(\tau^n)\). The recurrence for the inverse image errors at \(t_\infty\) gives
\[
 |w_j-\zeta_j|\le \sum_{l\ge j}(C_2/m)^{l-j}\delta_{l+1}
       =O_m(\tau^j).
\]
This proves the needed bound on \(\Psi_n(\zeta_1)\). The relative derivative estimates and Cauchy's estimate on a smaller disk give an error \(O_m(\tau^n)\) for consecutive odd-index derivatives at \(\zeta_1\). These errors sum. On the remainder space with the double zero at \(\zeta_1\), the contraction factor per two indices is at most \((q_0/r)^2\). The forcing terms approach a limit at rate \(O_m(\tau^n)\), including in the quadratic norm by the maximum principle. Hence any \(\theta>\max(\tau,q_0/r,r)\) below one suffices for the asserted rate. The derivative estimate near one gives a common small disk of invertibility with controlled inverse Lipschitz constants for all sufficiently large \(m\).

The pair limit at index \(n\) is \((H_1(\mathcal I(u)),\mathcal I(u))\). On compact subsectors each fixed forward iterate stays away from the pole by the ratio bounds of alternating.tex and converges at rate \(O_m(\theta^n)\). Strict entrance into the escape region at a common finite step then applies to the limit pair also. In choosing this step the initial bound can include the limit pair as well as the actual earlier states. The escape energy is holomorphic at the resulting compact states. Since \(t-t_\infty=O_m(r^n)\), this verifies the rate in the scaled energy.

The scaling identity is \(U(r^2u)=m^{-2}U(u)\). With \(T=2\log(1/r)\), \(e^{-\gamma T}=m^{-2}\), and \(z=B_n v\), the definition of \(W_+\) gives
\[
 z^\gamma W_+(\log z/T)
    =m^{-1} U(-i r^{n-1}v)=m^{-n}U(-iv).
\]
The factor \(m^{-1}\) comes from using odd charts. Annuli with radii in ratio \(r^2\) give the expansion with \(\nu=\log\theta/\log r>0\). The allowed angular sector contains \(|\arg z|\le\eta\) for some \(\eta>\pi/2\), since \(\Im(-iz)=-\Re z\). Reflection gives \(W(s)=\overline{W_+(\bar s)}\) at the lower singularity.

## Why the limiting amplitude cannot be entire

The inverse chart is defined on a fixed small disk for all large \(m\), and \(u_0=\Psi(\bar\xi)\) is nonzero with size \(O(1/m)\). The slit may be chosen to avoid this point and the negative imaginary ray. The logarithm is normalized by its real values on that ray for the argument \(i B_1u\). An entire \(W_+\) would therefore give the stated branch \(\widetilde U\) agreeing with the escaping germ on a nonempty open set. The initial ordinary and conditional means at index \(-1\) in the proof are correctly normalized. At \(u_0\) the multiplier is zero, giving an open neighborhood of bounded orbits by taking the first updated increment sufficiently small in a disk of contraction.

Each finite pole preimage set is countable by the identity theorem and connectedness after prior deletions, since on the small sector a pole is never hit. The zeros of the candidate continuation are also countable. The open bounded neighborhood contains an undeleted point, reachable by a path in the slit disk avoiding all deleted points. Along the path the modulus of \(m^{t_\infty}\widetilde U\) has positive minimum. Choosing the single late index as in the Picard argument would force escape at the bounded endpoint. This contradiction proves non-entireness, which implies infinitely many nonzero Fourier modes by uniqueness of the Fourier series on the original strip.

## Contour and gamma factor

With \(t=t_-+iz\) the increasing real period traverses the vertical segment downward. Reversing orientation yields the factor \(-i\), and \(e^{-2\pi i k t}=e^{-2\pi i k t_-}e^{2\pi k z}\). The original strip in the new coordinate is \(0<\Re z<2R_*\). For \(\pi/2<\alpha<\eta\) one can first choose a fixed small neighborhood of zero inside the sector of the local expansion. Outside this neighborhood the remainder of the nearest line has a common extension width by compactness and uniqueness of the lower singularity modulo one. Choose \(\epsilon>0\) also small enough that the cut rays meet \(\Re z=-\epsilon\) inside the local neighborhood. The deformed path on the right side of the excised wedge stays either in that sector, inside the original strip, or in the compact extension. The horizontal end integrals cancel since the integrand is \(i\)-periodic for integer \(k\). The vertical pieces on \(\Re z=-\epsilon\) contribute \(O_m(e^{-2\pi\epsilon k})\) after the leading exponential is removed.

The change \(s=2\pi k z\) gives the overall factor
\[
  \frac{-i(2\pi i)}{(2\pi k)^{1+\gamma}}
       =\frac1{(2\pi)^\gamma k^{1+\gamma}}.
\]
The reciprocal gamma sign can be checked directly. Taking the \(j\)-th coefficient inside the integral shifts the periodic variable by \(\log s/T\), giving the factor \(s^{2\pi i j/T}\). Translating the Fourier integration segment back to the real axis is allowed because the vertical displacement is at most \(\alpha/T<\eta/T\). Put \(b=\gamma+2\pi i j/T\). Since \(\Re b>0\), rotating the rays to the two negative banks and shrinking the central arc gives
\[
 \frac{1}{2\pi i}\int_{\mathcal C}e^s s^b\,ds
  =\frac{e^{-i\pi b}-e^{i\pi b}}{2\pi i}\,\Gamma(1+b)
  =\frac1{\Gamma(-b)} .
\]
The lower bank is traversed inward, the upper outward. This verifies both the sign and the frequency in the gamma argument. At a nonnegative integer \(b\) the integral vanishes, in agreement with the reciprocal gamma convention. Only \(j=0\) can be affected. Exponential decay along the fixed rays controls the integral of the remainder with the extra power \(\nu\), and permits extension of the leading integral to infinity with exponentially small error. It also gives holomorphy of \(D\) on \(|\Im y|<(\eta-\alpha)/T\).

## Counting vanishing coefficients

The gamma calculation and non-entireness of \(W\) ensure \(D\) has infinitely many nonzero modes. Thus its real zeros modulo one form a finite set, possibly empty. If the largest multiplicity is \(L\), compactness away from the zeros and local factorization give \(|D(y)|\ge c_m\,\operatorname{dist}(y,D^{-1}(0)\cap\mathbb R)^L\) on the real line. On \(K\le k\le2K\) a vanishing Fourier coefficient forces the argument of \(D\) within \(O_m(K^{-\nu/L})\) of a zero. The arguments traverse an interval of length at most \(\log 2/T\) and consecutive arguments differ in absolute value by \(\log(1+1/k)/T\asymp_m 1/K\). There are at most \(O_m(1+K^{1-\nu/L})\) such indices per block. Summing dyadically gives the stated power saving with \(\delta=\min(1/2,\nu/L)\). If there are no real zeros, compactness gives eventual nonvanishing directly.

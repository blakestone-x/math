# Exact subcritical weighted eigenvalue asymptotics for the imaginary ball: a beta-product constant

Research manuscript, January 2, 2027. Fixed-potential extension of the uniform angular-band matching and all-angle cutoff theorems. No shape-uniform maximization claim.

## Abstract

Let \(d\ge2\) and \(H_h=-h^2\Delta+i\mathbf1_{B(0,1)}\) on \(L^2(\mathbb R^d)\), with the ordinary \(H^2\) domain. For \(\gamma>0\), \(0\le\sigma<d/2\), define
\[
 S_{\gamma,\sigma}(h)=\sum_{E\in\sigma_{\rm d}(H_h)}
   |E|^{-\sigma}\operatorname{dist}(E,[0,\infty))^{\gamma+\sigma}
\]
with algebraic multiplicities. Writing \(A=h^{-2}\), we prove the exact asymptotic
\[
 \lim_{h\downarrow0}
 A^{-(d-\sigma)}(\log A)^{d-2\sigma} S_{\gamma,\sigma}(h)
 =
 \frac{\mathrm B(d-2\sigma,\gamma+\sigma+1)\,
       \mathrm B((d-1)/2,(d-2\sigma+3)/2)}
      {\pi(d-2)!}.
\tag{1}
\]
Thus the leading coefficient, not merely order, is explicitly determined in the full subcritical range for this potential. The proof classifies every physical matching root on the controlling high-momentum scale \(A/\log A\), including roots near the transition to the physical sheet, proves algebraic simplicity within each radial angular-momentum sector, and passes to a uniform angular/radial phase-space Riemann sum. Earlier results of Bögli–Petpradittha–Štampach and Bögli–Petpradittha established the higher-dimensional locality violation for this same potential, including the logarithmic endpoint; these are credited. We use the independently established all-angle upper radius and the uniform annular weighted count to exclude angular grazing on the high scale and control the small-scale remainder. No exact coefficient at \(\sigma=d/2\) is asserted here.

## 1. Setup, prior scope and imported estimates

Write \(A=h^{-2}\) and \(L=A/\log A\) for large \(A\). Let \(E\) be a discrete eigenvalue, repeated algebraically. Boundedness and compact support of the potential give discrete spectrum outside \([0,\infty)\). The eigenfunction identities yield
\[
 \operatorname{Re}E=h^2\|\nabla u\|^2>0,\qquad
 0<\operatorname{Im}E=\|\mathbf1_{B(0,1)}u\|^2\le1.
\tag{2}
\]
Thus \(\delta(E)=\operatorname{Im}E\). In a spherical-harmonic sector of degree \(\ell\ge0\), let \(\nu=\ell+(d-2)/2\). Set \(s^2=A(E-i)\), \(k^2=AE=s^2+iA\), taking the roots with positive real part and \(\operatorname{Im}k>0\). Denote \(K=\operatorname{Re}s>0\). Then
\[
 -A/(2K)<\operatorname{Im}s\le0,\qquad
 |\operatorname{Im}s|<K.
\tag{3}
\]
The exact radial matching condition is
\[
 sJ_\nu'(s)H_\nu^{(1)}(k)
       -k(H_\nu^{(1)})'(k)J_\nu(s)=0 .
\tag{4}
\]
Interior and exterior regular solutions are as in the angular-band proof [LB27], §2; by the radial ODE and the ordinary \(H^2\) domain, (4) is necessary for a physical eigenvalue and sufficient when \(\operatorname{Im}E>0,\operatorname{Re}E>0\), with the physical branch of \(k\).

We explicitly import three previously established results (their proofs and exact scope are given in the referenced manuscripts, not repeated here):

* [UP27], Eq. (5.2), (6.2): in the unscaled variable \(\lambda=AE=k^2\), the total algebraic eigenvalue count in an annulus \(r\le|\lambda|^{1/2}\le2r\), \(r\ge\sqrt A\), is at most \(C_d r^d\) up to the physical radius bound; the weighted sum on \(|\lambda|\le A\) is at most \(C_{d,\gamma,\sigma}A^{\gamma+d/2}\). These are the previous uniform compact-support upper estimates for the unit support/unit norm class, not specific to the ball.
* [LB27], Theorem 1 and §3–4, Theorem 3 proof: separate uniform incoming/outgoing Hankel estimates in any fixed non-grazing ratio \(\nu/K\le\kappa<1\), including the complex-ray WKB construction and relative reflection equation. More explicitly, for analytic \(q(z)=\sqrt{1-(\nu^2-1/4)/z^2}\), \(p(z)=zq(z)\), and primitive \(\Phi(z)\) with derivative \(q(z)\) and asymptote \(z-\pi\nu/2-\pi/4\), the exact condition (4) becomes
\[
 e^{2i\Phi(s)}=4i\,p(s)^2/A\,(1+\epsilon(s)),
\qquad
 |\epsilon(s)|\le C_\kappa(A/K^2+K/A+1/K)
\tag{5}
\]
in a complex neighborhood near \(K\) if \(A/K^2\) and \(K/A\) are small; both Hankel functions are nonzero there. The phase is real on the positive-real non-grazing interval. This follows directly from [LB27] Eq. (20)–(22), with arbitrary fixed \(\kappa<1\) by the identical complex-ray estimate proved in its Theorem 3. Constants may depend on \(\kappa\).
* [UB27], Theorem 1, §§3–5 and the exact radius constant extension [RC27], upper proof: the ball has \(K\le C L\) for every discrete eigenvalue. For comparable orders \(K/2\le\nu\le2K+2\) its turning-point Wronskian upper bound, refined near grazing, is
\[
 \frac2\pi \le C B K^{-1/3}
       \exp\!\left(C B\sqrt{1-\kappa+B/K}\right),
 \quad B=1+A/K,
 \quad \kappa K\le\nu\le2K+2,\ \frac12\le\kappa<1.
\tag{6}
\]
The constants in this bound are independent of \(\kappa\uparrow1\), provided \(K\to\infty\), \(B=O(\log K)\). This is [RC27] Eq. (D5)–(D6), the Airy product estimate on a fixed compact dimensionless argument neighborhood. The large-order recurrence exclusion of [UB27] §5 holds for all \(\nu\ge2K+2\) whenever \(B/K=o(1)\). These two exclusions have proofs with \(B\le C_*\log K\) for any fixed \(C_*\), not just the special constant used in [RC27]; the Airy strip \(|\operatorname{Im}w|\lesssim B K^{-1/3}\to0\), Cauchy disks and recurrence all have that precise scope.

The earlier work [CF24] posed the higher-dimensional locality question, answered for this same imaginary ball by [BPS25, BP25]. [BP25] proved all strictly smaller fixed subcritical powers and the critical logarithmic lower bound. [LB27, UB27] obtain the exact subcritical logarithmic *order* for this same potential; [RC27] proves its radius leading constant. Equation (1) is the additional leading coefficient of the entire subcritical sum; it does not claim a first answer to the locality question or an exact asymptotic for general compactly supported potentials.

## 2. Negligible small momenta and uniform high-scale angular restriction

Fix for the moment an arbitrary \(0<\eta<1/4\). Let \(S_{<\eta}(h)\) be the contribution from eigenvalue occurrences with \(K<\eta L\). This restriction is independent of angular sector because \(K\) is determined by the energy. By (3),
\[
 |k|^2=|s^2+iA|\le |s|^2+A\le2K^2+A .
\]
For \(K<\eta L\), \(|k|\le 2\eta L\) for sufficiently large \(A\), since \(L/\sqrt A\to\infty\) and \(\eta\) is fixed. By (2), \(\delta(\lambda)=A\delta(E)\le A\). Hence on a shell \(r\le|\lambda|^{1/2}\le2r\), \(r\ge\sqrt A\), each unscaled summand is at most \(C A^{\gamma+\sigma} r^{-2\sigma}\). The imported annular count and weighted low-energy estimate yield
\[
 A^{-\gamma} \sum_{|k|\le2\eta L}
   |\lambda|^{-\sigma}\delta(\lambda)^{\gamma+\sigma}
 \le C_{d,\gamma,\sigma}\big(A^{d/2}+A^\sigma(\eta L)^{d-2\sigma}\big).
\tag{7}
\]
Indeed the dyadic geometric series of \(r^{d-2\sigma}\) is bounded by a constant times its largest shell because \(d-2\sigma>0\). The factor \(A^{-\gamma}\) converts the unscaled eigenvalue weight to the physical one. The scale in (1) is
\[
 \mathcal N_A
 = A^{d-\sigma}(\log A)^{-(d-2\sigma)}
 = L^d(A/(\log A)^2)^{-\sigma}=A^\sigma L^{d-2\sigma}.
\tag{8}
\]
Therefore
\[
 \limsup_{A\to\infty} S_{<\eta}(h)/\mathcal N_A
 \le C_{d,\gamma,\sigma}\,\eta^{d-2\sigma}.
\tag{9}
\]
The constant here is independent of \(\eta\). This establishes the required negligible small-momentum contribution as \(\eta\downarrow0\) after \(A\to\infty\).

For the remaining physical eigenvalues \(K\ge\eta L\), [UB27] gives \(K\le M L\) for some fixed \(M>2\) (choose \(M\) strictly larger than the upper cutoff constant). Then \(B=1+A/K\le1+\eta^{-1}\log A\le1+2\eta^{-1}\log K\) for all large \(A\). Choose \(\kappa_0\in(1/2,1)\) sufficiently close to 1 that the constant \(C\) in (6) satisfies \(2\eta^{-1} C\sqrt{1-\kappa_0}<1/12\). Also require \(\kappa_0>\sqrt{1-\eta^2}\). These are compatible since both are strict and \(\eta>0\). For a physical root with \(\nu\ge\kappa_0 K\) and \(\nu\le2K+2\), the right side of (6) would be at most \(C(1+\log K)K^{-1/6}\to0\), a contradiction. For larger orders the same large-order recurrence exclusion applies, as \(B/K=o(1)\). We have proved:
\[
 \eta L\le K\le ML\quad\Longrightarrow\quad
       \nu<\kappa_0 K
       \quad\text{in every angular sector carrying a physical root}.
\tag{10}
\]
This is why the whole controlling scale can be analyzed with the non-grazing matching equation, not merely a selected angular band.

## 3. Classification of every high-scale physical radial root

Choose \(\kappa_1\) strictly between \(\kappa_0\) and 1, and \(\kappa_2\) strictly between \(\kappa_1\) and 1, fixed thereafter. For each allowed real order \(\nu=\ell+(d-2)/2\), consider real phase points \(r=r_{\nu,j}>0\) satisfying
\[
 \Phi_\nu(r)=\pi j+\pi/4,\qquad
 \tfrac12\eta L\le r\le (M+1)L,\qquad
 \nu\le\kappa_1 r .
\tag{11}
\]
The real branch is defined throughout this range, even for \(\nu=0\) (then \(\nu^2-1/4=-1/4\)). In each non-grazing interval, \(q_\nu(r)=\Phi_\nu'(r)\) is real, bounded below by a fixed positive constant and above by \(1+O(L^{-2})\), with constants independent of \(\nu\). Consequently consecutive phase points in the interval have bounded spacing above and below. Set
\[
 L_{\nu,j}=\log(4p_\nu(r)^2/A),\qquad
 s_{\nu,j}^{0}=r-i\,L_{\nu,j}/(2q_\nu(r)).
\tag{12}
\]
Uniformly throughout (11), \(p_\nu(r)^2=r^2-(\nu^2-1/4)\asymp_{\eta,\kappa_1,M} L^2\), so \(L_{\nu,j}=\log A-2\log\log A+O_{\eta,\kappa_1,M}(1)>0\) for sufficiently large \(A\).

We claim:

(a) For every center (12), there is exactly one simple matching root in a fixed sufficiently small complex disk about it, and its distance to the center tends uniformly to zero. The energy of that root is an actual discrete radial eigenvalue if and only if \(\operatorname{Im}E>0\); a root below or on the continuous axis is not counted here.

(b) Every physical radial root with \(K\in[\eta L,ML]\) belongs to one of these disks, and different centers of the same angular order give different roots.

(c) If \(t=r/L,\ l=\nu/L,\ q(t,l)=\sqrt{1-(l/t)^2}\), then uniformly over these centers,
\[
 \frac{\operatorname{Re}E_{\nu,j}}{A/(\log A)^2}=t^2+o(1),\qquad
 \operatorname{Im}E_{\nu,j}=1-\frac{t}{q(t,l)}+o(1).
\tag{13}
\]

**Proof.** For complex arguments within fixed small disks about (12), the real part is \(\asymp L\), and \(|\operatorname{Im}s|=O_{\eta,\kappa_1,M}(\log A)\). The disk lies in a uniform non-grazing complex neighborhood with ratio bounded by a slightly larger fixed \(\kappa_2<1\), using the \(O(1)\) disk radius and \(L\to\infty\). Also \(k=s\sqrt{1+iA/s^2}\) has real part \(\asymp L\), \(|k-s|=O(\log A)\) and remains in the same kind of non-grazing neighborhood whether or not \(k\) is physical. Thus the uniform relative equation (5) holds with
 \(\epsilon(s)=o(1)\) uniformly, since \(A/L^2=(\log A)^2/A\to0\) and \(L/A=(\log A)^{-1}\to0\). The q derivative bound \(|q_\nu'|\lesssim 1/L\) gives the uniform Taylor expansion
\[
 \Phi_\nu(s)=\Phi_\nu(r)+q_\nu(r)(s-r)+O((\log A)^2/L),
\tag{14}
\]
and \(p_\nu(s)^2/p_\nu(r)^2=1+O(\log A/L)\). By (11), (12), the normalized matching equation from (5), after division by \(4i p_\nu(r)^2/A\), becomes
\[
 e^{2i q_\nu(r)(s-s_{\nu,j}^{0})}-1+o(1)=0
\tag{15}
\]
uniformly on each fixed sufficiently small circle centered at \(s_{\nu,j}^0\). For every fixed radius \(0<\rho<1/4\), the displayed main function has exactly one simple zero inside, and is bounded below on the circle uniformly in all \(q_\nu(r)\) in the fixed compact positive range (its other zeros have distance \(\pi/q_\nu(r)>1\)). Rouché gives precisely one root counted with analytic multiplicity. Applying the same comparison for arbitrarily small fixed \(\rho\) shows the root's distance to the center tends to zero uniformly. Its real part is positive; its energy has positive real part for large \(A\), since \(\operatorname{Re}s\asymp L\) and \(|\operatorname{Im}s|=O(\log A)\). If \(\operatorname{Im}E>0\), the branch \(k\) chosen above has positive real and imaginary parts, hence is physical, and (4) produces an actual radial eigenfunction. If \(\operatorname{Im}E\le0\), the energy is either on the essential positive axis or below it, and is not a discrete eigenvalue of this operator by (2). This proves (a). The fixed disks for different centers in the same angular sector are disjoint by the lower bound on their real spacing.

Conversely, for any physical root with \(K\in[\eta L,ML]\), (10) gives \(\nu<\kappa_0 K\). Write \(s=K+iY\), \(Y=O(\log A)\) by (3). Then (5) holds, with the same uniform error tending to zero. Since \(p_\nu(s)^2\) is close in relative value to the positive real \(p_\nu(K)^2\), we may take its principal logarithm; since \(1+\epsilon\) is close to 1, its principal logarithm is \(o(1)\). Taking logarithms of (5) gives, for some integer \(j\),
\[
 2i\Phi_\nu(s)
 =\log(4p_\nu(s)^2/A)+i\pi/2+\log(1+\epsilon(s))+2\pi i j.
\tag{16}
\]
Expanding around \(K\) as in (14), and using
\(\log(p_\nu(s)^2/p_\nu(K)^2)=O(\log A/L)=o(1)\), equating real and imaginary parts gives
\[
 \Phi_\nu(K)=\pi j+\pi/4+o(1),\qquad
 -2 q_\nu(K)Y=\log(4p_\nu(K)^2/A)+o(1).
\tag{17}
\]
Because \(q_\nu\) is positively bounded below in the uniform non-grazing neighborhood, there is a unique real phase point \(r_{\nu,j}=K+o(1)\), with the uniform error tending to zero. Explicitly the monotone real phase maps a fixed-size interval about \(K\) onto an interval of phase length bounded below, which contains the target value for all large \(A\); the derivative lower bound controls the displacement by the phase error. By the margins \(\kappa_0<\kappa_1\) and \([\eta L,ML]\Subset[\eta L/2,(M+1)L]\), this phase point lies in (11). The derivative of \(\log(4p_\nu(K)^2/A)/(2q_\nu(K))\) is \(O(\log A/L)=o(1)\) there. Thus (17) implies \(Y=-L_{\nu,j}/(2q_\nu(r_{\nu,j}))+o(1)\), uniformly. The physical root belongs to the unique Rouché disk of that center. This proves (b).

Finally \(s=r-iL_{\nu,j}/(2q_\nu(r))+o(1)\) uniformly, and
\[
 q_\nu(r)=\sqrt{1-(l/t)^2+1/(4r^2)}=q(t,l)+O(L^{-2})
\]
with \(q(t,l)\) positively bounded below. Also \(L_{\nu,j}/\log A\to1\) uniformly by (12). Since \(E=s^2/A+i\), \(\operatorname{Re}E=r^2/A+O((\log A)^2/A)+o(L/A)\) and \(\operatorname{Im}E=1-r L_{\nu,j}/(Aq_\nu(r))+o(1)\). Equations (8), (11) imply precisely (13). \(\square\)

The criterion \(\operatorname{Im}E>0\) in (a) is exact, not an asymptotic sheet identification by sign of \(1-t/q\). The limiting threshold \(t=q\) will be handled by continuity of the positive-part weight, so uniform sign convergence at that threshold is not needed.

## 4. Algebraic simplicity in each radial sector

We justify that the radial root count above is the algebraic count, not merely a geometric lower count. Consider a physical root in the high region of §3, in a fixed spherical harmonic. On the radial space after multiplication by \(r^{(d-1)/2}\) (unitary to \(L^2(0,\infty)\)), the differential expression is
\[
 -h^2\frac{d^2}{dr^2}+h^2(\nu^2-1/4)r^{-2}
       +i\mathbf1_{(0,1)}(r)
\]
with the regular origin condition inherited from the global \(H^2\) domain (Friedrichs condition for the real angular radial Laplacian). Split at \(r=1\) by imposing Dirichlet conditions on both sides, with the same origin and infinity conditions. The interior Dirichlet eigenvalues have imaginary part exactly 1 (the real Dirichlet radial operator plus \(i\)), and the exterior split operator is self-adjoint. Thus the split resolvent is analytic near any high-scale physical eigenvalue, since it has \(0<\operatorname{Im}E<1\). In fact (13) for physical roots with \(K\ge\eta L\) gives \(\operatorname{Im}E\le1-\eta/2\) for large \(A\).

Near the root energy the regular interior and decaying exterior standard homogeneous solutions, as functions of \(r\), are analytic in energy and their values at \(r=1\) are nonzero. For the exterior function nonvanishing follows from the Hankel approximation in §3; for interior \(J_\nu(s)\ne0\) at a match, otherwise (4) and nonvanishing of \(H_\nu^{(1)}(k)\) would force \(J_\nu'(s)=0\), impossible for a nontrivial Bessel solution at nonzero \(s\). Nonvanishing persists locally. Normalize each homogeneous solution to have value 1 at the split radius and denote them by \(v_-(E,r)\) and \(v_+(E,r)\). On the unitary radial space the difference of their outgoing \(r\)-derivatives in the direction of increasing \(r\) is, up to the canceled common derivative of the radial prefactor,
\[
 \Delta(E)=sJ_\nu'(s)/J_\nu(s)-
                  k(H_\nu^{(1)})'(k)/H_\nu^{(1)}(k).
\tag{18}
\]
It is analytic near the energy and zero precisely at the match. The numerator (4) has analytic zero order one by the one-zero Rouché result in (15) and the nonvanishing analytic factors through which (5) was obtained. The coordinate \(E\mapsto s\) is analytic locally with nonzero derivative, because \(E=s^2/A+i\) and \(s\ne0\). Thus \(\Delta\) has a simple zero in \(E\).

For an inhomogeneous radial source \(f\in L^2\), first solve with the separated Dirichlet resolvent on the two half-intervals to obtain \(u_D(E)\) with both boundary values zero at 1. Then the full resolvent, if defined, is obtained by adding a common boundary value \(c(E)\) times the two normalized homogeneous solutions to make the derivative at 1 match. The derivative mismatch of \(u_D(E)\) is an analytic bounded linear functional of \(f\) (local \(H^2\) regularity on either side of 1 gives the first-derivative trace, continuously in the graph norm; the split resolvents are analytic in that norm by their resolvent identity). Solving the scalar derivative condition gives \(c(E)\) equal to this mismatch divided, with the appropriate sign, by \(\Delta(E)\). The piecewise homogeneous normalized solution is an analytic \(L^2\)-valued function locally: its interior regularity at zero is inherited from the regular Bessel solution and its exterior decays exponentially at infinity uniformly for a sufficiently small neighborhood of the fixed nonreal energy. This gives the standard exact rank-one resolvent correction with scalar denominator \(\Delta(E)\), in particular at most a simple pole. There is at most one eigenfunction up to scalar in this radial harmonic copy because each interior and exterior allowed solution is one dimensional and the matching fixes their relative coefficient. Hence the pole is simple and the algebraic multiplicity is one (for an isolated finite-multiplicity eigenvalue, resolvent pole order equals the largest Jordan block length).

Finally the orthogonal spherical harmonic projections commute with the full resolvent and its Riesz spectral projections. Thus algebraic multiplicities add between sectors and the \(m_d(\ell)\) harmonic copies of a given radial root. Accidental energy equalities between different \(\ell\) do not affect the sum calculation. This proves the claimed exact multiplicity count at this high scale.

## 5. Uniform Riemann sum and the limiting integral

Define the continuous positive-part limiting weight on the compact non-grazing region used in (11):
\[
 W(t,l)= t^{-2\sigma}
       \left(1-\frac{t}{\sqrt{1-(l/t)^2}}\right)_+^{\gamma+\sigma},
 \qquad t\in[\eta/2,M+1],\quad 0\le l\le\kappa_1 t.
\tag{19}
\]
Here \(x_+=\max(x,0)\). Since \(\gamma+\sigma>0\), this function is continuous also at the physical threshold \(t=q(t,l)\). For each center in (11), count its actual physical radial contribution if the root is physical, and zero otherwise. By §3(a), (13), after the common factor \((A/(\log A)^2)^{-\sigma}\) is removed, its contribution converges **uniformly** to \(W(t,l)\): the real part in this scaling tends to \(t^2>0\) locally uniformly on the compact annulus, and the imaginary part tends uniformly to \(1-t/q(t,l)\). The positive-part weight gives zero exactly for a nonphysical root and tends continuously to zero at the threshold. Thus no special root-separation argument at that threshold is required.

We now compute the number and the normalized weighted density of all these centers. By (8) and the algebraic multiplicity statement, the contribution from the physical interval \(\eta L\le K\le ML\), divided by \(\mathcal N_A\), equals, up to \(o(1)\),
\[
 L^{-d}
 \sum_{\substack{\nu=\ell+(d-2)/2\\0\le\nu\le \kappa_1 ML}}
 m_d(\ell)
 \sum_{\substack{j:\,\eta\le r_{\nu,j}/L\le M\\
                    \nu\le\kappa_1 r_{\nu,j}}}
    W(r_{\nu,j}/L,\nu/L).
\tag{20}
\]
We explain the harmless domain changes and the uniform error. Every physical root in the interval is associated to a center in the larger interval (11), with \(K-r=o(1)\). Centers with \(r/L\) outside \([\eta,M]\) can therefore contribute only within \(o(1)\) distance in **unscaled** \(r\) of either endpoint. Since the radial phase points are separated by a fixed positive distance, there are \(O(1)\) such possible centers per angular order, uniformly. Conversely any center satisfying the inner interval has a unique matching root, counted exactly when physical; if the root is just outside the physical interval its center again lies in one of these narrow endpoint bands. In total these discrepancies are \(O(L^{d-1})\) harmonic-multiplicity occurrences, because the angular multiplicity sum for \(\nu=O(L)\) is \(O(L^{d-1})\) and the per-order band count is bounded. Their normalized weights are bounded by a fixed constant, so they are \(o(1)\) after the \(L^{-d}\) normalization. All physical high-scale roots satisfy \(\nu<\kappa_0 K\) by (10), hence every center of one satisfies \(\nu<\kappa_1 r\) by the strict margin and \(K-r=o(1)\). There is no omitted high-angle physical root.

The total number of centers in (11), counting harmonic multiplicities, is \(O(L^d)\): \(O(L)\) real phase points per angular order, and \(O(L^{d-1})\) total harmonic multiplicities. Therefore the uniform \(o(1)\) approximation of each scaled summand indeed contributes only \(o(1)\) to (20).

For fixed allowed \(l=\nu/L\), the real phase-point grid on
\[
 I_l=[\eta,M]\cap[l/\kappa_1,\infty)
\]
has uniform bounded unscaled spacing, and exactly \(\pi\) phase advance between consecutive points. Define \(Q_\nu(t)=q_\nu(Lt)\), which satisfies \(Q_\nu(t)\to q(t,l)=\sqrt{1-(l/t)^2}\) uniformly on \(I_l\), since \(t\ge\eta\) and \(l/t\le\kappa_1\). With \(K=Lt\), the phase increment identity is
 \(\int_{r_{\nu,j}/L}^{r_{\nu,j+1}/L} Q_\nu(t)\,dt=\pi/L\).
Uniform continuity of \(W\) on the fixed compact domain and mesh \(O(1/L)\) imply, uniformly for the allowed \(l\),
\[
 \frac1L\sum_{j:r_{\nu,j}/L\in I_l} W(r_{\nu,j}/L,l)
 =\frac1\pi\int_{I_l} W(t,l) q(t,l)\,dt+o(1).
\tag{21}
\]
Indeed associate each point except possibly the last to the interval between it and the next point. On full intervals the exact phase integral yields the left Riemann sum up to the uniform modulus of continuity times total \(O(1)\) phase mass. The two endpoint partial intervals contribute \(O(1/L)\), also when the interval contains at most one point or is empty. Replacing \(Q_\nu\) by \(q\) is uniformly \(o(1)\). This proves (21) without assuming a fixed angular parameter.

For \(d\ge3\), the exact spherical harmonic dimension is
\[
 m_d(\ell)=\frac{(2\ell+d-2)(\ell+d-3)!}{\ell!(d-2)!},
\]
a polynomial in \(\ell\) of degree \(d-2\) with leading coefficient \(2/(d-2)!\) (for \(d=3\) the empty product equals 1). Since \(\nu=\ell+(d-2)/2\), it follows uniformly on the indicated bounded angular scale that
\[
 L^{-(d-2)}m_d(\ell)
       =\frac{2}{(d-2)!} l^{d-2}+o(1).
\tag{22}
\]
For \(d=2\), \(m_2(\ell)=2\) for \(\ell\ge1\) and \(m_2(0)=1\), so (22) holds with \(l^0=1\) except at the single order \(0\), whose normalized total contribution tends to zero by (21). The grid \(l=\nu/L\) has spacing \(1/L\) and starts within \(O(1/L)\) of zero. Since \(W q\) is continuous on its compact domain, the integral in (21) is a continuous function of \(l\) over the bounded angular interval: \(I_l\) has continuous endpoints when nonempty, and shrinks to zero length at its upper edge. Hence the outer standard Riemann sum, using (22), yields the limit of (20):
\[
 \lim_{A\to\infty}
  S_{\eta L\le K\le ML}(h)/\mathcal N_A
 =\frac{2}{\pi(d-2)!}
       \int_\eta^M\int_0^{\kappa_1 t}
       l^{d-2}t^{-2\sigma} q(t,l)
                (1-t/q(t,l))_+^{\gamma+\sigma}\,dl\,dt .
\tag{23}
\]
The integral does not depend on the auxiliary cutoff \(\kappa_1\) for this \(\eta\): when \(t\ge\eta\), the integrand is zero for \(l/t\ge\sqrt{1-\eta^2}<\kappa_0<\kappa_1\). It also vanishes for \(t\ge1\) because \(q\le1\). Thus we may replace the upper t limit by 1 and l limit by t, using value zero at \(q=0\). This last replacement adds only a zero-integrand region; there is no singular non-grazing approximation at \(l/t=1\).

## 6. Removal of the low cutoff and evaluation of the constant

Set \(\rho=l/t\), \(q=\sqrt{1-\rho^2}\). In (23) the l-integration becomes \(dl=t\,d\rho\). The integrand without its nonnegative positive-part factor is bounded by \(t^{d-1-2\sigma}\rho^{d-2}\), which is integrable on \((0,1)^2\) precisely for the present \(\sigma<d/2\) (and \(d\ge2\)). Therefore the limit of the integral as \(\eta\downarrow0\) exists and equals
\[
 C_{d,\gamma,\sigma}
 =\frac{2}{\pi(d-2)!}
   \int_0^1 \rho^{d-2}\sqrt{1-\rho^2}
      \int_0^{\sqrt{1-\rho^2}}
        t^{d-1-2\sigma}
       \left(1-\frac{t}{\sqrt{1-\rho^2}}\right)^{\gamma+\sigma}
                  dt\,d\rho .
\tag{24}
\]
On the other hand the exact contribution of the discarded low portion is bounded by (9), and no physical roots occur above \(ML\) by [UB27]. Since all weights are nonnegative, the difference between the full normalized sum and the high portion has limsup bounded by a constant times \(\eta^{d-2\sigma}\to0\); the high portion limit is (23) for each fixed \(\eta\). Hence the full normalized sum converges to (24).

In the inner integral of (24) substitute \(t=q u\), \(q=\sqrt{1-\rho^2}\). This gives
\(q^{d-2\sigma}\mathrm B(d-2\sigma,\gamma+\sigma+1)\), with \(\mathrm B(a,b)=\int_0^1 u^{a-1}(1-u)^{b-1}\,du\). The remaining integral is
\[
 \int_0^1 \rho^{d-2}
         (1-\rho^2)^{(d-2\sigma+1)/2}\,d\rho
 =\frac12\,\mathrm B\big((d-1)/2,(d-2\sigma+3)/2\big),
\]
by the substitution \(\rho^2=v\). Multiplying the factors gives precisely (1). Every beta parameter is positive in the specified range. This completes the exact asymptotic of the weighted sums for the unit imaginary ball.

In terms of \(h\), the equivalent statement is
\[
 \lim_{h\downarrow0} h^{2d-2\sigma}
      (\log(1/h))^{d-2\sigma}S_{\gamma,\sigma}(h)
 =2^{-(d-2\sigma)} C_{d,\gamma,\sigma}.
\tag{25}
\]
The normalization factor 2 arises only from \(\log A=2\log(1/h)\). We assert no matching leading constant in the critical case, where the small-scale integral is not negligible, and no supremum over arbitrary potentials.

## References

[CF24] J.-C. Cuenin and R. L. Frank, *Open problem: Violation of locality for Schrödinger operators with complex potentials*, arXiv:2409.11285v1, §2.1 Question 2 and subsequent optimal-power question. https://arxiv.org/abs/2409.11285.

[BPS25] S. Bögli, S. Petpradittha, F. Štampach, *On Lieb–Thirring inequalities for multidimensional Schrödinger operators with complex potentials*, arXiv:2510.02192, Theorem 1, https://arxiv.org/abs/2510.02192.

[BP25] S. Bögli and S. Petpradittha, *Optimal Lieb–Thirring type inequalities for Schrödinger and Jacobi operators with complex potentials*, arXiv:2510.02288v1, Introduction, §2.1 Corollaries 2.3, 2.5, 2.7 and Remarks 2.6, 2.8, https://arxiv.org/html/2510.02288v1. Exact previous affirmative higher-dimensional question and lower bounds with same ball.

[UP27] *Optimal semiclassical power and critical logarithm for bounded compactly supported complex Schrödinger potentials in all dimensions*, Jan 1 2027, §5.2 and Eq. (6.2). Immutable source https://github.com/blakestone-x/math/blob/009b71bda13644bcf6a52aa36a9e737991eaf20e/Mathematical-Physics/CueninFrank-BogliPetpradittha-ComplexSchrodingerSemiclassicalLocality-OptimalCompactSupportAllDimensionsWeightedEigenvaluePower-20270101/paper.md . Imported annular and weighted low-energy upper estimates.

[LB27] *A logarithmic-loss refinement for semiclassical eigenvalue sums of an imaginary ball: uniform angular-mode matching and sharp non-grazing growth*, Jan 2 2027, Theorem 1, §§3–4, Theorem 3. Immutable source https://github.com/blakestone-x/math/blob/44a1689f3096faf1d6a0250e65af72222fc43c9e/Mathematical-Physics/CueninFrank-BogliPetpradittha-ImaginaryBall-LogarithmicLossRefinement-UniformAngularMatching-SharpNonGrazingGrowth-20270102/proof.md. Imported uniform complex-ray WKB and matching equation.

[UB27] *Exact leading spectral radius and logarithmic order of weighted eigenvalue sums for the imaginary ball*, Jan 2 2027, §§2–5 Theorem 1, imported all-angle cutoff and large-order recurrence. Immutable source https://github.com/blakestone-x/math/blob/37bb485de12a772200df3ae0cc8c354ea0b020d6/Mathematical-Physics/CueninFrank-BogliPetpradittha-ImaginaryBall-ExactAllAngularSpectralRadiusAndSubcriticalLogarithmicAsymptoticOrder-20270102/proof.md.

[RC27] Same immutable combined paper [UB27], §7, upper proof Eq. (D5)–(D6), imported strengthened uniform turning-point product estimate. Immutable source https://github.com/blakestone-x/math/blob/37bb485de12a772200df3ae0cc8c354ea0b020d6/Mathematical-Physics/CueninFrank-BogliPetpradittha-ImaginaryBall-ExactAllAngularSpectralRadiusAndSubcriticalLogarithmicAsymptoticOrder-20270102/proof.md.


## Verification and scope record

Three independent cold audits (Director, prior-art reviewer, discovery reviewer) reconstructed the full 28,885-byte mathematical proof, including complete high-scale matching-root exhaustion, radial algebraic multiplicity, the uniform two-dimensional Riemann sum, negligibility of the low scale, and beta factors. All passed. The pinned lower/non-grazing and all-angle/leading-radius predecessors passed independent audits and their numerical diagnostics. The prior-art review directly compared CF24 and BP25, screened live WRS (14,045 records) and AIRR (5,362 records) at 07:58 UTC, and made focused current searches for exact fixed-ball spectral-radius and weighted leading asymptotics: no matching beta constant was identified. CF24 Question 2 and the endpoint order are prior results, not novelty claims. The result here is the leading constant at every subcritical weight for this specific fixed ball.

# A logarithmic-loss refinement for semiclassical eigenvalue sums of an imaginary ball: uniform angular-mode matching and sharp non-grazing growth

Research manuscript, January 2, 2027.

## Abstract

Bögli–Petpradittha–Štampach and Bögli–Petpradittha resolved the higher-dimensional locality-violation question of Cuenin–Frank using imaginary ball potentials. We sharpen the later polynomial lower bound, replacing the arbitrary positive-power loss by an explicit logarithmic loss, through uniform Hankel matching for angular orders comparable to the radial momentum. For \(d\ge2\), set \(H_h=-h^2\Delta+i\,\mathbf1_{\{|x|<1\}}\), let \(E_j(h)\) be its discrete eigenvalues with algebraic multiplicities, and \(\delta(E)=\operatorname{dist}(E,[0,\infty))\). For \(\gamma>0\), \(0\le \sigma<d/2\),
\[
 \sum_j |E_j(h)|^{-\sigma}\delta(E_j(h))^{\gamma+\sigma}
 \ \gtrsim_{d,\gamma,\sigma}\ 
 h^{-2d+2\sigma}(\log(1/h))^{-(d-2\sigma)} .
\tag{1}
\]
The endpoint lower bound \(c_{d,\gamma}h^{-d}\log(1/h)\) is already known; our angular-band proof also recovers it. The stronger uniform count gives at least \(c_dK^d\) eigenvalues with real part comparable to \(h^2K^2\) and imaginary part between \(1/2\) and \(1\), for every \(C/h\le K\le c/(h^2\log(1/h))\). We prove separate incoming and outgoing Hankel approximations by complex-ray Volterra integration, preserving the needed small reflection coefficient. A matching upper radius cutoff holds in any fixed non-grazing angular region, giving exact logarithmic order of the weighted sum restricted to that region, using the previously established uniform annular eigenvalue upper estimate. The unrestricted all-angle upper logarithmic factor remains undetermined here.

## 1. Exact prior scope and statement

The primary source [CF24] is Jean-Claude Cuenin and Rupert L. Frank, *Open problem: Violation of locality for Schrödinger operators with complex potentials*, arXiv:2409.11285v1, September 17, 2024, §2.1 Question 2, equation (11), https://arxiv.org/html/2409.11285v1#S2.SS1. It asked, for every \(d\ge2,\gamma>0,0\le\sigma\le d/2\), for a fixed \(V\in L^{\gamma+d/2}(\mathbb R^d)\) whose weighted eigenvalue sum grows faster than \(h^{-d}\). This question was already answered by Bögli–Petpradittha–Štampach [BPS25] and Bögli–Petpradittha [BP25]; the latter explicitly identify [CF24] Question 2 in their introduction and use the same imaginary ball. No first resolution of Question 2, or first use of the imaginary ball, is asserted. Their Corollaries 2.5, 2.7 and Remarks 2.6, 2.8 (actual arXiv:2510.02288v1, §2.1) give, in our notation, the previously known endpoint \(c h^{-d}\log(1/h)\), and for every fixed \(0<\varepsilon<1\), the lower bound \(c_{\varepsilon}h^{-d-\varepsilon(d-2\sigma)}\) below the endpoint. Their growing angular/radial index sets in §2.2 impose \(\nu/j\to0\) (Lemma 2.14 and the displayed \(O(g(h)^2)\) estimate in the proof of Lemma 2.14, with \(g(h)\to0\)). The present uniform angular bands \(\nu\asymp K\) and larger radial momenta \(K\asymp h^{-2}/\log(1/h)\) yield the quantitative improvement (1). The earlier one-dimensional logarithmic example [BS21], precise one-dimensional step counts [C22], and [C22] §7 spherical step matching are important antecedents.

The separately established all-dimensional compact-support upper bound [UP27] gives \(C h^{-2d+2\sigma}\) below the endpoint, the optimal \(C h^{-d}\log(1/h)\) at the endpoint, and \(C h^{-d}\) above the endpoint. Its abstract and §7 explicitly credit [BP25] for the prior lower bounds and do not assert a specific optimal multiplicative logarithmic correction below the endpoint. The new contribution here narrows that gap to the factor \((\log(1/h))^{d-2\sigma}\), proves the uniform angular-band count, and determines the exact logarithmic order in every fixed non-grazing angular sector. This does not concern [CF24] Question 1 for arbitrary \(L^p\) potentials.

Throughout, \(h\in(0,e^{-1})\), \(\Lambda=\log(1/h)\), \(A=h^{-2}\), and \(V=i\mathbf1_{B(0,1)}\). We use the ordinary closed operator with domain \(H^2(\mathbb R^d)\). Multiplication by \(V\) is bounded, and \(V(-\Delta+1)^{-1}\) is compact by local Rellich compactness. Thus off \([0,\infty)\) the spectrum consists of isolated eigenvalues of finite algebraic multiplicity (analytic Fredholm theory; the negative real half-axis contains resolvent points sufficiently far left, by a Neumann series). For any normalized eigenfunction,
\[
 \operatorname{Re}E=h^2\|\nabla u\|^2\ge0,\qquad
 \operatorname{Im}E=\int_{|x|<1}|u(x)|^2\,dx\in[0,1].
\tag{2}
\]
We will construct eigenvalues with imaginary part at least \(1/2\). Counting linearly independent eigenfunctions is sufficient for a lower bound on total algebraic multiplicities.

**Theorem 1.** There exist absolute positive constants \(C_0,c_0\), and positive dimension-dependent constants \(h_0(d),c_d\), such that whenever \(0<h<h_0(d)\) and
\[
 C_0 h^{-1}\le K\le c_0 h^{-2}/\Lambda ,
\tag{3}
\]
there are at least \(c_d K^d\) eigenvalues, with algebraic multiplicities, in
\[
 \tfrac12 h^2 K^2\le \operatorname{Re}E\le 5h^2K^2,\qquad
 \tfrac12\le\operatorname{Im}E\le1.
\tag{4}
\]
They arise from the angular orders in (7). The choices of constants are uniform throughout the specified range. Equation (1) and recovery of the known endpoint statement follow.

## 2. Angular decomposition and exact matching equation

Let \(Y_{\ell,j}\) be the spherical harmonics of degree \(\ell\ge0\), with multiplicity \(m_d(\ell)\). Their spherical-Laplacian eigenvalue is \(\ell(\ell+d-2)\). Set \(\nu=\ell+(d-2)/2\). The radial factor of a solution with angular part \(Y_{\ell,j}\) has the form
\[
 u(r)=r^{-(d-2)/2}\begin{cases}
 a\,J_\nu(sr),&0<r<1,\\
 b\,H^{(1)}_\nu(kr),&r>1,
 \end{cases}
\quad E=h^2s^2+i,\quad k^2=s^2+iA.
\tag{5}
\]
We choose \(k\) with positive real and imaginary parts. That choice is possible whenever \(\operatorname{Re}E,\operatorname{Im}E>0\), and the outgoing Hankel branch then decays exponentially at infinity. At the origin \(J_\nu\) gives a regular function \(r^\ell\) times an analytic function of \(r^2\), multiplied by a spherical harmonic. This is smooth across zero. Matching value and radial derivative at \(r=1\) gives the determinant equation
\[
 s J_\nu'(s)H^{(1)}_\nu(k)-k(H^{(1)}_\nu)'(k)J_\nu(s)=0.
\tag{6}
\]
The common derivative of the factor \(r^{-(d-2)/2}\) cancels. If (6) holds, these two continuity equations admit a nonzero pair \((a,b)\). That gives a nonzero \(L^2\) solution smooth on each side, with continuous function and first derivatives at the sphere, and distributional \(-h^2\Delta u=(E-V)u\in L^2\). Thus \(u\in H^2\) by Fourier transform, and \(E\) is an eigenvalue of the stated operator. This justification does not require an eigenvalue-resonance correspondence or a meromorphic continuation of the full resolvent.

We only use positive angular orders in the range
\[
 K/8\le \nu\le K/4 .
\tag{7}
\]
For fixed \(d\), all sufficiently large \(K\) contain \(\gtrsim K\) such integer \(\ell\). The multiplicity is \(2\) in dimension two for every \(\ell\ge1\), and in dimension \(d\ge3\)
\[
 m_d(\ell)=\binom{\ell+d-1}{d-1}-\binom{\ell+d-3}{d-1}
 =\frac{(2\ell+d-2)(\ell+d-3)!}{\ell!(d-2)!},
\tag{8}
\]
so \(\sum_{\ell:\,(7)}m_d(\ell)\ge c_d K^{d-1}\). These are the classical dimensions of homogeneous harmonic polynomials (restriction to the sphere, and subtract the dimension of \(|x|^2\) times all degree-\(\ell-2\) polynomials). We seek \(\gtrsim K\) distinct matching roots for each such \(\nu\).

## 3. Uniform separate Hankel estimates in a complex neighborhood

Here is a self-contained large-order estimate sufficient for the matching problem. It avoids requiring a turning-point expansion, because (7) stays uniformly away from turning points. Primes on \(H_\nu^{(j)}\) denote derivatives in the argument, not derivatives in the order.

**Lemma 2.** For real \(\nu\in[K/8,K/4]\), \(K\) large, and every complex \(z\) with \(\operatorname{Re}z\ge K/2\) (in fact we will use \(\operatorname{Re} z\asymp K\)), put \(b_\nu^2=\nu^2-1/4>0\) and
\[
 q(z)=\sqrt{1-b_\nu^2/z^2},\qquad
 F(z)=\sqrt{z^2-b_\nu^2}+b_\nu\arcsin(b_\nu/z),
\qquad
 \Phi(z)=F(z)-\pi\nu/2-\pi/4.
\tag{9}
\]
The branches are the analytic ones at large positive \(z\), so \(F'=q\), \(F(z)-z=O(b_\nu^2/|z|)\) at infinity for fixed \(\nu\). Uniformly in this half-plane,
\[
 H_\nu^{(1,2)}(z)=
 \left(\frac2{\pi zq(z)}\right)^{1/2}
  e^{\pm i\Phi(z)}(1+e_\pm(z)),
 \quad
 |e_\pm(z)|\le C/K,\quad
 |e_\pm'(z)|\le C/K .
\tag{10}
\]
In the region \(\operatorname{Re} z\asymp K,\ |z|\lesssim K\), both Hankel functions are nonzero and
\[
 z\,\frac{(H_\nu^{(1,2)})'(z)}{H_\nu^{(1,2)}(z)}
 =\pm i\,p(z)+O(1),\qquad p(z)=zq(z).
\tag{11}
\]
All constants here are absolute. The signs correspond respectively to outgoing and incoming functions.

**Proof.** For a cylindrical Bessel solution define \(w(z)=\sqrt z\,H(z)\). Its equation is \(w''+q(z)^2w=0\). In the stated right half-plane \(|b_\nu/z|\le1/2\), so \(q\) is uniformly bounded above and away from zero. The principal square root gives
\[
 |q-1|=\frac{|b_\nu^2/z^2|}{|q+1|}
 \le 1/4
\]
since \(\operatorname{Re}q>0\) implies \(|q+1|\ge1\). Direct differentiation gives \(|q'|\le Cb_\nu^2/|z|^3\), \(|q''|\le Cb_\nu^2/|z|^4\). Use the local Liouville variable \(\xi=F(z)\) and \(y=q(z)^{1/2}w(z)\). Differentiation yields
\[
 y_{\xi\xi}+y=g(z)y,\qquad
 g(z)=\frac{q''(z)}{2q(z)^3}-\frac{3q'(z)^2}{4q(z)^4},
 \quad |g(z)|\le C b_\nu^2/|z|^4 .
\tag{12}
\]
The local change of variable is valid since \(q\ne0\); the integral argument below uses only \(d\xi=q(z)\,dz\) along a ray and does not require a global inverse.

For the upper sign choose the straight ray \(z_u=z+u e^{i\pi/4},u\ge0\); for the lower sign choose \(z_u=z+u e^{-i\pi/4}\). The real part grows at a fixed positive rate and \(|z_u|\ge K/2+u/\sqrt2\). For each successive pair \(0\le v\le u\),
\[
 \pm\operatorname{Im}\big(F(z_u)-F(z_v)\big)
 \ge (1/\sqrt2-1/4)(u-v).
\tag{13}
\]
Indeed the derivative is \(q(z_u)e^{\pm i\pi/4}\), whose deviation from \(e^{\pm i\pi/4}\) has magnitude at most \(1/4\). Thus the appropriate exponential kernel has modulus at most one; notably, the incoming estimate uses a different ray from the outgoing estimate.

Let \(v_\pm(z)=e^{\mp iF(z)}q(z)^{1/2}\sqrt z\,H_\nu^{(1,2)}(z)/C_\pm\), where \(C_\pm=\sqrt{2/\pi}\exp(\mp i(\pi\nu/2+\pi/4))\). The standard fixed-order Hankel asymptotics \(H_\nu^{(1,2)}(z)\sim (2/(\pi z))^{1/2}e^{\pm i(z-\pi\nu/2-\pi/4)}\) and their derivative versions hold as \(z\to\infty\) along the respective rays, for each fixed \(\nu\) ([DLMF] §10.17(i),(ii)). No uniform large-order estimate is imported. Together with \(q\to1\), \(F-z\to0\), they give \(v_\pm(z_u)\to1\) and \(d v_\pm/d\xi(z_u)\to0\) as \(u\to\infty\). By (12), along the ray \(v_{\xi\xi}\pm2iv_\xi=g v\). Solving this first-order equation for \(v_\xi\) with the infinity condition and integrating once more gives the terminal Volterra identity
\[
 v_\pm(z)=1+
 \int_{\xi=F(z)}^{F(\infty)}
 \frac{e^{\pm2i(\eta-\xi)}-1}{\pm2i}\,
     g(F^{-1}(\eta))\,v_\pm(F^{-1}(\eta))\,d\eta.
\tag{14}
\]
Here \(F^{-1}(\eta)\) simply denotes the corresponding point on the straight ray; it is unique along that ray by (13). To check the identity directly, solve
 \(v_\xi(\xi)=-\int_\xi^\infty e^{\pm2i(\eta-\xi)}g v\,d\eta\);
 then subtract the integral of \(v_\xi\) from its limiting value 1 and integrate over the ordered ray triangle. Absolute convergence follows since \(v_\pm\) is bounded along each ray (its limiting value is 1), the exponential kernel is bounded and decays in the ordered integration, and \(g\) is integrable. This yields (14) with the displayed sign.

The kernel factor in (14) has modulus at most one by (13), while
\[
 \int_0^\infty |g(z_u)||q(z_u)|\,du
 \le C b_\nu^2\int_0^\infty(K/2+u/\sqrt2)^{-4}du
 \le C/K .
\tag{15}
\]
Take the supremum of \(|v_\pm|\) along each ray, applying the same formula from every starting point on it. For large \(K\), (15) gives \(\sup|v_\pm|\le1+(C/K)\sup|v_\pm|\le1+\tfrac12\sup|v_\pm|\), hence \(|v_\pm|\le2\) and \(v_\pm-1=O(1/K)\). The first derivative formula above similarly bounds \(v_{\pm,\xi}=O(1/K)\), and \(v_{\pm,z}=qv_{\pm,\xi}=O(1/K)\). Since this holds for every starting point of the half-plane, the bound is uniform. Equation (10) is exactly this result after the normalization. Its leading factors are nonzero, and \(v_\pm\) is bounded away from zero, giving in particular (11): the two amplitude derivative terms \(-1/(2z)-q'/(2q)\) and \(v_\pm'/v_\pm\) are \(O(1/K)\). This proves the lemma. \(\square\)

## 4. Reflection coefficient and roots

Fix \(h,K,\nu\) as in (3), (7); reduce \(c_0\) and enlarge \(C_0\) later. For the moment consider the region
\[
 K-1\le\operatorname{Re}s\le2K+1,\qquad
 |\operatorname{Im}s|\le C_2\Lambda ,
\tag{16}
\]
where \(C_2\) will be an absolute constant. Let \(a=A=h^{-2}\), and define the analytic branch \(k=s\sqrt{1+ia/s^2}\) in this region (principal near 1), whether or not \(k\) is on the physical sheet. Since
\[
 a/K^2\le C_0^{-2},\qquad
 K/a=h^2K\le c_0/\Lambda,\qquad
 \Lambda/K\to0,
\tag{17}
\]
uniformly as \(h\downarrow0\), \(k\) has real part comparable to \(K\), \(|k|\lesssim K\), and \(\operatorname{Re}k\ge K/2\). Note that its imaginary part may be much larger than \(\Lambda\) at the lower end of (3), but Lemma 2 covers the entire half-plane. Define \(p_s=p(s)=\sqrt{s^2-b_\nu^2}\), \(p_k=p(k)=\sqrt{k^2-b_\nu^2}\) with branches inherited from (9). Then
\[
 p_k=p_s\sqrt{1+ia/p_s^2},\qquad
 p_k-p_s=\frac{ia}{p_k+p_s},\qquad
 p_s,p_k\asymp K\ \text{in modulus}.
\tag{18}
\]
The first identity follows from the branches near positive \(s\), hence across the connected region; both square roots are near the positive branch uniformly.

Introduce matching logarithmic derivative differences
\[
 D_+(s)=s H_\nu^{(1)\prime}(s)/H_\nu^{(1)}(s)
          -k H_\nu^{(1)\prime}(k)/H_\nu^{(1)}(k),
\quad
 D_-(s)=s H_\nu^{(2)\prime}(s)/H_\nu^{(2)}(s)
          -k H_\nu^{(1)\prime}(k)/H_\nu^{(1)}(k).
\tag{19}
\]
They are holomorphic throughout the region and a neighborhood, by (10). Equations (11), (18) give
\[
 D_+(s)=\frac{a}{p_k+p_s}+O(1),\qquad
 D_-(s)=-i(p_k+p_s)+O(1).
\tag{20}
\]
The leading first term has magnitude \(\asymp a/K\), so \(D_+\ne0\) uniformly for all sufficiently small \(h\) because \(K/a\le c_0/\Lambda\). The second leading term has magnitude \(\asymp K\), so \(D_-\ne0\) also. Factoring them and using (17)–(18) yields the accurate **relative** reflection estimate
\[
 -\frac{D_-(s)}{D_+(s)}
 =4i h^2 p_s^2(1+\epsilon_1(s)),\qquad
 |\epsilon_1|\le C\big(a/K^2+K/a+1/K\big).
\tag{21}
\]
Indeed the fraction before replacement by \(4p_s^2\) is \(i(p_k+p_s)^2/a\); the branch expansion of \(p_k/p_s=\sqrt{1+ia/p_s^2}=1+O(a/K^2)\) proves the replacement. The relative error \(O(K/a)\) is the needed control of the small reflected coefficient. All denominators are nonvanishing and all estimates are of analytic functions on the region.

The identity \(2J_\nu=H_\nu^{(1)}+H_\nu^{(2)}\) now rewrites (6) exactly as
 \[
 H_\nu^{(1)}(s) D_+(s)+H_\nu^{(2)}(s)D_-(s)=0.
 \]
Use (10) to cancel the common amplitude and (21) to obtain the equivalent equation
\[
 e^{2i\Phi(s)}=4i h^2 p(s)^2(1+\epsilon(s)),\qquad
 |\epsilon(s)|\le C(a/K^2+K/a+1/K),
\tag{22}
\]
with \(\epsilon\) holomorphic on the region. This derivation keeps both exponential branches distinct; a uniform absolute expansion of \(J_\nu\) alone would not control (21).

On the real interval \([K,2K]\) the phase \(\Phi(t)\) is real and derivative
 \(q(t)=\sqrt{1-b_\nu^2/t^2}\in[\sqrt{15/16},1]\).
Thus there are at least \(c K\) distinct real solutions \(t=t_j\in[K,2K]\) to
\[
 \Phi(t_j)=\pi j+\pi/4,\qquad j\in\mathbb Z.
\tag{23}
\]
Their real spacings are at least \(\pi\), by the upper bound on the phase derivative. Put
\[
 L_j=\log(4h^2p(t_j)^2),\qquad
 s_j^0=t_j-i\frac{L_j}{2q(t_j)} .
\tag{24}
\]
By (3) and (7), \(4h^2p(t_j)^2\ge (15/4) C_0^2>1\) and \(4h^2p(t_j)^2\le16 h^2 K^2\le16c_0^2 h^{-2}/\Lambda^2\). After enlarging \(C_0\), \(L_j\ge1\); after reducing \(h_0\), \(L_j\le 3\Lambda\). In particular the discs \(|s-s_j^0|\le\rho\) for any fixed \(0<\rho<1/4\) lie within (16) for the fixed \(C_2=3\) and small \(h\). Distinct discs are disjoint. They are below the real axis because \(L_j/(2q(t_j))\ge1/2>\rho\).

In each disc define the holomorphic equation function
\[
 G_j(s)=\frac{e^{2i\Phi(s)}}{4i h^2p(t_j)^2}
        -\frac{p(s)^2}{p(t_j)^2}(1+\epsilon(s)).
\tag{25}
\]
By Taylor's formula along the straight segment from \(t_j\), the bounds on \(q'\) in Lemma 2 and \(q(t_j)\ge\sqrt{15/16}\) imply
\[
 \Phi(s)=\Phi(t_j)+q(t_j)(s-t_j)+O(\Lambda^2/K).
\]
This remainder is uniform on all the discs and tends to zero. By (23)–(24),
\[
 \frac{e^{2i\Phi(s)}}{4i h^2p(t_j)^2}
 =e^{2iq(t_j)(s-s_j^0)}\big(1+O(\Lambda^2/K)\big).
\tag{26}
\]
Also \(p(s)^2/p(t_j)^2=1+O(\Lambda/K)\), because \(p(s)^2=s^2-b_\nu^2\) and \(|s-t_j|\lesssim\Lambda\). Hence on the circles \(|s-s_j^0|=\rho\)
\[
 G_j(s)=\big(e^{2iq(t_j)(s-s_j^0)}-1\big)+
 O_\rho\big(\Lambda^2/K+a/K^2+K/a+1/K\big).
\tag{27}
\]
The first term is bounded away from zero on those circles uniformly for \(q(t_j)\in[\sqrt{15/16},1]\), since its zeros are multiples of \(\pi/q(t_j)\), none on the circle, and the parameter set and circle are compact. It has one simple zero inside, at \(s_j^0\). First enlarge \(C_0\) so that the fixed contribution \(O_\rho(C_0^{-2})\) is less than one half of the uniform lower bound. Then reduce \(h_0\) so that all other errors in (27) are smaller than the remainder of that bound, using (3), (17), \(K\ge C_0/h\). Rouché's theorem gives exactly one zero, counted with multiplicity, of \(G_j\) in each disc. Denote it by \(s_j\). Equation (22), hence (6), holds at each \(s_j\).

## 5. Physical sheet, multiplicities, and dyadic summation

The solutions have \(K-\rho\le\operatorname{Re}s_j\le2K+\rho\), \(-2\Lambda\le\operatorname{Im}s_j<0\) for all sufficiently small \(h\) (by (24), \(3/(2\sqrt{15/16})<2\), and \(\rho\) fixed). Consequently
\[
 \operatorname{Im}E_j=1+2h^2(\operatorname{Re}s_j)(\operatorname{Im}s_j)
 \ge1-2h^2(2K+\rho)2\Lambda
 \ge1-9c_0 .
\tag{28}
\]
Choose \(c_0\le1/18\), decreasing it if needed to ensure \(9c_0\le1/2\). The imaginary part is at most 1, and \(\operatorname{Re}E_j=h^2((\operatorname{Re}s_j)^2-(\operatorname{Im}s_j)^2)\) is in \([\tfrac12 h^2K^2,5h^2K^2]\) for small \(h\). In particular \(k^2=s_j^2+iA=E_j/h^2\) lies in the open first quadrant. The branch in §4 has positive real part, so it is the physical outgoing square root and has positive imaginary part. All constructed roots give actual discrete eigenvalues by §2, not merely resonances.

Within each angular sector, the positive-real-part \(s_j\) are distinct, and \(s\mapsto h^2s^2+i\) is injective on the right half-plane; thus their energies are distinct within that sector. Energies may coincide between different angular degrees or multiplicity indices, but the corresponding eigenfunctions are independent because their spherical harmonics are orthogonal. Counting each angular-sector root with \(m_d(\ell)\) therefore gives a legitimate lower bound for total algebraic multiplicity, even allowing accidental degeneracy. Combining (8) with the \(c K\) roots per sector from (23) proves Theorem 1.

For these energies the distance \(\delta(E)=\operatorname{Im}E\ge1/2\). Moreover \(h^2K^2\ge C_0^2\), so \(|E|\le6h^2K^2\). Consequently each shell contributes at least
\[
 c_{d,\gamma,\sigma}\, h^{-2\sigma} K^{d-2\sigma}
\tag{29}
\]
to the nonnegative sum. For \(0\le\sigma<d/2\), choose \(K=c_0 h^{-2}/\Lambda\), which lies in (3) for small \(h\). Equation (29) is precisely (1). In particular the ratio to \(h^{-d}\) tends to infinity, because \(d-2\sigma>0\) and \(h^{-1}/\Lambda\to\infty\).

At \(\sigma=d/2\) choose the geometrically spaced \(K_m=4^m C_0/h\), \(m=0,1,\ldots,M(h)\), with \(M(h)=\lfloor\log_4(c_0/(C_0h\Lambda))\rfloor\). For small \(h\), \(M(h)+1\ge c\Lambda\). The real-part intervals in (4) are **disjoint** between successive shells, since the next lower endpoint is \(8h^2 K_m^2>5h^2K_m^2\). Thus no eigenvalue has been counted in more than one shell, and each shell contributes at least \(c h^{-d}\) by (29). Summing gives
\[
 \sum_j |E_j(h)|^{-d/2}\delta(E_j(h))^{\gamma+d/2}
 \ge c_{d,\gamma} h^{-d}\Lambda.
\tag{30}
\]
This recovers the known endpoint [BP25] and completes the claimed subcritical quantitative refinement. The potential is independent of all \(h,\gamma,\sigma\) and belongs to every finite \(L^p\) space for \(p>0\).

## 6. Sharp restricted upper radius and logarithmic order away from angular grazing

The new lower bound is accompanied by an upper cutoff on the same radial scale in any fixed non-grazing angular region. For a discrete energy \(E\), set \(s=\sqrt{E/h^2-iA}\) with positive real part. The real part of \(E\) is strictly positive, since \(\nabla u=0\) for an \(L^2\) eigenfunction would force \(u=0\). Also \(\operatorname{Im}E>0\) because the energy is outside \([0,\infty)\) and (2) holds. Thus this square root is uniquely defined, \(K=\operatorname{Re}s>0\), and
\[
 -A/(2K)<\operatorname{Im}s\le0,\qquad
 |\operatorname{Im}s|\le K.
\tag{31}
\]
The second inequality follows from \(\operatorname{Re}s^2=\operatorname{Re}E/h^2>0\). Write \(\nu=\ell+(d-2)/2\) for the angular order of a sector in which the eigenvalue occurs. The non-grazing condition is
\[
 \nu\le \kappa K,\qquad 0<\kappa<1 \quad\text{fixed}.
\tag{32}
\]

**Theorem 3.** For every \(\kappa\in(0,1)\), there is \(C_\kappa\) such that all eigenvalues in angular sectors satisfying (32), for sufficiently small \(h\), obey
\[
 \operatorname{Re}s\le C_\kappa A/\log A,\qquad
 |E|\le C_\kappa h^{-2}/\Lambda^2.
\tag{33}
\]
Counting only the eigenvalue occurrences in these angular sectors, including their algebraic multiplicities within each sector and harmonic multiplicities, denote the weighted sum by \(S_{\gamma,\sigma}^{(\kappa)}(h)\). For every \(0\le\sigma<d/2,\ \gamma>0\),
\[
 S_{\gamma,\sigma}^{(\kappa)}(h)
 \asymp_{d,\kappa,\gamma,\sigma}
 h^{-2d+2\sigma}\Lambda^{-(d-2\sigma)} .
\tag{34}
\]
At \(\sigma=d/2\), its order is \(h^{-d}\Lambda\), already the order of the unrestricted ball sum. The upper sum estimates import the independently established uniform compact-support annular and weighted low-energy upper bounds [UP27], precisely identified below. Assertion (33) and both lower estimates are proved directly here.

**Proof of (33).** We may assume \(K\ge A/\log A\); smaller \(K\) already satisfies the desired cutoff. In particular \(A/K^2=o(1)\) and \(K\to\infty\). Set \(\eta=(1+\kappa)/2\), and consider the half-plane \(\operatorname{Re}z\ge\eta K\). The proof of Lemma 2 works uniformly there for every real \(0\le\nu\le\kappa K\), with constants depending on \(\kappa\), including the exceptional \(b_\nu^2=\nu^2-1/4<0\). For the latter case define \(q(z)=\sqrt{1-b_\nu^2/z^2}\) as before and define its primitive \(F\) with \(F(z)-z\to0\) at infinity by \(F(z)=z+\int_{\infty}^{z}(q(w)-1)\,dw\). This agrees with (9) for \(b_\nu^2\ge0\). The half-plane is simply connected and the derivative \(q-1=O_\nu(|z|^{-2})\) ensures the primitive and normalization exist. In all cases, for large \(K\),
 \(|b_\nu^2/z^2|\le r_\kappa<1\) with \(r_\kappa\) independent of \(K,\nu\). Hence \(q\) lies in a compact subset of \(\{w:\operatorname{Re}w>0,|\arg w|<\pi/4\}\), since \(1-b_\nu^2/z^2\) lies in a closed disk about 1 of radius \(r_\kappa<1\). In particular
 \(\pm\operatorname{Im}(e^{\pm i\pi/4}q(z))\ge c_\kappa>0\).
This is precisely the replacement for (13). The same derivative estimates, (12)–(15), give (10)–(11) with constants \(C_\kappa\) on this half-plane, the last statement on complex neighborhoods where \(|z|\asymp K\).

For the eigenfunction in the given angular sector, its regular radial part is \(r^{-(d-2)/2}J_\nu(sr)\): the singular independent Bessel solution fails the local \(H^1\) condition at zero (the logarithmic singularity when \(d=2,\ell=0\) also fails). Its exterior part must be the decaying Hankel branch, by the fixed-order large-radius asymptotic and \(L^2\). Thus the exact matching equation (6) holds. Set \(k=s\sqrt{1+iA/s^2}\) as above, with the continuous branch near 1, which agrees with the physical sheet. In the present range, (31) gives \(|\operatorname{Im}s|\le A/(2K)=o(K)\), \(|k-s|=O(A/K)=o(K)\). Both arguments and the segment joining them are at distance \(\gtrsim_\kappa K\) from the edge of the above uniform half-plane, and have absolute value comparable to \(K\).

The stronger analytic cancellation is in \(R_+(z):=zH_\nu^{(1)\prime}(z)/H_\nu^{(1)}(z)-ip(z)\), with \(p(z)=zq(z)\). By (10)–(11) this is holomorphic with uniform \(O_\kappa(1)\) bound not only on that segment but on all disks of radius \(c_\kappa K\) centered on it, reducing \(c_\kappa>0\) if necessary. Cauchy's derivative estimate therefore gives \(|R_+'|\le C_\kappa/K\) on the segment. It follows from (18) that
\[
 D_+(s)=\frac{A}{p_k+p_s}+O_\kappa(A/K^2),\qquad
 D_-(s)=-i(p_k+p_s)+O_\kappa(1).
\tag{35}
\]
The relative error for the first term is now \(O_\kappa(1/K)\), even when \(K\) is much larger than \(A\). We have \(|p_k+p_s|\asymp_\kappa K\) and \(|p_s|\asymp_\kappa K\) by the branch choices, (31) and (32). Thus the same exact matching equation and nonzero Hankel factors give
\[
 |e^{2i\Phi(s)}|
 = \left|-\frac{D_-(s)}{D_+(s)}\frac{1+e_-(s)}{1+e_+(s)}\right|
 \ge c_\kappa K^2/A .
\tag{36}
\]
Here we used simply the magnitudes in (35), not a phase replacement. Since \(\Phi(K)\in\mathbb R\) and \(\Phi'=q\) is bounded on the vertical segment from \(K\) to \(s\), (31) also gives
 \(|e^{2i\Phi(s)}|\le\exp(C_\kappa A/K)\).
Taking logarithms in (36) implies
\[
 \log(c_\kappa K^2/A)\le C_\kappa A/K.
\tag{37}
\]
For \(K\ge A/\log A\) the left side is at least \(\tfrac12\log A\) for all sufficiently large \(A\), because it is at least \(\log A-2\log\log A+\log c_\kappa\). Thus \(K\le 2C_\kappa A/\log A\). Together with the smaller \(K\) case this proves the radius cutoff. By (31), \(|s|^2\le2K^2\), so \(|E|\le h^2(2K^2+A)\le C_\kappa h^{-2}/\Lambda^2\) for small \(h\), proving (33).

**Lower estimates in (34).** For any fixed \(\kappa>0\) select in the lower-bound proof the angular orders
 \[
 \min(\kappa/4,1/8)K\le\nu\le\min(\kappa/2,1/4)K .
 \tag{38}
 \]
The proof of Lemma 2 and all root estimates remain unchanged; the only angular hypotheses they use are \(b_\nu^2\ge0,\nu\le K/4\), which hold throughout (38) for sufficiently large \(K\). The number of harmonic multiplicities in (38) is at least \(c_{d,\kappa}K^{d-1}\), by (8), and each constructed root satisfies \(\nu<\kappa\operatorname{Re}s_j\) since \(\operatorname{Re}s_j\ge K-\rho\) and \(\nu\le \kappa K/2\). Thus (29)–(30) give the lower statements for the restricted sum.

**Upper estimates in (34).** We use the uniform physical-sheet shell estimate (5.2) and weighted low-energy estimate (6.2) of [UP27] for the fixed unit-support, unit-\(L^\infty\)-norm potential. Explicitly, in the unscaled variable \(\lambda=AE=k^2\), for \(r\ge\sqrt A\) up to the physical radius bound the total number of algebraic eigenvalue occurrences with \(r\le|\lambda|^{1/2}\le2r\) is \(\le C_d r^d\); and for \(|\lambda|\le A\) their weighted sum is \(\le C_{d,\gamma,\sigma}A^{\gamma+d/2}\). Both estimates are for all modes and hence bound the selected angular occurrences as well: the orthogonal spherical-harmonic decomposition reduces the closed resolvent and its Riesz projections, and the sum of algebraic multiplicities over any subset of angular sectors, including their spherical-harmonic dimensions, is no greater than the total finite algebraic multiplicity. Since \(\delta(\lambda)\le A\) by (2), each unscaled annular summand is at most \(C r^{-2\sigma}A^{\gamma+\sigma}\). By (33), the last occupied shell in the restricted sum has \(r\lesssim_\kappa A/\log A\). Consequently for \(\sigma<d/2\) the geometric sum of \(r^{d-2\sigma}\) is bounded by a constant times \((A/\log A)^{d-2\sigma}\). Multiplying by \(A^{\gamma+\sigma}\), and then by \(A^{-\gamma}\) to recover the physical energy weights, gives
 \[
 C A^\sigma(A/\log A)^{d-2\sigma}
 = C A^{d-\sigma}(\log A)^{-(d-2\sigma)} .
 \]
The low-energy contribution after rescaling is \(O(A^{d/2})\), smaller than the displayed order. This is (34) since \(A=h^{-2}\). When \(\sigma=d/2\), each shell contributes at most \(C A^{d/2}\) and there are \(O(\log A)\) shells, giving the stated endpoint upper bound. This completes Theorem 3. \(\square\)

## 7. Scope and references

The proof sharpens the known fixed-ball subcritical lower bound, with multiplicities, by replacing every arbitrary positive-power loss by a specified logarithmic loss. The endpoint lower bound and affirmative answer to the higher-dimensional existence question are already known. The new restricted non-grazing radius and matching logarithmic order do not establish an all-angle upper logarithmic correction. No claim about Question 1, an arbitrary complex potential, a smooth approximation preserving all these eigenvalues uniformly as \(h\downarrow0\), or optimal constants is made. The proof is for the ordinary non-self-adjoint Schrödinger spectral problem in the cited mathematical literature.

[CF24] J.-C. Cuenin, R. L. Frank, *Open problem: Violation of locality for Schrödinger operators with complex potentials*, arXiv:2409.11285v1 (17 September 2024), §2.1 Question 2, Eq. (11), https://arxiv.org/abs/2409.11285. (Primary exact statement; subsequently answered by [BPS25, BP25].)

[BS21] S. Bögli, F. Štampach, *On Lieb–Thirring inequalities for one-dimensional non-self-adjoint Jacobi and Schrödinger operators*, J. Spectr. Theory 11 (2021), 1391–1413. (The explicit one-dimensional step-potential logarithmic endpoint.)

[C22] J.-C. Cuenin, *Schrödinger operators with complex sparse potentials*, Commun. Math. Phys. 392 (2022), 951–992, DOI 10.1007/s00220-022-04358-1, https://link.springer.com/article/10.1007/s00220-022-04358-1 . §1.5 Theorem 4 and §7 give the one-dimensional many-eigenvalue step theorem and its matching analysis. The spherical step potential and higher-dimensional single-eigenvalue construction are antecedents, not claimed new here. The present argument needs order \(\nu\) proportional to \(K\), with uniform incoming/outgoing relative estimates and weighted counting over angular multiplicities.

[CK25] J.-C. Cuenin, S. Keedle-Isack, *Bounds for eigenvalue sums of Schrödinger operators with complex radial potentials*, J. Spectr. Theory 15 (2025), 1523–1541, https://ems.press/journals/jst/articles/14299148 . Printed p.1525 explicitly distinguishes the higher-dimensional excess-eigenvalue problem from the known one-dimensional example.

[DLMF] NIST Digital Library of Mathematical Functions, §10.17(i),(ii), https://dlmf.nist.gov/10.17 , fixed-order large-argument Hankel functions and derivatives. Only these classical fixed-order asymptotics are used as input in Lemma 2; the uniform large-order estimate is proved by complex-ray Volterra integration above.


[BPS25] S. Bögli, S. Petpradittha, F. Štampach, *On Lieb–Thirring inequalities for multidimensional Schrödinger operators with complex potentials*, arXiv:2510.02192, https://arxiv.org/abs/2510.02192, Thm. 1, higher-dimensional imaginary-ball examples (full exact prior).

[BP25] S. Bögli and S. Petpradittha, *Optimal Lieb–Thirring type inequalities for Schrödinger and Jacobi operators with complex potentials*, arXiv:2510.02288v1, https://arxiv.org/html/2510.02288v1, introduction and §2.1 Corollaries 2.3, 2.5, 2.7 and Remarks 2.6, 2.8; §2.2 angular/radial index sets and Lemma 2.14. Exact prior affirmative higher-dimensional question, exact critical logarithmic lower bound and all fixed subcritical exponents below the optimum.

[UP27] *Optimal semiclassical power and critical logarithm for bounded compactly supported complex Schrödinger potentials in all dimensions*, manuscript dated January 1, 2027, repository Mathematical-Physics/CueninFrank-BogliPetpradittha-ComplexSchrodingerSemiclassicalLocality-OptimalCompactSupportAllDimensionsWeightedEigenvaluePower-20270101/paper.md, §§5–7, Eq. (5.2), (6.2). Immutable parent: https://github.com/blakestone-x/math/blob/009b71bda13644bcf6a52aa36a9e737991eaf20e/Mathematical-Physics/CueninFrank-BogliPetpradittha-ComplexSchrodingerSemiclassicalLocality-OptimalCompactSupportAllDimensionsWeightedEigenvaluePower-20270101/paper.md . The annular and low-energy upper estimates in our restricted-sum upper bound are imported from this work, not claimed new.

## Exact scoped verification and finite diagnostic receipt, January 2, 2027

The original Q2 and critical logarithmic claims are explicitly prior, as in [BPS25, BP25]: actual direct 2510.02288v1 Corollaries 2.5, 2.7 and Remarks 2.6, 2.8 give every fixed exponent \(\varepsilon<1\) below the subcritical optimum and the exact logarithmic endpoint; the proof of Lemma 2.14 uses a vanishing angular/radial ratio. The existing own upper theorem [UP27], immutable 009b71bda13644bcf6a52aa36a9e737991eaf20e, explicitly does not assert the subcritical logarithmic correction. The present statement is the stronger log-loss lower estimate, uniform angular-band count and exact non-grazing radius/sum order only. Root and prior worker independently completed cold mathematical reconstruction of the full 32,755-byte manuscript (separate complex ray Volterra, small reflected denominator, Rouché, physical sheet, angular multiplicity, Cauchy derivative shift and annular rescaling); discovery worker independently completed cold HARD of the entire 21,910-byte mathematical lower core. Current direct exact specialty searches and the prior worker's fresh broad semantic registry scan at 07:51 UTC, WRS 14,045 records and AIRR 5,362 records, found the credited earlier literature and no exact stronger log-loss lower or non-grazing radius result. This is a scoped priority check, not a claim of exhaustive literature coverage or peer review. The Director also checked the own canonical tree, finding the exact earlier bounded compact-support upper theorem and no separate logarithmic refinement; the former is inseparable prior credit.

A separate finite numerical sanity check (not a proof) is available at /agent_notes/CueninFrank-BogliPetpradittha-ImaginaryBallAngularMatching-NumericalDiagnostic.py (2,113 bytes). It computes the analytic phase centers and matches actual integer and half-integer Hankel expressions by stable scaled recurrence. For h=0.005,0.002,0.001 with K=1400,4000,10000 respectively, 54 sampled roots had maximum center error below 0.0032, maximum normalized matching residual below 3e-12, and every imaginary part strictly between 1/2 and 1. This check is merely a sanity check on signs and phases; the proof is analytic.

**Final frozen scope:** strengthened subcritical logarithmic lower bound and exact restricted non-grazing order for the imaginary ball; previous Q2 and endpoint fully credited. No all-angle upper or exact all-angle coefficient asserted in this manuscript.

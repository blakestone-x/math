# The ball strictly beats every nonspherical three-dimensional ellipsoid at every split

**Theorem.** Let \(B\) be the unit ball in \(\mathbb R^3\) and let \(\Omega\) be any nonspherical ellipsoid of the same volume. With \(I_K(c)\) the least perimeter relative to the interior of \(K\) at volume share \(c\), one has
\[
 I_\Omega(c)<I_B(c)\quad (0<c<1).
\]
This is a strict profile comparison and does not identify the minimizing cuts of \(\Omega\), generalize to every convex body, or cover triaxial ellipsoids in dimensions above three.

Choose orthogonal coordinates and write the ordered axes as \(a\ge b_2\ge b_3>0\), \(ab_2b_3=1\). Since \(\Omega\) is nonspherical, \(a>1\). Connect it to \(B\) by the volume-preserving log-shape ray with axis lengths \(a(t)=e^t\), \(b_i(t)=e^{s_i t}\), \(s_2+s_3=-1\), \(1\ge s_2\ge s_3\), \(0\le t\le\log a\); the endpoint exponents are fixed. The proof shows that one explicit spherical-tip competitor strictly decreases in perimeter at fixed share along this entire ray.

Use the exterior-sphere trial with pole the first long axis and ball radius \(r=aR\), center \(ae_1\sqrt{1+R^2}\) (suppress \(t\) in the host axes). Explicitly \(E=\Omega\cap B_r(ae_1\sqrt{1+R^2})\). The trial fills the smaller side and is nested in \(R\), as the center moves less than the radius. Its volume tends continuously to zero at \(R=0\) and to half the host volume at \(R=\infty\), because the spherical membership test is \(|x|^2+a^2\le2a\sqrt{1+R^2}\,x_1\). Moreover \(V_R>0\) by the exact positive formula below. At \(t=0\) this is the usual minimizing orthogonal cap of the unit ball (Bokowski–Sperner, Satz 1, [primary source](https://doi.org/10.1515/crll.1979.311-312.80); [Ros, Theorem 1.5](https://www.claymath.org/wp-content/uploads/2022/03/cmip02.pdf)). Each finite cut is a valid competitor, whether or not it is stationary at the ellipsoid wall.

## 1. Exact coordinates and radius derivative

Put \(k=\sqrt{1+R^2}/R\), \(q_i=(b_i/a)^2\) for \(i=2,3\), \(q=q_2\cos^2\phi+q_3\sin^2\phi\), \(h=1/q\), \(K=\sqrt{k^2+h^2-1}\), \(s=(1+h)/(K+k)\), \(v=h(1-s)\), and \(x=R(k-s)\). The rim equation is \(h(1-s^2)=2ks-1-s^2\), which also gives \(1-x^2=hR^2(1-s^2)\). In particular \(s\ge 1/k\) for \(h\ge1\) (differentiate \(s_h=(1-s^2)/(2K)>0\)), and \(s<1\).

For clarity, the azimuth \(\theta\) on the physical trial sphere has \(h=h_2\cos^2\theta+h_3\sin^2\theta\), where \(h_i=a^2/b_i^2\), so \(\sqrt{h_2h_3}=a^3\). Under \(\tan\phi=\sqrt{h_3/h_2}\tan\theta\) continuously by quadrants one has \(d\phi=a^3d\theta/h\) and the stated \(q(\phi)\); write \(\mathbb E\) for uniform angular mean in \(\phi\). The area and volume of the cap are
\[
 P=\frac{2\pi R^2}{a}\mathbb Ev,\qquad
 V=\pi R^3\mathbb EW,\qquad
 W=h(2/3-s+s^3/3)+R^{-3}(2/3-x+x^3/3).
\]
Indeed in physical azimuth the interface cap contributes \(r^2(1-s)d\theta\) to perimeter, and the fiber-volume integrand is \(\frac12[r^3(2/3-s+s^3/3)+a^3h^{-1}(2/3-x+x^3/3)]d\theta\), the two parts being the spherical tip and the ellipsoid tip. The relation at the rim cancels the moving-cross-section terms in differentiating total volume. At fixed \(R\) (hence fixed \(k\)), differentiation gives
\[
 W'(q)=-v^2(1-qv/3),\qquad
 v=2(k-1)/(1+(k-1)q+\sqrt{1+(k^2-1)q^2}).
\]
For the first formula, differentiate \(h(2/3-s+s^3/3)+R^{-3}(2/3-x+x^3/3)\) in \(h\), obtaining \(2/3-s+s^3/3\) by cancellation; multiply by \(-1/q^2\). The second follows by rationalizing \(v=(1-s)/q\).

Let \(\delta=(aR/2)P_R/V_R\). At each physical azimuth, use \(k_R=-(k^2-1)/(kR)\), \(s_k=-s/K\). From the formulas preceding the azimuth change, the local radial differentiation yields
\[
 \delta=\frac{\mathbb E[h e(h)\ell(h)]}{\mathbb E[h e(h)]},\qquad
 e=(1-s)\!\left(1-\frac{1+s}{2k}\right),\qquad
 \ell=\frac{2(1-s)-s(k^2-1)/(kK)}{2e}.
\]
Explicitly, \(P_R= a^2R\int[2(1-s)-s(k^2-1)/(kK)]d\theta\). With the cancellation of moving-rim terms, \(V_R=a^3R^2\int e\,d\theta\): differentiate the sphere term \(R^3(2/3-s+s^3/3)\) and the host term with \(x_R=(1/k-s)-R s_R\), and simplify using the rim identity. The stated change of azimuth gives the weighted formula with uniformly positive \(he\).

## 2. Two monotonicity comparisons

The radius slope \(\ell\) is strictly increasing in \(q\), since
\[
 1-\ell=\frac{1+s}{2k-1-s}
 \left(\frac{s(k^2-1)}{k(1+s^2)-2s}-1\right).
\]
The bracket equals \((ks-1)(k-s)/(k(1+s^2)-2s)\ge0\), and its \(s\)-derivative at fixed \(k\) is \((k^2-1)k(1-s^2)/(k(1+s^2)-2s)^2>0\). The prefactor also strictly increases in \(s\), and \(s\) strictly decreases in \(q\).

The first covariance comparison uses reference density \(he\) on the fixed uniform \(\phi\) circle. The ratio
\[
 \frac{q_3\sin^2\phi\,(-W')}{he}=
 \frac{2kq_3}{3(q_2-q_3)}(q_2-q)\,v\,\frac{2+s}{2k-1-s}
\]
decreases in \(q\) when \(q_2>q_3\). Each factor \(q_2-q,v,(2+s)/(2k-1-s)\) is nonnegative and nonincreasing there, using the explicit \(v\) formula and \(s_q<0\). Since \(\ell\) increases in \(q\), the signed covariance of this ratio with \(\ell\) is nonpositive (write covariance as half the mean of the product of differences at two independent samples). Consequently
\[
 \delta=\mathbb E_{he}\ell\ \ge\
 \frac{\mathbb E[q_3\sin^2\phi\,(-W')\ell]}{\mathbb E[q_3\sin^2\phi\,(-W')]} .
\]
The denominator is positive. The second comparison uses reference density \(1/q\). Its likelihood ratio for the \(v\)-weighted mean is proportional to \(qv=1-s\), strictly increasing in \(q\), whereas \(q_3\sin^2\phi/q\) is decreasing in \(q\). Therefore
\[
 \frac{\mathbb E[v\,q_3\sin^2\phi/q]}{\mathbb E v}
 \ \le\ \frac{\mathbb E[q_3\sin^2\phi/q^2]}{\mathbb E[1/q]}=\frac12 .
\]
The equality follows by differentiating \(\mathbb E[1/q]=(q_2q_3)^{-1/2}\) in \(q_3>0\) at fixed \(q_2\); the integral follows by the tangent substitution on each quadrant, and differentiation under the integral is locally bounded at every positive \(b\).

## 3. A scalar strict inequality

Define \(J_\ell=q(-v'+\ell W')/v\). For all \(h\ge1\) and \(k>1\) one has \(J_\ell<1/3\). Here is a self-contained check. The explicit derivative \(hv_h/v=1-h(1+s)/(2K)\) gives
\[
 3J_\ell-1=2-\frac{3h(1+s)}{2K}-\ell(1-s)(2+s).
\]
Multiplying by \(2K(2k-1-s)>0\) yields
\[
 N=(1+s)[4K(ks-1)-3h(2k-1-s)]+2s(k^2-1)(2+s).
\]
Put \(w=ks=1+\tau,\ \tau\ge0\), and use \(h(1-s^2)=2ks-1-s^2\), \(K(1-s^2)=k(1+s^2)-2s\). The numerator times \(s(1-s^2)>0\) becomes
\[
 (1+s)[4(w(1+s^2)-2s^2)(w-1)-3(2w-1-s^2)(2w-s-s^2)]
   +2(w^2-s^2)(1-s^2)(2+s).
\]
Write \(s=u/(1+u)\), \(u>0\), and multiply by \((1+u)^5\). The coefficients of \(1,\tau,\tau^2\), respectively, are
\[
 -2-11u-20u^2-12u^3,\quad
 -6-34u-70u^2-62u^3-20u^4,\quad
 -4-26u-64u^2-74u^3-40u^4-8u^5.
\]
All are negative, proving the scalar bound.

## 4. The two-point polynomial for the uniform stretch

Under the reference density \(v\) on the angle circle, put \(D(s)=2k-1-s\), \(L(s)=D(s)\ell(s)\), \(J(s)=(1-s)(2+s)\), \(G(s)=-2+\frac32(h/K)(1+s)\). Then \(\delta=\mathbb E_v L/\mathbb E_v D\), because \(he=vD/(2k)\). We claim
\[
 D(s)G(y)+D(y)G(s)+L(s)J(y)+L(y)J(s)>0
 \qquad (1/k\le s,y<1,\ k>1).
\]
For reproducibility, let \(x\) stand for either \(s\) or \(y\), and put \(x=n/d_0\), \(n=1+ku\), \(d_0=k(1+u)\), \(u\ge0\). This ranges over precisely \([1/k,1)\). Define
\[
\begin{split}
 Q_n &=k(d_0^2+n^2)-2nd_0,\qquad A_n=2knd_0-d_0^2-n^2,\\
 G_n &=3A_n(d_0+n)-4Q_n d_0,\qquad D_n=(2k-1)d_0-n,\\
 L_n &=2kQ_n-n(k^2-1)(d_0+n),\qquad J_n=(d_0-n)(2d_0+n).
\end{split}
\]
These give \(G=G_n/(2Q_n d_0)\), \(D=D_n/d_0\), \(L=L_n/Q_n\), \(J=J_n/d_0^2\). Here \(Q_n>0\), as \(Q_n/d_0^2=k(1+x^2)-2x>0\). Write \(u,v_0\) for the parameters of \(s,y\) respectively. The desired expression times \(2 Q_n(s)Q_n(y)d_0(s)^2d_0(y)^2\) is the sum
\[
 D_n(s)G_n(y)Q_n(s)d_0(s)d_0(y)
 +D_n(y)G_n(s)Q_n(y)d_0(y)d_0(s)
 +2L_n(s)J_n(y)Q_n(y)d_0(s)^2
 +2L_n(y)J_n(s)Q_n(s)d_0(y)^2 .
\]
Substitute \(k=1+\kappa\) with \(\kappa>0\). The accompanying [exact verification](verify-pair-polynomial.js) expands this polynomial over \(\mathbb Z[\kappa,u,v_0]\) by addition and multiplication. It has 222 nonzero terms, all positive, including \(48\kappa^3\) independent of \(u,v_0\). This proves strictness even if both \(u,v_0\) vanish. (The constant in \(u,v_0\) is \(48\kappa^3+248\kappa^4+540\kappa^5+642\kappa^6+450\kappa^7+186\kappa^8+42\kappa^9+4\kappa^{10}\).)

Average the pair inequality over two independent angles with density proportional to \(v\). It gives \(\mathbb E_v G+\delta\mathbb E_v J>0\). Since \(J_\delta=q(-v'+\delta W')/v\) satisfies \(3J_\delta-1=-G-\delta J\), the exact uniform-stretch derivative bound is
\[
 \frac{\mathbb E[q(-v'+\delta W')]}{\mathbb E v}<\frac13.
\]

## 5. Fixed-share derivative along the full ray

At any fixed lower-half share, the implicit \(R(t)\) is smooth because \(V_R>0\). Put \(p_i=2(1-s_i)\); then \(0\le p_2\le p_3\), \(p_2+p_3=6\). At fixed \(R\), the normalized transverse factors satisfy \((q_i)_t=-p_i q_i\), so
\[
 -q_t=p_2q+(p_3-p_2)q_3\sin^2\phi.
\]
Volume normalization is independent of \(t\), and the chain rule gives
\[
 \frac{d}{dt}\log P=-1+
 \frac{\mathbb E[(-q_t)(-v'+\delta W')]}{\mathbb E v}.
\]
The uniform-stretch contribution is strictly less than \(p_2/3\) if \(p_2>0\) by §4 (and zero if \(p_2=0\)). The other term is at most \((p_3-p_2)/6\), strictly if \(p_3>p_2\), by the first covariance in §2, the strict scalar \(J_\ell<1/3\) in §3, and the second covariance in §2. If \(q_2=q_3\) at positive \(t\), then \(p_2=p_3\), and the second term is absent. At least one coefficient is positive, giving
\[
 \frac{d}{dt}\log P<-1+p_2/3+(p_3-p_2)/6=0.
\]
Thus the trial perimeter decreases strictly for positive \(t\), starting continuously at the exact unit-ball profile at \(t=0\). At one-half share, the axial plane section has area \(\pi/a<\pi\); complements cover upper-half shares. This proves the result.

**Scope and sources.** [Bogoşel–Oudet (2022), *Longest minimal length partitions*](https://ems.press/content/serial-article-files/36673), supplies the general-convex conjectural context; targeted literature checks found no equivalent full 3D ellipsoid theorem, but no historical priority is claimed. The repo’s [prolate comparison](https://github.com/blakestone-x/math/tree/79887f74ef96b61bef033e811df54ccf8b267a00/Square-Partitions/prolate-all-share-relative-isoperimetry-3532), its [near-half ellipsoids](https://github.com/blakestone-x/math/tree/83f594879518705b733c4e22dbbe83d05672a71a/Square-Partitions/ellipsoid-relative-share-band-3535) and [endpoint ellipsoids](https://github.com/blakestone-x/math/tree/871b9680c0a92b04015b1f744459201192873e4f/Square-Partitions/ellipsoid-relative-endpoint-bands-3536) are distinct established inputs/context. The proof here covers every three-dimensional ellipsoid, with arbitrary axis disparity. It neither extends the higher-dimensional prolate theorem to all higher-dimensional ellipsoids nor classifies any nonround ellipsoid’s perimeter minimizer.

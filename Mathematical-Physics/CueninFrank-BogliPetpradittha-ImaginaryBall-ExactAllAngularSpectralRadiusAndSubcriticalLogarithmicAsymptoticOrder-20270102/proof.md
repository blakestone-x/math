# Exact leading spectral radius and logarithmic order of weighted eigenvalue sums for the imaginary ball

Research manuscript, January 2, 2027. Independent all-angle extension of the uniform angular-band lower theorem.

## Abstract

For the specific fixed radial potential \(V=i\mathbf1_{B(0,1)}\) in every dimension \(d\ge2\), we determine the exact leading spectral radius of the non-self-adjoint semiclassical operator \(H_h=-h^2\Delta+V\): as \(h\downarrow0\),
\[
 \sup_{E\in\sigma_{\rm d}(H_h)}|E|
 \sim \frac14 h^{-2}\big(\log(1/h)\big)^{-2}.
\tag{1}
\]
Together with the uniform angular-band lower theorem and the previously established all-dimensional compact-support annular count, this gives the exact logarithmic order
\[
 \sum_{E\in\sigma_{\rm d}(H_h)}
 |E|^{-\sigma}\delta(E)^{\gamma+\sigma}
 \asymp_{d,\gamma,\sigma}
 h^{-2d+2\sigma}\big(\log(1/h)\big)^{-(d-2\sigma)}
 \qquad(\gamma>0,\ 0\le\sigma<d/2),
\tag{2}
\]
with algebraic multiplicities and \(\delta(E)=\operatorname{dist}(E,[0,\infty))\). The known endpoint order \(h^{-d}\log(1/h)\) is unchanged. Bögli–Petpradittha–Štampach and Bögli–Petpradittha had already established the higher-dimensional violation of locality for this same potential; the latter's subcritical lower estimate attained every strictly smaller fixed power, not the exact logarithmic order (2). The new ingredient is a uniform upper exclusion through the angular turning point, using classical Olver complex Airy expansions, and a forward order recurrence to treat arbitrarily large angular orders. We make no assertion that the logarithmic correction is uniform over arbitrary bounded compactly supported potentials.

## 1. Exact scope and imported results

Let \(A=h^{-2}\), \(\Lambda=\log(1/h)\), \(d\ge2\), and \(H_h=-h^2\Delta+i\mathbf1_{B(0,1)}\), on \(H^2(\mathbb R^d)\). Its nonessential spectrum is discrete outside \([0,\infty)\) by bounded compactly supported perturbation and analytic Fredholm theory. For a normalized eigenfunction,
\[
 \operatorname{Re}E=h^2\|\nabla u\|_2^2>0,\qquad
 0<\operatorname{Im}E=\int_{B(0,1)}|u|^2\le1 .
\tag{3}
\]
Strict positivity of the second expression for the discrete eigenvalues follows because they are off \([0,\infty)\). The first is strict for every nonzero \(L^2\) eigenfunction.

The exact lower-potential antecedents are [BPS25] arXiv:2510.02192 and [BP25] arXiv:2510.02288v1, introduction and Corollaries 2.5, 2.7, Remark 2.8. Both must be credited for the affirmative answer to [CF24] Question 2. [BP25] gives the endpoint \(h^{-d}\log(1/h)\) and all lower exponents \(h^{-d-\varepsilon(d-2\sigma)}\), fixed \(0<\varepsilon<1\), on the same imaginary ball. The uniform angular-band manuscript [LB27], Theorem 1 and §5, strengthens this to the lower bounds of (1), (2), by counting true eigenvalues at momentum \(\asymp h^{-2}/\Lambda\) in angular sectors comparable to momentum. It also proves a matching upper cutoff in every fixed non-grazing region \(\nu\le\kappa \operatorname{Re}s\), \(0<\kappa<1\), where the upper extension below is needed precisely for the other sectors. The all-dimensional compact-support upper theorem [UP27], equations (5.2), (6.2), provides the following previously established estimates in the unscaled eigenvalue variable \(\lambda=AE\): for all annuli \(r\le|\lambda|^{1/2}\le2r\) with \(r\ge\sqrt A\) up to the physical radius, at most \(C_d r^d\) eigenvalue occurrences; and the weighted sum on \(|\lambda|\le A\) is at most \(C_{d,\gamma,\sigma}A^{\gamma+d/2}\). The latter estimates import no angular restriction. We prove the missing upper radius for this one ball. Thus the final upper weighted sum follows directly without a new counting determinant.

**Theorem 1.** There exists an absolute constant \(C>0\) such that for all sufficiently small \(h\), every discrete eigenvalue of \(H_h\) satisfies
\[
 |E|\le C h^{-2}\Lambda^{-2}.
\tag{4}
\]
Together with [LB27] and [UP27], the two displayed two-sided assertions follow for all \(d\ge2\). In particular the logarithmic loss in this one-potential family is now of exact order. The constants in the sum may depend on \(d,\gamma,\sigma\). Section 7 strengthens the radius order to the exact leading constant in (1); no exact weighted-sum leading constant is claimed here.

## 2. Exact eigenvalue matching and high-momentum region

In a spherical harmonic of degree \(\ell\), let \(\nu=\ell+(d-2)/2\). Write \(s^2=A(E-i)\), \(k^2=AE=s^2+iA\); choose the square roots \(s,k\) with positive real parts, and \(k\) with positive imaginary part. Set \(K=\operatorname{Re}s>0\). By (3),
\[
 -A/(2K)<\operatorname{Im}s\le0,\qquad
 |\operatorname{Im}s|<K,\qquad
 \operatorname{Im}k>0 .
\tag{5}
\]
The regular radial solution inside the ball is \(r^{-(d-2)/2}J_\nu(sr)\), while the square-integrable solution outside is \(r^{-(d-2)/2}H_\nu^{(1)}(kr)\). These follow from the cylindrical Bessel equation and fixed-order origin/infinity asymptotics; the singular origin solution fails \(H^1\), including the logarithmic case, and the other Hankel branch is nonintegrable at infinity. The ordinary \(H^2\) domain implies matching of the value and radial derivative across \(r=1\). Thus a necessary equation for an eigenvalue in the given angular sector is
\[
 sJ_\nu'(s)H_\nu^{(1)}(k)-k(H_\nu^{(1)})'(k)J_\nu(s)=0 .
\tag{6}
\]
The full closed operator decomposes orthogonally into these radial sectors with spherical harmonic multiplicities. Indeed the sphere harmonic projections commute with the Laplacian (and its closed domain) and the bounded radial multiplier. A nonzero eigenfunction has a nonzero projection into at least one sector. Hence exclusion of (6) in all angular sectors excludes every eigenvalue.

It suffices to prove \(K\le C_0 A/\log A\): then \(|E|\le A^{-1}(2K^2+A)\), by (5), gives (4) with \(\log A=2\Lambda\). Assume to the contrary that \(K>C_0 A/\log A\) for a large constant \(C_0\) to be fixed. Put \(B=1+A/K\). For sufficiently large \(A\),
\[
 A/K^2=o(1),\qquad
 1\le B\le 1+2(\log K)/C_0,\qquad
 |s-K|+|k-K|\le C_1 B,\qquad
 |k-s|\le C_1 B .
\tag{7}
\]
The estimates are uniform for all \(K>C_0 A/\log A\): indeed \(\log A\le2\log K\) for large \(A\), and \(k=s\sqrt{1+iA/s^2}\) with the branch near 1 (the physical square root as it has positive real part). Thus \(|k-s|=A/|k+s|\lesssim A/K\). Also \(B/K\to0\), so \(s,k\) lie in a fixed small relative neighborhood of \(K\).

The region \(\nu\le K/2\) is excluded by the non-grazing radius estimate of [LB27], Theorem 3 with \(\kappa=1/2\), after increasing \(C_0\) if necessary. We must treat \(K/2<\nu\le 2K+2\) uniformly including \(\nu\approx K\), and then all larger \(\nu\). The constants below are absolute.

## 3. Uniform turning-point estimates from classical Airy expansions

We use the standard Olver asymptotic theorem for the cylindrical Bessel and Hankel functions, in exactly the compact-ratio range away from \(z=0,\infty\). It is DLMF equations 10.20.4–10.20.9 and the uniform complex-variable statement in §10.20(ii), https://dlmf.nist.gov/10.20.ii (proofs and error bounds: F. W. J. Olver, *Asymptotics and Special Functions*, 1997 reprint, pp. 419–425). We also use DLMF §9.7(ii), the ordinary Airy expansions uniformly on closed sectors strictly inside the cut plane, and §9.9(i) for the zeros of Ai. We spell out the consequences and handle the relative error and derivative required by (6).

For a complex physical Bessel argument \(u\), put \(x=u/\nu\). Let \(\zeta(x)\) be the analytic turning-point variable of DLMF 10.20.1–10.20.3, with positive values for \(0<x<1\), zero at \(x=1\), and negative for \(x>1\). On any compact subinterval of \(0<x<\infty\) and a fixed complex neighborhood, \(\zeta\) is analytic with nonzero derivative, and \(L(x)=(4\zeta(x)/(1-x^2))^{1/4}\) has a nonvanishing analytic branch. The removable value at 1 follows from the turning variable's simple zero. These functions and their needed first/second derivatives are bounded on the compact-ratio neighborhoods used below. Put
\[
 w=\nu^{2/3}\zeta(x),\qquad
 a_\pm(w)=\operatorname{Ai}(e^{\pm2\pi i/3}w).
\tag{8}
\]
Consider a strip \(\operatorname{Re}u\in[K/2,3K/2]\) further restricted to \(x=\operatorname{Re}(u)/\nu\in[1/4,4]\), and \(|\operatorname{Im}u|\le C_2 B+3\); in the uses \(u\) lies close to \(K\), \(\nu\in[K/2,2K+2]\). All estimates below hold on the full such strip for sufficiently large \(K\), with constants independent of \(\nu\), since \(\nu\asymp K\), \(B=O(\log K)\), and
\[
 |w|\le C_3\nu^{2/3},\qquad
 |\operatorname{Im}w|\le C_3 (B+1)\nu^{-1/3}=o(1).
\tag{9}
\]
The bounds follow by analyticity on a compact neighborhood and the real values of \(\zeta\) on the real line. In particular each rotated Airy argument lies in a narrow neighborhood of the two rays of arguments \(\pm2\pi/3\) and \(\mp\pi/3\). Both are strictly inside the cut plane \(|\arg z|<\pi\). On any fixed compact segment of the real \(w\)-line the rotated Airy functions are zero-free: their zeros lie on rotated negative-real rays, not on the real line. On a uniform thin strip around that segment they remain nonzero. For \(|w|\) large in (9) they are also nonzero by the single-exponential sectorial Airy asymptotics. Thus for both signs the logarithmic derivatives \(g_\pm(w)=a_\pm'(w)/a_\pm(w)\) are defined throughout the strip and satisfy
\[
 |g_\pm(w)|\le C(1+|w|)^{1/2},\qquad
 |g_\pm'(w)|\le C(1+|w|)^{-1/2}.
\tag{10}
\]
For large \(|w|\), the sectorial Airy expansions \(\operatorname{Ai}(z)=(2\sqrt\pi)^{-1} z^{-1/4}e^{-2z^{3/2}/3}(1+O(|z|^{-3/2}))\), and the corresponding derivative expansion, show the logarithmic derivative in \(z\) is \(-\sqrt z+O(1/z)\). Rotation gives \(g_\pm(w)\) with a leading term whose square is exactly \(w\), so \(g_\pm(w)^2=w+O(|w|^{-1/2})\). Since \(a_\pm''(w)=w a_\pm(w)\), their Riccati identity \(g_\pm'=w-g_\pm^2\) gives the second bound. On the remaining compact strip both bounds follow by continuity and zero-freeness. All powers use the principal branch for the rotated argument inside its sector.

The uniform Olver expansion [DLMF 10.20.6, with 10.20(ii)] now yields
\[
 H_\nu^{(1,2)}(u)
 =2e^{\mp i\pi/3} L(x)\nu^{-1/3}a_\pm(w)\,(1+\epsilon_\pm(u)),
 \qquad |\epsilon_\pm(u)|\le C/\nu .
\tag{11}
\]
Here and below the relative bounds are uniform on the indicated compact \(x\)-neighborhood and thin \(w\)-strip. To see the bound explicitly from the uniform expansion, its first series for Ai has leading coefficient \(A_0=1\) and correction \(O(\nu^{-2})\); its Ai' term has an extra factor \(\nu^{-4/3}\) relative to the Ai prefactor and bounded leading coefficient \(B_0(\zeta)\). The uniform remainder estimates for these two Airy terms hold with bounded coefficients on compact \(\zeta\)-sets. Dividing by \(a_\pm(w)\) is legitimate by zero-freeness and gives relative correction \(O(\nu^{-2})+O(\nu^{-4/3}|g_\pm(w)|)=O(\nu^{-1})\) by (9), (10). The same implication follows by retaining one more pair of terms in the standard uniform error bounds. No nonuniform division of the regular Airy function at its real zeros is performed. For an explicit modern coefficient-error formulation of the same uniform expansion, see Dunster–Gil–Segura [DGS20], §4 equations (116)–(119), (125)–(131), (138): the slowly varying coefficients have uniform asymptotic remainders away from and across the turning point, and the exact Hankel formula is the Airy function plus its derivative with those coefficients. We require only the leading compact-ratio consequences stated here. For large \(\nu\), (11) makes the Hankel functions nonzero. The error \(\epsilon_\pm\), defined as the analytic ratio in (11) minus 1, is holomorphic within a neighborhood of the physical segment from \(s\) to \(k\), also satisfying the estimate on the disks of radius 2 around points of that segment (by the enlarged strip and compact ratio). Cauchy's estimates give \(|\epsilon_\pm'|+|\epsilon_\pm''|\le C/\nu\) there, with derivatives in \(u\).

We need two consequences. First define \(R(u)=uH_\nu^{(1)\prime}(u)/H_\nu^{(1)}(u)\). Logarithmic differentiation of (11) gives
\[
 R(u)=x\,L'(x)/L(x)+x\nu^{2/3}\zeta'(x)g_+(w)
       +u\epsilon_+'(u)/(1+\epsilon_+(u)).
\tag{12}
\]
Differentiating in \(u\), the first term is \(O(\nu^{-1})\); the second derivative is
\[
 \nu^{-1/3}(\zeta'(x)+x\zeta''(x))g_+(w)
       +x\nu^{1/3}\zeta'(x)^2g_+'(w),
\]
whose modulus is \(O(1+\nu^{1/3})\) by (9)–(10); the last term has derivative \(O(1)\) by the Cauchy bounds. Hence throughout the segment,
\[
 |R'(u)|\le C K^{1/3}.
\tag{13}
\]
The cancellation \(g_\pm'=w-g_\pm^2\), not the naive estimate \(O(|w|)\), is important for the scale.

Second, at \(u=s\), we claim
\[
 |J_\nu(s)H_\nu^{(1)}(s)|\le C K^{-2/3}\exp(C B).
\tag{14}
\]
If \(w\) is bounded, the ordinary uniform regular Airy expansion 10.20.4 bounds \(J_\nu(s)=O(\nu^{-1/3})\); (11) similarly bounds \(H_\nu^{(1)}\). If \(\operatorname{Re}w\) is large positive, \(w\) is in a closed sector about the positive real axis. The Airy asymptotics for \(\operatorname{Ai}(w)\) and \(a_+(w)\) give opposite exponentials \(e^{-2w^{3/2}/3}\) and \(e^{+2w^{3/2}/3}\). Their modulus product is \(\lesssim (1+|w|)^{-1/2}\). In this region \(\operatorname{Ai}(w)\ne0\) and \(|\operatorname{Ai}'(w)/\operatorname{Ai}(w)|\lesssim(1+|w|)^{1/2}\). Thus the uniform regular expansion 10.20.4 has the same \(O(\nu^{-1})\) relative remainder as in (11), with \(a_\pm\) replaced by \(\operatorname{Ai}(w)\), and the product bound is at most \(C\nu^{-2/3}(1+|w|)^{-1/2}\). If \(\operatorname{Re}w\) is large negative, use instead \(2J_\nu=H_\nu^{(1)}+H_\nu^{(2)}\), avoiding division at Airy oscillatory zeros. The respective Airy sectorial exponentials for \(a_\pm(w)\) have real parts bounded by \(C|\operatorname{Im}w|\,|w|^{1/2}\le C B\); indeed they are purely imaginary for real negative \(w\), and the complex displacement estimate follows from the derivative of the \(3/2\) power along the short vertical segment. Each amplitude is bounded by \(C (1+|w|)^{-1/4}\exp(CB)\). Formula (11) then gives (14), enlarging its constant. These three regions exhaust the thin \(w\)-strip.

## 4. Exclusion for all comparable angular orders

Suppose now \(K/2<\nu\le2K+2\), and (6) holds. We have proved \(H_\nu^{(1)}(s),H_\nu^{(1)}(k)\ne0\). Dividing (6) by \(H_\nu^{(1)}(k)\) gives \(sJ_\nu'(s)=R(k)J_\nu(s)\). But the exact Bessel Wronskian is
\[
 J_\nu(s)(H_\nu^{(1)})'(s)-J_\nu'(s)H_\nu^{(1)}(s)
      =2i/(\pi s)
\tag{15}
\]
(DLMF §10.5). Consequently
\[
 \frac2\pi
 =|R(k)-R(s)|\,|J_\nu(s)H_\nu^{(1)}(s)|
 \le C B K^{-1/3}e^{CB},
\tag{16}
\]
using (7), (13)–(14) and straight segment integration of \(R'\). This equality does not assume \(J_\nu(s)\ne0\); if it were zero the Wronskian equality would itself give a contradiction. All constants in (16) can be fixed before \(C_0\) is chosen, since (9) holds in any strip \(B\le1+2\log K\). Choose \(C_0\) sufficiently large that \(2C/C_0<1/6\) for the constant in the exponential. Then by (7) the right side of (16) is bounded by \(C'(1+\log K)K^{-1/6}\to0\), a contradiction for all sufficiently small \(h\). This excludes the whole comparable sector, including all grazing angular momenta. Crucially the Airy logarithmic derivative and product in (13), (14) overcome the small separation \(k-s\) without an unjustified non-grazing approximation at the turning point.

## 5. All arbitrarily large angular orders by a recurrence

The Airy comparison already excludes any \(\nu\le2K+2\), but its estimates did not address \(\nu/K\to\infty\). For the remaining orders we use an elementary exact recurrence to propagate the sign of the exterior impedance. Let \(\nu_0\) be the first allowed order \(\ell+(d-2)/2\) satisfying \(\nu_0\ge2K\). If the smallest allowed order itself exceeds \(2K+1\), then \(K\) is bounded in terms of fixed \(d\); this cannot occur in the high-\(K\) region for small enough \(h\). Hence \(\nu_0\in[2K,2K+1)\). At this order, the Olver estimate (11) applies at \(u=k\) with \(x=k/\nu_0=1/2+o(1)\), \(\operatorname{Im}x=o(1)\). The turning variable is positive on the nearby real interval, bounded away from zero. In (12), the Airy sector asymptotic gives
 \(g_+(w)=+\sqrt w+O(1/w)\) when \(w\) is near this large positive real axis: the rotated Airy exponential grows as \(e^{+2w^{3/2}/3}\). Thus (12), (9), and the identity \(x\zeta'(x)\sqrt{\zeta(x)}=-\sqrt{1-x^2}\) on the positive side (continued analytically near \(1/2\)), give
\[
 R_{\nu_0}(k):=kH_{\nu_0}^{(1)\prime}(k)/H_{\nu_0}^{(1)}(k)
 =-\nu_0\sqrt{1-(k/\nu_0)^2}+O(1)
\tag{17}
\]
uniformly. The derivative correction of \(\epsilon_+\) is \(O(1)\) by the same Cauchy estimate. For all sufficiently small \(h\), \(\operatorname{Re}R_{\nu_0}(k)\le -0.7\nu_0\).

Define \(W_\nu=kH_{\nu+1}^{(1)}(k)/H_\nu^{(1)}(k)\) whenever the denominator is nonzero. The exact Bessel recurrence \(kH_\nu'=\nu H_\nu-kH_{\nu+1}\) gives \(W_{\nu_0}=\nu_0-R_{\nu_0}(k)\), so \(\operatorname{Re}W_{\nu_0}\ge1.7\nu_0\), and it is finite and nonzero. The adjacent-order recurrence gives
\[
 W_{\nu+1}=2(\nu+1)-k^2/W_\nu .
\tag{18}
\]
We claim \(H_\nu^{(1)}(k)\ne0\) and \(\operatorname{Re}W_\nu\ge(3/2)\nu\) for all \(\nu=\nu_0+n,\ n\ge0\). This holds initially. If it holds at \(\nu\), then \(W_\nu\ne0\) ensures \(H_{\nu+1}^{(1)}(k)\ne0\), and (18) gives
\[
 \operatorname{Re}W_{\nu+1}
 \ge2(\nu+1)-\frac{|k|^2}{(3/2)\nu}
 \ge(3/2)(\nu+1),
\tag{19}
\]
because \(\nu\ge2K\) and \(|k|\le1.1K\) for sufficiently large \(K\) by (7). Specifically, \(|k|^2/((3/2)\nu)\le(1.21/6)\nu<(\nu+1)/2\). This proves the invariant by induction, even if \(\nu/K\) tends to infinity arbitrarily fast. In particular,
\[
 \operatorname{Re}\left(kH_\nu^{(1)\prime}(k)/H_\nu^{(1)}(k)\right)
 =\operatorname{Re}(\nu-W_\nu)\le-\nu/2
 \quad(\nu\ge\nu_0).
\tag{20}
\]

For the interior regular Bessel function at such large \(\nu\), use the classical product (DLMF 10.21.15)
\[
 2^\nu\Gamma(\nu+1)s^{-\nu}J_\nu(s)
   =\prod_{j\ge1}\left(1-s^2/j_{\nu,j}^2\right)
\tag{21}
\]
in terms of the positive real Bessel zeros \(j_{\nu,j}\) (all zeros of the normalized function for real \(\nu>-1\) are real). We have \(j_{\nu,1}^2\ge\nu^2-1/4\) for these large \(\nu\): the zeros correspond to Dirichlet eigenvalues of the regular radial operator \(-d^2/dr^2+(\nu^2-1/4)/r^2\) on \((0,1)\), whose quadratic form is bounded below by \(\nu^2-1/4\) on that interval. Equivalently multiply the Bessel eigenfunction equation by its conjugate and integrate, the origin boundary term vanishing because \(\nu>1/2\). By (7), \(|s|\le1.1K\le0.55\nu\) for all \(\nu\ge\nu_0\); thus \(J_\nu(s)\ne0\), and differentiating the convergent product gives
\[
 sJ_\nu'(s)/J_\nu(s)=\nu-\sum_{j\ge1}
                  2s^2/(j_{\nu,j}^2-s^2).
\tag{22}
\]
Comparison of the \(s^2\) coefficient in (21) with the ordinary Bessel power series yields \(\sum_{j\ge1}j_{\nu,j}^{-2}=1/[4(\nu+1)]\). For sufficiently large \(\nu\), \(|s|^2/j_{\nu,j}^2<1/3\) uniformly. Then the correction in (22) has modulus at most \(3|s|^2/(4(\nu+1))<\nu/4\). Therefore
 \(\operatorname{Re}(sJ_\nu'/J_\nu)\ge 3\nu/4>0\).
This contradicts (20) and the logarithmic form of (6) (all denominator factors are nonzero). Hence all higher orders are excluded. The recurrence argument bypasses any need for Olver asymptotics uniformly down to \(k/\nu=0\).

Combining the fixed non-grazing estimate, (16), and (20)–(22) exhausts all \(\nu\). No eigenvalue can have \(K>C_0 A/\log A\) for sufficiently small \(h\). This proves Theorem 1.

## 6. Exact radius and weighted orders for this single potential

The lower bound on the radius is already explicit in [LB27], Theorem 1, with \(K=c_0 A/\Lambda\): at least \(c_d K^d\) eigenvalues have \(\operatorname{Re}E\ge \tfrac12 h^2 K^2=c h^{-2}\Lambda^{-2}\). Theorem 1 above provides the matching upper order; the exact leading radius factor in (1) is proved in §7. In the unscaled variable \(\lambda=AE=k^2\), it also says the last occupied shell of the discrete spectrum has \(r=|\lambda|^{1/2}\lesssim A/\log A\). By [UP27] equations (5.2) and (6.2), each dyadic shell with radius \(r\ge\sqrt A\) contributes at most \(C A^{\gamma+\sigma} r^{d-2\sigma}\) to the unscaled weighted sum (we used \(\delta(\lambda)=\operatorname{Im}\lambda\le A\)). For \(0\le\sigma<d/2\) summing the geometric series through \(r\lesssim A/\log A\) and scaling the weight by \(A^{-\gamma}\) gives
\[
 S_{\gamma,\sigma}(h)\lesssim
 A^{d/2}+ A^\sigma(A/\log A)^{d-2\sigma}
 \lesssim h^{-2d+2\sigma}\Lambda^{-(d-2\sigma)} .
\tag{23}
\]
Here the first term is the rescaled weighted low-energy bound and is strictly smaller in order than the second because \(d-2\sigma>0\). The lower bound of precisely this order is [LB27] (1). This proves (2) with algebraic multiplicities. At the endpoint \(d/2\), each shell contributes \(O(A^{d/2})\) and there are \(O(\log A)\) shells, giving the known order by the known [BP25] lower estimate. No upper spectral distribution for other complex radial profiles or arbitrary supports follows from this particular exact matching equation.

## 7. Exact leading coefficient of the spectral radius

**Theorem 2.** For \(d\ge2\), \(H_h=-h^2\Delta+i\mathbf1_{B(0,1)}\) as in the this manuscript,
\[
 \lim_{h\downarrow0} h^2\big(\log(1/h)\big)^2
     \sup_{E\in\sigma_{\rm d}(H_h)} |E|
   =\frac14 .
\tag{D1}
\]
Equivalently, \(A=h^{-2}\) and \(R(h)\) the physical energy radius, \(R(h)/(A/(\log A)^2)\to1\).

### 7.1. Upper constant: improve both angular exclusions

Fix \(\varepsilon>0\). Suppose \(K=\operatorname{Re}s\ge(1+\varepsilon)A/\log A\) for a discrete eigenvalue, using the notation above \(s^2=A(E-i),\,k^2=s^2+iA\). Then the same estimates as (5)–(7) above hold, with \(B=1+A/K\le1+\log A/(1+\varepsilon)\le1+2\log K\), \(|\operatorname{Im}s|\le A/(2K)\), \(|k-s|=O(B)\), \(A/K^2=o(1)\). All asymptotics below are uniform in this region.

#### Fixed non-grazing angular ratios

For any fixed \(0<\kappa<1\) and \(\nu\le\kappa K\), the proof of [LB27], Theorem 3 (in particular (35)) gives
\[
 D_+(s)=A/(p_k+p_s)+O_\kappa(A/K^2),\qquad
 D_-(s)=-i(p_k+p_s)+O_\kappa(1).
\]
Since \(|p_s|\asymp_\kappa K\), \(p_k/p_s=1+O_\kappa(A/K^2)\), and the two separate Hankel relative errors are \(O_\kappa(1/K)\), the exact matching equation implies not merely a lower magnitude bound but
\[
 |e^{2i\Phi(s)}|
   =4|p_s|^2/A\,(1+O_\kappa(A/K^2+1/K)).
\tag{D2}
\]
Consequently \(\log|e^{2i\Phi(s)}|\ge 2\log K-\log A-C_\kappa\).
On the other hand, \(\Phi'(u)=q(u)=\sqrt{1-(\nu^2-1/4)/u^2}\), \(\Phi(K)\) is real, and \(|q'(u)|\le C_\kappa/K\) on the vertical segment \(K\) to \(s\). Thus
\[
 \log|e^{2i\Phi(s)}|
 = -2q(K)\operatorname{Im}s+O_\kappa(B^2/K)
 \le (1+O(K^{-2}))A/K+o(1),
\tag{D3}
\]
since \(q(K)\le\sqrt{1+1/(4K^2)}\). By the assumed lower bound on \(K\), the right side is at most \((1+\varepsilon)^{-1}\log A+o(1)\), whereas the lower bound from (D2) is at least \(\log A-2\log\log A+2\log(1+\varepsilon)-C_\kappa\). They contradict each other for sufficiently large \(A\). This excludes all fixed non-grazing angular ratios. It is important here to retain the exact phase derivative, rather than an unspecified upper constant times \(A/K\).

#### Angular ratios close to or above the turning point

We use the compact-ratio Airy estimate above (13) unchanged, \(|R'(u)|\le C K^{1/3}\) on the segment from \(s\) to \(k\), for \(K/2\le\nu\le2K+2\), where \(R(u)=uH_\nu^{(1)\prime}(u)/H_\nu^{(1)}(u)\). The constants are absolute for the fixed compact ratio, uniformly also for all \(B\le1+2\log K\).

We refine only the exponential in its product estimate (14). For \(\kappa\in[1/2,1)\), assume \(\nu\ge\kappa K\). Write \(x=s/\nu\), \(w=\nu^{2/3}\zeta(x)\) as before. If \(w\) lies in a bounded region, the Bessel product is \(O(K^{-2/3})\). If \(\operatorname{Re}w\) is large positive, the regular and rotated Airy exponentials cancel in the product, again bounding it by \(C K^{-2/3}\). If \(\operatorname{Re}w\) is large negative, use the bound from the proof of (14),
\[
 |a_\pm(w)|\le C(1+|w|)^{-1/4}
     \exp(C|\operatorname{Im}w|\,|w|^{1/2}).
\]
Since \(\operatorname{Re}(s/\nu)=K/\nu\le1/\kappa\), the real negative turning variable on this interval has magnitude at most \(C(1-\kappa)\), uniformly for \(\kappa\ge1/2\) by smoothness of \(\zeta\) at 1 and on the compact neighborhood. If \(K/\nu<1\) then the real turning variable is nonnegative; in either case
\[
 -\operatorname{Re}w\le C K^{2/3}(1-\kappa+B/K)
 \quad\text{when }\operatorname{Re}w<0,
 \qquad
 |\operatorname{Im}w|\le C B K^{-1/3}.
\tag{D4}
\]
Indeed the change due to \(\operatorname{Im}s/\nu\) is at most \(C B/K\) in \(\zeta\); the negative part of the real-axis value is bounded as above. Thus in this region \(|w|\le C K^{2/3}(1-\kappa+B/K)\) after adjusting \(C\). Multiplying the last estimate in (D4) by its square root gives
 \(|\operatorname{Im}w|\,|w|^{1/2}\le C B\sqrt{1-\kappa+B/K}\).
Using the two Hankel expansions and \(2J_\nu=H_\nu^{(1)}+H_\nu^{(2)}\), the (14) above is therefore strengthened to
\[
 |J_\nu(s) H_\nu^{(1)}(s)|
 \le C K^{-2/3}
   \exp\!\big(C B\sqrt{1-\kappa+B/K}\big)
\tag{D5}
\]
for all \(K/2\le \kappa K\le\nu\le2K+2\). The constants do not deteriorate as \(\kappa\uparrow1\), because the compact complex \(x\)-neighborhood, Airy estimates, analyticity bounds and product formulas are all fixed.

At any matching zero the exact Wronskian argument (16) above then yields
\[
 2/\pi\le C B K^{-1/3}
         \exp\!\big(C B\sqrt{1-\kappa+B/K}\big).
\tag{D6}
\]
Choose \(\kappa<1\) sufficiently close to 1 that \(2C\sqrt{1-\kappa}<1/12\), using the absolute constant in (D6); fix it thereafter. Since \(B/K\to0\), and \(B\le1+2\log K\), for large \(K\) the exponential is at most \(K^{1/6}\). The right side of (D6) tends to zero. This excludes all comparable orders above \(\kappa K\), including angular grazing. For \(\nu\ge2K+2\), the large-order recurrence exclusion of the §5 above uses only \(B/K=o(1)\), and applies unchanged. In particular the initialization \(k/\nu_0=1/2+o(1)\) gives the same strict negative exterior impedance, all higher orders by the exact recurrence, and the regular product estimate has positive real impedance. All angular orders are now excluded for \(K\ge(1+\varepsilon)A/\log A\) for sufficiently large \(A\).

Since \(\operatorname{Re}E=(K^2-(\operatorname{Im}s)^2)/A\le K^2/A\) and \(\operatorname{Im}E\le1\), it follows that
\[
 \limsup_{h\downarrow0}\frac{R(h)}{A/(\log A)^2}
 \le(1+\varepsilon)^2 .
\tag{D7}
\]
Let \(\varepsilon\downarrow0\).

### 7.2. Lower constant: one fixed angular degree suffices

Fix \(t\in(0,1)\) and choose one fixed allowed angular order \(\nu=1+(d-2)/2>1/2\). We use the same separate-ray WKB lemma and scalar Rouché construction from [LB27] §§3–4, on a window of width \(O(1)\) around \(K_t=tA/\log A\). For fixed \(\nu\) these estimates apply with \(\nu\le K_t/4\); the proof does not need the lower angular restriction \(\nu\ge K_t/8\). In all denominators the uniform errors tend to zero: \(A/K_t^2\to0\), \(K_t/A=t/\log A\to0\), and \((\log A)^2/K_t\to0\). The real phase derivative \(q(u)\to1\) in this window, so choose a phase point \(r_j\) with \(\Phi(r_j)=\pi j+\pi/4\) and \(r_j=K_t+O(1)\) (bounded gap between consecutive phase points). With \(p(r_j)^2=r_j^2-(\nu^2-1/4)\), let
\[
 L_j=\log(4p(r_j)^2/A)=\log A-2\log\log A+\log(4t^2)+o(1),
 \qquad s_j^0=r_j-iL_j/(2q(r_j)).
\tag{D8}
\]
The Rouché argument of [LB27] applies on any fixed sufficiently small disk around \(s_j^0\): its normalized equation equals \(e^{2iq(r_j)(s-s_j^0)}-1+o(1)\) uniformly on the boundary, by the same Taylor and relative matching estimates. A matching root \(s_j=s_j^0+O(1)\) follows for every sufficiently large \(A\). Its scaled energy
 \(E_j=s_j^2/A+i\) obeys
\[
 \operatorname{Im}E_j
   =1-\frac{r_j}{A}\frac{L_j}{q(r_j)}+o(1)\longrightarrow1-t>0,\qquad
 \operatorname{Re}E_j= (t^2+o(1))\,A/(\log A)^2 .
\tag{D9}
\]
The exterior branch \(k=\sqrt{s_j^2+iA}\) has positive real and imaginary parts; the matching construction therefore gives an actual discrete eigenvalue just as in the §2 above. Positivity is strict for this fixed \(t<1\), and no endpoint assertion for the individual root at \(t=1\) is needed. Thus
 \(\liminf R(h)/(A/(\log A)^2)\ge t^2\).
Let \(t\uparrow1\) and combine (D7), giving the limit 1 in this normalization. Since \(\log A=2\log(1/h)\), this is exactly (D1).


## References and explicit limitations

[CF24] J.-C. Cuenin and R. L. Frank, *Open problem: Violation of locality for Schrödinger operators with complex potentials*, arXiv:2409.11285v1, §2.1 Question 2 and subsequent optimal-power question. https://arxiv.org/abs/2409.11285.

[BPS25] S. Bögli, S. Petpradittha, F. Štampach, *On Lieb–Thirring inequalities for multidimensional Schrödinger operators with complex potentials*, arXiv:2510.02192, Thm. 1. https://arxiv.org/abs/2510.02192.

[BP25] S. Bögli and S. Petpradittha, *Optimal Lieb–Thirring type inequalities for Schrödinger and Jacobi operators with complex potentials*, arXiv:2510.02288v1, Introduction, §2.1 and Corollaries 2.3, 2.5, 2.7, Remarks 2.6, 2.8. https://arxiv.org/html/2510.02288v1. Full earlier affirmative Q2 and critical logarithm. The present work determines the additional subcritical multiplicative logarithmic order for this same one potential.

[UP27] *Optimal semiclassical power and critical logarithm for bounded compactly supported complex Schrödinger potentials in all dimensions*, January 1, 2027, §§5–7, Eq. (5.2), (6.2). Immutable source https://github.com/blakestone-x/math/blob/009b71bda13644bcf6a52aa36a9e737991eaf20e/Mathematical-Physics/CueninFrank-BogliPetpradittha-ComplexSchrodingerSemiclassicalLocality-OptimalCompactSupportAllDimensionsWeightedEigenvaluePower-20270101/paper.md. Imported uniform annular and weighted low-energy upper estimates, which apply to the particular imaginary ball.

[LB27] *A logarithmic-loss refinement for semiclassical eigenvalue sums of an imaginary ball: uniform angular-mode matching and sharp non-grazing growth*, January 2, 2027, Theorems 1, 3 and §5. Immutable source https://github.com/blakestone-x/math/blob/44a1689f3096faf1d6a0250e65af72222fc43c9e/Mathematical-Physics/CueninFrank-BogliPetpradittha-ImaginaryBall-LogarithmicLossRefinement-UniformAngularMatching-SharpNonGrazingGrowth-20270102/proof.md . This supplies the refined subcritical lower estimate and non-grazing cutoff. The present proof only supplies the remaining upper cutoff in all comparable/large angular sectors and the resulting exact global logarithmic order for the single ball.

[DLMF] NIST Digital Library of Mathematical Functions, §§9.7(ii), 9.9(i), 10.5, 10.6, 10.20(i),(ii), 10.21(iii), https://dlmf.nist.gov/10 . In particular Eqs. 10.20.4–10.20.9 and §10.20(ii) state the uniform complex large-order Airy expansions; standard error bounds and proofs in F. W. J. Olver, *Asymptotics and Special Functions*, AKP Classics, 1997, pp. 419–425. The proof above uses only a compact dimensionless argument range in those expansions. The exact Bessel zero product (10.21.15) and Wronskian/recurrences are classical.


[DGS20] T. M. Dunster, A. Gil, J. Segura, *Sharp error bounds for turning point expansions*, arXiv:2009.04666v1 (2020), https://arxiv.org/html/2009.04666, §4 Eqs. (116)–(119), (125)–(131), (138) (actual coefficient formulas and explicit uniform Bessel error bounds, including near the turning point). This is a corroborating explicit formulation of the classical Olver input.


## Frozen verification and prior receipt

The exact higher-dimensional locality question and imaginary-ball potential are expressly prior [BPS25, BP25]. The existing [UP27] uniform compact-support upper theorem bounds the physical radius only at the larger strong-coupling scale and the subcritical weighted exponent without a logarithmic correction. The immutable [LB27] lower theorem gives the refined logarithmic-loss lower bound and the non-grazing result, not a full-angle upper. The current broad direct specialty search and the prior worker's fresh title/topic sweep at 07:51–07:58 UTC across WRS 14,045 and AIRR 5,362 records found the credited antecedents and no exact fixed imaginary-ball all-angle radius, logarithmic order or leading radius constant. The final narrower theorem is for this single potential, not the sharp uniform bound over all compactly supported potentials. The exact primary special-function inputs are Olver's uniform Airy expansions, DLMF 10.20.4–10.20.9, §10.20(ii), the explicit DGS20 error formulation above, and the standard Airy asymptotics, Wronskian, recurrence and Bessel zero product.

The Director, prior and discovery workers independently cold reconstructed the full 23,038-byte all-angle core, including the rotated Airy relative remainder on compact ratios, derivative bound, JH cancellation, exact Wronskian contradiction, large-order Hankel recurrence, J product positive impedance and imported annular sums. All three independently cold reconstructed the separate 8,056-byte exact radius-constant delta, including the precise non-grazing phase slope, improved grazing Airy exponent uniform in fixed \(\kappa\uparrow1\), large-order recurrence, fixed-order physical Rouché roots and normalization factor \(1/4\). The final integration adds those already verified results, exact parent links and explicit special-function credit, not a new unreviewed mathematical step.

Finite sanity check (not a proof): /agent_notes/CueninFrank-BogliPetpradittha-ImaginaryBall-GrazingAndRadiusConstant-NumericalDiagnostic.py, 2,447 bytes, passed comparable-angle Wronskian ratios at K=30,60,120 (maximum 0.033), 600 high-order recurrence and regular-impedance sign checks, and fixed-angular physical roots at A=10^4,10^6,10^8 with t=0.8, normalized radii 0.6389393, 0.6400153, 0.6400000, target 0.64. This sanity check is not an asymptotic proof and does not assert a numerical optimal finite h.

**Final frozen scope:** exact leading spectral radius constant 1/4, full all-angle cutoff, and matching logarithmic-order weighted sums below threshold for a single fixed imaginary ball. The previously known critical endpoint order is credited. No exact weighted-sum leading coefficient or arbitrary-potential logarithmic upper claim in this manuscript.

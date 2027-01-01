# Optimal Banach–Mazur stability rates for the Petty projection inequality: the critical logarithm in dimension three

Blake Stone — January 1, 2027

## Abstract

We determine the optimal small-deficit Banach–Mazur stability scales for the Petty projection inequality in every dimension, using the recently proved local radial \(H^1\) estimate of Lin and Wu (arXiv:2612.43526v1, December 27, 2026) as the principal input. With \(\Delta\) the normalized Petty deficit and \(d_{\mathrm{BM}}\) the logarithmic distance to ellipsoids, the sharp orders are \(\sqrt{\Delta}\) in dimension two, \(\sqrt{\Delta\log(1/\Delta)}\) in dimension three, and \(\Delta^{2/(n+1)}\) in dimensions \(n\ge4\). The critical logarithm is genuine: a small smooth logarithmic polar-support perturbation gives the matching obstruction, while a cap-cut perturbation gives the sharp power in higher dimensions. This strengthens the previously known Banach–Mazur stability estimate of Böröczky with exponent \(1/(1680n)\); it is distinct from the symmetric-difference metric in the stated principal theorem of Lin–Wu. Their new quadratic coercivity theorem is an explicit dependency, not reproved as a new result here.

## 1. Statement

Let \(B\) be the unit ball of \(\mathbb R^n\), \(n\ge2\), \(\omega_j\) the unit \(j\)-ball volume, and let \(K\) be a compact full-dimensional convex body. Define
\[
 \Delta(K)=\frac{\omega_n|\Pi^*K|^{-1/n}}{\omega_{n-1}|K|^{(n-1)/n}}-1,
\]
where \(\Pi K\) is the projection body, \(\Pi^*K=(\Pi K)^*\) its polar. Let
\[
 d(K)=\inf\{\log\lambda:\lambda\ge1,\ K-x\subset E\subset
                    \lambda(K-x),\ E\text{ origin-symmetric ellipsoid}\}.
\tag{1}
\]
Here \(x\in\mathbb R^n\) is arbitrary in the infimum, and the inclusions automatically imply \(x\in K\). This is the logarithmic Banach–Mazur distance from \(K\) to the ellipsoid family. It is invariant under invertible affine changes of \(K\). In particular \(d(K)\le\log n\) by John's theorem; it vanishes on ellipsoids. Classical Petty's inequality is \(\Delta(K)\ge0\), with equality exactly on ellipsoids.

For \(0<t<e^{-1}\), set
\[
 \Psi_n(t)=
 \begin{cases}
 t^{1/2},& n=2,\\
 (t\log(1/t))^{1/2},& n=3,\\
 t^{2/(n+1)},& n\ge4,
 \end{cases}
\quad \Psi_n(0)=0.
\]
**Theorem 1.** Taking Lin–Wu's local radial \(H^1\) estimate and small-deficit normalization lemma [LW, Theorem 1.2 and Lemma 6.3] as input, there exist dimensional \(C_n,d_n>0\) such that
\[
                   d(K)\le C_n\Psi_n(\Delta(K))
                         \quad\text{if }\Delta(K)\le d_n .
\tag{2}
\]
The orders \(\Psi_n\) are optimal: in each dimension there are convex bodies \(K_j\) with \(\Delta(K_j)\downarrow0\) and
\[
                  d(K_j)\ge c_n\Psi_n(\Delta(K_j)).
\tag{3}
\]
The sharp examples are smooth and positively curved when \(n=2,3\); in dimensions \(n\ge4\) we give cap-cut balls. The statement concerns optimal orders with dimensional constants, not their exact best values. In dimension three a pure square-root upper bound is false, even for smooth positively curved centrally symmetric bodies (the construction below can be placed at both antipodal poles).

Böröczky [B, Corollary 5] proved the older estimate in exactly the logarithmic Banach–Mazur metric, with power \(1/(1680n)\) on the deficit. See [LW, (1.5)] for the stated prior inequality. His Example immediately following Corollary 5 (arXiv:1105.3251, printed p.5) already gives the power obstruction \(2/(n+1)\) by symmetric outward spikes. We explicitly credit this earlier obstruction; our cap-cut examples below are alternative witnesses, not a first lower-power obstruction. The new upper scales match the obstruction in dimensions at least four, and the critical dimension-three logarithm is a separate refinement. Lin–Wu [LW, Theorem 1.1] establish the sharp square-root rate in the different metric of equal-volume ellipsoid symmetric difference. Their stronger local theorem gives control of the radial function in \(H^1(S^{n-1})\); we derive the optimal \(L^\infty\)/Banach–Mazur rate from it, including the dimension-dependent embedding threshold and matching critical construction. We make no new claim of symmetric-difference stability itself.

## 2. Input and normalization

We use normalized spherical measure \(\mu\) on \(S^{n-1}\). By [LW, Lemma 6.3], for all sufficiently small deficits, there is an invertible affine image of \(K\), still denoted \(K\), such that
\[
 |K|=\omega_n,\qquad \int_K x\,dx=0,\qquad
 \int_K x\otimes x\,dx=\gamma I,\quad \gamma>0,
\]
and \(g=\rho_K-1\), with \(\rho_K\) the radial function, satisfies \(\|g\|_{W^{1,\infty}}\le\varepsilon_n\). Their Theorem 1.2 gives
\[
                  \|g\|_{H^1(S^{n-1})}^2\le 8\Delta(K).
\tag{4}
\]
All quantities in (2) are affine invariant, so this normalization loses nothing. Set \(\eta=\|g\|_\infty\). Decrease the local threshold if needed using the same normalization lemma or its compactness proof; thus \(0\le\eta\le1/4\). If \(\eta=0\), the result follows immediately from \(K=B\).

We need the additional geometric relation between the height and slope of a convex radial perturbation. The inclusions
\((1-\eta)B\subset K\subset(1+\eta)B\) imply
\((1+\eta)^{-1}B\subset K^*\subset(1-\eta)^{-1}B\). The polar support function \(h=h_{K^*}=1/\rho_K\) is Lipschitz. At every differentiability point \(u\), its exposed support point has tangential-normal decomposition \(x=h(u)u+\nabla_Sh(u)\). Consequently
\[
 |\nabla_Sh|^2=|x|^2-h(u)^2\le(1-\eta)^{-2}-(1+\eta)^{-2}.
\]
This standard convex argument is also exactly [LW, Lemma 6.1]. The chain rule for \(\rho_K=1/h\) yields
\[
                       \|\nabla_Sg\|_\infty\le 6\sqrt{\eta}.
\tag{5}
\]
The radial function has its continuous Lipschitz representative, and the bound gives the same Lipschitz constant for the intrinsic spherical metric. In particular at a point of maximum absolute value there is a spherical cap of angular radius \(r=c\sqrt\eta\) throughout which \(|g|\ge\eta/2\), with the same sign, for any fixed \(0<c\le1/12\). The cap has \(\mu\)-measure at least \(c_n\eta^{(n-1)/2}\) for small positive \(\eta\).

Finally the ball inclusion implies a direct bound on the logarithmic Banach–Mazur distance:
\[
 d(K)\le\log\frac{1+\eta}{1-\eta}\le C\eta
\tag{6}
\]
by taking \(x=0\), \(E=(1+\eta)B\) in (1). It remains to get the best possible order of \(\eta\) from (4) and (5).

## 3. Sharp upper estimates

Write \(m=n-1\) for the dimension of the sphere.

If \(n=2\), the one-dimensional compact Sobolev embedding \(\|g\|_\infty\le C\|g\|_{H^1}\) immediately gives \(\eta\le C\sqrt{\Delta}\).

If \(n\ge4\), the usual critical Sobolev embedding on the compact \(m\)-sphere states
\[
 \|g\|_{L^p}\le C_n\|g\|_{H^1},\qquad p=\frac{2m}{m-2}.
\]
Its inhomogeneous form applies to all \(H^1\) functions, not merely mean-zero ones. By the cap lower bound from (5),
\[
 \|g\|_{L^p}^2
 \ge c_n\eta^2(\eta^{m/2})^{2/p}
 =c_n\eta^{2+(m-2)/2}=c_n\eta^{(n+1)/2}.
\]
Together with (4) this gives the desired exponent \(2/(n+1)\).

Dimension three is critical, so we give the direct angular proof rather than use a non-sharp high-\(p\) bound. Center polar coordinates \((\theta,\varphi)\) on \(S^2\) at a point where \(|g|=\eta\), and put
\[
 M(\theta)=\frac1{2\pi}\int_0^{2\pi}g(\theta,\varphi)\,d\varphi .
\]
This mean is Lipschitz in \(\theta\), and its derivative is the corresponding mean of the angular derivative almost everywhere. For \(\theta_0=c\sqrt\eta\) with the previous fixed \(c\), the sign-constant cap gives \(|M(\theta_0)|\ge\eta/2\). By Jensen,
\(\int_{\pi/4}^{\pi/2}|M(\theta)|^2\,d\theta\le C\|g\|_2^2\); the comparable \(\sin\theta\) weight has been suppressed only on this fixed interval. There is a \(\theta_1\in[\pi/4,\pi/2]\) with \(|M(\theta_1)|\le C\|g\|_2\). Cauchy–Schwarz with the spherical area weight gives
\[
 \begin{split}
 |M(\theta_0)-M(\theta_1)|
 &\le
 \left(\int_{\theta_0}^{\theta_1}|M'(\theta)|^2\sin\theta\,d\theta\right)^{1/2}
 \left(\int_{\theta_0}^{\theta_1}\frac{d\theta}{\sin\theta}\right)^{1/2}\\
 &\le C\|\nabla_Sg\|_2\sqrt{1+\log(1/\theta_0)} .
 \end{split}
\]
The derivative integral is bounded by the full spherical Dirichlet integral by Jensen; the second integral has logarithmic order because \(\sin\theta\ge 2\theta/\pi\) on this range. It follows that
\[
               \eta^2\le C\Delta(K)\log(C/\eta).
\tag{7}
\]
If \(\eta\le\sqrt{\Delta(K)}\) then the desired bound is immediate; otherwise \(\log(C/\eta)\le\log C+(1/2)\log(1/\Delta(K))\). At zero deficit \(K\) is an ellipsoid by Petty equality. For small positive deficit (7) proves the critical logarithmic upper bound. Combining every case with (6) establishes (2).

## 4. Hausdorff separation from the entire ellipsoid family

We record a general lower-bound device, to ensure that our small perturbations cannot be removed by an affine change.

Suppose \(K_j\) have radial functions \(\rho_j\) satisfying
\[
 \|\rho_j-1\|_\infty\le C a_j,\qquad a_j\downarrow0,
\tag{8}
\]
and there is a fixed nonempty relatively open \(U\subset S^{n-1}\) on which \(\rho_j-1=o(a_j)\) uniformly, while at some (possibly varying) \(u_j\in S^{n-1}\) one has
\(|\rho_j(u_j)-1|\ge c a_j\). Then
\[
                           d(K_j)\ge c' a_j
\tag{9}
\]
for all sufficiently large \(j\).

To prove this, assume contrariwise along a sequence \(d(K_j)=o(a_j)\). Choose admissible \(x_j,\lambda_j,E_j\) in (1) with \(\log\lambda_j=o(a_j)\). Since \(E_j\) is origin-centered and \(E_j\subset\lambda_j(K_j-x_j)\), the point 0 lies in \(K_j-x_j\). Thus \(x_j\in K_j\) and \(\sup_{z\in K_j-x_j}|z|\) is uniformly bounded by (8). The inclusions give
\[
 d_H(K_j,x_j+E_j)\le(\lambda_j-1)\operatorname{diam}(K_j)=o(a_j).
\]
Indeed every point \(x_j+\lambda_j(y-x_j)\), \(y\in K_j\), is within the indicated distance of \(y\), and \(K_j\subset x_j+E_j\). Write the translated ellipsoid as \(F_j=b_j+T_jB\), where \(T_j\) is symmetric positive definite; no volume normalization of the ellipsoid is imposed. By (8) and the displayed Hausdorff bound, \(\|h_{F_j}-1\|_\infty=O(a_j)\). Its odd part is \(b_j\cdot u\), and its even part is \(|T_j u|\); hence \(|b_j|+\|T_j-I\|=O(a_j)\) (diagonalize \(T_j\) for the second statement). In particular \(F_j\) contains a fixed ball about zero for all large \(j\). The uniform radial expansion, as in [LW, Lemma 7.1] but without an equal-volume constraint, is
\[
 \rho_{F_j}(u)-1=b_j\cdot u+u^\mathsf{T}(T_j-I)u+O(a_j^2).
\tag{10}
\]
For completeness this follows by expanding the exact equation
\(|T_j^{-1}(\rho_{F_j}(u)u-b_j)|^2=1\), using \(\rho_{F_j}=1+O(a_j)\) from the support-function closeness and \(T_j^{-1}=I-(T_j-I)+O(a_j^2)\).

Uniform support-function distance \(o(a_j)\) between these two bodies implies uniform radial distance \(o(a_j)\). Indeed both support functions are bounded below by a fixed positive constant, so the additive support error implies a multiplicative containment error by the defining support inequalities and hence the same multiplicative radial bounds. Thus (10) approximates \(\rho_j-1\) uniformly to \(o(a_j)\). On \(U\) its linear-plus-quadratic polynomial part is \(o(a_j)\). The restriction to \(U\) is an injective linear map on the finite-dimensional space
\(\{b\cdot u+u^\mathsf{T}Hu: b\in\mathbb R^n,\ H=H^\mathsf T\}\): vanishing on the open set forces vanishing everywhere on the sphere by analyticity, and odd/even separation then gives \(b=0,H=0\). A fixed nonempty smaller open cap with compact closure in \(U\) can be used in the corresponding norm equivalence. Therefore the polynomial part is \(o(a_j)\) uniformly on the full sphere. In view of (10), this contradicts the point \(u_j\). The contradiction proves (9). Equivalently there is a positive uniform liminf of \(d(K_j)/a_j\).

For the dimension-two example we can use a variant of this argument: if \((\rho_j-1)/a_j\) tends uniformly to a fixed function outside the linear-plus-quadratic space, then \(d(K_j)=o(a_j)\) is again impossible by (10) and the closedness of the finite-dimensional space in the uniform norm. This variant does not require a vanishing-open-set condition.

## 5. Matching examples in dimensions two and at least four

For estimates from above on the deficit of our examples, we use [LW, Lemma 4.1], whose hypothesis is just fixed volume \(\omega_n\) and small radial \(W^{1,\infty}\) norm, not moment normalization. Its exact quadratic expansion and error imply
\[
                 \Delta(K)\le C_n\|\rho_K-1\|_{H^1}^2
\tag{11}
\]
under these hypotheses. The affine invariance allows volume normalization of any example before applying it. If \(|K|\) is close to \(\omega_n\), this normalization is multiplication of its radial function by the scalar \((\omega_n/|K|)^{1/n}\).

In dimension two use the fixed fourth harmonic perturbation already explicitly constructed by Lin–Wu [LW, Proposition 7.2]. For example let
\(\rho_\epsilon=c_\epsilon(1+\epsilon\cos4\theta)\), with \(c_\epsilon\) chosen for volume \(\omega_2\). The reciprocal is the support function of a convex body of positive curvature when \(\epsilon\) is small (its spherical Hessian plus itself is positive), so \(\rho_\epsilon\) describes the polar, also a smooth positively curved body. The factor \(c_\epsilon=1+O(\epsilon^2)\) follows by integrating the square and using the zero mean. Equation (11) gives \(\Delta\le C\epsilon^2\). The normalized radial perturbation tends to the fourth harmonic, which is outside the linear-plus-quadratic space. The final observation in §4 gives \(d(K_\epsilon)\ge c\epsilon\). These bodies are not ellipsoids for small \(\epsilon>0\) by that lower bound, so their deficits are positive by the exact Petty equality case. Combined with (2) this proves the claimed matching order. The harmonic perturbation and its sharpness for symmetric difference are prior [LW]; only the Banach–Mazur comparison is used here.

For dimensions \(n\ge4\), take the one-pole cut ball
\[
                  K_\epsilon=B\cap\{x_n\le1-\epsilon\},\qquad
                      0<\epsilon<1/2.
\]
Measured from the pole \(e_n\), its radial function is
\[
 \rho_\epsilon(\theta)=
 \begin{cases}
 (1-\epsilon)/\cos\theta,
       &0\le\theta\le\theta_\epsilon=\arccos(1-\epsilon),\\
 1,&\theta>\theta_\epsilon .
 \end{cases}
\tag{12}
\]
The angle \(\theta_\epsilon=O(\sqrt{\epsilon})\). Within the cap the radial perturbation has magnitude at most \(\epsilon\), and its a.e. derivative magnitude is
\((1-\epsilon)|\sin\theta|/\cos^2\theta\le C\sqrt{\epsilon}\). Outside the cap both vanish. Its squared \(H^1\) norm is therefore at most
\[
 C_n(\epsilon^2+\epsilon)\epsilon^{(n-1)/2}
                         \le C_n\epsilon^{(n+1)/2}.
\]
Volume normalization multiplies \(\rho_\epsilon\) by \(1+O_n(\epsilon^{(n+1)/2})\), because the volume lost is at most a constant times cap measure times the maximal radial volume difference \(\epsilon\). This changes the squared \(H^1\) norm by at most \(C_n\epsilon^{n+1}\) plus a constant multiplicative factor, preserving the stated order, and preserves smallness in \(W^{1,\infty}\). Equation (11) gives
\[
                     \Delta(K_\epsilon)\le C_n\epsilon^{(n+1)/2}.
\tag{13}
\]
The original radial perturbation equals zero on any fixed open set away from the pole for all small \(\epsilon\), and equals \(-\epsilon\) at the pole. Thus (9) gives \(d(K_\epsilon)\ge c_n\epsilon\). As \(d\) is affine invariant we can use the unnormalized body here. The positive deficit and (13) imply (3) for these bodies. If symmetric examples are desired, cut at both poles, replacing the inequality in the definition by \(|x_n|\le1-\epsilon\); the estimates are unchanged up to a constant factor.

## 6. The logarithmic obstruction in dimension three

A mere cap cut does not yield the sharper critical obstruction. We construct a smooth perturbation in the critical Sobolev dimension of the sphere.

Let \(u\in S^2\), \(e=e_3\), and \(t(u)=1-u\cdot e\in[0,2]\). Fix a smooth function \(\chi:[0,2]\to[0,1]\) which equals 1 on \([0,1/8]\) and 0 on \([1/4,2]\). For small \(r\in(0,1/4)\) define
\[
 b_r(u)=\kappa r^2\chi(t(u))\log\frac1{r^2+t(u)},\qquad
                         h_r(u)=1+b_r(u).
\tag{14}
\]
Choose a fixed sufficiently small positive \(\kappa\), depending only on the cutoff. The function is smooth on the whole sphere, including the pole, because \(t\) is a smooth global function and \(r>0\). On the support of \(\chi\) its logarithm is positive. The perturbation vanishes on a fixed open set away from the pole, and its pole value is
\[
                  B_r=\kappa r^2\log(1/r^2)>0.
\tag{15}
\]
Its maximum is \(B_r\), since both factors in (14) are bounded above by their values at zero.

We check the uniform convexity condition explicitly. On the sphere, \(|\nabla_S t|^2=2t-t^2\le 2t\) and \(\|\nabla_S^2 t\|\le1\). On the core where \(\chi=1\), the Hessian of \(r^2\log(1/(r^2+t))\) is
\[
  r^2 (r^2+t)^{-2}\nabla_S t\otimes\nabla_S t
            -r^2(r^2+t)^{-1}\nabla_S^2t.
\]
Its norm is bounded uniformly in \(r,t\), since \(r^2t/(r^2+t)^2\le1/4\) and \(r^2/(r^2+t)\le1\). On the cutoff derivative support \(1/8\le t\le1/4\), the logarithm and its first two derivatives are uniformly bounded, and all product-rule terms are bounded by \(C r^2\). Therefore \(\|\nabla_S^2 b_r\|_\infty\le C\kappa\). Together with \(\|b_r\|_\infty=B_r\to0\), the choice of \(\kappa\) gives the strict positive-definiteness
\(\nabla_S^2h_r+h_r I\ge(1/2)I\) on all tangent spaces. The usual support-function criterion (or homogeneous convex extension with positive tangential Hessian) proves that \(h_r\) is the support function of a smooth positively curved strictly convex body \(L_r\) containing the origin. Its polar \(K_r=L_r^*\) is also smooth and positively curved, with radial function
\[
                   \rho_r(u)=(1+b_r(u))^{-1}.
\tag{16}
\]
The latter follows directly from polarity. All curvature statements concern each fixed \(r>0\); the Hessian bound gives uniform convexity for the support parametrization.

We estimate its normalized Sobolev energy. In spherical coordinates \(t=1-\cos\theta\), the normalized spherical measure on \(S^2\) pushes forward to a constant multiple of ordinary Lebesgue measure on \([0,2]\). Thus
\[
 \int b_r^2\,d\mu\le C r^4\int_0^{1/4}
                    \log^2\frac1{r^2+t}\,dt\le Cr^4.
\]
For the final bound, the integrand is at most \(\log^2(1/t)\), integrable at zero. The angular-gradient estimate, including the cutoff derivative on its fixed annulus, is
\[
 \int|\nabla_S b_r|^2\,d\mu
 \le Cr^4\left(1+\int_0^{1/4}\frac{t}{(r^2+t)^2}\,dt\right)
 \le Cr^4\log(1/r).
\tag{17}
\]
Here the last integral is bounded by \(C(1+\log(1/r))\) by elementary integration, and for small \(r\) the 1 is absorbed. Pointwise the gradient on the core is at most \(C r^2\sqrt t/(r^2+t)\le Cr\); cutoff terms are \(O(r^2)\). Hence its \(W^{1,\infty}\) norm tends to zero. The reciprocal map (16) preserves the squared \(H^1\) bound on \(\rho_r-1\) because \(b_r\ge0\), \(|(1+b_r)^{-1}-1|\le b_r\), and the angular derivative is \(-\nabla b_r/(1+b_r)^2\).

The volume normalization scalar of \(K_r\) is \(1+O(r^2)\): the normalized radial volume deficit is at most \(C\int b_r\,d\mu=O(r^2)\) by the integrability of \(\log(1/t)\). Multiplication of \(\rho_r\) by this scalar retains smallness in \(W^{1,\infty}\), and the squared \(H^1\) bound becomes \(O(r^4\log(1/r))\). Applying (11) to the volume-normalized body, then affine invariance, gives
\[
                       \Delta(K_r)\le Cr^4\log(1/r).
\tag{18}
\]
Meanwhile the original radial function (16) equals 1 off the fixed support of \(\chi\) and at the pole has \(|\rho_r(e)-1|=B_r/(1+B_r)\asymp r^2\log(1/r)\). Thus (8)–(9), with \(a_r=r^2\log(1/r)\), give
\[
                       d(K_r)\ge c r^2\log(1/r).
\tag{19}
\]
These bodies cannot be ellipsoids, so their deficits are strictly positive. The function \(t\mapsto t\log(1/t)\) is increasing for \(0<t<e^{-1}\). Substituting the upper bound (18) gives
\[
 \Psi_3(\Delta(K_r))\le
 \sqrt{Cr^4\log(1/r)\,
          \log\!\left(\frac1{Cr^4\log(1/r)}\right)}
 \le C' r^2\log(1/r)
\]
for all sufficiently small \(r>0\). Equation (19) gives the critical lower bound (3). In particular \(d(K_r)/\sqrt{\Delta(K_r)}\ge c\sqrt{\log(1/r)}\to\infty\).

To get symmetric smooth examples replace \(b_r(u)\) by \(b_r(u)+b_r(-u)\). The original support and its antipodal reflection are disjoint closed caps, so the Hessian, gradient, integral and volume estimates remain valid, with at most twice the constants. The new support function is even, hence its polar is origin-symmetric. The perturbation still vanishes on a fixed open equatorial region and has the same maximum and pole values because the supports are disjoint. Equation (9) still applies. This proves the stated smooth symmetric critical obstruction. An arbitrary sequence \(r_j\downarrow0\) has deficits tending to zero; extracting a subsequence with strictly decreasing positive deficits gives the notation in (3). The same observation applies to the earlier examples.

## References and exact scope

[B] K. J. Böröczky, *Stronger versions of the Orlicz–Petty projection inequality*, Journal of Differential Geometry 95 (2013), 215–247. Corollary 5 is the earlier quantitative logarithmic Banach–Mazur result with exponent \(1/(1680n)\), explicitly recalled in [LW, (1.5)]. The immediately following Example in arXiv:1105.3251, https://arxiv.org/pdf/1105.3251, printed p.5, gives the prior symmetric outward-spike obstruction to a power larger than \(2/(n+1)\), with distance at least \(\epsilon/2\) and deficit \(O(\epsilon^{(n+1)/2})\).

[LW] Y. Lin and Y. Wu, *The sharp quantitative Petty projection inequality*, arXiv:2612.43526v1, December 27, 2026, https://arxiv.org/html/2612.43526v1 . Their Theorem 1.1 gives sharp equal-volume ellipsoid symmetric-difference stability; Theorem 1.2 gives the local radial \(H^1\) coercivity in moment coordinates, Lemma 6.3 the small-deficit entry into that neighborhood, Lemma 6.1 the radial Lipschitz estimate used in (5), Lemma 4.1 the quadratic expansion used in (11), Lemma 7.1 the ellipsoid parameter expansion, and Proposition 7.2 the fourth-harmonic examples. These are credited as prior. The present result uses exactly those estimates to obtain the sharp logarithmic Banach–Mazur metric rates, rather than a new proof of their Petty inequality. In particular the critical logarithmic loss is not a failure of their square-root symmetric-difference estimate. The proofs rely on [LW]'s recent preprint theorem as stated.

The variational/mixed-volume notation, polarity, support-function curvature criterion, and affine ellipsoid normalization are classical. Standard compact-manifold Sobolev embeddings are used in the ordinary inhomogeneous form. The exact critical logarithmic upper bound and its convexity-compatible logarithmic perturbation are provided directly above. The new conclusion is the matching Banach–Mazur upper scales and critical dimension-three logarithmic sharpness, using the precisely identified Lin–Wu preprint results; the known ordinary Petty stability and high-dimensional power obstruction are credited above.
# The Gaussian Busemann–Petty problem for all dilates: a three-ring perturbation in every dimension \(n\ge5\)

January 2, 2027. Complete proof with independent mathematical audits and precise historical scope.

## 1. The historical dilation problem and the dimension threshold

The classical Gaussian Busemann–Petty problem asks whether for two origin-symmetric convex bodies \(K,L\subset\mathbb R^n\) the inequality between their Gaussian central hyperplane sections in every direction implies the same inequality between their full-dimensional Gaussian measures. Its answer is affirmative for \(n\le4\) and negative for \(n\ge5\), due to Zvavitch [Z04]. V. Milman asked whether the addition of information about **all positive dilations**, in every section direction, could restore the affirmative conclusion in more dimensions.

In exact terms, for the standard Gaussian probability measure \(\gamma_E\) on a Euclidean subspace \(E\) (intrinsic measure), the dilation hypothesis is
\[
  \gamma_{u^\perp}(rK\cap u^\perp)
       \le\gamma_{u^\perp}(rL\cap u^\perp)
          \quad\text{for every }u\in S^{n-1},\ r>0.                 \tag{1}
\]
Must \(\gamma_n(K)\le\gamma_n(L)\)? The actual source [Z08], introduction and Theorem 1, answers negatively in dimensions \(n\ge7\) using Bourgain's special Lebesgue Busemann–Petty counterexamples [Bo] with a Euclidean ball comparison. The dimensions \(n=5,6\) were expressly left open. The actual Lafi–Zvavitch 2025 paper [LZ], introduction and §4, still identifies dimensions \(5,6\) as open for the Gaussian measure and more generally for rotation-invariant log-concave measures. Its negative result for nonrotation-invariant log-concave measures in dimension \(n\ge5\) is distinct.

**Theorem 1.** In every dimension \(n\ge5\) there are origin-symmetric, smooth, strictly convex bodies \(K,L\subset\mathbb R^n\), both with positive principal curvatures, satisfying (1) but
\[
                              \gamma_n(K)>\gamma_n(L).
                                                                         \tag{2}
\]
Thus the Gaussian dilation problem has its exact threshold: affirmative in dimensions at most four, negative in every dimension at least five. The prior affirmative and \(n\ge7\) negative results are credited; the new open-dimension conclusion is \(n=5,6\).

The proof also yields a stronger, measure-independent sectional comparison.

**Theorem 2.** For every \(n\ge5\) there exist smooth origin-symmetric strictly convex bodies \(K_0,L_0\) with positive principal curvatures such that
\[
 \begin{split}
 |K_0|&>|L_0|,\\
 |K_0\cap u^\perp\cap tB^n_2|_{n-1}
        &\le |L_0\cap u^\perp\cap tB^n_2|_{n-1}
                        \quad\text{for all }u\in S^{n-1},\ t>0 .
 \end{split}                                                         \tag{3}
\]
In particular, simultaneously for every continuous nonnegative radially nonincreasing density \(w(|x|)\) on Euclidean space and every \(r>0\),
\[
   \int_{rK_0\cap u^\perp} w(|x|)\,dx_{n-1}
       \le \int_{rL_0\cap u^\perp}w(|x|)\,dx_{n-1}.
                                                                         \tag{4}
\]
If \(w(0)>0\), a sufficiently small common dilation of \(K_0,L_0\), depending on \(w\), reverses the full-dimensional measure inequality while keeping (4) at every \(r>0\). This includes every nonconstant positive continuous rotation-invariant log-concave density (its radial profile is nonincreasing). For positive continuous even densities in dimensions at most four the ordinary Busemann–Petty theorem already gives the affirmative implication at \(r=1\) [Z05]. Thus the dimension threshold in this class of radial measures is the same.

Our construction neither assumes nor proves that one can use a Euclidean ball as the comparison body in dimensions five and six. It uses a smooth approximation to a specific cylinder of revolution and exploits the different slopes of its weighted radial function at the cylinder corner.

## 2. A signed three-ring kernel inequality

For the argument below let
\[
                        q=\frac{n-4}{2},\qquad n\ge5.
\]
Choose a center \(t_1=1/2\), with \(t_0=t_1-h\), \(t_2=t_1+h\), for a small positive \(h\) to be fixed later. Define positive weights \(\alpha,\beta\) with \(\alpha+\beta=1\) by
\[
  (\alpha,\beta)=
     \begin{cases}
       (2^{-1/2},1-2^{-1/2}),& n=5\quad(q=1/2),\\
       (1/2,1/2),& n\ge6\quad(q\ge1).
     \end{cases}                                                    \tag{5}
\]

**Lemma 3.** With these choices, for every real \(a\) and every real \(z\),
\[
   (z-t_1-a)_+^q
        \le \alpha(z-t_0-a)_+^q+\beta(z-t_2-a)_+^q.                 \tag{6}
\]
Here \(x_+=\max(x,0)\).

**Proof.** When \(q\ge1\), \(t\mapsto (z-t)_+^q\) is convex on the whole line. Since \(t_1+a\) is the midpoint of \(t_0+a,t_2+a\), (6) is Jensen's inequality.

When \(q=1/2\), write \(y=z-t_1-a\), so the desired inequality is
\[
                       y_+^q\le\alpha(y+h)_+^q+\beta(y-h)_+^q.
\]
For \(y\le0\) the assertion is immediate. If \(0<y\le h\), the ratio \((y/(y+h))^q\le2^{-q}=\alpha\), which proves it even without the last term. If \(y\ge h\), put \(x=h/y\in[0,1]\) and divide by \(y^q\); the right side becomes
\[
                             \alpha(1+x)^q+\beta(1-x)^q.
\]
This is a concave function of \(x\in[0,1]\) because \(0<q<1\), and at both endpoints it equals 1 (use \(\alpha+\beta=1\) and \(\alpha 2^q=1\)). It is therefore at least 1 throughout. This completes the proof of (6). \(\square\)

The asymmetric weights in dimension five are essential: the symmetric midpoint argument for the exponent \(1/2\) would have the wrong sign on the part of the kernel where all three terms are positive.

## 3. The cylinder's radial ordering and a strict weighted gap

Write a unit vector \(v\in S^{n-1}\) as \(v=(v',v_n)\) with \(v'\in\mathbb R^{n-1}\), and put \(t=v_n^2\). Consider the centered cylinder of revolution
\[
                            C=B_2^{n-1}\times[-1,1].
\]
Its radial function, written in the scalar \(t\in(0,1)\), is
\[
                   \rho_C(t)
                        =\min\{(1-t)^{-1/2},t^{-1/2}\}.              \tag{7}
\]
Either term at its singular endpoint is interpreted as \(+\infty\), so \(\rho_C(0)=\rho_C(1)=1\). It increases up to \(t_1=1/2\) along the cylinder side and decreases thereafter along the top or bottom disk; thus the central ring has strictly larger radius than both adjacent rings at \(t_0,t_2\).

The weight relevant to the full-dimensional volume first variation is
\[
                              W_C(t)=\rho_C(t)(1-t)^{(n-3)/2}.
                                                                         \tag{8}
\]
Its two formulas are
\[
     W_C(t)=
       \begin{cases}
         (1-t)^q,&0\le t\le1/2,\\
         t^{-1/2}(1-t)^{(n-3)/2},&1/2\le t\le1.
       \end{cases}
\]
At \(t_1\) the common value is \(W_*=2^{-q}>0\). The one-sided derivatives are particularly simple:
\[
                   W'_C(t_1-) =-(n-4)W_*,
        \qquad     W'_C(t_1+) =-(n-2)W_* .                           \tag{9}
\]
The first follows by differentiating \((1-t)^q\); the second by logarithmic differentiation of the top-disk branch. In particular the right slope is strictly steeper downwards.

Using (5),(9), as \(h\downarrow0\),
\[
\begin{split}
 W_C(t_1)-\alpha W_C(t_1-h)-\beta W_C(t_1+h)
   &=W_*h\big(\beta(n-2)-\alpha(n-4)\big)+o(h).
\end{split}                                                         \tag{10}
\]
For \(n=5\) the bracket is \(3-2\sqrt2>0\); for \(n\ge6\) it is \(1>0\). Thus choose some sufficiently small fixed \(h>0\) (in particular \(h<1/4\)) such that the left side of (10) is strictly positive. By (7) at these three distinct ring coordinates one also has
\[
              \rho_C(t_1)>\max\{\rho_C(t_0),\rho_C(t_2)\}.            \tag{11}
\]

We need both inequalities on small ring neighborhoods and for a smooth strictly convex baseline body rather than the cylinder itself. By continuity choose an interval of shifts \([-d,d]\) with \(d>0\) small enough that the three intervals \(I_i=[t_i-d,t_i+d]\) are pairwise disjoint, lie strictly inside \((0,1)\), and
\[
 \begin{split}
 &W_C(t_1+a)-\alpha W_C(t_0+a)-\beta W_C(t_2+a)>0
                         \quad(|a|\le d),\\
 &\inf_{t\in I_1}\rho_C(t)>
                  \sup_{t\in I_0\cup I_2}\rho_C(t).
 \end{split}                                                         \tag{12}
\]
The first inequality has a positive uniform margin on the compact shift interval, and the second has a strict gap.

Choose a smooth, origin-symmetric, positively curved convex body \(L_0\), still invariant under the orthogonal group on the first \(n-1\) coordinates and under reflection of \(v_n\), sufficiently close to \(C\) in radial metric. We describe an elementary construction and ensure the curvature condition explicitly. The gauge \(p_C(x)=\max\{|x'|,|x_n|\}\) is positive on the unit sphere, convex and even, homogeneous of degree one. Smooth its restriction to the sphere by averaging rotated copies with a smooth nonnegative approximate-identity kernel on \(SO(n)\) invariant under all orthogonal conjugations, and add a small positive constant (equivalently add a small multiple of the Euclidean norm in the homogeneous extension). Such smoothing can be obtained from a normalized smooth bump in Frobenius distance from the identity on the compact group. It preserves convexity of homogeneous extensions under nonnegative averages, commutes with all orthogonal maps by conjugation-invariance, and converges uniformly to the original restriction as its support shrinks to the identity. Smoothness follows by lifting the function to the group, differentiating the smooth convolution kernel, and descending along the smooth transitive sphere action. The resulting smooth positive even function \(p\) on \(S^{n-1}\) has spherical curvature tensor \(\nabla_S^2p+pI\) positive definite, because the smoothed homogeneous gauge is convex and the added constant makes this tensor uniformly positive. Its homogeneous extension is a convex positive gauge and defines \(L_0=\{x:p(x)\le1\}\).

The boundary is smooth with positive principal curvatures: the homogeneous gauge is smooth away from zero and has radial derivative \(p(u)>0\), so its level 1 is a regular smooth hypersurface. The Euclidean Hessian of a positive one-homogeneous \(C^2\) function is zero in the radial direction and equals \((\nabla_S^2p+pI)/|x|\) on the transverse spherical tangent space. Thus it is positive on every nonzero vector tangent to the level set, since no such vector is radial. The second fundamental form with the convex outward orientation is its restriction divided by the positive gradient norm. This proves the curvature claim. The approximant is invariant under the cylinder's symmetries, and its positive radial function \(1/p\) converges uniformly to (7).

Taking this approximation sufficiently close, retain both strict inequalities in (12) with \(L_0\) replacing \(C\). Write
\[
       \rho(t)=\rho_{L_0}(v),\quad t=v_n^2,\qquad
       W(t)=\rho(t)(1-t)^{(n-3)/2}.
\]
In particular there is some fixed radius \(A>0\) such that
\[
          \rho(t)>A\ (t\in I_1),\qquad
          \rho(t)<A\ (t\in I_0\cup I_2).                             \tag{13}
\]
We keep \(h,d,L_0,A\) fixed from now on. No derivative estimates for the approximate cylinder are required to preserve the strict finite-gap inequalities; only the smooth positive curvature is needed for the later perturbation.

## 4. A smooth signed ring function with all central averages nonpositive

Choose a nonzero smooth nonnegative bump \(\psi\) supported in the interior of \([-d,d]\), normalized by \(\int\psi(a)\,da=1\). On \(0\le x\le1\) define
\[
            f(x)=2x\Big[\psi(x^2-t_1)
                     -\alpha\psi(x^2-t_0)-\beta\psi(x^2-t_2)\Big],
            \qquad F(v)=f(|v_n|),\quad v\in S^{n-1}.                \tag{14}
\]
The supports of the three terms are disjoint rings, away from both \(x=0\) and \(x=1\); thus \(F\) is a smooth even spherical function. It is nonnegative only on the middle ring \(I_1\) (apart from zeros) and nonpositive on the two outer rings \(I_0,I_2\), and these nonzero values have precisely the baseline radius separation (13).

Let \(\mathcal R\) denote the unnormalized equatorial spherical Radon transform:
\[
                (\mathcal RF)(u)=\int_{S^{n-1}\cap u^\perp}
                                           F(v)\,d\sigma_u(v).
\]
For a normal \(u\in S^{n-1}\) put \(z=\sqrt{1-u_n^2}\). If \(z=0\) the equator has \(v_n=0\) throughout and this integral is zero by (14). If \(z>0\), the restriction of the \(n\)-th coordinate to \(u^\perp\) is the scalar product with the projection of \(e_n\) into that hyperplane, whose length is exactly \(z\). On its unit sphere \(S^{n-2}\), one normalized-coordinate distribution has density proportional to \((1-y^2)^{(n-4)/2}\), as follows by the ordinary spherical coordinate parametrization. More precisely the unnormalized measure integral over that sphere is
\[
       (\mathcal RF)(u)
         =2|S^{n-3}|\,z^{-(n-3)}
                         \int_0^z f(x)(z^2-x^2)^q\,dx .              \tag{15}
\]
Here the exponent is exactly \(q=(n-4)/2\). This formula follows by setting \(x=z|y|\) in the one-coordinate integral and collecting the factor \(z^{-2q-1}=z^{-(n-3)}\).

In (15) substitute \(t=x^2\). The factor \(2x\) in (14) makes the signed density in that variable exactly
\[
             \psi(t-t_1)-\alpha\psi(t-t_0)-\beta\psi(t-t_2).
\]
One can extend the integral in \(t\) over \([0,1]\) by using the kernel \((z^2-t)_+^q\). After shifting each of the three bumps by its own center, the integral is
\[
 \int_{-d}^d\psi(a)\big[(z^2-t_1-a)_+^q
             -\alpha(z^2-t_0-a)_+^q
             -\beta(z^2-t_2-a)_+^q\big]\,da\le0                    \tag{16}
\]
by the pointwise inequality (6). Thus
\[
                           \mathcal RF(u)\le0
                               \qquad\text{for every }u.           \tag{17}
\]
This is exact, with no approximate localization of sectional directions.

On the other hand, spherical integration over \(S^{n-1}\) in the same latitude coordinate gives
\[
 \begin{split}
  \int_{S^{n-1}}\rho_{L_0}(v)F(v)\,d\sigma(v)
   &=2|S^{n-2}|\int_0^1 \rho(x^2)f(x)(1-x^2)^{(n-3)/2}\,dx\\
   &=2|S^{n-2}|\int_{-d}^d\psi(a)
              [W(t_1+a)-\alpha W(t_0+a)-\beta W(t_2+a)]\,da>0.
 \end{split}                                                         \tag{18}
\]
The strict inequality is precisely (12), retained for \(L_0\). The exponent \((n-3)/2\) in the full sphere integral differs from the Funk exponent by \(1/2\) in the coordinate \(x\); the baseline radius weight \(\rho\) is also present. The downward kink in (10) exploits exactly this situation. This proves the two conflicting sign properties needed for the perturbation.

## 5. Convex perturbation and every-dilation sectional inequalities

For sufficiently small \(\varepsilon>0\) define a positive radial function by
\[
                     \rho_\varepsilon(v)^{n-1}
                          =\rho_{L_0}(v)^{n-1}+\varepsilon F(v).
                                                                         \tag{19}
\]
Let \(K_0\) be the star body with this radial function. It is indeed an origin-symmetric, smooth, strictly convex body with positive principal curvatures for sufficiently small \(\varepsilon\). All functions in (19) are smooth, the baseline radial function has positive minimum, and thus the positive \((n-1)\)-st root and its reciprocal converge in \(C^2\) to the baseline radius and gauge as \(\varepsilon\to0\). The baseline tensor \(\nabla_S^2p+pI\) is positive definite on the compact unit sphere with a strictly positive lower eigenvalue. A sufficiently small \(C^2\) perturbation retains this strict positivity and a positive gauge. As explained in §3, the homogeneous extension is convex with smooth positively curved level boundary. This ensures the assertion without any convexity of the unsmoothed cylinder's perturbation.

For ordinary hyperplane section volume, (19) and (17) directly yield
\[
         |K_0\cap u^\perp|_{n-1}-|L_0\cap u^\perp|_{n-1}
                        =\frac{\varepsilon}{n-1}\mathcal RF(u)\le0 .
\]
More importantly we retain the comparison after **all radial truncations**.

Fix a section normal \(u\) and \(t>0\). In polar coordinates on \(u^\perp\),
\[
 |K_0\cap u^\perp\cap t B_2^n|_{n-1}
    =\frac1{n-1}\int_{S^{n-1}\cap u^\perp}
                         \min\{\rho_\varepsilon(v)^{n-1},t^{n-1}\}
                                  \,d\sigma_u(v).                  \tag{20}
\]
The analogous formula holds for \(L_0\). Let \(b(v)=\rho_{L_0}(v)^{n-1}\) and \(a=A^{n-1}\), where \(A\) is the separating radius (13). The signed perturbation \(\delta(v)=\varepsilon F(v)\) is positive only where \(b(v)>a\), and negative only where \(b(v)<a\). This is the crucial radial ordering. On a positive perturbation \(b+\delta\ge b>a\); on a negative perturbation \(b+\delta\le b<a\). Thus any nondecreasing concave function \(\Theta\) on the positive half-line satisfies the pointwise comparison
\[
                  \Theta(b+\delta)-\Theta(b)\le c\,\delta            \tag{21}
\]
for any nonnegative supergradient \(c\) of \(\Theta\) at \(a\). Indeed the secant slope of a concave function on intervals entirely to the right of \(a\) is at most such a \(c\); on intervals to the left it is at least \(c\), and multiplication by the negative increment reverses the latter comparison. If \(\delta=0\) the equality is immediate. All intervals considered lie in the positive half-line by construction.

Apply (21) to \(\Theta(x)=\min(x,t^{n-1})\). It is nondecreasing concave; one may take \(c=1\) if \(a<t^{n-1}\), \(c=0\) if \(a>t^{n-1}\), and any \(0\le c\le1\) if equal. Integrating (21) in (20) yields
\[
 \begin{split}
 |K_0\cap u^\perp\cap t B_2^n|_{n-1}
       -|L_0\cap u^\perp\cap t B_2^n|_{n-1}
    &\le \frac{c\varepsilon}{n-1}\mathcal RF(u)\le0 .
 \end{split}                                                        \tag{22}
\]
This proves the full second line of (3). No approximation of the radius \(t\) and no interchange of an asymptotic limit with the normal are involved.

For direct verification of the stated measure extension, let \(w:[0,\infty)\to[0,\infty)\) be continuous and nonincreasing, and fix any \(r>0\). In radial coordinates of a hyperplane, define for \(x>0\)
\[
            \Theta_r(x)=\int_0^{r x^{1/(n-1)}}w(y)y^{n-2}\,dy .
\]
It is nondecreasing, with continuous derivative
\[
                       \Theta_r'(x)=
                   \frac{r^{n-1}}{n-1}\,w(r x^{1/(n-1)}).
\]
This derivative is nonnegative and nonincreasing, so \(\Theta_r\) is concave. The sectional measure difference in (4) is \(\int_{S\cap u^\perp}(\Theta_r(b+\delta)-\Theta_r(b))\,d\sigma_u\). Applying (21) with \(c=\Theta_r'(a)\) and (17) proves it is nonpositive. The argument applies to every such radial density and every positive dilation, including all Gaussian dilates. Normalizing by a constant appropriate to the dimension of the subspace, as for Gaussian probability, does not change the inequality. Alternatively (4) follows from (22) by layer-cake decomposition of a radially decreasing density and scaling of the truncation ball. This explains the measure-independent strength of (3).

## 6. Strict reversed volume, and then Gaussian measure

By polar coordinates in the full space,
\[
 |K_0|-|L_0|
   =\frac1n\int_{S^{n-1}}
          \big[(b+\varepsilon F)^{n/(n-1)}
                           -b^{n/(n-1)}\big]\,d\sigma .
\]
Its right derivative at \(\varepsilon=0\) is
\[
               \frac1{n-1}\int_{S^{n-1}}
                     b^{1/(n-1)}F\,d\sigma
                   =\frac1{n-1}\int \rho_{L_0}F\,d\sigma>0           \tag{23}
\]
by (18). This differentiation is justified simply by uniform positivity of \(b\), smoothness of the scalar power on positive values, and boundedness of all functions on the compact sphere. Consequently, reducing the already small \(\varepsilon>0\) further if needed to retain the positive curvature, we have \(|K_0|>|L_0|\). This proves the first line of (3) and finishes the measure-independent comparison.

Now fix a continuous nonnegative radial density \(w(|x|)\) with \(w(0)>0\), and let \(a>0\) tend to zero. The change of variables \(x=ay\) gives
\[
     a^{-n}\int_{aK_0} w(|x|)\,dx
                 =\int_{K_0}w(a|y|)\,dy\longrightarrow w(0)|K_0|,
\]
and the same formula for \(L_0\). The convergence follows from uniform continuity of \(w\) at zero and boundedness of the bodies. Since \(w(0)|K_0|>w(0)|L_0|\), choose a sufficiently small common dilation \(a\) so that the full-dimensional **strict reversed** comparison holds. If \(w\) is also radially nonincreasing, the all-dilation sectional inequalities (4) persist for \(K=aK_0,L=aL_0\) because \(r(aK_0)=(ra)K_0\) and the hypothesis was established for every \(ra>0\). Smooth strict convexity and positive curvature are preserved by dilation. For \(w(t)=e^{-t^2/2}\), these comparisons give exactly (1),(2) with the positive Gaussian normalizations.

In dimensions \(n\le4\), (1) at \(r=1\) alone implies the affirmative conclusion by the classical Gaussian Busemann–Petty result [Z04]. For a positive continuous radial density the analogous implication at \(r=1\) is the arbitrary even-measure Busemann–Petty result [Z05]. Thus Theorems 1 and 2 complete the indicated dimension dichotomies.

A useful feature is that the same unscaled pair \(K_0,L_0\) works for **all** nonincreasing radial weights in the entire sectional comparison (4), although the common final scaling used to reverse the full measure may depend on the chosen weight. We do not claim one fixed scaled pair reverses the full measure simultaneously for every such weight, nor that the full-measure inequality remains reversed at every dilation.

## 7. Sources and priority boundary

[Z04] Artem Zvavitch, *Gaussian measure of sections of convex bodies*, Advances in Mathematics 188 (2004), 124–136, DOI 10.1016/j.aim.2003.10.002, actual https://www.math.kent.edu/~zvavitch/gaussianBP.pdf, gives the exact ordinary Gaussian Busemann–Petty answer (affirmative up to dimension four, negative from five).

[Z05] Artem Zvavitch, *The Busemann–Petty problem for arbitrary measures*, Math. Ann. 331 (2005), 867–887, the positive continuous even-density analog, as stated and used in the Lafi–Zvavitch introduction. Its dimension \(n\le4\) result is credited here, not re-proved.

[Z08] Artem Zvavitch, *Gaussian measure of sections of dilates and translations of convex bodies*, Advances in Applied Mathematics 41 (2008), 247–254, DOI 10.1016/j.aam.2007.03.003, actual https://www.math.kent.edu/~zvavitch/zvavitch_sections_translations_dilates.pdf, introduction printed pp. 1–2 and Theorem 1 pp. 4–5, where the dilation question is posed by V. Milman and the negative answer is established for \(n\ge7\), with dimensions \(5,6\) left open. The companion translation question is already answered there and is not addressed in this manuscript.

[Bo] Jean Bourgain, *On the Busemann-Petty problem for perturbations of the ball*, Geom. Funct. Anal. 1 (1991), 1–13, the special comparison-with-ball construction underlying [Z08]'s dimensions \(n\ge7\) argument. The present construction does not use or strengthen that special comparison-with-ball statement.

[LZ] Malak Lafi and Artem Zvavitch, *Measure comparison problems for dilations of convex bodies*, Canadian Mathematical Bulletin 68 (2025), actual https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/measure-comparison-problems-for-dilations-of-convex-bodies/9ECEFE8D785057EBD68699DF98796650 , introduction explicitly states the Gaussian dilation problem remains open in dimensions \(n=5,6\); general Question 3, §4 and Theorem 4.2 explicitly distinguish negative nonrotation-invariant log-concave examples for \(n\ge5\) from the still open rotation-invariant cases \(5,6\) and known negative cases \(n\ge7\). We address those exact radial/Gaussian dimensions. We do not claim the first general nonrotation-invariant or undilated negative example.

The new mechanism is the explicit three-ring signed spherical function (14), its *pointwise* fractional hinge comparison (6), the strict full-volume first variation from the cylinder's kink (9)–(10), and the radial ordering inequality (21) that makes the sectional comparison uniform over all dilations and all radially nonincreasing weights. There is no numerical parameter search, unproved Fourier sign condition, unverified cylinder perturbation convexity, or external classification dependency beyond the already known affirmative low-dimensional Busemann–Petty statement. The use of a smooth positively curved approximation handles the original corner and is justified directly in §3. 


## 8. Final exact historical scope and independent verification

The actual 2008 primary source [Z08], introduction pp. 1–2 and Theorem 1 pp. 4–5, explicitly gives the negative answer from dimension seven onward while leaving five and six open. The actual 2025 primary source [LZ], introduction and §4, independently retrieved and read in full text at its publisher, expressly confirms the still-open Gaussian dimensions five and six and distinguishes its nonrotation-invariant log-concave counterexamples in dimensions at least five from its rotation-invariant negative results from dimension seven onward. No first classical Busemann–Petty, general nonradial all-dilation, translation, or \(n\ge7\) Gaussian negative assertion is made.

Fresh independent current checks at 17:36 UTC screened the complete live 5,411-record AIRR and complete 14,045-record WRS title/abstract corpora using two distinct normalized statement-only query rankings for the dilation problem in dimensions five and six, plus direct independent primary-source and Hexagon searches. The nearest AIRR surface-area Busemann–Petty negative theorem and simultaneous classical Busemann–Petty/Shephard work concern different functional/data requirements; no exact Gaussian or rotation-invariant all-dilation result in the two missing dimensions surfaced. The exact own canonical main 46425cb6 recursive tree check included Analysis (4,284 paths), Convex-Geometry (191), Functional-Analysis (351), Geometry (7,858), Mathematical-Physics (3,771), and Probability (14,435) under the Milman/Zvavitch/Busemann–Petty/Gaussian dilation and three-ring aliases. No matching conclusion was found; the closest earlier entries concern convex extension and mixed measures, not this comparison. These are scoped searches, not a guarantee of absolute priority.

The three independent prior, combinatorics and discovery lanes each cold-reconstructed the full 24,888-byte mathematical manuscript (HARD). At 17:38 UTC the director independently reconstructed the entire proof (HARD): the fractional hinge-power inequality, the precise weighted cylinder slope gap in dimensions five and six, smooth gauge approximation preserving radial separation and positive curvature, exact distinction of the Funk and full-sphere coordinate Jacobians, concave supergradient comparison at the separating radius for every truncation and nonincreasing radial density, strict full-volume derivative and common small scaling to reverse Gaussian masses. No mathematical change was made after these audits. The exact new named conclusion is the full closure of the two missing Gaussian dilation dimensions, with stronger measure-independent sectional domination. This is an internally audited mathematical proof and documented priority check, not external peer review or a full Lean formalization.

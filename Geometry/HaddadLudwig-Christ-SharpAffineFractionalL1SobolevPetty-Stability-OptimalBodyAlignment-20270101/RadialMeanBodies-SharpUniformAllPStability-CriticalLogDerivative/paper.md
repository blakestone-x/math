# Sharp all-order stability of radial mean bodies and the critical affine logarithmic pair-distance functional

Blake Stone — January 1, 2027

## Abstract

We give a single quantitative theorem for the entire Gardner–Zhang/Haddad–Ludwig radial mean body scale \(p>-1\), including the logarithmic order \(p=0\) and a new nontrivial critical derivative at \(p=n\), where the unrenormalized volume inequality is an identity. For a convex body, or more generally a bounded measurable set of finite perimeter with the radial body defined through covariogram moments, we identify a normalized nonnegative deficit as a single positive integral of Riesz–Sobolev deficits. Its weight is \(r^{p-n-1}\), and the identity is continuous at both exceptional orders. Christ's sharp quantitative Riesz–Sobolev inequality then controls, at the square-root scale, the distance of the set to an ellipsoid and of its normalized radial mean body to the same ellipsoidal shape. The constants are uniform for \(p\) in every compact subinterval of \((-1,\infty)\), including \(0,n\); the exponent is optimal uniformly on such intervals. At \(p=n\) the resulting nonnegative functional is an affine-invariant logarithmic pair-distance difference corrected by the relative entropy of the direction of a random chord. The original nonquantitative volume comparisons, equality cases and radial mean body formulas are credited to Gardner–Zhang and Haddad–Ludwig; the new results are their unified exact stability representation, simultaneous quantitative alignment and critical derivative.

## 1. Definitions and theorem

Let \(n\ge2\), \(B\subset\mathbb R^n\) be the unit ball, \(\omega_n=|B|\), and let \(E\subset\mathbb R^n\) be a bounded (modulo null sets) Lebesgue measurable set of finite perimeter and positive volume. Normalize initially \(|E|=\omega_n\); all stated volume-ratio deficits extend to arbitrary positive volume by scaling. Define the covariogram
\[
           g_E(z)=\int_{\mathbb R^n}\mathbf1_E(x)\mathbf1_E(x+z)\,dx.
\]
It is even and continuous, supported in a bounded set, takes values between 0 and \(\omega_n\), and \(g_E(0)=\omega_n\). In fact
\[
 0\le \omega_n-g_E(z)=\tfrac12\|\mathbf1_E(\cdot+z)-\mathbf1_E\|_1
                    \le \tfrac12 P(E)|z|,
\tag{1}
\]
by the standard BV translation estimate (obtained, for example, by smooth approximation and the fundamental theorem along segments). The same estimate controls differences \(g_E(z)-g_E(z')\) in absolute value by \(P(E)|z-z'|\) by the indicator integral and triangle inequality.

For \(p>-1\), \(p\ne0\), define a radial star body \(R_pE\) through
\[
 \rho_{R_pE}(u)^p=
 \begin{cases}
 \displaystyle\frac{p}{|E|}\int_0^\infty t^{p-1}g_E(tu)\,dt,&p>0,\\[6pt]
 \displaystyle\frac{-p}{|E|}\int_0^\infty t^{p-1}(|E|-g_E(tu))\,dt,
                                                   &-1<p<0,
 \end{cases}\qquad u\in S^{n-1}.
\tag{2}
\]
For \(p=0\), define
\[
 \log\rho_{R_0E}(u)=\frac1{|E|}
       \left(\int_0^1\frac{g_E(tu)-|E|}{t}\,dt+
             \int_1^\infty\frac{g_E(tu)}{t}\,dt\right).
\tag{3}
\]
For a convex body \(E\), these are precisely the standard radial \(p\)-mean bodies \(R_pE\) of Gardner–Zhang, including the logarithmic mean of exit lengths at \(p=0\). The covariogram version allows directly the stated bounded finite-perimeter extension; no convexity of \(R_pE\) in that extension is assumed. We verify finiteness, agreement and continuity below.

Write
\[
 V_p(E)=|R_pE|,\quad v_p(E)=\frac{V_p(E)/|E|}{V_p(B)/|B|},\quad
 b_p=\left(\frac{V_p(B)}{\omega_n}\right)^{1/n},\quad
 K_p(E)=\left(\frac{\omega_n}{V_p(E)}\right)^{1/n}R_pE .
\]
Every \(K_p(E)\) is an origin-symmetric star body of volume \(\omega_n\). The ball radial mean body is \(R_p B=b_p B\) by rotational invariance. Define the normalized all-order deficit, for \(p\ne0,n\), by
\[
 {\cal D}_p(E)=\frac{v_p(E)^{p/n}-1}{p(p-n)}.
\tag{4}
\]
At the exceptional orders define
\[
 {\cal D}_0(E)=-\frac{1}{n^2}\log v_0(E),\qquad
 {\cal D}_n(E)=\frac1n\left.\frac{d}{dp}\log v_p(E)\right|_{p=n}.
\tag{5}
\]
The derivative exists by the regularity proved below. In particular at \(p=n\) the correct nonzero quantity is the derivative, since \(V_n(E)=|E|\) identically.

For normalized \(E\), put
\[
 {\cal A}_p(E)=
  \inf_{\substack{D\ {\rm centered\ ellipsoid},\,|D|=\omega_n\\x\in\mathbb R^n}}
       \frac{|E\triangle(x+D)|+|K_p(E)\triangle D|}{\omega_n}.
\tag{6}
\]
For arbitrary volume replace \(E\) by its scalar normalization \((\omega_n/|E|)^{1/n}E\) in (6). This distance is the joint ellipsoidal asymmetry of the set and its normalized radial mean body.

**Theorem 1.** The deficit (4)–(5) is finite, continuous in \(p\in(-1,\infty)\), and nonnegative. It vanishes exactly when \(E\) is equal to an ellipsoid up to null sets. For each compact interval \(I\subset(-1,\infty)\) there is \(C(n,I)>0\) such that, for every \(p\in I\) and every admissible \(E\),
\[
                      {\cal A}_p(E)\le C(n,I)\sqrt{{\cal D}_p(E)} .
\tag{7}
\]
At positive deficit an actual simultaneous comparison \(D,x\) with the displayed order can be chosen after enlarging the constant; at zero deficit exact equality holds. In particular the ordinary affine asymmetry of \(E\) is bounded by this order. The exponent \(1/2\) is optimal for each \(p\), uniformly over compact \(p\)-intervals in the following sense: a single family of smooth centrally symmetric positively curved convex bodies \(E_\epsilon\) of volume \(\omega_n\) has
\[
       \inf_{p\in I}{\cal A}_p(E_\epsilon)\ge c_n|\epsilon|,
             \qquad \sup_{p\in I}{\cal D}_p(E_\epsilon)\le C(n,I)\epsilon^2 .
\tag{8}
\]
No uniformity as \(p\downarrow-1\) or \(p\to\infty\) is asserted.

**Theorem 2 (critical derivative).** Let \(X,Y\) be independent uniform points of \(E\) of volume \(\omega_n\), let \(X_B,Y_B\) be independent uniform points of \(B\), and let \(\nu_E\) be the law on \(S^{n-1}\) of \((X-Y)/|X-Y|\), with \(\mu\) normalized spherical area. Put
\[
 \Theta(E)=\left.\frac{d}{dp}\log v_p(E)\right|_{p=n}.
\]
This derivative has the exact expression
\[
 \begin{split}
 \Theta(E)
   &=\mathbb E\log\|X-Y\|_{K_n(E)}
                      -\mathbb E\log|X_B-Y_B|\\
   &=\mathbb E\log|X-Y|-\mathbb E\log|X_B-Y_B|
                    -\frac1n\,D_{\rm KL}(\nu_E\Vert\mu).
 \tag{9}
 \end{split}
\]
In particular \(\Theta(E)\ge0\), equality exactly on ellipsoids modulo null sets, and \({\cal A}_n(E)\le C_n\sqrt{\Theta(E)}\), with exponent sharp. In arbitrary volume normalization the ball comparison in (9) is to the equal-volume ball and the logarithmic size contribution is subtracted in the same ratio normalization. The correction term accounts for the anisotropic direction law; this makes the displayed normalized functional affine invariant, despite the Euclidean log-distance terms individually not being invariant.

Haddad–Ludwig [HL, Theorem 20, (33)] establish the nonquantitative volume comparison \(v_p(E)\le1\) for \(-1<p<n\), \(v_p(E)\ge1\) for \(p>n\), with equality precisely on ellipsoids among convex bodies, and \(v_n(E)=1\) identically. Their proof already uses the exact mixed-volume moment formula and Riesz rearrangement, and the logarithmic comparison at \(p=0\). We explicitly credit it. The exact identity (13) below recasts the whole scale so that the quantitative bound of Christ [C] applies with constants that do not vanish at \(p=0,n\). The inverse theorem concerns ellipsoids, not the simplex extremizers of other reverse radial mean body problems.

## 2. Radial means: agreement, regularity and invariance

For \(p\in(-1,\infty)\setminus\{0\}\), the right side in (2) has the unified expression
\[
        \rho_{R_pE}(u)^p=1+p\,a_p(u),\qquad
 a_p(u)=\frac1{|E|}\left[
          \int_0^1 t^{p-1}(g_E(tu)-|E|)\,dt+
          \int_1^\infty t^{p-1}g_E(tu)\,dt\right].
 \tag{10}
\]
For \(p>0\) subtract \(|E|\) on \((0,1)\) and integrate \(p\int_0^1t^{p-1}dt=1\). For \(p<0\) use the missing-overlap expression and integrate \((-p)\int_1^\infty t^{p-1}dt=1\). The small-\(t\) bound (1) and bounded support ensure that \(a_p(u)\), together with any fixed finite number of its \(p\)-derivatives, is jointly continuous in \(p,u\) on compact \(p\)-intervals inside \((-1,\infty)\). Indeed differentiated integrands introduce powers of \(\log t\), and on \(t<1\) they are dominated by \(C t^{p_{\min}}(1+|\log t|^k)\) where \(p_{\min}>-1\); above 1 there is a uniform finite bound on the support. Continuity in \(u\) follows from continuity of the covariogram and the same domination.

Positivity of the moments in (2) follows because \(g_E(tu)\ge|E|/2\) for all sufficiently small \(t>0\) uniformly in \(u\) by (1), and \(|E|-g_E(tu)=|E|\) for all sufficiently large \(t\) uniformly in \(u\). Thus on any compact interval away from zero the right-hand side of (10) and its reciprocal are bounded uniformly in \(u,p\) for a fixed \(E\), by continuity and compactness. At \(p=0\),
\(\frac1p\log(1+p a_p(u))\to a_0(u)\) uniformly in \(u\), proving (3) as the exact continuous extension of the radial functions. Hence \(R_p E\) is an origin-symmetric star body with positive continuous radial function at every order, and so is its normalization \(K_p(E)\). There are uniform upper and lower positive bounds for their radial functions on \(I\times S^{n-1}\) for fixed \(E\). Volumes similarly vary continuously, and differentiability in \(p\) near \(n>0\) follows from differentiation of the positive smooth-in-\(p\) moments under the spherical integral. No regularity assumption on the boundary beyond finite perimeter and boundedness was used for these claims.

For convex \(E\), let \(\tau(x,u)=\rho_{E-x}(u)\) for \(x\) in its interior; its boundary is Lebesgue null. Convexity gives \(\mathbf1_E(x+tu)=\mathbf1_{0\le t\le \tau(x,u)}\) almost everywhere along the positive ray from \(x\). Thus \(g_E(tu)=\int_E\mathbf1_{t\le\tau(x,u)}\,dx\). By Tonelli,
\[
 (p/|E|)\int_0^\infty t^{p-1}g_E(tu)\,dt
             =|E|^{-1}\int_E\tau(x,u)^p\,dx\quad(p>0),
\]
and the corresponding formula for \(p<0\) follows by replacing \(\mathbf1_{t\le\tau}\) with \(\mathbf1_{t>\tau}\) and integrating \((-p)\int_{\tau}^\infty t^{p-1}dt=\tau^p\). At \(p=0\), the split indicator integral in (3) is exactly \(\log\tau\) after integration over \(t\) (compare \(\tau\) to 1). Positive and negative parts are integrable by the two finite integrals in (3), so Fubini gives the usual logarithmic average. This proves exact agreement with the classical radial mean body for every stated \(p\). The known negative-order fractional polar projection identification [HL, (32)] is included.

Translation leaves \(g_E\) unchanged. For any invertible linear map \(T\), \(g_{TE}(z)=|\det T|g_E(T^{-1}z)\). The scalar substitution along every ray in (2) implies \(R_p(TE)=TR_pE\) for \(p\ne0\), and the same identity holds at zero by continuity. In particular the volume ratios \(v_p\) and deficits (4)–(5) are affine invariant. Finally for \(p=n\), using polar coordinates and the integral of the covariogram,
\[
 |R_nE|=\frac1n\int_{S^{n-1}}\rho_{R_nE}^n\,d\sigma
       =\frac1{|E|}\int_{\mathbb R^n}g_E(z)\,dz=|E|.
\tag{11}
\]
This is the exact critical identity previously established for convex bodies in Gardner–Zhang [GZ, Lemma 5.7] and recalled by [HL, Theorem 20]. For our covariance-defined bodies it holds for all the stated sets.

## 3. The universal positive layer representation

For \(|E|=|K|=\omega_n\), \(K\) an origin-symmetric star body, set
\[
 M_r(E,K)=\int_{\mathbb R^n}\int_{\mathbb R^n}
                  \mathbf1_E(x)\mathbf1_E(y)\mathbf1_{rK}(x-y)\,dx\,dy,
 \qquad
 Z_p(E,K)=\int_0^\infty
       [M_r(B,B)-M_r(E,K)]\,r^{p-n-1}\,dr .
\tag{12}
\]
Riesz rearrangement gives nonnegative bracket for every \(r>0\). As \(r\downarrow0\) the bracket is \(O(r^{n+1})\), with a constant depending on the two particular bodies: indeed
\(M_r(E,K)=\int_{rK}g_E(z)\,dz\), and (1) bounds its difference from \(\omega_n^2r^n\) by \(C_E r^{n+1}\int_K|z|dz\). The same holds for \(B,B\). As \(r\to\infty\), both terms equal \(\omega_n^2\) once \(rK\) contains all the bounded differences of points in \(E\), and \(rB\) contains \(B-B\). Thus (12) is finite for every \(p>-1\). For \(K=K_p(E)\) these bounds are uniform in \(p\) on fixed compact intervals for a fixed \(E\), by the radial upper/lower bounds of §2. Volume-normalized star-body convergence in continuous radial functions, with those bounds, implies \(M_r(E,K_p)\) is continuous in \(p\) for each \(r>0\); one can bound the difference by \(|E||rK_p\triangle rK_{p_0}|\), which tends to zero by radial integration. Dominated convergence therefore gives continuity of \(Z_p(E,K_p)\) including both exceptional orders.

We claim the exact representation
\[
               \boxed{\quad
 {\cal D}_p(E)=\frac{Z_p(E,K_p(E))}{n\omega_n^2 b_p^p}
                         \quad(p>-1).\quad}
\tag{13}
\]
At \(p=0\), \(b_p^p\) is taken to be 1 as usual.

For \(p>0\), use (2) and the homogeneous gauge:
\[
 \begin{split}
 J_p(E,K)
  &:=\int_E\int_E\|x-y\|_K^{p-n}\,dx\,dy\\
  &=\int_{S^{n-1}}\rho_K(u)^{n-p}
                  \int_0^\infty t^{p-1}g_E(tu)\,dt\,d\sigma(u)\\
  &=\frac{|E|}{p}\int_{S^{n-1}}\rho_K^{n-p}\rho_{R_p E}^p\,d\sigma .
 \end{split}
\tag{14}
\]
This is [HL, (34)] for convex \(E\); (2) gives it for our extended class. In particular homothety \(K=K_p(E)\) and \(\int\rho_K^n=n\omega_n\) yield
\[
 J_p(E,K_p)=\frac{n\omega_n^2}{p}
          \left(\frac{V_p(E)}{\omega_n}\right)^{p/n},\qquad
 J_p(B,B)=\frac{n\omega_n^2}{p}b_p^p .
\tag{15}
\]
If \(p<n\), the negative power layer cake
\(t^{p-n}=(n-p)\int_t^\infty r^{p-n-1}\,dr\) applies to the pair integrals, giving
\(J_p(E,K)-J_p(B,B)=(p-n)Z_p(E,K)\). If \(p>n\), use
\(t^{p-n}=(p-n)\int_0^t r^{p-n-1}\,dr\). The inner event is now the complement of \(rK\) among pairs in \(E\), so the integral difference is again \((p-n)Z_p(E,K)\). Both identities involve differences of finite integrals; the total mass of pairs cancels in the second case. Combining with (15) proves (13) for \(p>0,p\ne n\).

For \(-1<p<0\), use instead the cross integral
\(Q_p(E,K)=\int_E\int_{E^c}\|x-y\|_K^{p-n}dxdy\), finite by the small/large estimates on missing overlap. Polar coordinates and (2) give
\[
 Q_p(E,K)=\frac{|E|}{-p}\int_{S^{n-1}}
                              \rho_K^{n-p}\rho_{R_p E}^p\,d\sigma .
\tag{16}
\]
At \(K=K_p(E)\) or \(E=K=B\) these equal the values in (15) but with \(p\) in the prefactor replaced by \(-p\), as in the known [HL, (32)]. The negative-power layer cake for this cross integral gives
\(Q_p(E,K)-Q_p(B,B)=(n-p)Z_p(E,K)\), because its inner mass is \(\omega_n^2r^n-M_r(E,K)\). The difference of finite integrals is valid, using exactly the same justification as the fractional perimeter layer cake. Combining (16), the homothety and this difference again gives (13) with the normalization (4).

For \(p=0\), the continuous extension of \(v_p\) implies
\[
 \lim_{p\to0}\frac{v_p^{p/n}-1}{p(p-n)}
    = -\frac1{n^2}\log v_0.
\]
For \(p=n\), \(v_n=1\) by (11), and differentiability near \(n\) gives
\[
 \lim_{p\to n}\frac{v_p^{p/n}-1}{p(p-n)}
     =\frac1n\left.\frac{d}{dp}\log v_p\right|_{p=n}.
\]
The right side of (13) is continuous at both exceptional values by the results above, including \(b_p>0\) and \(b_p^p\to1\) as \(p\to0\). This proves (13) there and closes the continuity/positivity assertions for every \(p\). In particular no difference of individually divergent pair integrals at \(p=0\) has been used.

## 4. Sharp quantitative comparison and equality

Christ [C, Theorem 1 and Definitions 1–2] proves that for each dimension and fixed strict admissibility parameter, the Riesz–Sobolev deficit of a triple is at least a positive constant times the squared distance in maximum symmetric difference to the common-affine compatibly translated ellipsoid orbit. At every \(r\in[1/2,1]\), the triple \((E,-E,rK)\) of (12) has comparison radii \((1,1,r)\) up to a common factor, with strict admissibility parameter \(\rho=1/4\) uniformly. Hence
\[
 M_r(B,B)-M_r(E,K)
 \ge c_n \inf_{\substack{|\det T|=1\\ v_3=v_1+v_2}}
    \max\{|E\triangle(v_1+TB)|,\ |-E\triangle(v_2+TB)|,\
                      |rK\triangle(v_3+rTB)|\}^{\,2}.
\tag{17}
\]
This statement requires only finite positive measure of the triple. Since \(K=-K\), the third comparison can be scaled and recentered at controlled cost. Specifically for any symmetric ellipsoid \(D\) and any \(z\),
\[
 |K\triangle D|\le3 |K\triangle(z+D)|.
\]
Indeed reflection gives \(|(z+D)\triangle(-z+D)|\le2|K\triangle(z+D)|\). Slicing \(D\) in lines parallel to \(z\) (intervals) gives
\(|D\triangle(z+D)|\le |D\triangle(2z+D)|=|(z+D)\triangle(-z+D)|\).
The asserted bound follows by the triangle inequality. Division of the third term in (17) by \(r^n\ge 2^{-n}\) and this recentering show that the infimum is at least \(c_n\omega_n\) times the joint distance in (6) with the given \(K\) in place of \(K_p(E)\). This is exactly the quantitative joint-comparison mechanism of our sharp affine fractional perimeter/Sobolev precursor (immutable https://github.com/blakestone-x/math/blob/293ae72c8e450be3841efbe39c8367e56ae584be/Geometry/HaddadLudwig-Christ-SharpAffineFractionalL1SobolevPetty-Stability-OptimalBodyAlignment-20270101/paper.md ); we recall it to apply to all moment weights.

Taking \(K=K_p(E)\) in (17) and integrating (12) over \([1/2,1]\) yields
\[
                        Z_p(E,K_p)\ge c_n\omega_n^2
                        {\cal A}_p(E)^2
                              \int_{1/2}^1 r^{p-n-1}\,dr .
\tag{18}
\]
On a compact interval \(I\subset(-1,\infty)\), the last integral has a positive minimum, and the ball constant \(b_p^p\) is positive continuous with a finite maximum. Combining (13) and (18) proves (7), uniformly in the stated ranges. At positive deficit an approximate minimizer of the infimum defining (6) can be chosen with an error of this same order, giving an actual simultaneous \(D,x\). If the deficit vanishes, (13) implies \(M_r(E,K_p)=M_r(B,B)\) for almost every \(r\), in particular for some strictly admissible \(r\in[1/2,1]\). Burchard's exact equality characterization (or Christ's Theorem 1 and its zero-distance consequence) makes the triple compatibly translated homothetic ellipsoids up to null sets. Thus \(E\) is such an ellipsoid; \(K_p\), being even, agrees with a centered one of the same shape. Conversely, for ellipsoids affine covariance and the ball normalization give \(v_p=1\) for all \(p\), hence zero in (4)–(5). Modifying \(E\) on a null set does not change its covariogram or deficit, so this is the exact equality scope. 

## 5. Critical derivative and entropy correction

Fix normalized \(E\). For \(p\) in a neighborhood of \(n\), \(p>0\), (15) gives the identity
\[
       \log\frac{J_p(E,K_p(E))}{J_p(B,B)}
                            =\frac pn\log v_p(E).
\tag{19}
\]
At \(p=n\), \(J_n(E,K_n)=J_n(B,B)=\omega_n^2\). To justify differentiation of the left derivative at \(n\), we do not need to differentiate the gauge itself as a function of \(p\). Let \(k=p-n\). For \(z\ne0\), continuity of \(K_p\) gives
\[
       \frac{\|z\|_{K_p}^{k}-1}{k}
                          \longrightarrow \log\|z\|_{K_n}.
\]
The radial bounds on a neighborhood of \(n\) imply the absolute difference quotient is dominated on the bounded differences of \(E\) by
\(C(1+|\log|z||)(|z|^{-\varepsilon}+|z|^\varepsilon)\), for some fixed \(0<\varepsilon<n\). This follows by the mean-value theorem for the exponential of \(k\log\|z\|_{K_p}\). The resulting function is locally integrable in \(\mathbb R^n\), and the covariogram is bounded by \(\omega_n\). Thus dominated convergence justifies the difference quotient of \(J_p(E,K_p)\), and the analogous ball derivative. Since \(v_n=1\), differentiating (19) gives precisely the first line of (9).

For the second line, the random difference \(X-Y\) has density \(g_E(z)/\omega_n^2\) on \(\mathbb R^n\); it is absolutely continuous, so zero difference has probability zero. Its direction distribution is
\[
 \nu_E(du)=\frac{1}{\omega_n^2}
             \int_0^\infty t^{n-1}g_E(tu)\,dt\,d\sigma(u)
        =\frac{\rho_{R_nE}(u)^n}{n\omega_n}\,d\sigma(u)
        =\rho_{K_n(E)}(u)^n\,d\mu(u).
 \tag{20}
\]
Here \(R_nE=K_n(E)\) by (11), and the normalized Haar measure is \(d\mu=d\sigma/(n\omega_n)\). Its continuous density is positive and bounded above and below, so its relative entropy is finite and equals
\[
 D_{\rm KL}(\nu_E\Vert\mu)=
                        n\int\log\rho_{K_n(E)}(u)\,d\nu_E(u).
\]
The gauge identity \(\log\|z\|_{K_n}=\log|z|-\log\rho_{K_n}(z/|z|)\) now gives the entropy-corrected second line of (9). Euclidean log pair distances are integrable by bounded support and the same local log integrability used above. Since \(\Theta=n{\cal D}_n\), all positivity, equality and stability conclusions of Theorem 2 now follow immediately from Theorem 1, including optimality proved next. This derivative is a genuinely nontrivial affine functional although \(v_n=1\) identically.

## 6. Matching sharpness simultaneously on compact order intervals

We first show the optimized body is never worse than the isotropic kernel in the normalized layer measure:
\[
                           Z_p(E,K_p(E))\le Z_p(E,B).
\tag{21}
\]
For \(p\ne0,n\), this follows directly from Jensen in the exact moment formula. Write the probability measure on the sphere with density \(\rho_K^n/(n\omega_n)\) relative to \(d\sigma\), and the positive random variable \(Y=(\rho_{R_pE}/\rho_K)^n\). Its mean is \(V_p(E)/\omega_n\). The sphere integral in (14) or (16), divided by \(n\omega_n\), equals \(\mathbb E[Y^{p/n}]\). When \(0<p<n\), it is at most the power of the mean by concavity, with equality at \(K_p\), so \(J_p(E,K_p)\ge J_p(E,B)\). Since layer difference equals \((p-n)Z_p\) with negative sign factor, (21) follows. When \(p>n\), convexity reverses the moment inequality, giving \(J_p(E,K_p)\le J_p(E,B)\) and (21) again. When \(p<0\) the power is convex, so \(Q_p(E,K_p)\le Q_p(E,B)\); its cross layer difference has positive factor \(n-p\) and (21) follows. Passing to the two exceptional orders by continuity of \(Z_p\) for both \(K_p\) and \(B\) proves (21) everywhere. The same mixed-volume extremization is in [HL]; here it is needed to bound the unified deficit from above by a single Euclidean-kernel perturbation estimate.

Use the standard smooth fourth-harmonic radial perturbation of the ball
\[
 \rho_{E_\epsilon}(u)=c_\epsilon(1+\epsilon Y(u)),\qquad
 c_\epsilon=\left(\int_{S^{n-1}}(1+\epsilon Y)^n\,d\mu\right)^{-1/n},
\tag{22}
\]
where \(Y\) is a fixed nonzero real fourth-degree spherical harmonic with zero mean. For small \(|\epsilon|\) the bodies are smooth, positively curved, centrally symmetric and of volume \(\omega_n\), by the same spherical support-function perturbation argument as [LW, Proposition 7.2]. One has
\[
        \inf_{|D|=\omega_n,\ D\ {\rm ellipsoid}}
                  |E_\epsilon\triangle D|/\omega_n\ge c_n|\epsilon|.
\tag{23}
\]
This known geometric perturbation estimate is exactly the construction and lower bound of [LW, Proposition 7.2]. It can also be seen from the fact that an equal-volume ellipsoid close to the ball expands radially to first order by a linear plus quadratic spherical function, orthogonal to \(Y\). Small symmetric-difference distance to the ball forces its axes bounded and nondegenerate by the slab argument, center and axes converging to those of the ball, and the linear-plus-quadratic norm equivalence makes its parameter error \(O(|\epsilon|)\). The radial symmetric-difference formula and projection on \(Y\) then exclude an \(o(|\epsilon|)\) approximation. Thus (23) controls the first term of \({\cal A}_p\) independently of \(p\).

We prove the required Euclidean-kernel bound
\[
                        Z_p(E_\epsilon,B)\le C(n,I)\epsilon^2
                             \quad (p\in I).
\tag{24}
\]
This also treats \(p=0,n\) without a separate singular-kernel expansion. Let \(F_\epsilon\) be a smooth global diffeomorphism that maps \(B\) onto \(E_\epsilon\), explicitly
\[
 F_\epsilon(x)=\left[1+\chi_0(|x|)
                 (\rho_{E_\epsilon}(x/|x|)-1)\right]x \quad (x\ne0),
 \quad F_\epsilon(0)=0,
\]
where \(\chi_0\) is a fixed smooth cutoff supported in \((1/2,2)\) equal to one near 1. The map is the identity near zero and outside \(2B\), its radial derivative is \(1+O(|\epsilon|)>0\), and it is uniformly close to the identity in \(C^1\). In particular it is a global diffeomorphism preserving the indicated image of the complement. The maps and their first two parameter derivatives have uniformly bounded spatial Lipschitz seminorms (each parameter derivative is compactly supported); the Jacobian and its first two parameter derivatives are uniformly bounded, with positive Jacobian. Thus \(|F_\epsilon(x)-F_\epsilon(y)|\asymp |x-y|\), and its vector difference has first two parameter derivatives of magnitude \(O(|x-y|)\).

To handle the singularity uniformly across the order scale, choose a smooth cutoff \(\chi_1\) on \([0,\infty)\) equal to 1 on \([0,1/4]\), vanishing on \([1,\infty)\), between 0 and 1. Let \(R>1\) be large enough that all differences of points of \(B\) or of the family \(E_\epsilon\) have Euclidean lengths less than \(R-1\). Define the radial scalar kernels
\[
 A_p(t)=\int_t^\infty \chi_1(r)r^{p-n-1}\,dr,\qquad
 B_p(t)=\int_t^R (1-\chi_1(r))r^{p-n-1}\,dr
                 \quad(0<t<R).
\tag{25}
\]
The first vanishes for \(t\ge1\); the second is smooth, bounded and constant near zero (extend smoothly beyond \(R\) if desired, which is unnecessary for our bounded pair integrals). The derivatives in \(t>0\) of \(A_p\) are
\[
 A_p'(t)=-\chi_1(t)t^{p-n-1},\quad
 A_p''(t)=-\chi_1'(t)t^{p-n-1}
                     -(p-n-1)\chi_1(t)t^{p-n-2}.
\]
They are uniformly controlled for \(p\in I\); the second kernel and its first two derivatives are uniformly bounded on all pair-distance arguments. Splitting the integral (12) into small and large scales according to \(\chi_1\), and canceling the equal \(r^n\omega_n^2\) terms in the small-radius part, gives the exact finite expression
\[
 \begin{split}
 Z_p(E_\epsilon,B)=&
  \int_{E_\epsilon}\int_{E_\epsilon^c} A_p(|x-y|)\,dx\,dy
       -\int_B\int_{B^c} A_p(|x-y|)\,dx\,dy\\
 &+\int_B\int_B B_p(|x-y|)\,dx\,dy
       -\int_{E_\epsilon}\int_{E_\epsilon} B_p(|x-y|)\,dx\,dy .
 \end{split}
\tag{26}
\]
Indeed on the small-radius part the bracket in (12) equals the cross-indicator-volume difference with \(E_\epsilon\) minus the ball, and for large radii it is already the pair-indicator difference. Tonelli for each nonnegative kernel gives the expression. The choice of \(R\) ensures the layer bracket vanishes for \(r\ge R\). All four integrals are finite; in the singular cross term this follows from the perimeter translation estimate near zero and the kernel support.

We justify a uniform \(C^2\)-in-\(\epsilon\) bound for (26). In the cross integral use \(F_\epsilon\) to change variables to \(B\times B^c\), and in the pair integral to \(B\times B\). The displaced distance is comparable to \(|x-y|\). Its first and second parameter derivatives are \(O(|x-y|)\), using the vector difference bounds above and twice differentiating its norm away from the diagonal. Put \(p_*=\min I>-1\), \(k_*=p_*-n\). For \(0<t<1\), the kernel \(A_p(t)\) and the quantities \(t|A_p'(t)|,t^2|A_p''(t)|\), uniformly over \(p\in I\), are dominated by
\[
                     C\big(1+t^{k_*}(1+|\log t|)\big)
\]
when \(k_*\le0\), and by a constant if \(k_*>0\). The first bound follows by integrating \(r^{k_*-1}\) from \(t\) to 1 (using the logarithmic value at zero exponent), and the derivative bounds follow directly from (25). On a fixed larger bounded interval they are uniformly bounded away from \(t=0\). Each transformed integrand and its first two parameter derivatives is consequently bounded by the same type of function of \(|x-y|\), multiplied by the indicator of a fixed bounded distance range (for the \(A_p\) kernel). The Jacobian terms do not alter this bound. Such a function is integrable on \(B\times B^c\): for a translation \(z\) of size \(t\), the Lebesgue measure of \(\{x\in B:x+z\notin B\}\) is at most \(C t\) for small \(t\); radial integration of the worst term gives \(C\int_0^1 t^{n-1}t\,t^{p_*-n}(1+|\log t|)dt=C\int_0^1 t^{p_*}(1+|\log t|)dt<\infty\). For the smooth \(B_p\) term there is no singularity and the product domain is bounded. At zero distance its kernel is constant near zero, so differentiability of the Euclidean norm there is immaterial; the diagonal is also null. Dominated differentiation therefore gives a uniform bound on the second \(\epsilon\)-derivative of (26).

The function \(\epsilon\mapsto Z_p(E_\epsilon,B)\) is minimized at zero, since the layer bracket is nonnegative by Riesz and is identically zero at \(E_0=B\). For each \(p\) its first derivative at zero is therefore zero, and its value there is zero. The uniform second derivative bound just proved gives (24) by Taylor's theorem. Combining (21), (24), (13) and the positive lower bound of \(b_p^p\) on \(I\) proves the second estimate in (8); (23) proves the first. For all sufficiently small nonzero \(\epsilon\) the sets are not ellipsoids, so each stated deficit is strictly positive by §4. Increasing the exponent beyond \(1/2\) would violate (8). This completes the proof of both theorems, including all exceptional orders and the bounded finite-perimeter extension.

## References and exact scope

[GZ] R. J. Gardner and G. Zhang, *Affine inequalities and radial mean bodies*, American Journal of Mathematics 120 (1998), 505–528. Classical radial mean bodies and their basic properties; Lemma 5.7 in particular gives the \(p=n\) volume identity for convex bodies, as credited explicitly in [HL]. The simplex-extremal inequalities comparing different radial mean orders are not claimed here.

[HL] J. Haddad and M. Ludwig, *Affine fractional Sobolev and isoperimetric inequalities*, arXiv:2207.06375v3, https://arxiv.org/pdf/2207.06375 . Actual Theorem 20 and (33) give the full convex-body volume comparison and equality cases, including the logarithmic mean, and the critical identity \(p=n\). Equations (32), (34), (35), (37), (39), and (40) provide the cross/pair mixed-volume formulas, rearrangement comparisons, and logarithmic limit. The radius formula (2) on convex bodies and this rearrangement mechanism are fully credited. The present paper introduces the uniform normalized stability deficit (4)–(5), the exact single layer representation (13), the full bounded finite-perimeter extension through covariogram-defined radial moments, simultaneous optimal-body alignment, and the critical derivative/entropy form.

[C] M. Christ, *A sharpened Riesz–Sobolev inequality*, arXiv:1706.02007, https://arxiv.org/pdf/1706.02007 . Actual Definitions 1–2 and Theorem 1 on preprint pp.1–2 give the uniform square-distance Riesz–Sobolev bound for strictly admissible triples. This is the established sharp input used in (17); no new Riesz–Sobolev inequality is asserted.

[LW] Y. Lin and Y. Wu, *The sharp quantitative Petty projection inequality*, arXiv:2612.43526v1, December 27, 2026, https://arxiv.org/html/2612.43526v1 . Their Proposition 7.2 and Lemma 7.1 give the fourth-harmonic affine asymmetry test family and elementary near-ball ellipsoid parameter expansion, used in (22)–(23). No reliance on their Petty stability theorem itself is needed here; the uniform radial-mean deficit bound is proved separately by the diffeomorphism/layer argument.

The logarithmic order-zero generalizations of radial moments and affine HLS limits are also studied in recent *Limiting Cases of Affine Hardy–Littlewood–Sobolev Inequalities*, Axioms 15 (2026), 394, https://www.mdpi.com/2075-1680/15/6/394 ; we do not claim a first definition of logarithmic radial moments. Earlier quantitative Rogers–Shephard and inter-order radial mean body stability inequalities concern different comparisons and extremizers. Our quantitative result is for the common ellipsoid volume extremal family of [HL, Theorem 20], and its critical derivative at the exact volume identity \(p=n\), not a reverse simplex inequality. The order-zero and critical-volume identities are prior; the stability representation, uniform control through the exceptional orders and the critical derivative theorem are the conclusions proved here.
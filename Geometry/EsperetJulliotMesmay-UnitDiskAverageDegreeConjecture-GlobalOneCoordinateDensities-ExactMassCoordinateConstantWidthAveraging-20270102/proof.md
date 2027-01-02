# Global unit-disk average-degree inequality for every one-coordinate density: mass-coordinate constant-width witnesses

January 2, 2027.

## 1. Main theorem and context

Louis Esperet, Sébastien Julliot and Arnaud de Mesmay [EJM], *Distributed coloring and the local structure of unit-disk graphs*, arXiv:2106.12322v6, Conjecture 1.7, ask whether every finite unit-disk graph has average degree at most four times its maximum clique size. They prove the upper bound \(5.68\omega\) and exhibit graphs of average degree \(4.0905\omega_D\) where \(\omega_D\) restricts cliques to disks of radius \(1/2\). Their Section 5 makes the continuum weighted formulation explicit; the disk-counterexample density depends on a single Cartesian coordinate and is a sinusoid. They note numerical evidence that other diameter-one shapes capture more mass than disks for that density.

We prove the exact global continuum inequality for **every one-coordinate profile**, not merely small perturbations or low Fourier frequencies. The profiles can be arbitrary nonnegative periodic integrable functions or arbitrary integrable functions on the real line. The proof constructs an actual smooth constant-width-one clique for each positive smooth profile, with its mass at least one-fourth of the continuum weighted degree. It uses a mass-coordinate parametrization, a strictly convex closed curve obtained at a maximizing center, and an exact average identity.

Let \(f:\mathbb R\to[0,\infty)\) be interpreted as the planar density \((x,y)\mapsto f(x)\). We allow either of the following settings:
* periodic: \(f\) is periodic with any period \(L>0\), and \(0<P=\int_0^L f(x)\,dx<\infty\);
* integrable: \(0<P=\int_{\mathbb R}f(x)\,dx<\infty\).
Let \(I=[0,L]\) in the periodic case and \(I=\mathbb R\) in the integrable case. Define
\[
 W(f)=\sup_{\substack{K\subset\mathbb R^2\ \mathrm{compact,\ convex}\\
                             \operatorname{diam}K\le1}}\iint_K f(x)\,dx\,dy ,
\]
and define the per-density-mass weighted degree by
\[
 A(f)=\frac1P\int_I f(x)\left(\iint_{s^2+t^2\le1} f(x+s)\,ds\,dt\right)dx
     =4\int_0^1 C(s)\sqrt{1-s^2}\,ds ,
 \qquad
 C(s)=\frac1P\int_I f(x)f(x-s)\,dx .
 \tag{1}
\]
The formulas for integrable profiles refer to the planar measure per unit length in the invariant \(y\)-direction. The autocorrelation may a priori be infinite at some individual shifts for an arbitrary \(L^1\) function, but its integral with the displayed bounded compactly supported kernel is finite, as shown in Section 5. The equality uses the evenness \(C(-s)=C(s)\), by translation change of variables and periodic integration or full-line integration.

**Theorem 1.** In either setting, for every such nonnegative profile,
\[
                         \boxed{A(f)\le4W(f).}
 \tag{2}
\]
If \(f\) is everywhere positive and smooth, there is an explicit smooth strictly convex constant-width-one witness achieving at least \(A(f)/4\). The constant four is best possible already for constant periodic profiles. In particular, the inequality holds for all positive-amplitude-range sinusoidal and arbitrarily high-frequency one-coordinate densities, including the source disk-counterexample profiles, and for arbitrary nonnegative measurable periodic profiles by approximation.

This is the continuum weighted analogue of the original conjecture in a genuinely unrestricted one-coordinate density class. Theorem 1 is further extended to all finite or periodic positive Borel horizontal measures, including atomic columns, in Corollary 2. It is not the unrestricted finite graph conjecture and does not claim the corresponding bound for arbitrary two-coordinate densities. Our separate all-finite-Fourier-direction local theorem handles small genuinely two-dimensional perturbations but is not a global statement in those directions.

## 2. Mass-coordinate construction

First suppose that \(f\) is smooth and strictly positive. Choose a primitive \(F\) with \(F'=f\). In the periodic case take \(F(0)=0\); then \(F(x+L)=F(x)+P\) and \(F\) is an increasing diffeomorphism from \(\mathbb R\) onto \(\mathbb R\). In the integrable case take
\[
 F(x)=\int_{-\infty}^x f(s)\,ds,
\]
an increasing diffeomorphism onto \((0,P)\). We use a mass center \(u\in\mathbb R\) modulo \(P\) in the periodic case, or \(u\in(0,P)\) in the integrable case.

For each \(-1\le t\le1\) let \(X_u(t)\) be the unique real number satisfying
\[
           F(X_u(t))+F(X_u(t)-t)=2u .
 \tag{3}
\]
Existence and uniqueness follow from the strict monotonicity in \(X\): the left side covers \(\mathbb R\) in the periodic case and \((0,2P)\) in the integrable case. Its derivative in \(X\) is \(f(X)+f(X-t)>0\). Thus the implicit function theorem gives smooth dependence on \(u,t\), including a neighborhood of each endpoint \(t=\pm1\). In particular \(X_u(0)=F^{-1}(u)\). Uniqueness gives the exact symmetry
\[
                   X_u(-t)=X_u(t)-t .
 \tag{4}
\]
Define
\[
 \begin{split}
 r_u(t)&=\frac{\partial X_u(t)}{\partial t}
       =\frac{f(X_u(t)-t)}{f(X_u(t))+f(X_u(t)-t)},\\
 z_u(t)&=F(X_u(t))-u
       =\frac{F(X_u(t))-F(X_u(t)-t)}2 .
 \end{split}
 \tag{5}
\]
The subscript \(u\) on these functions denotes their parameter, not differentiation. We have \(0<r_u(t)<1\), \(r_u(-t)=1-r_u(t)\), and \(z_u(-t)=-z_u(t)\), all by (3)–(5). Differentiation with respect to either variable gives the crucial identities
\[
 \frac{\partial z_u(t)}{\partial u}
        =1-2r_u(t),\qquad
 \frac{\partial z_u(t)}{\partial t}
        =f(X_u(t))\,r_u(t).
 \tag{6}
\]
For the first, differentiate (3) to get \(\partial_u X_u(t)=2/[f(X_u(t))+f(X_u(t)-t)]\), substitute in \(\partial_u z_u(t)=f(X_u(t))\partial_uX_u(t)-1\), and compare (5). The second follows immediately from (5).

Now define the scalar function
\[
       J(u)=2\int_0^1 z_u(t)\frac{t}{\sqrt{1-t^2}}\,dt .
 \tag{7}
\]
It is finite, positive, differentiable and continuous in the mass parameter. For the periodic case its periodicity \(P\) follows from
\(X_{u+P}(t)=X_u(t)+L\), hence \(z_{u+P}=z_u\). It is positive since \(z_u(t)>0\) for \(t>0\). In the integrable case, \(0\le z_u(t)\le\min(u,P-u)\) for \(t\ge0\), since both \(u\pm z_u(t)\) are values of \(F\) in \((0,P)\). Thus \(J\) extends continuously to zero at both mass endpoints and has a positive maximum at an interior \(u\). In the periodic case it attains a maximum on the mass circle. In either case a maximizing parameter \(u_*\) satisfies \(J'(u_*)=0\).

Differentiation in (7) is justified by the uniform bound \(|\partial_u z_u(t)|=|1-2r_u(t)|<1\) and the integrability of \(t/\sqrt{1-t^2}\). Hence
\[
         J'(u)=2\int_0^1(1-2r_u(t))\frac{t}{\sqrt{1-t^2}}\,dt.
 \tag{8}
\]
Using \(r_u(-t)=1-r_u(t)\), this means that at a maximizer,
\[
              \int_{-1}^1r_{u_*}(t)\frac{t}{\sqrt{1-t^2}}\,dt=0 .
 \tag{9}
\]
This vanishing condition is precisely what closes the plane curve below.

## 3. The closed constant-width curve and its exact mass

Fix the maximizing \(u_*\), omit its subscript temporarily, and put
\[
       Y(t)=\int_t^1 r(s)\frac{s}{\sqrt{1-s^2}}\,ds,\qquad -1\le t\le1 .
 \tag{10}
\]
By definition \(Y(1)=0\), and \(Y(-1)=0\) by (9). On the interior its derivative is \(-r(t)t/\sqrt{1-t^2}\). It is therefore strictly increasing from \(-1\) to zero and strictly decreasing from zero to 1, with \(Y(t)>0\) for \(-1<t<1\). Because \(X'(t)=r(t)>0\), the curve \((X(t),Y(t))\) is the graph of a positive upper function of \(X\) on \((X(-1),X(1))\). Its slope is
\[
          \frac{dY}{dX}=-\frac{t}{\sqrt{1-t^2}},
 \tag{11}
\]
strictly decreasing as \(t\), hence \(X\), increases. The graph is concave, extends continuously to the endpoints with value zero, and has vertical one-sided tangents there. Reflecting it across the horizontal axis gives a compact convex region \(K\) with nonempty interior.

We verify smoothness and the exact width constraint using normals, including the two endpoints. Set \(t=\cos\theta\), \(0\le\theta\le\pi\). Parametrize the upper boundary by
\[
     \gamma(\theta)=(X(\cos\theta),Y(\cos\theta)).
\]
Since \(\frac{dY}{dt}=-r(t)t/\sqrt{1-t^2}\) and \(-\sin\theta\) is \(dt/d\theta\), in \(0<\theta<\pi\)
\[
          \gamma'(\theta)=r(\cos\theta)(-\sin\theta,\cos\theta)
                         =r(\cos\theta)e_\theta^\perp .
 \tag{12}
\]
The same identity extends smoothly at the endpoints by integrating its smooth right-hand side (the endpoint values agree by (10)). On \([\pi,2\pi]\) parametrize the reflected lower boundary by \((X(\cos\theta),-Y(\cos\theta))\). Its derivative is again exactly (12) because now \(\sin\theta\le0\). The two arcs join at the endpoints \(Y(\pm1)=0\), and identity (12) holds globally with smooth positive curvature radius \(r(\cos\theta)>0\). The outward unit normal to the upper graph is \(e_\theta\) by (11); the lower arc has the reflected and corresponding outward normal. This also holds at the vertical tangent endpoints by continuity. Thus the supporting line in direction \(e_\theta\) touches at \(\gamma(\theta)\).

For \(0\le\theta\le\pi\), the antipodal boundary point has coordinates
\(\gamma(\theta+\pi)=(X(-t),-Y(-t))\). From (4), \(X(t)-X(-t)=t\). Also
\[
 \frac d{dt}\big(Y(t)+Y(-t)\big)
      =-\frac{[r(t)+r(-t)]t}{\sqrt{1-t^2}}
      =-\frac{t}{\sqrt{1-t^2}} .
\]
Since both endpoint values vanish at \(t=1\), integration gives the exact equality
\[
      Y(t)+Y(-t)=\sqrt{1-t^2}\qquad (-1\le t\le1).
\]
Consequently
\[
        \gamma(\theta)-\gamma(\theta+\pi)
          =(t,\sqrt{1-t^2})=e_\theta .
 \tag{13}
\]
In every unit direction the width is the scalar product of this difference with its supporting normal, equal to one. Widths in opposite directions coincide, so this covers the full circle. The diameter of any compact convex body is the supremum of its directional widths (each pairwise distance is the directional difference along its own connecting direction, and each width is bounded by the diameter). Thus \(\operatorname{diam}K=1\). The body is smooth and strictly convex by (12). We have constructed an actual admissible clique, not an open parametrized arc.

Its mass can be calculated exactly from the inverse cumulative coordinate. Horizontal integration in the symmetric convex body, (6), and integration by parts in \(t\) give
\[
 \begin{split}
 \iint_K f(x)\,dx\,dy
   &=2\int_{-1}^1Y(t)f(X(t))r(t)\,dt
     =2\int_{-1}^1Y(t) z'(t)\,dt\\
   &=2\int_{-1}^1 z(t)r(t)\frac{t}{\sqrt{1-t^2}}\,dt\\
   &=2\int_0^1 z(t)\frac{t}{\sqrt{1-t^2}}\,dt
     =J(u_*).
 \end{split}
 \tag{14}
\]
The boundary term \(Y(t)z(t)\) vanishes at both endpoints; the integrable endpoint singularity causes no problem (or integrate first on truncated intervals and pass to the endpoints). The third-to-fourth equality uses oddness of \(z\), making \(z(t)t\) even, and \(r(t)+r(-t)=1\). Therefore \(W(f)\ge J(u_*)=\max J\).

## 4. The exact average identity

We average over the mass center, uniformly over a period \([0,P]\) in the periodic case, or over the full mass interval \((0,P)\) in the integrable case. For each fixed \(0\le t\le1\), substitute \(x=X_u(t)\) in this integral, so from (3)
\[
   u=\frac{F(x)+F(x-t)}2,\qquad
   du=\frac{f(x)+f(x-t)}2\,dx,\qquad
   z_u(t)=\frac12\int_{x-t}^x f(s)\,ds .
 \tag{15}
\]
In the periodic case \(u\) running through a full mass period corresponds to \(x\) running through a spatial interval of length \(L\), because shifting \(x\) by \(L\) shifts \(u\) by \(P\), and the map is strictly increasing. The integrand after substitution is periodic in \(x\); integration over any such interval equals integration over \(I=[0,L]\). In the integrable case \(u\in(0,P)\) corresponds exactly to \(x\in\mathbb R\). Thus in both settings the mean is
\[
 \begin{split}
 \frac1P\int_0^P z_u(t)\,du
 &=\frac1{4P}\int_I
       \left(\int_{x-t}^{x}f(s)\,ds\right)[f(x)+f(x-t)]\,dx\\
 &=\frac12\int_0^t C(s)\,ds .
 \end{split}
 \tag{16}
\]
To see the last equality, write the inner integral as \(\int_0^t f(x-s)\,ds\). Multiplying it by \(f(x)\) produces \(\int_0^t C(s)\,ds\) after division by \(P\); multiplying by \(f(x-t)\) instead produces \(\int_0^t C(t-s)\,ds\) by periodic translation or full-line translation and evenness of the autocorrelation. These are equal. All changes of order are valid by nonnegativity (Tonelli's theorem); the expressions are finite since \(z_u(t)\) is integrable over the mass interval (bounded for fixed positive smooth periodic \(f\), and by \(P\) for integrable \(f\)).

Averaging (7) and using (16) gives
\[
 \begin{split}
  \frac1P\int_0^P J(u)\,du
 &=\int_0^1\left(\int_0^t C(s)\,ds\right)
                              \frac{t}{\sqrt{1-t^2}}\,dt\\
 &=\int_0^1C(s)\sqrt{1-s^2}\,ds
 =\frac{A(f)}4 .
 \end{split}
 \tag{17}
\]
Here the inner integral over \(t\in[s,1]\) evaluates to \(\sqrt{1-s^2}\). The normalization is mass center \(u\), not uniform spatial center; it is the Jacobian in (15) that gives both factors \(f(x)+f(x-t)\) and produces the exact autocorrelation. Equations (14) and (17) prove
\[
                  W(f)\ge \max J\ge\frac{A(f)}4 .
\]
The proof grants strictness whenever \(J\) is nonconstant, and in the strictly positive integrable setting \(J\) is indeed nonconstant because it vanishes at the mass endpoints but positive inside. In the periodic case we do not assert that every nonconstant \(f\) makes \(J\) nonconstant, or classify equality.

## 5. Extension to arbitrary nonnegative profiles and best constant

We pass to arbitrary nonnegative \(L^1\) profiles in the two stated settings. First observe that both quantities in (1) admit the required continuity in \(L^1\), with the mass \(P\) kept positive under limits.

For the clique mass, any body of diameter at most one has projection onto the horizontal axis contained in an interval of length at most one, and each vertical fiber has length at most one. Thus for any two profiles \(f,\tilde f\),
\[
 \left|\iint_K f(x)\,dx\,dy-\iint_K\tilde f(x)\,dx\,dy\right|
 \le\int_{\operatorname{proj}_xK}|f(x)-\tilde f(x)|\,dx .
\]
In the integrable case this is at most \(\|f-\tilde f\|_{L^1(\mathbb R)}\). In the periodic case it is at most \((\lceil1/L\rceil+1)\|f-\tilde f\|_{L^1[0,L]}\) by covering the projection by that many intervals of one period. The bound is uniform over \(K\), so applies also to the difference of suprema \(W\).

For \(A\), let \(K_0(s)=2\sqrt{1-s^2}{\bf1}_{[-1,1]}(s)\), a bounded function. The numerator in (1) equals the bilinear integral
\[
             B(f,f)=\int_I\int_I f(x) f(y)\,\mathcal K(x-y)\,dx\,dy,
\]
where \(\mathcal K=K_0\) on the full line and \(\mathcal K(s)=\sum_{j\in\mathbb Z}K_0(s+jL)\) on the periodic circle. The latter is bounded since only a uniformly finite number of summands appear at every \(s\) for fixed \(L>0\). In either case \(|B(f,g)|\le\|\mathcal K\|_\infty\|f\|_1\|g\|_1\). This proves that \(B(f,f)\) is finite and continuous in \(f\) in \(L^1\); division by \(P=\|f\|_1>0\) for nonnegative profiles proves continuity of \(A\). This also justifies (1) as an integral formula even when the individual \(C(s)\) may be infinite at isolated or null exceptional shifts.

In the periodic case convolve \(f\) with a smooth nonnegative periodic approximate identity and add a positive constant tending to zero. This produces strictly positive smooth periodic profiles converging in \(L^1[0,L]\). In the integrable case convolve with a smooth nonnegative approximate identity on \(\mathbb R\), then add a positive smooth integrable function times a parameter tending to zero, for example \(e^{-x^2}/j\). The result is everywhere positive, smooth and integrable, converging in \(L^1(\mathbb R)\). Applying the smooth theorem and taking limits using the two continuities proves (2) in general. The explicit smooth witness claim is stated only in the positive smooth setting; the inequality for measurable profiles does not rely on an unproved limiting regularity or existence of a maximizing body.

Constant \(f=c>0\) periodic gives \(A(f)=c\pi\) and \(W(f)=c\pi/4\), with the latter by the classical planar isodiametric inequality. Thus the factor four is best possible within this one-coordinate density class. The integrable class approaches the same sharp factor by long interval profiles: for \(f=\mathbf1_{[0,L]}\), \(L\ge1\), the profile has mass over any diameter-one body at most \(\pi/4\), attained by a disk of radius \(1/2\) entirely within the strip. Its \(C(s)=1-s/L\) for \(0\le s\le1\), so (1) tends to \(\pi\) as \(L\to\infty\). This shows sharp supremum of the ratio for both settings.

### 5.1. All Borel one-coordinate profiles, including atomic columns

There is a further exact extension in which the horizontal density may be an arbitrary nonzero finite positive Borel measure \(\mu\) on \(\mathbb R\), or an arbitrary nonzero positive periodic Borel measure of period \(L\) and finite mass on one period. In the latter case regard it also as a finite measure on the circle \(\mathbb R/L\mathbb Z\), with mass \(P\) there (taking a half-open period avoids double-counting atoms on its boundary). In the former case let \(P=\mu(\mathbb R)\). The planar measure is \(\mu(dx)\,dy\), with ordinary Lebesgue measure in the vertical direction; it need not have a two-dimensional density.

For a nonempty compact convex \(K\) of diameter at most one, let \(\ell_K(x)\) be the length of its closed vertical fiber at \(x\), with length zero for an empty fiber or a point. Allow degenerate convex sets, in particular vertical segments, which are meaningful for atomic \(\mu\). Define
\[
 \begin{split}
 W(\mu)&=\sup_{\operatorname{diam}K\le1}\int_{\mathbb R}\ell_K(x)\,d\mu(x),\\
 A(\mu)&=\frac1P\iint\mathcal K(x-y)\,d\mu(x)d\mu(y).
 \end{split}
 \tag{18}
\]
In the integrable finite-measure case the second integral is over \(\mathbb R^2\) with \(\mathcal K(s)=2\sqrt{1-s^2}{\bf1}_{[-1,1]}(s)\). In the periodic case it is over the circle twice, with the periodized \(\mathcal K\) from Section 5. The latter is continuous and bounded, since the kernel vanishes continuously at \(\pm1\) and only finitely many shifts contribute locally. These expressions agree with (1) for densities \(d\mu=f(x)dx\).

**Corollary 2.** For all such Borel measures, \(A(\mu)\le4W(\mu)\), and the supremum defining \(W(\mu)\) is attained by a compact convex set of diameter at most one. In particular the result is exact for arbitrary finitely many vertical columns with nonnegative atomic weights, and periodic configurations of such columns, with Lebesgue measure vertically rather than a discrete row lattice.

**Proof.** Approximate \(\mu\) weakly by positive smooth densities of the same total mass, via Gaussian convolution on the line or its periodization on the circle. The strict positivity follows from a strictly positive kernel and a nonzero positive measure; the derivatives are smooth by bounded Gaussian derivatives and finite mass on the line, or by smooth periodic convolution on the circle. Write \(\mu_j\) for these measures. Weak product convergence and the continuous bounded kernel in (18) imply \(A(\mu_j)\to A(\mu)\). The smooth result already proved gives \(A(\mu_j)\le4W(\mu_j)\).

It remains essential to control the upper limit of clique mass, not just a lower limit, because atoms can lie on fiber endpoints. In a fixed bounded rectangle, suppose \(K_j\to K\) in Hausdorff metric, each a nonempty compact convex set of diameter at most one, and \(x_j\to x\). Then
\[
                  \limsup_j\ell_{K_j}(x_j)\le\ell_K(x).
 \tag{19}
\]
To prove this, if the left side is zero there is nothing to prove. Otherwise pass to a subsequence with positive fiber lengths bounded away from zero and tending to the positive limsup. The two endpoints of these nonempty closed intervals have convergent subsequences by compactness of the rectangle. Their limits are points in the vertical fiber of \(K\) at \(x\), by Hausdorff convergence. Their vertical separation tends to the limiting fiber length, so that length is at most \(\ell_K(x)\). This argument works also when the limit is a degenerate vertical segment, point, or a body with a vertical supporting edge. It proves joint upper semicontinuity of the test function \((K,x)\mapsto\ell_K(x)\), which is also bounded by one.

For periodic measures we can translate a near-maximizing \(K_j\) vertically (which does not change its mass) and horizontally by integer multiples of \(L\) so that its lowest vertical coordinate is zero and its leftmost horizontal coordinate lies in \([0,L)\). Its coordinates then lie in \([0,L+1]\times[0,1]\). On the mass circle, its mass is the integral of the bounded function
\[
                  \ell^{\rm per}_{K_j}([x])=\sum_{h\in\mathbb Z}\ell_{K_j}(x+hL)
\]
against the circle measure. This is well defined independent of the lift \(x\). It is jointly upper semicontinuous in \(K_j,[x]\): choose any continuous local lift near a convergent sequence of circle points and sum over the fixed finite collection of shifts that can meet the rectangle's horizontal interval there. Each summand satisfies (19). This handles atoms at a period seam without choosing a discontinuous representative. By the Blaschke selection theorem, a subsequence of the normalized near-maximizing convex sets converges in Hausdorff metric to a nonempty compact convex set \(K\) in that rectangle, still of diameter at most one. On the product of the compact Hausdorff body space and circle, the measures \(\delta_{K_j}\otimes\mu_j\) converge weakly to \(\delta_K\otimes\mu\). The upper-semicontinuous bounded test just described and the Portmanteau theorem give
\[
    \limsup_j\int\ell^{\rm per}_{K_j}\,d\mu_j
         \le \int\ell^{\rm per}_K\,d\mu \le W(\mu).
\]

In the finite-measure case on the line, choose near-maximizers on a subsequence approaching \(\limsup_j W(\mu_j)\), translating vertically as above. Their horizontal projections are intervals of length at most one. If their masses tend to zero the desired upper-limit inequality is immediate. Otherwise, on a further subsequence their masses are bounded below by a positive constant. Tightness of the weakly convergent finite measures then confines the horizontal projections to a fixed bounded interval: if these intervals avoided every bounded interval, their masses, which are at most the measures of those intervals, would tend to zero by tightness. More explicitly, choose a compact interval outside which all sufficiently late \(\mu_j\) have mass less than the fixed lower bound; every projection must meet it, hence lies within its one-unit enlargement. Blaschke selection and (19) again apply; the same product weak convergence and Portmanteau argument use the bounded upper-semicontinuous \(\ell_K(x)\) on the rectangle-body space times \(\mathbb R\). They give the identical upper bound for the limsup of masses.

In both cases \(\limsup_jW(\mu_j)\le W(\mu)\), so the smooth inequality passes to the weak limit. Finally \(A(\mu)>0\): some interval of length less than \(1/2\) has positive mass (cover the line or circle by countably many such local intervals), and the kernel is strictly positive on pair differences in that interval. Thus \(W(\mu)>0\). Apply the same compactness and upper-semicontinuity argument to a sequence of near-maximizers for this fixed \(\mu\), in place of the approximating \(\mu_j\), to obtain attainment by a compact convex set. This proves the corollary. \(\square\)

The Borel extension is consistent with the positive smooth theorem but does not require limits of the specific mass-coordinate maximizers to be smooth; degenerate convex witnesses are allowed for singular column profiles. It still concerns the continuum measure vertically, not arbitrary finite unit-disk graph placements.

## 6. Scope and relation to discrete models

This exact theorem applies to the source density used for the disk-only counterexample, which is one-dimensional (constant in the transverse direction), at every amplitude for which it is nonnegative, and to arbitrary nonnegative superpositions of frequencies in the same spatial direction. In particular its validity does not rest on a Fourier band restriction or on asymptotic amplitude expansion. The witness is typically not a disk: \(X_u'(t)\) and \(Y(t)\) adapt to the mass distribution while preserving exact width.

A consequence for finite approximations is obtained as in [EJM, §5.2]. For a fixed periodic profile, truncate to large horizontal and vertical boxes containing whole horizontal periods, and approximate by increasingly fine meshes with vertex multiplicities representing the planar density. The limiting weighted ratio is at most four because the mean interaction tends to \(A(f)\), whereas one may place any fixed admissible diameter-one clique witness inside a sufficiently large box by a horizontal period translation and free vertical translation. More explicitly for a smooth profile, normalize by weighted mass of the box: interactions discarded outside its boundary cause at most a boundary-to-volume error (bounded density, fixed radius one); the average of the periodic full interaction over whole periods is \(A(f)\). Riemann approximation converges for the disk kernel and clique witness, whose boundaries have zero Lebesgue measure. Integer multiplicities can be rounded after increasing a common scale; the self-neighbor correction only lowers ordinary average degree. If distinct planar points are required, slightly contract a fixed witness before perturbing the points, keeping a strict diameter margin, and use the disk kernel with radius tending down to one as a bound for interaction. Arbitrary nonnegative integrable profiles may first be approximated in \(L^1\) as in Section 5; the integrable setting can use increasingly tall vertical strips after sufficiently wide horizontal truncation. This gives the limiting coefficient four for such weighted one-coordinate density approximations, not a finite exact inequality for every possible discrete placement without approximation-error controls.

The distinct local finite-Fourier-direction theorem for general two-coordinate perturbations is [L]. Its quadratic identity \(\langle Q\rangle=E/4\) for constant-width shape variation is consistent with the exact nonlinear average identity (17), but no inference from the present one-coordinate proof to arbitrary genuinely two-dimensional densities is made. Both results are partial progress on the original general unit-disk conjecture, not an unrestricted solution.

## References and exact prior scope

[EJM] Louis Esperet, Sébastien Julliot and Arnaud de Mesmay, *Distributed coloring and the local structure of unit-disk graphs*, arXiv:2106.12322v6 (Dec. 13, 2022), https://arxiv.org/pdf/2106.12322 . Conjecture 1.7, Theorems 1.8–1.9, Section 5 continuum weighted Fourier formulation, and p. 22 numerical discussion of clique shapes beyond disks. The source weighted formulation and the disk counterexample are explicitly credited.

[L] Companion *Strict local unit-disk average-degree inequality in every finite Fourier direction*, January 2, 2027, canonical immutable main commit 9df0772b15540d82bcf6cad91610478981aa8564, https://github.com/blakestone-x/math/blob/9df0772b15540d82bcf6cad91610478981aa8564/Geometry/EsperetJulliotMesmay-UnitDiskAverageDegreeConjecture-StrictAllFiniteFourierDirectionStability-ConstantWidthBesselIdentity-20270102/proof.md. This is the separate all-finite-direction second-order constant-width theorem with the exact angular Bessel identity, not a prerequisite of the proof here.

Standard ingredients: monotone cumulative coordinates, the implicit function theorem, elementary plane convexity and width/diameter identity, and Tonelli's theorem. The precise new mechanism is the mass-center curve (3)–(14) and its exact averaged clique-mass identity (17), not a claim to discover the general weighted graph-density formulation.

Independent mathematical checks: director, prior, geometry and discovery reconstructed the complete 20,384-byte core without a gap. All three peer lanes independently checked the integrated 27,693-byte Borel/atomic extension, including the joint upper semicontinuity even at vertical segments, periodic seam, product Portmanteau, tightness and attainment. Fresh WRS 14,045 / AIRR 5,380 broad unit-disk average-degree/density and one-coordinate/constant-width aliases yielded no corresponding result; direct current searches returned the source sinusoidal disk-clique counterexample and nearby distinct weighted geometry. The actual source §5.2–5.4 explicitly discusses that other clique shapes could have more mass than disks. Director's own complete 579d tree gate for Esperet/Julliot/de Mesmay and unit-disk degree/clique aliases found no matching prior. This is scoped priority screening, not an exhaustive historical certification. No Lean verification claim.

# Critical indefinite Laplacian: exact essential spectrum through parabolic rank changes and isolated curvature minima

**Frozen after three independent mathematical reconstructions and scoped source/current/own gates, 2027-01-02.** A separate extension of the published rotational paper and the frozen transverse nonaxisymmetric theorem. It uses the classical general multiple-characteristic theorem of Boutet de Monvel–Grigis–Helffer, not a new parametrix calculus.

## 1. Statement

Let \(\Omega_-\) be a bounded smooth convex domain in \(\mathbb R^3\), its smooth closed boundary \(\Sigma\) enclosed strictly in an arbitrary bounded smooth domain \(\Omega\). Let \(A=(-\Delta_-,+\Delta_+)\) be the critical indefinite Laplacian with exterior Dirichlet boundary condition, same trace and same outward normal derivative from the two subdomains across \(\Sigma\), in the self-adjoint closure of Cacciapuoti–Pankrashkin–Posilicano [CPP]. Add arbitrary smooth bounded real \(V_\pm\). Define \(v=(V_-|_\Sigma+V_+|_\Sigma)/2\).

Use outward-positive curvatures. Assume the larger principal curvature is strictly positive everywhere and the smaller \(\kappa_0\ge0\) vanishes exactly on a finite disjoint union of smooth closed curves \(C_j\) and isolated points \(q_i\). Near each such component the other principal curvature \(\kappa_1>0\) is separated from \(\kappa_0\); a smooth local unit vector \(e_0\) spans the small-curvature principal line field. For each curve, let \(f\) be a local signed intrinsic normal distance to that curve and assume
\[
 \kappa_0=a_j(s)f^{2m_j}+O(f^{2m_j+1}),\quad a_j(s)>0,
 \quad m_j\in\mathbb N ,
 \tag{1}
\]
where \(m_j\) is fixed on each curve, with the ratio \(\kappa_0/f^{2m_j}\) smooth and positive. At an isolated point assume a positive definite intrinsic Hessian of \(\kappa_0\). No transversality of \(e_0\) to the zero-curvature curves is assumed; it may become tangent arbitrarily often.

For a quadratic curve (\(m_j=1\)), define everywhere on the curve
\[
 \omega_j(s)=\sqrt{a_j(s)\kappa_1(s)}\ |\langle e_0(s),N_{C_j}(s)\rangle|,
 \tag{2}
\]
where \(N_{C_j}\) is either unit normal to the curve within the surface (local choices of signs are immaterial). For an isolated point define
\[
 \omega_i^*=\sqrt{\frac12\operatorname{Hess}_\Sigma\kappa_0(q_i)
                 [e_0(q_i),e_0(q_i)]\,\kappa_1(q_i)}>0.
 \tag{3}
\]

**Theorem.** The exact Fredholm essential spectrum consists of the following union:
\[
\begin{split}
 \sigma_{\rm ess}(A+V)
={}& \bigcup_{\substack{j:m_j=1\\s\in C_j:\ \omega_j(s)>0}}
           \{v(s)-(2\ell+1)\omega_j(s):\ell\in\mathbb N_0\}\\
 &\cup\bigcup_{\substack{j:m_j=1\\s\in C_j:\ \omega_j(s)=0}}
              (-\infty,v(s)]\\
 &\cup\bigcup_{j:m_j\ge2}(-\infty,\max_{C_j} v]\\
 &\cup\bigcup_i(-\infty,v(q_i)-\omega_i^*].
\end{split}
\tag{4}
\]
No closure needs to be added. Indeed the non-ladder parts are closed finite unions of half-lines (for a quadratic curve's tangent points, take the maximum of \(v\) on their compact zero set, if nonempty). If a sequence of finite points from quadratic ladders has bounded level indices, take a compact subsequence on its curve and fixed index; at a limit tangent point it converges to \(v(s)\), included in the half-line. If its indices tend to infinity and the spectral values remain bounded, then \(\omega_j(s)\to0\), so a compact subsequence tends to a tangent point and the limiting value is at most \(v(s)\), again included. This proves closedness of the union. The empty union gives compact resolvent, as already known in [CPP] for strictly convex surfaces.

This extends the previous exact ladder/finite-type classification to smooth curves of varying symplectic rank, and isolated nondegenerate parabolic points. In particular a single isolated parabolic point can create a half-line with a strictly negative endpoint at zero potential, rather than one beginning at zero.

**Explicit example.** For any \(0<\varepsilon<1/3\) take
\[
 \Omega_-=\{x^2+y^2+z^4+\varepsilon y^2z^2<1\}
 \tag{5}
\]
in any larger smooth enclosing domain. Then there are exactly two isolated nondegenerate parabolic points, and at zero potential
\[
 \sigma_{\rm ess}(A)=(-\infty,-\sqrt6].
 \tag{6}
\]
The example \(x^2+y^2+z^4<1\) without the cross term has instead the discrete essential ladder \(\{-\sqrt6(2\ell+1)\}\) by the rotational parent. Hence the change to arbitrarily small positive \(\varepsilon\) changes the exact critical essential set from a discrete ladder to a continuous half-line sharing its top endpoint.

The assumptions do not cover nonconvex surfaces, singular or nonsmooth zero-curvature loci, infinitely flat curves, or isolated degenerate curvature minima. The statement identifies only the essential spectral set, not its absolutely continuous or other spectral type.

## 2. Exact inherited inputs and the general BGH criterion

[CPP] C. Cacciapuoti, K. Pankrashkin, A. Posilicano, *Self-adjoint indefinite Laplacians*, arXiv:1611.00696v3, https://arxiv.org/pdf/1611.00696v3, Theorems 1, 3 and Lemma 9.

[P26] K. Pankrashkin, *A self-adjoint indefinite Laplacian with a large essential spectrum*, arXiv:2611.36111v1, https://arxiv.org/html/2611.36111v1, Theorem 1 and Corollaries 2–3. An actual cylindrical open patch gives an essential half-line with endpoint zero; two opposite orientations give the whole line. This is exact geometric antecedent, not covered anew in priority.

[R27] Rotational finite-type parent, published immutable https://github.com/blakestone-x/math/blob/6daa3c7bebb65185dd4c5a3568e5d06927ab6748/Mathematical-Physics/CacciapuotiPankrashkin-CriticalIndefiniteLaplacian-ParabolicRevolutionInterfaces-ExactDiscreteEssentialLadders-FiniteTypePhase-20270102/proof.md. Its §§2–3 prove the normalized boundary/Fredholm equivalence and exact Weyl subprincipal cancellation for any smooth closed interface, independently of the subsequent use of angular sectors.

[T27] Transverse nonaxisymmetric parent, *Exact critical essential spectrum on general finite-type parabolic convex interfaces*, published immutable https://github.com/blakestone-x/math/blob/d28b6a865e8512f07b1731830781781db1c83dac/Mathematical-Physics/CacciapuotiPankrashkin-BoutetGrigisHelffer-NonAxisymmetricParabolicInterfaces-ExactCriticalEssentialBands-DoubleCharacteristicGeometry-20270102/proof.md, proof blob 433091b4ea9e2c7009e5e5fd5b359db9fecade24, PDF blob 41ae033f4ae0cdd0a42d8c48dcaf8b547d7559a1. It covers finite parabolic curves everywhere transverse to the null principal line, arbitrary smooth potential and container, and verifies the BGH parametrix, weak-null localization and strong packet method. We restate all extensions here precisely.

[BGH] L. Boutet de Monvel, A. Grigis, B. Helffer, *Paramétrixes d'opérateurs pseudo-différentiels à caractéristiques multiples*, Astérisque 34–35 (1976), 93–121, https://www.numdam.org/item/JEDP_1975____93_0.pdf, Theorem (5.21), printed pp.116–117 and proof pp.117–118. The hypothesis is a smooth conic characteristic submanifold and transverse ellipticity of degree \(k\); no constant-rank hypothesis on its restricted symplectic form is imposed. The introductory definition on printed p.93 explicitly takes a smooth cone of codimension \(p\) without requiring a symplectic cone, and the quadratic corollary on printed pp.118–119 states that constancy of the restricted symplectic rank is not needed. In particular for a transversally elliptic degree-one scalar operator vanishing quadratically on its characteristic cone, invertibility of all localized polynomial normal operators on the full tangent Schwartz space implies a left parametrix in class \(\mathrm{OPS}^{-1,-2}\), which maps \(H^s\) into \(H^{s+1-2/2}=H^s\), hence is bounded on \(L^2\), modulo smoothing. The proof patches the local constructions by partition of unity. The localized operator is the degree-\(k\) transverse Taylor polynomial of the principal symbol plus lower homogeneous-symbol contributions of the appropriate degree, quantized in the full coordinate tangent variables; for the classical quadratic case in half-density Weyl convention this is the ordinary Weyl quantization of the quadratic Taylor term plus the subprincipal scalar. This full localized form makes sense through characteristic rank changes; no choice of a symplectic normal bundle of constant rank is required. This is the exact classical calculus used below.

We use the following parts of [R27] and [T27] without modification. On boundary \(L^2(\Sigma)\) with half-density Weyl symbols define
\[
 P=-\overline{\Lambda^{1/2}(D_-^0-D_+^0)\Lambda^{1/2}},
 \quad \Lambda=(1-\Delta_\Sigma)^{1/2}.
\]
Equivalently \(P\) is the negative of the normalized critical harmonic DtN difference. Their exact graph argument gives
\[
 \sigma_{\rm ess}(A+V)=-\sigma_{\rm ess}(P-M_v).
 \tag{7}
\]
Here the minus of a set is its reflection through zero. This equality follows after removal of decoupled Dirichlet poles by finite-rank shifts, from exact graph Fredholm equivalence with normalized Poisson maps of principal squared symbol \(1/2\) on each side. It covers arbitrary container and smooth potentials. The actual [CPP] Lemma9 gives the smooth core of the symmetric boundary order-one operator.

Its invariant principal and subprincipal symbols are
\[
 p_1(x,\xi)=\frac{\kappa_0(x)|\xi(e_1)|^2+
                  \kappa_1(x)|\xi(e_0)|^2}{|\xi|},\qquad
 p_{\rm sub}=0,
 \tag{8}
\]
in any local orthonormal principal frame near a zero component. The exact vanishing subprincipal is the normal-reversal half-density Riccati argument in [R27] §3: the outward harmonic DtN degree-minus-one terms agree, the degree-zero curvature terms have opposite sign, and the first Weyl brackets of the symmetric normalizing \(\Lambda^{1/2}\) factors cancel. This sign agrees with \(P\ge0\) to principal order for positive curvatures. The present proof adds no additional term to that cancellation.

In the present geometric class, \(P\) is again nonnegative modulo compact:
\[
 P=\sum_\nu C_\nu^*C_\nu+K,\qquad K\text{ compact bounded},
 \tag{9}
\]
on smooth functions, extending its semibounded form. On curve neighborhoods use the smooth signed root \(f^{m_j}\sqrt{\kappa_0/f^{2m_j}}\); on strictly convex regions use the smooth positive square root of the relevant curvature form, as in [R27]. Near an isolated nondegenerate zero, even without a smooth scalar root, the smooth nonnegative curvature has a sum of squares representation: Taylor's integral formula in local coordinates writes it as \(X^T H(X)X\) with \(H(X)=\int_0^1(1-t)D^2\kappa_0(tX)\,dt\), smooth positive definite on a small neighborhood. Its positive smooth matrix square root yields \(\kappa_0=\sum_\alpha F_\alpha^2\) for smooth real functions \(F_\alpha\). Thus the nonnegative principal symbol (8) is locally a finite smooth sum of squares of real homogeneous degree-one-half symbols in all cases. A partition by squares and symmetric half-density Weyl quantization of the local summands gives (9), since their squares have zero subprincipal and (8) has zero subprincipal, leaving a compact order-minus-one difference. This ensures that any normalized weak-null approximate eigenvector sequence of \(P\) has nonnegative limiting energy. Bounded smooth multiplication preserves its closed operator domain by the bounded order-zero commutator and the [CPP] core.

## 3. One local coordinate choice valid at all characteristic ranks

Fix a parabolic point \(p\) (on a curve or isolated). Let \(e_0,e_1\) be a smooth local orthonormal principal frame. Take a short smooth transverse segment through \(p\) with tangent \(e_1(p)\) at \(p\), parameterized by arclength \(y\) near the point; flow the unit vector field \(e_0\) for time \(x\) from this segment. Since the segment is transverse to \(e_0\), \((x,y)\) are valid smooth coordinates near \(p=(0,0)\), with coordinate metric the identity at the origin and exactly
\[
 e_0=\partial_x,\qquad \xi(e_0)=\tau
 \quad\text{for }\xi=\tau\,dx+\eta\,dy .
 \tag{10}
\]
This coordinate system does not use the zero-curvature curve as initial segment, so it remains valid when the principal direction is tangent to that curve. At the point, the characteristic covector is \(\eta\,dy\), \(\eta\ne0\), with norm \(|\eta|\).

Consider first a quadratic parabolic curve, with signed distance \(f\). Its characteristic cone near the point is
\[
 \mathcal C=\{f(x,y)=0,\ \tau=0,\ \eta\ne0\}.
 \tag{11}
\]
It is a smooth conic submanifold of codimension two regardless of tangency: the differential of \(f\) has nonzero position part, while the differential of \(\tau\) has nonzero independent cotangent part. Write \(\alpha=(\partial_x f)(p)=\langle e_0,N_C\rangle\), \(\beta=(\partial_y f)(p)=\langle e_1,N_C\rangle\), so \(\alpha^2+\beta^2=1\). With the full linearized coordinate variables \(X,Y,\Xi,\Upsilon\), the exact quadratic Taylor term of \(p_1\) at \((p,0,\eta)\) is
\[
 q=A(\alpha X+\beta Y)^2+K_1\Xi^2,\qquad
 A=a_j(p)|\eta|,\quad K_1=\kappa_1(p)/|\eta|.
 \tag{12}
\]
Indeed the first summand in (8) has curvature zero to second order, and its cotangent factor at the point is \(|\eta|\). The second has \(\tau^2\) exactly from (10) and denominator \(|\eta|\). All coefficient variations contribute only higher-order terms, and there is no \(\Upsilon\) term. The transverse quadratic is positive definite in the independent variables \((f,\tau)\). Hence the principal symbol is transversally elliptic of order two along this cone, in the precise normalized-distance sense of [BGH]: locally in a conic chart it is bounded below by a constant times \(|\xi|(f^2+(\tau/|\xi|)^2)\), comparable to \(|\xi|\) times squared distance on the cosphere. This holds regardless of symplectic rank. The cone is symplectic at \(\alpha\ne0\), and its restriction may be degenerate at \(\alpha=0\); equivalently the Poisson bracket between its defining functions is \(\{f,\tau\}\) up to sign \(=\partial_x f=\alpha\). But no rank assumption is needed by [BGH].

For an isolated point \(p=q_i\), write the quadratic curvature Taylor term
\[
 \kappa_0(x,y)=a x^2+2cxy+d y^2+O(|(x,y)|^3),\quad
 a>0,\ d-c^2/a>0 .
\]
Its characteristic cone is \(\{x=y=\tau=0,\eta\ne0\}\), a smooth cone of codimension three. The normalized squared distance is locally comparable to \(x^2+y^2+(\tau/|\xi|)^2\), and the same argument proves transverse ellipticity of order two. The full quadratic normal polynomial at \((p,0,\eta)\) is
\[
 q=|\eta|(aX^2+2cXY+dY^2)+
                     (\kappa_1(p)/|\eta|)\Xi^2.
 \tag{13}
\]
Again no \(\Upsilon\) appears. There is no assumption that this cone is symplectic (its dimension is one).

For \(P-M_v-E\) the localized normal differential operator is, in the [BGH] full-coordinate convention, the Weyl quantization of (12) or (13), minus \(v(p)+E\) by (8). There are no mixed position/momentum terms in these coordinates, so the normal models are also unchanged if the polynomial is written with derivatives already on the right. The full-coordinate convention is crucial at rank-changing points: prematurely discarding the variable \(Y\) would incorrectly replace a continuous normal spectrum by a zero-frequency oscillator ladder.

## 4. Exact normal spectral sets and Schwartz inverses

We analyze the full models on \(L^2(\mathbb R_X\times\mathbb R_Y)\), initially on Schwartz. The assertions here include invertibility in the Schwartz and tempered sense used by [BGH], not only a formal spectrum.

For a quadratic curve, at \(\alpha\ne0\) change \(X\) to \(X+\beta Y/\alpha\) by a unitary measure-preserving linear shear (preserving Schwartz). Since \(D_X\) is unchanged, (12) becomes
\[
 K_1 D_X^2+A\alpha^2 X^2
\]
acting in \(X\) and as the identity in \(Y\). Its spectrum is the exact oscillator ladder \(\omega(2\ell+1)\), \(\ell\ge0\), where
\(\omega=|\alpha|\sqrt{AK_1}=|\alpha|\sqrt{a_j(p)\kappa_1(p)}\).
Each level has Schwartz eigenfunctions in \(X\) times arbitrary Schwartz functions in \(Y\). At \(\alpha=0\) the operator is
\[
 K_1 D_X^2+A\beta^2Y^2,\qquad \beta^2=1.
\]
A Fourier transform in \(X\) gives multiplication by \(K_1\Xi^2+AY^2\), so the exact spectrum is \([0,\infty)\). This is a truly different localized normal operator, not an oscillator obtained by substituting zero frequency into the transverse formula. Subtracting \(v(p)+E\), the localized operator is invertible precisely outside the corresponding shifted set.

For an isolated point apply the shear \(X\mapsto X+(c/a)Y\) to (13), giving
\[
 \frac{\kappa_1(p)}{|\eta|}D_X^2+
        |\eta|aX^2+|\eta|(d-c^2/a)Y^2.
\]
The oscillator in \(X\) has eigenvalues \(\omega^*(2\ell+1)\), with
\(\omega^*=\sqrt{a\kappa_1(p)}\); here \(a=\frac12\operatorname{Hess}_\Sigma\kappa_0[e_0,e_0]\) because the first derivative of the nonnegative curvature vanishes at the minimum and the \(x\)-coordinate velocity at the origin is \(e_0\). The positive multiplication term in \(Y\) fills each band from its oscillator level to \(+\infty\), so the total exact normal spectrum is \([\omega^*,\infty)\). In particular the endpoint does not depend on the complementary positive coefficient \(d-c^2/a\), provided it is positive as assumed.

For completeness, all inverses needed here preserve Schwartz space. In the nonzero-bracket curve case, expansion in the Hermite eigenbasis in \(X\) identifies Schwartz functions with sequences of Schwartz functions in \(Y\) rapidly decreasing in the Hermite index with all \(Y\)-seminorms; this standard identification follows by applying arbitrary powers of the \(X\)-oscillator and derivatives/weights in \(Y\). The reciprocal of the shifted oscillator eigenvalue grows at most polynomially (indeed decays like \(1/\ell\) at large \(\ell\)) when the denominator is nonzero at all levels, and acts diagonally on these sequences. The linear shear preserves Schwartz. At a zero-bracket curve point, outside the half-line means \(E+v(p)<0\); the reciprocal polynomial in \((\Xi,Y)\) is then smooth with all derivatives of at most polynomial growth, so the Fourier-multiplier inverse preserves Schwartz. At an isolated point, outside the half-line means \(E+v(p)<\omega^*\). After the shear, the reciprocal in the Hermite/Y representation is
\[
 \frac1{\omega^*(2\ell+1)+|\eta|(d-c^2/a)Y^2-v(p)-E}.
\]
Its denominator is uniformly positive and grows quadratically in \(Y\) and linearly in \(\ell\); every \(Y\) derivative is uniformly polynomially bounded in \((Y,\ell)\), so it continuously preserves the joint rapid-decay seminorms. All these inverses extend to tempered distributions by the corresponding duality (the models and their inverses are self-adjoint in the natural \(L^2\) realization). Thus they satisfy the localized inverse condition of the actual [BGH] theorem. Conversely every point of the listed normal spectra admits Schwartz unit approximate eigenvectors: oscillator eigenfunctions times a fixed Schwartz factor in \(Y\) for the transverse ladder; in the multiplication representation, smooth packets concentrated near a point of the polynomial level set; in the isolated case, the lowest Hermite function times a smooth \(Y\)-packet concentrated at a point where the quadratic contribution produces the prescribed nonnegative excess. All approximations can have arbitrarily small residual.

We emphasize uniformity at bracket-zero points. Suppose a real \(E\) is outside the proposed global essential set for \(P-M_v\). At any tangent quadratic point, \(E+v(p)<0\). By compactness of the zero-bracket subset and continuity of \(v\), there is a neighborhood on its characteristic cosphere on which \(E+v\le-\delta<0\) for a fixed \(\delta\). All the unshifted normal operators on this neighborhood are nonnegative, independently of the bracket, so their \(L^2\) shifted inverse norms are bounded by \(\delta^{-1}\), without invoking the singular shear \(\beta/\alpha\) uniformly. On the complement the bracket has magnitude bounded away from zero; \(\omega\) is continuous positive with a positive lower bound, so the oscillator gaps to this fixed \(E\) are uniform (only finitely many levels can approach it). The isolated points are finite and the positive gaps there are uniform. The cosphere normalization \(|\eta|\) varies over a compact region bounded above and below; by homogeneity the localized normal spectral sets are independent of its magnitude, as the formulas show. This verifies uniform lower bounds through rank changes. The smooth parametric construction in [BGH] §4 and Theorem5.21 then applies to the full cone (no rank-constant requirement), using its smooth normal defining forms and transverse ellipticity verified in §3. There is no assumption that the shear or oscillator eigenbasis itself varies smoothly through a tangent point.

## 5. Coherent packets give all quadratic and isolated inclusions

Fix a parabolic point and the coordinates of §3. For a fixed Schwartz function \(\Phi(X,Y)\), define the local normalized half-density
\[
 u_h(x,y)=h^{-1/2} e^{iy/h}\Phi(x/\sqrt h,y/\sqrt h)
\]
with a fixed smooth chart cutoff equal to one near the point; restore the coordinate volume factor when returning to the boundary Hilbert space. It has norm tending to \(\|\Phi\|_2\), is weak-null by concentration, and belongs to the smooth core. For \(|\eta|=1\), \(\mathcal N\) denoting the normal polynomial operator in (12) or (13), the exact test limit is
\[
 \|P u_h- (\mathcal N\Phi)_h\|_2\to0.
 \tag{14}
\]
Indeed in the modulated and rescaled coordinate Weyl variables \((X,Y;\Xi,\Upsilon)\) the symbol is
\[
 h^{-1}p_1(\sqrt h X,\sqrt h Y;\
                         \sqrt h\Xi,1+\sqrt h\Upsilon).
\]
By homogeneity and the Taylor calculation in §3 it converges on every compact rescaled set, with all derivatives, to (12) or (13) at \(\eta=1\). For clarity the strong action, rather than just a formal symbol pointwise limit, follows from the same robust packet estimate in [T27] §4: restrict relative cotangent variables \(|\sqrt h\Xi|<1/2,\ |1+\sqrt h\Upsilon-1|<1/2\) by a smooth cutoff equal to one in a smaller rectangle, where the denominator in (8) is smooth uniformly bounded above and below on the physical chart. The complementary output on fixed Schwartz inputs is \(O(h^N)\) after any fixed Sobolev loss, for arbitrary \(N\), by the midpoint Fourier-kernel estimate: if input relative frequency lies in a smaller rectangle but the average of input/output frequencies is outside, their difference is at least \(c/h\), and integrating by parts arbitrarily many times in compact position gives rapid decay. Outside the smaller input rectangle, the fixed Schwartz transform is already rapidly small in the rescaled frequencies \((\sqrt h\,\xi_x,\sqrt h(\xi_y-h^{-1}))\). Fixed spatial cutoff tails are likewise negligible. Inside the rectangle, the fact that \(\kappa_0\) vanishes to order at least two at the point yields uniform polynomial bounds for every derivative of \(h^{-1}\kappa_0(\sqrt h X,\sqrt h Y)\), with derivatives of order zero and one controlled by the vanishing. The momentum part uses \((h^{-1})(\sqrt h\Xi)^2=\Xi^2\), and all remaining factors and their scaled derivatives have uniform polynomial bounds. Therefore integration by parts in the ordinary parameter-one Weyl kernel on a fixed Schwartz test gives integrable polynomial domination and strong \(L^2\) convergence of the symbol action. The order-minus-one remainder from (8) and all off-chart smooth kernels act compactly on these weak-null packets and tend to zero. This proves (14) by the explicit full coherent-state limit, whether the normal quadratic quantization has a discrete or continuous spectrum. The normal symbol ordering is precisely the half-density Weyl ordering, and no additional subprincipal term remains.

Multiplication by \(v-v(p)\) acts negligibly. Choose fixed normalized Schwartz exact or approximate normal eigenvectors from §4 with residual tending to zero, and for each such test choose \(h\) sufficiently small to satisfy (14) and the weak concentration estimates. A diagonal sequence gives a normalized singular Weyl sequence for \(P-M_v\) at every point of the shifted normal spectrum. More explicitly, for each chosen test with residual \(<1/n\), require the packet norm error and operator-action error \(<1/n\), potential error \(<1/n\), and its mass outside a physical ball of radius \(1/n\) about \(p\) to be \(<1/n\); these are possible since the test is fixed before choosing \(h_n\to0\). The resulting sequence is weak-null and gives the residual tending to zero even if the transverse normalized model has only continuous spectrum. This proves all quadratic curve and isolated point inclusions in (4) after (7).

## 6. Higher finite-type curves without any transversality

Fix \(p\in C_j\) with \(m=m_j\ge2\) and the same flow coordinates (10) centered at \(p\), whether or not \(e_0\) is tangent to the curve. For prescribed \(L>0\), choose a physical packet center \(p_h\) with signed distance to the curve
\[
 f(p_h)=(Lh/a_j(p))^{1/(2m)}
\]
and \(p_h\to p\), e.g. along an intrinsic unit normal geodesic to the curve. For \(L=0\) choose \(p_h=p\). In flow coordinates denote this center by \((x_h,y_h)\), and put \(w_h=h^\gamma\) with \(1/(2m)<\gamma<1/2\). Take a fixed normalized smooth compactly supported (or Schwartz) test \(\Phi\) in two variables and the half-density packet
\[
 u_h=w_h^{-1}e^{iy/h}
       \Phi((x-x_h)/w_h,(y-y_h)/w_h)
\]
with a fixed chart cutoff as before. Crucially \(y\) is the flow label, so the imposed phase has exactly zero \(e_0\)-component throughout the chart, even at a tangent curve point.

Then \(\|(P-L)u_h\|\to0\). Here the rescaled relative cotangent variables are \((h\Xi/w_h,1+h\Upsilon/w_h)\), and \(\xi(e_0)=h\Xi/w_h\) exactly. The rescaled momentum term is bounded by \(C(h/w_h^2)\Xi^2\to0\) locally. For the positional term, \(f(p_h+w_h(X,Y))=f(p_h)+O(w_h|(X,Y)|)\) in coordinates, with \(w_h/f(p_h)\to0\) if \(L>0\). The curvature factorization (1) extends with a smooth positive coefficient to the chart. Thus \(h^{-1}\kappa_0\) tends locally to \(L\), or to zero when \(L=0\) since \(w_h^{2m}/h\to0\). The norm of \(dy\) tends to one at the limiting center, so the remaining cotangent factor in the position principal term tends to one. These symbol limits hold with all derivatives on compacts. Uniform polynomial derivative bounds follow in the same way as §5: \(h^{-1}|f|^{2m}\le C(1+|(X,Y)|^{2m})\) because \(f(p_h)^{2m}/h=O(1)\) and \(w_h^{2m}/h\le C\), with the same bound for its rescaled derivatives by the smooth factor and chain rule; \(h/w_h^2\le1\); relative-frequency cutoffs keep the denominator away from zero. The Fourier-complement argument is identical, since \(w_h\) has positive exponent \(<1/2\), hence \(w_h/h\to\infty\), and the same fixed Schwartz integration-by-parts proves the asserted \(L^2\) norm limit. Weak-null normalization and potential convergence give singular Weyl sequences at \(L-v(p)\) for \(P-M_v\). Union over \(p\) and \(L\ge0\) gives exactly the higher-type proposed half-lines in (4). This requires neither principal-line transversality nor a symplectic normal classification at the higher-order curve.

## 7. Converse: all ranks simultaneously

Let \(E\) lie outside the reflected union in (4), the proposed essential set of \(P-M_v\). Suppose a unit weak-null approximate eigenvector sequence \(u_n\) exists. The localization argument of [T27] §5 works without any transversality information: by (9), \(P\) is semibounded and the sequence has bounded upper form energy. Use a finite partition with squares summing to one, each piece near one zero component (curve or isolated point), or strictly convex away from them. The double-commutator IMS error is bounded (order minus one); hence every localized piece has bounded upper form energy. The strictly convex regions have strictly elliptic principal symbol, so localized \(H^{1/2}\) bounds by sharp Gårding and the compact Sobolev embedding give strong norm convergence to zero there. If a fixed cutoff \(\chi\) is constant near all zero components and varies only in such strictly convex regions, then
\[
 \|[P,\chi]u_n\|\to0.
\]
The order-zero commutator symbol is supported over \(d\chi\); after inserting a cutoff there, its action tends to zero by the strong local norm convergence; the residual is order minus one compact and tends to zero on weak-null vectors. These arguments and domain multiplication are justified by the smooth graph core and bounded commutator as in [T27].

Some zero component therefore supports a sequence of normalized localized vectors \(w_n\) which remain weak-null and satisfy \((P-M_v-E)w_n\to0\), concentrating in every fixed neighborhood of that component. Their cutoffs are one near that component, supported away from the others, varying only in the strictly convex region.

For a chosen higher-order curve, \(E<-\max_C v\) by the exclusion of its half-line. Then \(\limsup\langle Pw_n,w_n\rangle\le E+\max_Cv<0\) by concentration and continuity, contradicting (9).

For a chosen quadratic curve or isolated nondegenerate point, let \(\rho\ge0\) be a smooth function vanishing on a whole neighborhood of the support of its cutoff \(\chi\), and positive on every other zero component. Set
\[
 T=P-M_v-E+\Lambda^{1/2}M_\rho\Lambda^{1/2}.
\]
Its only characteristic cone is over the selected component, with the exact same principal and subprincipal symbols near that cone. This cone is smooth and transversally elliptic of degree two, *including bracket-zero points*, by §3. The full localized normal operators are (12) or (13) quantized and shifted. At every characteristic point they are invertible in the full Schwartz sense by §4, with uniform lower bounds across rank changes as there proved. The scalar operator is order one, classical, with principal vanishing quadratically and no fractional degree-one-half term (if the theorem's notation includes such a term, it is identically zero). All hypotheses of the actual [BGH] Theorem5.21 hold, independent of symplectic rank. Thus a global bounded left parametrix modulo smoothing exists:
\[
 QT=I+S,\quad Q:L^2\to L^2\text{ bounded},\quad S\text{ smoothing}.
\]
The additional ellipticizing term on the localized sequence tends to zero, because \(M_\rho\Lambda^{1/2}M_\chi\) is smoothing by separated supports, and the remaining left \(\Lambda^{1/2}\) preserves smoothing. Approximate the original domain vectors by smooth core functions in the graph norm and multiply by \(\chi\); bounded commutator and the separated-support smoothing term give graph-norm approximation for \(T\). Consequently the parametrix applies to \(w_n\), giving \(w_n=QT w_n-Sw_n\to0\) in norm, contradiction. This excludes all remaining energies outside (4), proving the theorem with (7).

## 8. Exact isolated-point example

For (5), write \(F=x^2+y^2+z^4+\varepsilon y^2z^2\). Its Hessian is diagonal in the \(x\) direction with value two, and the remaining block is
\[
 \begin{pmatrix}
 2+2\varepsilon z^2&4\varepsilon yz\\
 4\varepsilon yz&12z^2+2\varepsilon y^2
 \end{pmatrix}.
\]
The block determinant is exactly
\[
 24z^2(1+\varepsilon z^2)+4\varepsilon y^2(1-3\varepsilon z^2).
\]
On the slab \(|z|\le1\) this is strictly positive except at \(y=z=0\), since \(0<\varepsilon<1/3\). The Hessian is positive semidefinite throughout the slab and positive definite off that line. The sublevel body lies in the slab and is convex: every line segment joining points of the body stays within the slab, where the restriction of \(F\) to the segment is convex. The boundary level one is smooth because \(\nabla F=0\) only at the origin, and it is compact. Away from \(y=z=0\) the positive definite Hessian gives strictly positive curvature of the regular level hypersurface in all tangent directions. Its only parabolic points are therefore \((\pm1,0,0)\), where the tangent plane has \(y,z\) axes and the outward second fundamental form has diagonal \((1,0)\).

In local boundary graph \(x=\pm\sqrt{1-y^2-z^4-\varepsilon y^2z^2}\), the derivatives satisfy \(x_y=O(|(y,z)|)\) and \(x_z=O(|(y,z)|^3)\). Tangent basis vectors are \(v_y=(x_y,1,0)\), \(v_z=(x_z,0,1)\), with induced metric \(I+O(|(y,z)|^2)\), cross term \(O(|(y,z)|^4)\), and \(zz\) metric entry \(1+O(|(y,z)|^6)\). The outward second fundamental form is \(D^2F\) restricted to this tangent basis divided by \(|\nabla F|=2+O(|(y,z)|^2)\), uniformly at both points. Its \(zz\) entry is
\[
 6z^2+\varepsilon y^2+O(|(y,z)|^4),
\]
the \(yz\) entry is \(O(|(y,z)|^2)\), and the \(yy\) entry is \(1+O(|(y,z)|^2)\). Hence the smaller generalized principal eigenvalue relative to the induced metric is
\(\kappa_0=6z^2+\varepsilon y^2+O(|(y,z)|^4)\): the off-diagonal correction to the small eigenvalue is quadratic in the \(O(|(y,z)|^2)\) mixed entry, and the large eigenvalue stays near one. This can also be seen directly from the two-by-two generalized characteristic determinant, solving for the smaller root. The intrinsic Hessian at the point agrees with the coordinate Hessian because the first derivative vanishes and the tangent coordinates are orthonormal at the point. Thus its minimum is nondegenerate, \(e_0=\pm\partial_z\), \(\kappa_1=1\), and \(a=\frac12\operatorname{Hess}\kappa_0[e_0,e_0]=6\). Formula (3) gives \(\omega^*=\sqrt6\) at each point. Applying (4) with \(v=0\) proves (6).

## 9. Prior and audit

- [CPP] actual v3 Lemma9 and Theorem3; [P26] actual November cylinder theorem; [BGH] actual original definition printed p.93, theorem pp.116–118, and quadratic paragraph pp.118–119 explicitly allowing varying symplectic rank. General calculus credited. [R27] immutable actual publication above; [T27] actual immutable publication pinned above.
- Current external priority gate: 2027-01-02 16:26 UTC fresh independent native normalized rankings AIRR 5,406 live and WRS 14,045 cached (live HTTP403), separate exact isolated curvature minimum/tangent null direction/characteristic rank change/critical contrast queries, no matching geometric result. Direct current final16:28 exact parabolic and critical contrast terms found only Pankrashkin cylindrical half-line, CPP strict convex/flat case, Tomáš Faikl's two-dimensional constant-curvature tubular geometry (J Phys A DOI10.1088/1751-8121/ad9dc5, critical zero) and classical BGH criterion. Scope GREEN; exact own and three independent audit receipts below.
- Independent mathematical cold audits recorded below.

### Further exact receipts (mathematical body unchanged)
- Own canonical d28b6a865e8512f07b1731830781781db1c83dac, full nontruncated subtrees Analysis4,284, Functional-Analysis351, Mathematical-Physics3,752, Spectral-Theory88. Semantic aliases metamaterial, indefinite Laplacian, Cacciapuoti, parabolic interface, BoutetGrigis, symplectic rank change found only the three published distinct parent manuscripts, no rank-change/isolated extension. [R27] and [T27] exact immutable pins above.
- Prior independent cold HARD at 34,365 bytes: exact flow coordinates, smooth codimension-two and codimension-three characteristic cones, full normal shear and Schwartz/tempered inverses including tangent multiplication, uniform gaps across rank change, fixed test/diagonal coherent packet convergence, higher-type arbitrary-direction packet parameters, localized elliptic modification and compact parametrix graph argument, explicit convexity and generalized curvature expansion all independently reconstructed under the actual pinned parents and [BGH] rank-independent theorem. Current exact native and direct gate already recorded.
- Optional independent exact symbolic curvature diagnostic /agent_notes/CacciapuotiPankrashkin-IsolatedParabolicPoint-ExactCurvatureDiagnostic.py, 1,048 bytes, executed with SymPy and passed: exact Hessian block determinant and generalized shape determinant leading coefficient h²=εY²+6Z²−q; κ₁(0)=1. Not a proof dependency, since the analytic curvature calculation appears in §8. 

- Discovery independent cold HARD at 34,365 bytes: verified smooth conic arbitrary-rank BGH normal model, exact flow coordinates, full X/Y oscillator/Fourier/Schwartz inverse and isolated Y-multiplication, uniform negative gap near bracket zero, fixed-test coherent then diagonal packet, higher-type nontransverse flow scaling, local elliptic modification and compact graph remainder, explicit Hessian determinant and shape expansion εy²+6z². No gap under actual pinned parents. 

- Root independent cold HARD at 36,418 bytes: smooth cones at varying bracket and isolated codimension three, full localized quadratic expansion/shear and Schwartz inverses, uniform negative tangent margin, coherent fixed-test/diagonal and higher-order arbitrary-tangent packet convergence, isolated positive-Hessian square decomposition, compact IMS and localized elliptic [BGH] converse, exact convex ε-level curvature all reconstructed. Three independent mathematical gates complete; no mathematical edits after audit. Frozen ready for repository release with exact SymPy diagnostic above.

# The ninth Busemann–Petty problem: quadratic shadow variance and finite-band local rigidity

**Blake Stone — January 1, 2027**

## Abstract

The ninth question in Busemann and Petty's 1956 problem list asks whether a centrally symmetric convex body other than an ellipsoid can have constant ratio between a certain transversal projection area and central section area. Equivalently, its projection and intersection bodies would have to be homothetic. Linearizing this homothety condition near the Euclidean ball gives no obstruction: the two bodies have identical first variation for every radial deformation. We derive its uniformly valid second-order term as the equatorial squared norm of a normal derivative after removal of its linear component. For even spherical polynomials this quadratic variance can be constant only for degree at most two, by an explicit nonvanishing highest harmonic coefficient. Consequently, in every fixed finite spherical-harmonic bandwidth and every dimension at least three, the ball is locally the only solution among bodies with radial or support function in that bandwidth, up to scale. More generally, for any fixed real power of a positive finite-band spherical polynomial as radial or support function, every solution sufficiently near a ball is an ellipsoid; this includes polynomial gauge powers and families with nonround ellipsoid branches. We also prove a sharp quadratic order of directional oscillation on each finite-dimensional normalized harmonic space. The exact finite-band neighborhood result uses analytic curve selection and analytic affine normalization to handle deformations initially tangent to the ellipsoid family. No complete arbitrary smooth or global solution of the ninth problem is claimed.

## 1. Original question, notation and affine equivalence

Busemann–Petty, [Problems on convex bodies, Math. Scand. 4 (1956), 88–94](https://journals.msp.org/mscand/article/download/2869/2868/2900), Problem 9 at printed pp. 92–93, and Klee, [Unsolved problems in intuitive geometry (1960), K16, p. 46](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=50), consider an origin-symmetric convex body \(K\subset\mathbb R^n\). For a fixed boundary point \(p\), choose the central hyperplane section maximizing the volume of the cone with apex \(p\). Take the volume of the projection onto this hyperplane in the direction \(p\), divided by the volume of the central section. The question is whether this ratio can be constant, simultaneously over all such pairs, for a nonellipsoidal body. The authors observe that the ratio is always at least one; equality identically is the classical characterizing plane-shadow-boundary situation. Here \(n\ge3\). We do not make a claim in dimension two.

Write
\[
 A_K(u)=\operatorname{vol}_{n-1}(K\cap u^\perp),\quad
 b_K(u)=\operatorname{vol}_{n-1}(K|u^\perp),\qquad |u|=1,
 \tag{1}
\]
where the latter projection is orthogonal. Thus the intersection body \(IK\) has radial function \(A_K\), and the projection body \(\Pi K\) has support function \(b_K\). These are the standard intersection and projection operators; Busemann's section theorem gives convexity of \(IK\).

Fix \(p\in\partial K\), \(p\ne0\), and put \(e=p/|p|\). The cone based on \(K\cap u^\perp\) has volume \(A_K(u)|p\cdot u|/n\). The maximal volume over \(u\) is consequently \(|p|h_{IK}(e)/n\): by central symmetry, the maximum of \(A_K(u)|e\cdot u|\) is the support function. At any maximizing direction, \(p\cdot u\ne0\) (some direction has a strictly positive cone volume). The projection onto \(u^\perp\) along \(e\) factors into the orthogonal projection onto \(e^\perp\) followed by an invertible linear map of hyperplanes. The latter has absolute determinant \(1/|u\cdot e|\): its inverse is the orthogonal projection of \(u^\perp\) onto \(e^\perp\), with area Jacobian \(|u\cdot e|\). Therefore its projected area divided by \(A_K(u)\) is
\[
      \frac{b_K(e)}{A_K(u)|e\cdot u|}
      =\frac{h_{\Pi K}(e)}{h_{IK}(e)}.
 \tag{2}
\]
This shows in particular independence of the choice of maximizing section for fixed \(p\). Each direction \(e\) occurs as a radial boundary direction. Thus the exact constant-ratio condition in Problem 9 is
\[
                   \Pi K=\lambda IK
 \quad\text{for some scalar }\lambda\ge1.
 \tag{3}
\]
Indeed the image of a central section in a projection always has at most the projected area of the whole body, so (2) is at least one. Equivalently, \(h_{\Pi K}\ge h_{IK}\).

Condition (3) is affine invariant. For any invertible linear map \(T\), section and projection Jacobians give the standard identities
\[
   I(TK)=|\det T|\,T^{-T}IK,\qquad
   \Pi(TK)=|\det T|\,T^{-T}\Pi K .
 \tag{4}
\]
For completeness, if \(|u|=1\), the section Jacobian of \(T\) on the hyperplane normal to \(T^T u\) is \(|\det T|/|T^T u|\). This proves the radial covariance of \(IK\). For the projection body, use the elementary identity \(b_K(u)=\frac12\int_{\partial K}|u\cdot \nu|\,d\mathcal H^{n-1}\), valid for convex bodies, and the transformation of oriented surface elements by \(\det(T)T^{-T}\). This gives \(h_{\Pi(TK)}(u)=|\det T|h_{\Pi K}(T^{-1}u)\) and proves the second identity. The ball satisfies (3) with \(\lambda=1\), and (4) gives this for every centered ellipsoid.

We prove the following scoped result.

**Theorem 1 (finite-band local rigidity).** For each \(n\ge3\) and each finite integer \(M\ge0\), there exists a neighborhood of the unit ball in the finite-dimensional space of origin-symmetric radial functions which are restrictions of polynomials of degree at most \(M\), such that every convex body in this neighborhood satisfying (3) is a Euclidean ball, up to scale. Equivalently, under this fixed radial bandwidth bound there are no genuinely nonellipsoidal solutions arbitrarily close to a ball. By (4) the same conclusion up to affine transformation holds for bodies which have such a radial representation in suitable affine coordinates.

(The finite-band class in the stated coordinates contains no nonround ellipsoids, as verified in Section 5.) The question for a general \(C^\infty\) convex body even arbitrarily close to the ball is not answered by this theorem.

Let \(\mathcal P^{\rm even}_M\) be the space of even spherical polynomial restrictions of degree at most \(M\), and let \(\mathcal P^0_M\) be its subspace with spherical harmonics of degrees zero and two absent. Write \(\operatorname{osc}g=\max g-\min g\). We further prove:

**Theorem 2 (sharp second-order band estimate).** For every \(M\ge4\) and \(n\ge3\) there are constants \(c,C,\epsilon>0\) depending only on \(M,n\) such that, if \(K\) has radial function \(1+f\) with \(f\in\mathcal P^0_M\) and \(\|f\|_{C^2}\le\epsilon\), then
\[
 c\|f\|_{C^2}^2
 \le
 \operatorname{osc}_{u\in S^{n-1}}
       \frac{h_{\Pi K}(u)}{h_{IK}(u)}
 \le C\|f\|_{C^2}^2 .
 \tag{5}
\]
In a nontrivial band this quadratic order cannot be improved to a uniformly stronger power less than two: along any fixed nonzero \(f_0\in\mathcal P^0_M\), the ratio oscillation is asymptotic to a strictly positive multiple of \(t^2\) for radial functions \(1+t f_0\). Both inequalities concern **oscillation** rather than the average gap.

## 2. Uniform second variation of the projection-intersection gap

Let \(d=n-1\) and let \(\omega_d\) be the volume of the Euclidean unit \(d\)-ball. Write \(\mathbb E_u\) for normalized spherical averaging over the equator \(S^{n-1}\cap u^\perp\), which is the unit sphere in a \(d\)-dimensional space. Suppose \(K\) has radial function \(r=1+f\), with \(\delta=\|f\|_{C^2}\) sufficiently small. All \(O(\cdot)\) estimates below are uniform in \(u,v\); their constants depend only on fixed dimension and equivalent fixed choices of the spherical \(C^2\) norm. The body is strictly convex for sufficiently small \(\delta\), for example by the standard positivity of the second fundamental form of a radial graph close to a sphere. The estimates also apply whenever \(K\) is known convex. Define the tangent derivative
\[
        f_u'(v)=\left.\frac{d}{dt}
             f(v\cos t+u\sin t)\right|_{t=0},\qquad v\perp u .
 \tag{6}
\]

By polar integration of the central section in \(u^\perp\),
\[
        A_K(u)=\omega_d\,\mathbb E_u[(1+f(v))^d] .
 \tag{7}
\]
For the orthogonal projection of \(K\) onto \(u^\perp\), its radial function at \(v\perp u\) is exactly
\[
        \max_{-\pi/2\le t\le\pi/2}
               (1+f(v\cos t+u\sin t))\cos t .
 \tag{8}
\]
To see this, all points projecting onto the ray \(\mathbb R_+v\) lie in the indicated two-dimensional half-plane. A point in direction \(v\cos t+u\sin t\) extends to radius \(r\) and projects to radius \(r\cos t\). Conversely each such projected radius is attained. This proves (8).

For small \(\delta\), the maximum in (8) is in a fixed small neighborhood of zero, since the loss of \(\cos t\) outside that neighborhood exceeds the uniform perturbation in \(r\). In this neighborhood the second derivative of the objective is bounded above by a strictly negative constant. At the maximizer \(t_*\), the first derivative condition and the bounded first derivative of \(f\) give \(|t_*|\le C\delta\). Expanding the first derivative at zero gives
\[
        t_*=f_u'(v)+O(\delta^2).
\]
Indeed the change in \(f'\) is at most \(\delta |t_*|\), the change from \(\cos t\) is \(O(t_*^2)\), and the factor \(1+f\) in front of \(-\sin t\) modifies its leading term by \(O(\delta|t_*|)\). Substituting into the value and Taylor expanding \(f\) to first order with \(C^2\) error gives the uniform formula
\[
        \rho_{K|u^\perp}(v)
        =1+f(v)+\tfrac12(f_u'(v))^2+O(\delta^3).
 \tag{9}
\]
In fact \(f(v_t)=f(v)+t f_u'(v)+O(\delta t^2)\), and \(\cos t=1-t^2/2+O(t^4)\), so the quadratic contribution is \(t_*f_u'(v)-t_*^2/2\), as stated. Integrating the \(d\)-th power and using (7) yields
\[
       h_{\Pi K}(u)
       =A_K(u)+\frac{\omega_d d}{2}\mathbb E_u[(f_u'(v))^2]
                         +O(\delta^3).
 \tag{10}
\]

For the intersection body,
\[
       h_{IK}(u)=\max_{w\in S^{n-1}} A_K(w)(u\cdot w).
 \tag{11}
\]
Equator averaging is a bounded operator on \(C^2\): along a fixed coordinate neighborhood of \(u\), smoothly rotate a reference equator to the varying one and differentiate the integrand twice under its compact fixed measure. These rotations and their derivatives are uniformly controlled by using finitely many coordinate neighborhoods of the sphere. Thus (7) gives
\[
          A_K=\omega_d(1+d\,\mathbb E_{\cdot} f+O_{C^2}(\delta^2)).
\]
Maximize (11) in geodesic coordinates \(w=\exp_u z\) on the tangent space at \(u\), with the same localization argument as in (8). The spherical gradient of \(A_K\) is \(O(\delta)\); the gradient and Hessian of the objective near \(z=0\) show its unique maximizer has \(z_*=O(\delta)\). More explicitly its stationary equation is
\(\nabla A_K(u)-\omega_d z+O(\delta|z|+|z|^2)=0\), giving
\(z_*=\nabla A_K(u)/\omega_d+O(\delta^2)\).
Its value is
\[
       h_{IK}(u)
       =A_K(u)+\frac{|\nabla A_K(u)|^2}{2\omega_d}
                         +O(\delta^3).
 \tag{12}
\]
This follows directly from
\(A_K(\exp_u z)=A_K(u)+\nabla A_K(u)\cdot z+O(\delta|z|^2)\)
and \(u\cdot\exp_u z=\cos|z|\).

To compute the gradient, fix a unit tangent vector \(w\perp u\) at \(u\) and rotate in their plane so \(u\) moves to \(u\cos t+w\sin t\). A reference equatorial \(v\perp u\) moves at time zero with velocity \(-u(w\cdot v)\). This yields
\[
 \nabla (\mathbb E_{\cdot} f)(u)
 =-\mathbb E_u[v f_u'(v)],\qquad
 \nabla A_K(u)=-\omega_d d\,\mathbb E_u[v f_u'(v)]+O(\delta^2).
 \tag{13}
\]
Combining (10), (12) and (13), and dividing by \(h_{IK}(u)=\omega_d(1+O(\delta))\), establishes the central uniform expansion:
\[
 \boxed{\quad
 \frac{h_{\Pi K}(u)}{h_{IK}(u)}
       =1+\frac d2\,\mathcal D_f(u)+O(\|f\|_{C^2}^3),
 \quad
 \mathcal D_f(u)=\mathbb E_u[(f_u'(v))^2]
               -d\left|\mathbb E_u[v f_u'(v)]\right|^2 .
 \quad}
 \tag{14}
\]
In particular, all first-order terms have canceled for every deformation, not just an affine one.

The quadratic form \(\mathcal D_f(u)\) is geometrically nonnegative. The projection of the scalar function \(f'_u(v)\) in equatorial \(L^2\) onto the subspace of linear functions in \(v\) is precisely \(d\,v\cdot\mathbb E_u[v f'_u(v)]\), because the equatorial covariance is \(\mathbb E_u[v\otimes v]=d^{-1}I_{u^\perp}\). Thus \(\mathcal D_f(u)\) is the squared \(L^2\) norm of the residual. In particular it is unaffected by adding to \(f\) a harmonic of degree zero or two: the derivative (6) of such a term is a linear function of \(v\). It vanishes identically for such a sum. This explains why ellipsoid perturbations disappear from (14).

## 3. A nonzero highest harmonic

The next lemma is the decisive finite-band step.

**Lemma 3.** Suppose \(d=n-1>1\). Let \(f\) be an even spherical polynomial. Then \(\mathcal D_f\) is constant on \(S^{n-1}\) if and only if \(f\) is a sum of harmonics of degrees zero and two (in which case the constant is zero).

Write \(f=\sum_l P_l|_{S^{n-1}}\) in the finite spherical harmonic decomposition, with even \(l\) and \(P_l\) homogeneous harmonic polynomials of degree \(l\). Let \(m\) be the largest index with \(P_m\ne0\). Suppose \(m\ge4\). Represent \(P_l(x)=T_l(x,\ldots,x)\) by its symmetric trace-free tensor. For \(v\perp u\), (6) is
\[
           f'_u(v)=\sum_{l\ge2} l\,T_l(u,v,\ldots,v).
 \tag{15}
\]
The normalized \(2s\)-th moment tensor of a uniform equatorial unit vector \(v\) is
\[
 \mathbb E_u[v_{i_1}\cdots v_{i_{2s}}]
  =\frac{
        \displaystyle\sum_{\text{pairings }\mathcal M}
         \ \prod_{(a,b)\in\mathcal M}
                (\delta_{i_a i_b}-u_{i_a}u_{i_b})
          }{D_s},\qquad
        D_s=d(d+2)\cdots(d+2s-2).
 \tag{16}
\]
For example, it follows by writing a standard Gaussian in the equatorial space as the independent product of its radius and uniform direction, using Wick's formula and the radial \(2s\)-th moment \(D_s\). This includes the case \(d=2\).

Apply (16) first to the squared derivative average, \(\mathbb E_u[(f'_u)^2]\). A term with degrees \(l,l'\) in (15) is a polynomial in \(u\) of degree at most \(l+l'\): there are two explicit factors of \(u\) and \(l+l'-2\) factors of \(v\) contracted in pairs with \(\delta-u\otimes u\). Consequently only \(l=l'=m\) contributes to the homogeneous degree \(2m\) part. The highest-degree term of every pairing selects \(-u\otimes u\) in all \(m-1\) pairs. There are \((2m-3)!!\) pairings, so this part equals
\[
           (-1)^{m-1}\frac{m^2(2m-3)!!}{D_{m-1}}P_m(u)^2
       =-\frac{m^2(2m-3)!!}{D_{m-1}}P_m(u)^2 .
 \tag{17}
\]
All other terms in this polynomial have degree at most \(2m-2\).

For the second term in (14) we compute each vector average exactly, using trace freedom of \(T_l\):
\[
       \mathbb E_u[v\, l T_l(u,v,\ldots,v)]
          = c_l\big(\nabla P_l(u)-l\,u P_l(u)\big),
       \qquad c_l=\frac{(-1)^{l/2-1}(l-1)!!}{D_{l/2}}
 \tag{18}
\]
for each even \(l\ge2\). To check the coefficient and terms, pair the distinguished coordinate of the initial vector \(v\) with one of the \(l-1\) tensor \(v\)-indices. The remaining \(l-2\) such indices have \((l-3)!!\) pairings. In each of these remaining pair factors, the \(\delta\)-term contracts two indices of the same harmonic tensor and vanishes by trace freedom. The remaining factors are all \(-u\otimes u\). In the distinguished pair, the term \(\delta-u\otimes u\) gives \(T_l(e_i,u^{l-1})-u_iP_l(u)\) in component \(i\). Multiplication by \(l(l-1)(l-3)!!(-1)^{l/2-1}/D_{l/2}\), and the identity \(lT_l(e_i,u^{l-1})=\partial_i P_l(u)\), give exactly (18), including the case \(l=2\).

On \(|u|=1\), Euler's homogeneous identity \(u\cdot\nabla P_l=l P_l\) gives the exact cross-product formula
\[
 (\nabla P_l-l uP_l)\cdot(\nabla P_{l'}-l'uP_{l'})
        =\nabla P_l\cdot\nabla P_{l'}-ll'P_lP_{l'} .
 \tag{19}
\]
Hence the squared norm in (14), viewed as a polynomial restriction to the sphere using (19), has no degree greater than \(2m\), and its degree-\(2m\) part is precisely \(-c_m^2m^2 P_m^2\). Terms with \(l<m\) or \(l'<m\) have degree at most \(2m-2\).

Together (17)–(19) show that \(\mathcal D_f\) is the restriction of a polynomial of degree at most \(2m\) whose homogeneous degree-\(2m\) part equals
\[
        m^2\left[-\frac{(2m-3)!!}{D_{m-1}}
               +\frac{d((m-1)!!)^2}{D_{m/2}^2}\right]P_m^2 .
 \tag{20}
\]
This coefficient is strictly negative. To verify it, write \(m=2k\) with \(k\ge2\). The ratio of the positive summand in brackets to the magnitude of the negative one is
\[
 \frac{d((2k-1)!!)^2 D_{2k-1}}{D_k^2(4k-3)!!}
  =\prod_{j=1}^{k-1}
       \frac{(2j+1)/(d+2j)}
            {(2(j+k-1)+1)/(d+2(j+k-1))}<1 .
 \tag{21}
\]
The equality is cancellation of the even-spaced products, and the strict inequality holds because \(x\mapsto(2x+1)/(d+2x)\) is strictly increasing for \(d>1\). For \(k=1\) the empty product is one, consistently with quadratic directions.

Finally the highest spherical harmonic of \(P_m^2\) is nonzero. The harmonic decomposition of a homogeneous polynomial of degree \(2m\) is \(H_{2m}+|u|^2 Q_{2m-2}\), where \(H_{2m}\) is homogeneous harmonic. If \(H_{2m}=0\) for \(P_m^2\), the real irreducible quadratic polynomial \(|u|^2\) would divide \(P_m^2\), hence \(P_m\), since the polynomial ring is a unique factorization domain. But a nonzero harmonic homogeneous polynomial cannot be divisible by \(|u|^2\), by uniqueness of the harmonic decomposition. This is impossible. The lower-degree terms in (20) cannot contribute to the spherical harmonic of degree \(2m\). Its coefficient is nonzero by (21). Therefore \(\mathcal D_f\) is not constant. Conversely for degree at most two we already proved from the residual interpretation that \(\mathcal D_f=0\). This proves the lemma.

The proof is valid in every \(n\ge3\), and the restriction \(d>1\) occurs in exactly the strict product inequality (21). It is not a positivity assertion about the highest harmonic alone; it uses a precise coefficient after subtracting the linear component in the equatorial derivative.

## 4. Uniform quadratic oscillation and formal deformation obstruction

On the finite-dimensional subspace \(\mathcal P^0_M\), the continuous function \(f\mapsto \operatorname{osc}\mathcal D_f\) is homogeneous of degree two and strictly positive off zero by Lemma 3. The unit \(C^2\)-norm sphere in this subspace is compact. Therefore its minimum is a strictly positive number, and its maximum is finite. Equation (14) now gives for all sufficiently small \(f\in\mathcal P^0_M\) the lower and upper bounds (5); explicitly the error in the oscillation is at most twice the uniform \(O(\|f\|_{C^2}^3)\) error. For a fixed nonzero \(f_0\),
\[
    \lim_{t\to0}
    \frac{\operatorname{osc}(h_{\Pi K_t}/h_{IK_t})}{t^2}
        =\frac d2\operatorname{osc}\mathcal D_{f_0}>0,\qquad
    \rho_{K_t}=1+t f_0 .
 \tag{22}
\]
Small \(t\) gives genuine convex bodies by the radial second-fundamental-form criterion stated above. This proves Theorem 2 including its sharp quadratic order.

The same expansion has a useful higher-order consequence. Suppose a family \(K_t\) near the ball has normalized radial function
\[
        1+t^k g+O_{C^2}(t^{k+1}),\qquad k\ge1,
 \tag{23}
\]
with a nonzero even spherical polynomial \(g\) having no harmonics of degrees zero or two. Since \(\mathcal D_f\) is a fixed continuous quadratic expression in \(f\) and its first derivatives, (14) implies
\[
       h_{\Pi K_t}/h_{IK_t}
          =1+t^{2k}\frac d2\mathcal D_g(u)+o(t^{2k})
 \tag{24}
\]
uniformly. This holds even when \(k>1\), where intermediate-order Taylor coefficients of the radial perturbation could be larger than \(t^{2k}\), because the full expansion (14) already has zero linear part. In particular no constant-ratio family of the form (23) for all small positive \(t\) is possible.

## 5. Exact finite-band rigidity without removing the quadratic directions in advance

We now remove the normalization restriction in Theorem 1; this requires more than applying the quadratic estimate on a fixed subspace. A finite-band body can be arbitrarily tangent to an ellipsoid deformation, and the first-order coefficient in the original coordinates might be purely quadratic.

We use two standard facts of finite-dimensional real analytic geometry: the local ring of real analytic function germs in finitely many variables is Noetherian (the convergent-power-series form of the Weierstrass preparation theorem), and real analytic curve selection for a semianalytic set approaching a point (a nonconstant real analytic arc through the point can be chosen in that set for positive time). These are ordinary local finite-dimensional results; no infinite-dimensional analytic ideal is used.

First note that, among radial functions that are spherical polynomials in fixed coordinates, the only ellipsoids centered at zero are balls. If a centered ellipsoid is not a ball, choose two orthogonal eigenvectors of its positive definite defining quadratic form with distinct eigenvalues. On their great circle, the square of its radial function is the reciprocal of a positive nonconstant trigonometric polynomial \(a\cos^2 t+b\sin^2t\), \(a\ne b\). If its radial function were a spherical polynomial, this restriction would be a finite trigonometric polynomial. Its square times the displayed quadratic trigonometric polynomial would equal one. Viewed as Laurent polynomials in \(z=e^{it}\), a product equal to one has both factors Laurent units, which are exactly nonzero monomials \(c z^j\). The positive real nonconstant trigonometric quadratic is not a unit (its coefficients at \(z^2,z^{-2}\) are both nonzero), a contradiction.

Fix a finite bandwidth \(M\). Scale radial functions so their mean on \(S^{n-1}\) is one. This gives a finite-dimensional real vector space of perturbations \(f\in\mathcal P^{\rm even}_M\) with zero degree-zero harmonic. All sufficiently small coefficient vectors yield positive strictly convex radial graphs by \(C^2\) closeness to the sphere. An exact ellipsoid among these mean-normalized radial polynomials can only be the unit ball, \(f=0\), by the preceding observation.

For each \(u\in S^{n-1}\), fix a reference \(u_0\) and define the function of finite coefficients
\[
        G_u(f)=
          \frac{h_{\Pi K_f}(u)}{h_{IK_f}(u)}-
          \frac{h_{\Pi K_f}(u_0)}{h_{IK_f}(u_0)} .
 \tag{25}
\]
These functions are real analytic on a common sufficiently small coefficient neighborhood of zero. Here is the justification of this assertion, which is important for the curve selection argument. The radial function is the restriction of a finite polynomial with real analytic dependence on coefficients, and (7) is polynomial in those coefficients. In (8) and (11) the maximizers are unique and strictly interior near the ball, with uniformly negative definite Hessians in the local maximizing coordinates as shown in Section 2. The real analytic implicit function theorem therefore gives analytic dependence of the maximizing point and maximum on the finite coefficients and on angular variables in analytic local coordinate frames. By compactness of the relevant frame manifolds, these constructions give analytic functions in a common coefficient neighborhood with locally analytic angular variables. Integration of these analytic functions over a fixed compact equator preserves analyticity in the coefficients; for instance finite overlapping angular charts yield local holomorphic extensions in coefficient variables of a common positive radius, bounded on compact sub-neighborhoods, allowing Taylor expansions under the fixed finite measure. The support \(h_{IK}\) is strictly positive near the sphere, so division preserves analyticity. This proves the assertion about (25).

Suppose contrary to Theorem 1 that there were nonzero coefficient vectors \(f\) tending to zero with every \(G_u(f)=0\). In the Noetherian local real analytic ring at zero, the ideal generated by the germs of all \(G_u\) is generated by finitely many of them, say \(G_{u_1},\ldots,G_{u_s}\). This conclusion follows from Noetherianity of the ideal; each finite generator is a finite combination of the original family, so a finite subfamily of the original functions already generates the same ideal. The semianalytic set
\[
        G_{u_1}(f)=\cdots=G_{u_s}(f)=0,\qquad \|f\|^2>0
 \tag{26}
\]
approaches zero, where the norm in this expression can be any Euclidean coordinate norm on the finite coefficient space. Real analytic curve selection gives a real analytic curve \(f(t)\), \(f(0)=0\), in this set for all sufficiently small \(t>0\). Since the germ of every \(G_u\) belongs to the finitely generated ideal, \(G_u(f(t))\) vanishes in a neighborhood of \(t=0\) for each fixed \(u\). Analyticity in \(t\) extends this vanishing to the same small interval on which the curve lies in the common coefficient neighborhood: the one-variable identity theorem applies separately to each \(u\). This avoids any assumption that the neighborhoods giving the germ identities are uniform over infinitely many directions. Consequently \(K_{f(t)}\) is an exact constant-ratio family for all small positive \(t\).

Normalize this analytic family affinely as follows. For a positive definite symmetric matrix \(T\) close to the identity, the radial function after applying \(T\) is
\[
   \rho_{T K_f}(u)=
       \frac{\rho_{K_f}(T^{-1}u/|T^{-1}u|)}{|T^{-1}u|}.
 \tag{27}
\]
Let \(P_{0,2}\) denote orthogonal projection onto the spherical harmonics of degrees zero and two. The finite-dimensional analytic equation
\[
        P_{0,2}(\rho_{T K_f}-1)=0
 \tag{28}
\]
has a unique locally analytic solution \(T=T(f)\) near the identity. Indeed at \(f=0,T=I\) the derivative in a symmetric matrix direction \(B\) is the spherical function \(u^T B u\), by differentiating (27) for the ball. These functions give an isomorphism from all symmetric matrices to the harmonics of degrees zero and two; the decomposition consists of the trace part and trace-free quadratic part. Thus the real analytic implicit function theorem applies. The analytic dependence in (28) follows directly from (27), since its denominator stays uniformly bounded away from zero and its numerator is a finite polynomial restriction. The normalized radial graph of \(T(f(t))K_{f(t)}\) has all degree-zero and degree-two perturbation components absent, exactly, for every small \(t\). It is still an exact constant-ratio family by (4).

The normalized family is analytic in \(t\) in the uniform \(C^2\) topology on the sphere, and **each of its \(t\)-Taylor coefficients is a finite spherical polynomial**, although the normalized graph at a fixed \(t\ne0\) need not have a common finite bandwidth. In fact write the radial graph in homogeneous polynomial pieces of degrees \(0,\ldots,M\) before normalization. Equation (27) transforms each homogeneous piece \(P_l(t,x)\) into
\[
       \frac{P_l(t,T(f(t))^{-1}u)}
            {(|T(f(t))^{-1}u|^2)^{(l+1)/2}} .
 \tag{29}
\]
Its numerator has polynomial dependence on \(u\) at each Taylor order. The squared norm in the denominator equals \(1+\sum_{j\ge1} t^j q_j(u)\) near \(t=0\), with each \(q_j\) a quadratic polynomial on the sphere. At any fixed Taylor order the binomial expansion for the negative power is a finite sum of products of these polynomials. Thus every coefficient in (29) is an even polynomial restriction, as claimed. The denominator stays uniformly nonzero and these analytic expansions also hold in \(C^2\), by compactness and analytic dependence of the finite expressions.

If all perturbation Taylor coefficients of the normalized radial graph vanished, it would equal the unit ball for all small \(t\) by analyticity. The original \(K_{f(t)}\) would be ellipsoids, contrary to the fact that nonzero finite-band mean-normalized radial perturbations cannot be ellipsoids. Therefore its first nonzero perturbation coefficient is some finite spherical polynomial \(g\) at a finite order \(k\ge1\). Equation (28) forces \(g\) to have zero degree-zero and degree-two components. We are exactly in (23). By (24) and Lemma 3 the ratio cannot be constant for all small positive \(t\), a contradiction.

This proves Theorem 1 as an actual neighborhood theorem, not merely a restriction on first-order variations with the quadratic components already removed. It also shows that there is no nonellipsoidal real analytic constant-ratio arc through a ball whose radial Taylor coefficients have finite spherical support at every order and for which the radial dependence is jointly real analytic in parameter and direction; the same analytic normalization and earliest-coefficient argument apply. This is a useful formal-deformation corollary, not an assertion about arbitrary smooth or analytic radial functions with infinite spectral support already at their first nonzero deformation.

## 6. Scope

An ellipsoid may move under a nontrivial affine-and-scale Taylor family. The finite-band theorem excludes all nonellipsoidal solutions only in a prescribed finite-dimensional radial representation sufficiently near a ball; the required neighborhood may depend on bandwidth. Equation (14) is valid for arbitrary small smooth radial perturbations; the nonvanishing proof in Section 3 genuinely uses the largest nonzero even harmonic degree and does not extend merely by approximating an arbitrary infinite harmonic series. We make no bandwidth-uniform coercive estimate and no general near-ball theorem. Section 7 extends the finite-dimensional result to fixed polynomial powers and support coordinates, without changing the infinite-band limitation. Whether \(\mathcal D_f\) can be identically positive for an arbitrary smooth \(f\) remains a separate nonlinear question not decided here. Neither the original global ninth problem nor a conjecture about classification of all Minkowski norms is claimed solved.

The source distinction is important: the fifth and eighth Busemann–Petty problems, involving support times section and Gaussian curvature respectively, are different conditions. The recent arXiv:2612.41854 on the fifth problem, the dimension-three sixth/eighth work, and the classical plane-shadow statement concern those different assertions; none is used as a claimed antecedent proving the present finite-band ninth-problem obstruction. Problem 9's exact original constant-ratio statement has been read directly from the 1956 printed pp. 92–93.

## 7. One finite-parameter extension: polynomial powers in radial or support coordinates

The proof actually covers a broader family with a genuine ellipsoid branch, including polynomial powers of the gauge.

**Theorem 4.** Fix \(n\ge3\), a finite degree bound \(M\), and a real exponent \(\alpha\ne0\). For all positive even spherical polynomial restrictions \(P\) of degree at most \(M\) sufficiently close to the constant one, any convex body whose radial function or whose support function is \(P^\alpha\) and which satisfies (3) must be an ellipsoid. An overall positive scalar in the radial or support function is harmless. Thus, in particular, Theorem 1 extends to finite-band support functions, and the conclusion applies locally to polynomial gauges \(\rho_K^{-2j}=P\) for any fixed positive integer \(j\). These power classes may contain nonround ellipsoids, unlike polynomial radial or support functions themselves. The neighborhood is allowed to depend on \(n,M,\alpha\).

Here are the analytic details, including the support-to-radial conversion. Parameterize \(P=1+f\) by its finitely many even harmonic coefficients. The positive power \(P^\alpha\) is real analytic in these coefficients and the angular variable near the constant one, by the real analytic branch of the power function on positive arguments. It is uniformly close to the sphere with all fixed derivatives. Such radial graphs are convex for sufficiently small coefficients; likewise the support function is convex since its spherical Hessian plus its value times the metric is positive definite near the sphere.

If a body is given in support coordinates \(h\), its radial function is
\[
         \rho_K(u)=\min_{w:u\cdot w>0}\frac{h(w)}{u\cdot w},
 \tag{30}
\]
because every point \(r u\) belongs to \(K\) exactly when it satisfies all support inequalities \(r(u\cdot w)\le h(w)\). In the small neighborhood of the ball the minimum in (30) occurs in a fixed small neighborhood of \(w=u\), by the strict angular gap for \(1/(u\cdot w)\) away from that neighborhood and the uniform smallness of \(h-1\); it diverges toward the hemisphere boundary. In exponential coordinates at \(u\) its Hessian is positive definite near zero, uniformly for small \(C^2\) perturbations: at the sphere the minimizing function is \(1/\cos|z|\), with Hessian the identity at zero. Hence the minimizer is unique, lies in the interior, and depends real analytically on coefficients and on local angular coordinates by the analytic implicit function theorem. Compactness again permits uniform analytic neighborhoods for the integrations in (7)–(11). Thus (25) is analytic in the power-family coefficients in support coordinates just as in radial coordinates.

For this power family, use the following analytic nonellipsoid detector in the finite coefficient space:
\[
 J(f)=\begin{cases}
 \displaystyle\int_{S^{n-1}}\big|\rho_K^{-2}
                    -P_{0,2}(\rho_K^{-2})\big|^2\,d\sigma,
          &\text{radial coordinates},\\[2mm]
 \displaystyle\int_{S^{n-1}}\big|h_K^2
                    -P_{0,2}(h_K^2)\big|^2\,d\sigma,
          &\text{support coordinates}.
 \end{cases}
 \tag{31}
\]
Both expressions are real analytic in the finite coefficients, by analytic dependence and compact integration (in the respective representation the tested functions are directly powers of \(1+f\)). The detector is nonnegative. It vanishes exactly at centered ellipsoids in our neighborhood: \(\rho_K^{-2}\) or \(h_K^2\), respectively, is then a homogeneous quadratic form restricted to the sphere, and its strict positivity makes the matrix positive definite. Conversely such a quadratic is exactly the defining reciprocal squared radius or squared support of the appropriate ellipsoid. Thus \(J>0\) precisely detects the bodies we need to exclude, without assuming that the family contains no nonround ellipsoids.

If arbitrarily small nonellipsoidal solutions existed, the Noetherian ideal and real analytic curve selection argument of (25)–(26), now with \(J(f)>0\) in place of \(\|f\|^2>0\), would produce an analytic one-parameter family of nonellipsoidal exact solutions through the ball.

For the given representation, normalize the affine transform by requiring the harmonics of degrees zero and two of the normalizing radial or support perturbation to vanish. For radial functions this is (27)–(28). In support coordinates use instead
\[
 h_{TK}(u)=|T^T u|\,h_K(T^T u/|T^T u|),\qquad
              P_{0,2}(h_{TK}-1)=0 .
 \tag{32}
\]
The derivative in the symmetric matrix \(B\) at the ball is again \(u^T B u\), an isomorphism onto exactly the required low harmonics. The analytic implicit function theorem therefore gives the analytic normalization in either case. It preserves exact solutions by (4) and preserves being nonellipsoidal.

The normalized radial or support representation has finite spherical-polynomial Taylor coefficients at every order along the analytic arc. Indeed
\[
      P(t,u)^\alpha
      =\big(1+\sum_{\ell\ge1}t^\ell P_\ell(u)\big)^\alpha
\]
has that property by the binomial expansion at each fixed order; all \(P_\ell\) have degree at most \(M\). Composing with the normalized angular map of an analytic matrix \(T(t)\), each homogeneous polynomial piece gives a polynomial numerator in \(u\) at each order and a power of a squared matrix norm in the denominator, exactly as in (29). Its expansion at the identity has again finite polynomial coefficients; the extra prefactor in (32) is the square root of the same kind of quadratic series and preserves the property. These expansions are analytic uniformly in every fixed \(C^k\) norm on the compact sphere.

The normalized function cannot be identically one along the analytic family, since its members are nonellipsoidal by (31). Thus its earliest nonzero perturbation coefficient is some finite even spherical polynomial \(g\) at order \(k\ge1\) with no modes zero or two, as in (23). If it is the support coefficient, it is also the first nonzero radial coefficient with the same value \(g\). Indeed the analytic minimizer in (30) for a support function \(1+t^k g+O(t^{k+1})\) has angular displacement \(O(t^k)\) by its stationary equation at the sphere. Evaluating the minimum changes the first coefficient by zero: the numerator's displacement changes it by \(O(t^{2k})\), and \(1/(u\cdot w)=1+O(t^{2k})\). These conclusions hold in \(C^2\) by joint analytic dependence on parameter and direction on compact coordinate charts, or by differentiating the resulting analytic coefficient identity. Hence
\[
             \rho_{K_t}=1+t^k g+O_{C^2}(t^{k+1})
\]
also in this case. The contradiction (24) and Lemma 3 now apply. This proves Theorem 4.

For the original support-band case \(\alpha=1\), a nonround centered ellipsoid cannot have polynomial support, just as in radial coordinates: restricting \(h\) to a great circle with distinct eigenvalues gives a Laurent polynomial whose square would be a nonconstant quadratic trigonometric polynomial with highest frequency \(2\). This forces the highest frequency of \(h\) to be \(1\); since the support is even under the antipodal map, its trigonometric expansion has only even frequencies, so it must be constant, a contradiction. Thus the finite-band support conclusion in this particular case is again a ball up to scale. For general powers the correct conclusion is an ellipsoid, and some of those branches genuinely contain nonround examples.

## Source and independent audit receipt

The original Ninth Problem in Busemann and Petty (1956), pp. 92–93, was read in the scanned primary article, as was Klee's historical Problem K16. The scope here is explicitly finite-band and fixed-power finite-dimensional local rigidity, not unrestricted Ninth Problem resolution. Recent exact projection-body/intersection-body and finite-harmonic queries, the full WRS 14,045 and AIRR 5,212 catalog records, and the existing repository were screened; adjacent Busemann–Petty problem numbers are not this result. Independent mathematical reconstruction passed for the entire proof and the added power/support case by the prior, discovery, and combinatorics reviewers. In particular, the second-variation sign and top harmonic, finite ideal/analytic arc reduction, affine normalization, ellipsoid detector, and support-to-radial analytic transfer passed cold review.

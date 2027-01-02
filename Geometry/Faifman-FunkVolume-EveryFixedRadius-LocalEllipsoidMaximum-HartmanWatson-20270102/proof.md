# Every fixed radius: local maximality of the ellipsoid for centered Funk–Mahler volume

Blake Stone — January 2, 2027

## Abstract

For every fixed positive finite Funk radius and every dimension at least two, we prove that the centered Funk ball volume of an ellipsoid is a strict local maximum among arbitrary convex bodies, without assuming symmetry, differentiability or positive curvature. More precisely, in a sufficiently small affine neighborhood of the ellipsoids, the relative volume deficit is bounded below by a positive multiple of the classical Blaschke–Santaló volume-product deficit. This is a local, all-radius result for Faifman's geometric Conjecture 8.2. It complements, rather than replaces, the global small-radius result of our preceding paper. The key point is an exact spectral comparison: the normalized spherical Funk kernel has heat-semigroup multipliers by the classical Hartman–Watson identity. Its Dirichlet quotient is strictly decreasing with the spherical Laplacian eigenvalue. A tailored spherical transport then gives the required nonlinear comparison even for nonsmooth bodies.

## 1. Theorem and notation

Let \(B\subset\mathbb R^n\), \(n\ge2\), be the Euclidean unit ball of volume \(\kappa_n\). Let \(K\) be a convex body with centroid zero, \(K^\circ\) its polar, and put
\[
 \Delta(K)=1-\frac{|K||K^\circ|}{\kappa_n^2}.
\]
By the classical Blaschke–Santaló inequality about the centroid, this deficit is nonnegative, with equality precisely for ellipsoids.

For \(0<\tau<1\), use Faifman's modified Funk–Mahler volume
\[
 \widetilde M_\tau(K,0)=\int_{\tau K}|(K-z)^\circ|\,dz.
\]
The parameter is related to the usual Funk radius by \(\tau=1-e^{-r}\).

**Theorem.** For every \(n\ge2\) and \(0<\tau<1\), there are \(\varepsilon_{n,\tau},c_{n,\tau}>0\) such that every centroid-centered convex body with \(\Delta(K)<\varepsilon_{n,\tau}\) satisfies
\[
 \widetilde M_\tau(B,0)-\widetilde M_\tau(K,0)
       \ge c_{n,\tau}\kappa_n^2\tau^n\Delta(K).                 \tag{1}
\]
In particular, centered ellipsoids are strict local maximizers up to affine equivalence, for *every* fixed positive finite radius. The neighborhood may depend on the radius. Equality of the centered volumes within that neighborhood holds exactly for ellipsoids.

This answers the local version of Faifman's [F, Conjecture 8.2] for all radii, but does not assert its global version. The earlier paper [S] proves the genuinely global assertion for sufficiently small radii uniformly over all convex bodies. The present radius-dependent argument neither assumes nor needs this small-radius restriction. The same local maximum and equality conclusion hold with the least-center volume \(\widetilde M_\tau(K)=\inf_{q\in\operatorname{int}K}\widetilde M_\tau(K,q)\), as explained at the end.

We write \(\sigma\) for normalized probability surface measure on \(S^{n-1}\), \(\mathbb E\) for integration against it or against independent copies, and \(\|\cdot\|_2\) for the spherical \(L^2(\sigma)\) norm. The spherical Laplacian is denoted by \(\mathcal L\), with nonpositive spectrum. Its eigenvalue on real harmonics of degree \(l\) is \(-\lambda_l=-l(l+n-2)\).

## 2. Centroid normalization and a transport estimate

The deficit and the Funk volume are invariant under any invertible linear map \(A\), since \((AK-Az)^\circ=A^{-t}(K-z)^\circ\). We can take \(K\) in volume-normalized position with scalar covariance and centroid zero:
\[
 |K|=\kappa_n,\quad \int_K x\,dx=0,\quad
                 \int_K x\otimes x\,dx=\alpha I.             \tag{2}
\]
For sufficiently small deficit, this can moreover be done so that \(K\) lies in an arbitrarily small multiplicative neighborhood of \(B\). Indeed, first take a John ellipsoid to \(B\), recenter at the centroid and normalize volume. This gives a fixed ball sandwich by the usual John bound and the positive dimensional lower bound for the centroid's depth: the height difference of the supporting plane from the centroid is the mean of a nonnegative affine function, and the mean over the contained unit ball alone gives a positive dimensional lower bound. Compactness and continuity of the product show that any sequence with deficit tending to zero converges on a subsequence to an ellipsoid. A further linear change taking that limit to \(B\), followed by scalar covariance and volume normalization, tends to the desired ball position. This is the compactness argument of [S, Section 2].

Write \(F=\log\rho_K,\ G=\log h_K\) for the logarithmic radial and support functions, and
\[
 \epsilon=\max(\|F\|_\infty,\|G\|_\infty),\qquad
                         D=\mathbb E(G-F).
\]
Always \(G\ge F\), hence \(D\ge0\). We will use the following estimates proved in [S, Sections 2–4], recapitulating the ingredients relevant here:
\[
 \operatorname{Lip}(F)+\operatorname{Lip}(G)\le C_n\sqrt\epsilon,\qquad
 D+\|F\|_{H^1}^2+\|G\|_{H^1}^2\le C_n\Delta(K),\qquad
 \Delta(K)\le C_nD.                                         \tag{3}
\]
No boundary regularity is involved. The first estimate follows from the norm bound \(e^\epsilon\) for the exposed point \(h(u)u+\nabla h(u)\), and the lower bound \(h(u)\ge e^{-\epsilon}\), on \(K\) and its polar. The support always dominates the radial function. The second estimate is Theorem A of [S]. The last follows by expanding \(\mathbb E e^{nF}=1\) and \(1-\mathbb E e^{-nG}=\Delta(K)\) to obtain
\[
 \Delta(K)=nD-n^2\|F\|_2^2
              +O_n(\epsilon D+\epsilon\|F\|_2^2).           \tag{4}
\]
Here replacements of \(G^2\) by \(F^2\) have error at most \(2\epsilon D\). In particular the needed estimate \(\|F\|_2^2\le C_nD\) also follows from (3). Equations (2), in spherical coordinates, give exactly
\[
 \mathbb E e^{nF}=1,\qquad
 \mathbb E[u e^{(n+1)F}]=0,\qquad
 \mathbb E[(u\otimes u-I/n)e^{(n+2)F}]=0.
\]
Taking first-order Taylor expansions,
\[
 \|F_0+F_1+F_2\|_2\le C_n\|F\|_2^2,\qquad
 f=\sum_{l\ge3}F_l,\qquad
 \|f\|_2^2\ge (1-C_n\epsilon^2)\|F\|_2^2.                   \tag{5}
\]
The finite-dimensional projections onto the affine degrees are controlled by these moments. For fixed \(0<\beta<1\), \(f\to0\) in \(C^{0,\beta}\) as \(\epsilon\to0\) by the Lipschitz estimate.

The following adaptation of the transport proof in [S] is the principal geometric ingredient. Suppose \(M\) is a bounded real spherical harmonic multiplier, zero on degree zero or applied only to \(f\), with uniformly bounded multiplier values \(m_l\), and \(M\) acts boundedly on \(C^{0,\beta}\). The bounds may depend on the fixed radius. Then
\[
 D\ \ge\ \sum_{l\ge3}
          \left(m_l-\frac{m_l^2}{2\lambda_l}\right)\|F_l\|_2^2
              -o(1)\|F\|_2^2,                              \tag{6}
\]
as \(\epsilon\to0\), uniformly over convex bodies in this normalization.

For a proof set \(V=-\nabla_S\mathcal L^{-1}Mf\). The mean-zero inverse has
\[
 \operatorname{div}V=-Mf,\quad
 \|V\|_2^2=\sum_{l\ge3}\frac{m_l^2}{\lambda_l}\|F_l\|_2^2,\quad
 \|\nabla_S V\|_2^2\le\|Mf\|_2^2\le C\|F\|_2^2.
\]
For the latter inequality use the integrated Bochner formula on the sphere. The Schauder estimate gives \(V\in C^{1,\beta}\) with \(\|V\|_{C^1}=o(1)\). The spherical exponential map \(T(u)=\exp_u V(u)\) is a global orientation-preserving diffeomorphism, being \(C^1\)-close and homotopic to the identity. Its Jacobian satisfies, uniformly,
\[
 J_T=1+\operatorname{div}V+O_n(|V|^2+|\nabla V|^2).
\]
This follows by differentiating \(T(u)=\cos|V|\,u+\operatorname{sinc}(|V|)V\), forming the Gram matrix in a tangent frame, and expanding its determinant. The expressions extend smoothly across the zeros of \(V\). Exact change of variables gives
\[
\begin{aligned}
 \mathbb E[F(Tu)-F(u)]
 &=\mathbb E[F(Tu)(1-J_T(u))]\\
 &=\mathbb E[F(u)Mf(u)]+o(1)\|F\|_2^2. 
\end{aligned}
\]
Indeed the Jacobian remainder has integral bounded by \(C\epsilon\|F\|_2^2\), and replacing \(F(Tu)\) by \(F(u)\) in the divergence term has error at most \(\operatorname{Lip}(F)\|V\|_2\|Mf\|_2=o(1)\|F\|_2^2\). Finally support maximization gives \(G(u)\ge F(Tu)+\log\cos |V(u)|\); the logarithm is \(-|V|^2/2+o(1)|V|^2\) uniformly. Integrating proves (6).

## 3. The exact spherical Funk kernel

For \(u,v\) independent uniform unit vectors, put \(z=u\cdot v\). The polar formula \(|(K-x)^\circ|=\kappa_n\mathbb E_u(h_K(u)-x\cdot u)^{-n}\) and polar coordinates on the integration domain give
\[
 \Psi_\tau(K):=\frac{\widetilde M_\tau(K,0)}{\kappa_n^2\tau^n}
   =\mathbb E_{u,v}\ell_\tau(F(v)-G(u),z),\quad
 \ell_\tau(s,z)=n\int_0^{e^s} r^{n-1}(1-\tau rz)^{-n}\,dr.    \tag{7}
\]
To check the upper limit, first integrate the original radial variable from zero to \(\rho_K(v)\), then divide it by \(h_K(u)\); the denominator factor and radial Jacobian cancel. Fix \(\tau\in(0,1)\). For sufficiently small \(\epsilon\) the integrand and its upper-endpoint derivatives are uniformly bounded, since \(1-\tau e^{2\epsilon}>0\). Direct differentiation yields
\[
 \ell_s(0,z)=n(1-\tau z)^{-n},\qquad
 \ell_{ss}(0,z)=n^2(1-\tau z)^{-n-1}.
\]
Let
\[
 A_\tau=\mathbb E_z(1-\tau z)^{-n},\qquad
 k_\tau(z)=(1-\tau z)^{-n-1},\qquad
 (Q_\tau F)(u)=\int k_\tau(u\cdot v)F(v)\,d\sigma(v).
\]
By rotation invariance \(Q_\tau\) is a spherical harmonic multiplier, whose eigenvalues are denoted by \(k_l\); \(k_0=\mathbb E_z k_\tau(z)>0\).

The constant term of the Taylor expansion of (7) is exactly \(\Psi_\tau(B)\). The linear term is \(-n A_\tau D\) by the rotationally constant marginal integral. The quadratic term can replace \(G(u)\) by \(F(u)\) at cost \(O_{n,\tau}(\epsilon D)\), since
\[
 |(F(v)-G(u))^2-(F(v)-F(u))^2|
                          \le 4\epsilon(G(u)-F(u)).
\]
The uniform third derivative gives an integrated remainder \(O_{n,\tau}(\epsilon(\|F\|_2^2+\|G\|_2^2))=O_{n,\tau}(\epsilon D)\) by (3)–(4). The spectral identity
\[
 \mathbb E k_\tau(z)(F(v)-F(u))^2
                      =2\sum_l(k_0-k_l)\|F_l\|_2^2
\]
follows by expanding the square, using the constant marginal integral and Parseval. Define \(q_l=n(k_0-k_l)/A_\tau\). By (5), the degree-one and degree-two contributions are \(O_{n,\tau}(\epsilon^2\|F\|_2^2)\), and the constant contribution vanishes. Thus the exact comparison needed below is
\[
 \Psi_\tau(K)-\Psi_\tau(B)
    =nA_\tau\left[-D+\sum_{l\ge3}q_l\|F_l\|_2^2\right]
                           +O_{n,\tau}(\epsilon D).           \tag{8}
\]

## 4. Strict spectral comparison by the Hartman–Watson identity

We prove
\[
 q_2=n=\lambda_2/2,\qquad
 0<q_3\le q_l\le \frac{nk_0}{A_\tau}\quad(l\ge3),\qquad
 \frac{q_l}{\lambda_l}\le\frac{q_3}{\lambda_3}<\frac12
                                           \quad(l\ge3).     \tag{9}
\]
The strict last inequality, not merely positivity of the kernel, is decisive.

First the exact degree-two zonal polynomial is \(P_2(z)=(nz^2-1)/(n-1)\). The density of \(z\) on \((-1,1)\) is a normalizing constant times \((1-z^2)^{(n-3)/2}\), valid also for \(n=2\). Funk–Hecke gives
\[
 k_0-k_2=\frac n{n-1}\mathbb E_z(1-z^2)(1-\tau z)^{-n-1}.
\]
Integrate on \([-1,1]\) the derivative of \(z(1-z^2)^{(n-1)/2}(1-\tau z)^{-n}\). The boundary values vanish, the derivative is integrable also for \(n=2\), and factoring it gives
\[
 (1-z^2)^{(n-3)/2}(1-\tau z)^{-n-1}
             [n(1-z^2)-(n-1)(1-\tau z)].
\]
These identities imply \(k_0-k_2=A_\tau\), hence \(q_2=n\) as claimed.

For the other comparisons set \(\nu=(n-2)/2\). The normalized spherical kernel \(e^{a u\cdot v}/Z(a)\), \(a>0\), where \(Z(a)=\mathbb E_z e^{az}\), has eigenvalues
\[
                         b_l(a)=I_{\nu+l}(a)/I_\nu(a).        \tag{10}
\]
Here \(I_\xi\) is the modified Bessel function of the first kind. We provide a derivation valid including the circle. If \(H_l\) is a homogeneous harmonic polynomial of degree \(l\) and \(X\) is a standard Gaussian in \(\mathbb R^n\), Gaussian translation and harmonicity give
\[
 \mathbb E[H_l(X)e^{t u\cdot X}]
   =e^{t^2/2}\mathbb E H_l(X+tu)=e^{t^2/2}t^l H_l(u).
\]
For the second equality one may expand the polynomial and integrate the Gaussian, giving the finite operator series \(e^{\Delta_{\mathbb R^n}/2}H_l=H_l\). Write \(X=RV\) with \(V\) uniform spherical, \(R\) independent chi radius. Comparing coefficients of \(t^p\) shows that the spherical moments against \(H_l(V)\) vanish unless \(p=l+2j\), \(j\ge0\), and in the latter case
\[
 \frac{\mathbb E_V[H_l(V)(u\cdot V)^{l+2j}]}{(l+2j)!}
   =\frac{H_l(u)}{2^j j!\,\mathbb E R^{2l+2j}}.
\]
Using \(\mathbb E R^{2l+2j}=2^{l+j}\Gamma(n/2+l+j)/\Gamma(n/2)\) in the convergent exponential series and the defining series for \(I_{\nu+l}\) yields
\[
 \int e^{a u\cdot v} H_l(v)\,d\sigma(v)
          =\Gamma(n/2)(2/a)^\nu I_{\nu+l}(a)H_l(u).
\]
Dividing by its degree-zero multiplier proves (10).

The classical Hartman–Watson identity [HW], in the nonnegative density form [H, Eq. (1.3)], states that for fixed \(a>0\) there is a nonnegative function \(\Theta(a,t)\) on \(t>0\) with
\[
 \int_0^\infty e^{-\xi^2t/2}\Theta(a,t)\,dt=I_{|\xi|}(a),
                                                        \quad \xi\in\mathbb R.
\]
In particular the density \(e^{-\nu^2t/2}\Theta(a,t)/I_\nu(a)\) is a probability density on \(t>0\). Denote its measure by \(\eta_a\). Since
\((\nu+l)^2-\nu^2=\lambda_l\), (10) becomes
\[
             b_l(a)=\int_0^\infty e^{-\lambda_l t/2}\,d\eta_a(t).
                                                               \tag{11}
\]
Only this classical identity is imported from the Hartman–Watson theory.

For any fixed \(t>0\) and \(x>0\), \(1-e^{-xt/2}\) is strictly increasing in \(x\), positive, less than one, and \((1-e^{-xt/2})/x=\int_0^{t/2}e^{-xs}\,ds\) is strictly decreasing in \(x\). Consequently \(1-b_l(a)\) is strictly increasing with \(\lambda_l>0\), and \((1-b_l(a))/\lambda_l\) is strictly decreasing. The strictness follows from the probability measure in (11) being supported on positive times. The Funk kernel is a positive Gamma mixture of these kernels:
\[
 k_\tau(z)=\frac{1}{\Gamma(n+1)}
            \int_0^\infty r^n e^{-r}e^{\tau rz}\,dr.
\]
The weight \(r^n e^{-r}Z(\tau r)\) is integrable since \(Z(\tau r)\le e^{\tau r}\) and \(\tau<1\). Fubini, justified by this bound and bounded harmonics, gives
\[
 k_0-k_l=\frac1{\Gamma(n+1)}
   \int_0^\infty r^n e^{-r} Z(\tau r)[1-b_l(\tau r)]\,dr.
\]
Thus \(k_0-k_l\) has the same strict monotonicity and strict decreasing quotient by \(\lambda_l\), and lies strictly between zero and \(k_0\) for \(l>0\). We have already proved \(q_2/\lambda_2=1/2\). Since \(\lambda_l\) increases strictly with integer \(l\ge0\), this completes (9). No sign assumptions on harmonics and no evenness assumption on \(K\) were used.

## 5. Proof of the local maximum

For the fixed radius, take the multiplier
\[
 M=\frac{2n}{A_\tau}(k_0 I-Q_\tau),\qquad m_l=2q_l.
\]
It is bounded on \(L^2\) and on \(C^{0,\beta}\), because \(Q_\tau\) has a smooth kernel on the compact sphere product, and constants are annihilated. Set
\[
 \gamma=1-\frac{2q_3}{\lambda_3}>0,\qquad
                        S=\sum_{l\ge3}q_l\|F_l\|_2^2.
\]
By (9),
\[
 m_l-\frac{m_l^2}{2\lambda_l}
   =2q_l(1-q_l/\lambda_l)\ge(1+\gamma)q_l\quad(l\ge3).
\]
The transport bound (6) gives \(D\ge(1+\gamma)S-o(1)\|F\|_2^2\). By (5) and \(q_l\ge q_3>0\), \(\|F\|_2^2\le C_{n,\tau}S\) for sufficiently small \(\epsilon\); if \(S=0\), (5) itself implies \(F=0\) and the result is immediate. Shrinking \(\epsilon\) we therefore have
\[
                         D\ge(1+\gamma/2)S.
\]
Using (8) and shrinking \(\epsilon\) once more to absorb its remainder,
\[
 \Psi_\tau(B)-\Psi_\tau(K)
    \ge n A_\tau\frac{\gamma}{2+\gamma}D
                      -C_{n,\tau}\epsilon D
    \ge c'_{n,\tau}D
    \ge c_{n,\tau}\Delta(K).
\]
All thresholds depend only on \(n,\tau\), since each estimate has those uniform constants. Section 2 ensured that this neighborhood is entered by requiring sufficiently small deficit independently of the particular body. Multiplying by \(\kappa_n^2\tau^n\) proves (1). Strict equality follows from the classical equality case of Blaschke–Santaló, and affine invariance gives equality for every centroid-centered ellipsoid.

To check the least-center statement, for any body \(\widetilde M_\tau(K)\le\widetilde M_\tau(K,0)\) when zero is the centroid. For an ellipsoid it suffices by affine invariance to check \(B\), for which \(q\mapsto\widetilde M_\tau(B,q)\) is convex and even: change variables \(z=(1-\tau)q+\tau x\), \(x\in B\), and integrate the polar formula \(\kappa_n\mathbb E_u(1-z\cdot u)^{-n}\), a convex function of \(z\) on the ball. The minimum is at \(q=0\). Thus the same quantitative lower bound and equality statement hold for the least-center volume.

The sharp Blaschke–Santaló stability estimates of [S] imply the corresponding local \(H^1\) and Banach–Mazur bounds in terms of the normalized Funk deficit \(\Psi_\tau(B)-\Psi_\tau(K)\). These are direct local consequences, not a claim of a global fixed-radius isoperimetric inequality.

## 6. Sources and scope

[F] D. Faifman, *A Funk perspective on billiards, projective geometry and Mahler volume*, arXiv:2012.12159v3, Section 8, Conjecture 8.2. [Primary text](https://arxiv.org/pdf/2012.12159v3). The normalization and centroid condition used here are literal. The unconditional-body case was proved in that work. The general nonsymmetric global all-radius conjecture is not proved here.

[HW] P. Hartman and G. S. Watson, *“Normal” distribution functions on spheres and the modified Bessel functions*, Annals of Probability 2 (1974), 593–607, DOI [10.1214/aop/1176996606](https://doi.org/10.1214/aop/1176996606). The classical positive heat-mixture identity is credited, not claimed as new.

[H] Y. Hariya, *Integral representations for the Hartman–Watson density*, arXiv:1904.00595v3, Eq. (1.3), [primary PDF](https://arxiv.org/pdf/1904.00595v3). This is the precise nonnegative Laplace density identity used above. All further spherical multiplier comparisons, including the degree-two normalization, have been derived explicitly.

[S] B. Stone, *Sharp nonsymmetric Blaschke–Santaló stability and uniform small-radius maximal Funk volume*, January 2, 2027, Sections 2–4 and Theorem A. [Immutable companion manuscript](https://github.com/blakestone-x/math/blob/fa6986c935ce921ac3acc7352248dad1bd9dc09d/Geometry/BoroczkyBallIvaki-Faifman-SharpBlaschkeSantaloStability-UniformSmallRadiusFunkMaximum-20270102/proof.md). The logarithmic transport construction and the sharp deficit controls (3) are credited to that work. The new ingredient in this paper is the Hartman–Watson spectral comparison with the exact quadratic affine normalization and its adapted transport.

Fradelizi–Lin, arXiv:2612.35348v1, treats the nearby symmetric *minimum* problem, not the present nonsymmetric local maximum. The earlier counterexamples to Faifman's coupled functional upper inequalities are also distinct: they do not imply a geometric volume counterexample.

Current prior screening found no exact earlier statement of all-fixed-radius nonsymmetric local maximality. The primary Faifman text and Hariya identity were directly inspected; the preceding companion and recent minimum results are expressly distinguished. Three independent cold proof audits (geometry-independent combinatorial, discovery, and prior-art research lanes) reconstructed the exact 19,119-byte mathematical draft without a gap. Current focused external screen is clear: original Faifman unconditional case, recent symmetric minimum and preceding small-radius global maximum are distinct; live title/abstract broad screen WRS 14,045 and AIRR 5,303 records returned no exact local all-radius match. The Director independently cold audited the complete 19,709-byte manuscript: Hartman–Watson probability identity, exact degree-two spectral normalization, strict quotient comparison, weighted transport, nonlinear Taylor remainder and least-center conclusion all passed. The own repository screen confirms only the explicitly cited preceding small-radius global theorem, not an exact prior local all-radius match. Scope remains local at every fixed radius, not global at arbitrary radius.


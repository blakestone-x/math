# Sharp nonsymmetric Blaschke–Santaló stability and uniform small-radius maximal Funk volume

Blake Stone — January 2, 2027

## Abstract

We establish a sharp quantitative version of the Blaschke–Santaló inequality for arbitrary convex bodies, with the center either their centroid or their Santaló point. In a suitable affine position, both the logarithmic radial and logarithmic support functions have squared spherical \(H^1\) norm bounded by the volume-product deficit. Consequently the optimal logarithmic Banach–Mazur orders are the square root of the deficit in dimension two, the square root with a critical logarithmic loss in dimension three, and the power \(2/(n+1)\) in dimensions \(n\ge4\). In particular the pure power for the deficit suggested by Böröczky in 2009 is attained in dimensions at least four, but a logarithm is genuinely necessary at the three-dimensional endpoint. The principal estimate uses a small spherical transport in a direction obtained by inverting the Laplacian after deleting the affine degrees. A second shifted normal-direction estimate controls both radial and support gradient energies without any curvature regularity assumption. As an application, we prove Faifman's geometric maximal Funk–Mahler volume conjecture for every sufficiently small fixed radius, uniformly over all centroid-centered convex bodies of each dimension, with precise ellipsoid equality and a quantitative gap. This is distinct from the previously disproved coupled functional conjecture and from the recent small-radius minimal Funk-volume result.

## 1. Statements

Let \(B=B_2^n\) be the Euclidean unit ball of \(\mathbb R^n\), \(n\ge2\), with volume \(\kappa_n\). For a convex body \(K\) with nonempty interior, suppose the origin is either its centroid or its Santaló point. Write \(K^\circ\) for the polar about the origin and
\[
 \Delta(K)=1-\frac{|K||K^\circ|}{\kappa_n^2},\qquad
 d(K)=\inf\{\log\lambda:\ \lambda\ge1,\ K-a\subset E
             \subset\lambda(K-a),\ E\text{ an origin-centered ellipsoid}\}.
 \tag{1}
\]
The classical Blaschke–Santaló theorem with either center gives \(\Delta\ge0\), with equality precisely for ellipsoids (whose chosen center is then their center of symmetry). This is the only global volume-product theorem used below. In particular we do not assume a quantitative version or any recent claimed Mahler theorem. We use \(\mathbb E\) for normalized spherical integration on \(S^{n-1}\) and \(\|\cdot\|_{H^1}\) for its inhomogeneous Sobolev norm.

**Theorem A (radial and support stability).** For each \(n\ge2\) there are positive \(c_n,C_n\) such that, if \(\Delta(K)<c_n\), there exists an invertible linear image \(L\) of \(K\) with \(|L|=\kappa_n\), such that, writing \(\rho_L\) for the radial function and \(h_L\) for the support function,
\[
 \|\log\rho_L\|_{H^1(S^{n-1})}^2+
 \|\log h_L\|_{H^1(S^{n-1})}^2+
 \mathbb E(\log h_L-\log\rho_L)
                      \le C_n\Delta(K).
 \tag{2}
\]
The linear image is taken after the specified center has been set at the origin; it requires no additional translation. If the specified center is the centroid, \(L\) can also be taken to have scalar covariance. In particular an ellipsoid of equal volume approximates \(K\) in relative symmetric difference within \(C_n\sqrt{\Delta(K)}\).

**Theorem B (optimal Banach–Mazur orders).** In the same scope, for \(0<\Delta(K)<c_n\),
\[
 d(K)\le C_n\begin{cases}
   \Delta(K)^{1/2},&n=2,\\
   [\Delta(K)\log(1/\Delta(K))]^{1/2},&n=3,\\
   \Delta(K)^{2/(n+1)},&n\ge4.
 \end{cases}                                             \tag{3}
\]
All three orders are attained up to positive dimensional constants, even by origin-symmetric bodies. For \(n=3\) the logarithm is required even for smooth strictly convex bodies of positive curvature.

Equivalently, the sharp small-distance lower orders for the deficit are \(d^2\) in dimension two, \(d^2/\log(1/d)\) in dimension three, and \(d^{(n+1)/2}\) in dimensions at least four. Böröczky's 2009 Oberwolfach report [B0, p.2863] suggested that the optimal exponent in the stability problem should be \((n+1)/2\) rather than \(5n\). The exact pure-power scale in that suggestion holds for \(n\ge4\), but it is not true at the critical dimension \(n=3\) if the coefficient is to be a positive constant. We credit the earlier planar and symmetric estimates precisely in Section 8.

For \(0<\tau<1\), define the modified Funk–Mahler volume about \(q\in\operatorname{int}K\), in exactly the notation and normalization of Faifman [F, Section 8], by
\[
  \widetilde M_\tau(K,q)
       =\int_{q+\tau(K-q)}|(K-z)^\circ|\,dz,\qquad
  \widetilde M_\tau(K)=\inf_{q\in\operatorname{int}K}\widetilde M_\tau(K,q).
 \tag{4}
\]
The polar in the integrand is about the translated origin. It is the modified Funk ball volume with \(\tau=1-e^{-r}\) and an overall universal normalization. Faifman's Conjecture 8.2 asks whether for a body with centroid \(0\),
\(\widetilde M_\tau(K,0)\le\widetilde M_\tau(B,0)\) for every \(0\le\tau<1\), with ellipsoids as the equality bodies at positive radii. The unconditional case was proved in [F]. The general all-radius case is not proved here.

**Theorem C (uniform small-radius answer).** For each \(n\ge2\) there is \(\tau_n>0\) such that every convex body \(K\subset\mathbb R^n\) with centroid \(0\) and every \(0<\tau\le\tau_n\) satisfy
\[
       \widetilde M_\tau(B,0)-\widetilde M_\tau(K,0)
                    \ge \frac12 \kappa_n^2\,\tau^n\Delta(K).
 \tag{5}
\]
In particular the ellipsoids, centered at their centroids, uniquely maximize these volumes for all such radii. The same maximum and equality characterization hold for \(\widetilde M_\tau(K)\), the least-center volume. This theorem is unconditional, and allows arbitrary nonsymmetric convex bodies of fixed dimension. The threshold is uniform in the body, not merely in a local neighborhood. Nothing is asserted about larger radii.

## 2. Normalization and qualitative entry

In Sections 2–4 we first take the origin to be the centroid of \(K\). The product \(|K||K^\circ|\) is invariant under invertible linear maps. The centered Funk volume is also invariant: for an invertible linear \(A\), the translated polar satisfies \((AK-Az)^\circ=A^{-t}(K-z)^\circ\), and its determinant factor cancels that of \(dz\). We may freely normalize the volume.

We recall compactness in a form useful for estimates uniform over arbitrary centered bodies. Affinely put a John ellipsoid at \(B\), so \(B\subset K_0\subset nB\), and let \(c\) denote its centroid. Recenter at \(c\). For any unit \(u\),
\[
 h_{K_0}(u)-u\cdot c
    =\frac1{|K_0|}\int_{K_0}(h_{K_0}(u)-u\cdot x)\,dx
    \ge\frac{\kappa_n}{|K_0|}h_{K_0}(u)\ge n^{-n}.
\]
Here the integrand is nonnegative, and its average over the contained unit ball is \(h_{K_0}(u)\). Also \(K_0-c\subset 2nB\). Rescaling to volume \(\kappa_n\) retains fixed dimensional inner and outer ball bounds. Since the original centroid was zero, the combination of the initial affine change and recentering is a linear change relative to that original origin. Thus each centered body has a volume-normalized linear image in a fixed compact ball sandwich
\[
                    r_n B\subset K\subset R_n B.             \tag{6}
\]
For example one can take \(r_n=n^{-n-1},R_n=2n\).

If \(\Delta(K_j)\to0\), use (6) and Hausdorff compactness. The volume and polar volume, as well as the centroid, are continuous in this fixed sandwich; the limiting body has zero deficit and is an ellipsoid by the classical equality case. A further fixed linear map on that subsequence takes the limiting ellipsoid to \(B\). Consequently for every \(\varepsilon>0\), all sufficiently small deficits admit a volume-normalized linear image uniformly within \(\varepsilon\) of \(B\) in multiplicative containment. Otherwise a sequence outside such affine proximity would give the preceding contradiction. We can require in addition that its covariance is scalar, since covariance is continuous on this compact class and applying its positive inverse square root followed by volume normalization tends to the identity when the body tends to \(B\). In the following use such a position:
\[
 |K|=\kappa_n,\qquad \int_K x\,dx=0,\qquad
                       \int_K x\otimes x\,dx=\alpha I,\quad\alpha>0.
 \tag{7}
\]

Put \(F=\log\rho_K,\ G=\log h_K\), functions on the unit sphere, and let
\(\epsilon=\max(\|F\|_\infty,\|G\|_\infty)\). The preceding argument permits \(\epsilon\) to be as small as needed by requiring small deficit. By polarity, \(1/\rho_K=h_{K^\circ}\) and \(1/h_K=\rho_{K^\circ}\). The fixed near-ball sandwich shows that both \(F,G\) are Lipschitz with a stronger estimate
\[
                        \|\nabla_SF\|_\infty+
                        \|\nabla_SG\|_\infty\le C_n\sqrt\epsilon .
 \tag{8}
\]
Indeed at a differentiability direction \(u\) a support function \(h\) has exposed point \(h(u)u+\nabla_Sh(u)\). For either \(K\) or \(K^\circ\), its support along any direction is at least \(e^{-\epsilon}\) and its points have norm at most \(e^\epsilon\). Therefore \(|\nabla_Sh|^2\le e^{2\epsilon}-e^{-2\epsilon}\le C\epsilon\), and division by \(h\) gives the log estimate. For \(F\) use the support of the polar. The almost-everywhere derivative bound for a Lipschitz function gives the same global Lipschitz bound with respect to spherical distance. No smoothness of the boundary is assumed.

## 3. Logarithmic transport and coercivity from the affine degrees

The support function dominates the radial function in the same direction, so
\[
                       G\ge F,\qquad D=\mathbb E(G-F)\ge0 .
\]
In addition the support is the spherical supremal transform of the radial function:
\[
        G(u)=\sup_{v:\,u\cdot v>0}\{F(v)+\log(u\cdot v)\}.       \tag{9}
\]
This is just the support maximization \(h_K(u)=\max_v\rho_K(v)u\cdot v\), whose positive maximum permits the logarithm. We will test (9) along a small transport chosen to use the spectral gap past the affine directions.

By polar coordinates, (7) is equivalent to
\[
 \mathbb E e^{nF}=1,\quad
 \mathbb E[u e^{(n+1)F}]=0,\quad
 \mathbb E[(u\otimes u-I/n)e^{(n+2)F}]=0.
 \tag{10}
\]
The last follows by taking the trace-free part of the second moment. Taylor expansion at zero with uniform error for small \(\epsilon\) gives
\[
 \mathbb E F=-\frac n2\mathbb E F^2+O_n(\epsilon\mathbb E F^2),\qquad
 |\mathbb E uF|+\left\|\mathbb E[(u\otimes u-I/n)F]\right\|
                           \le C_n\mathbb E F^2.              \tag{11}
\]
(The zero-order terms of the vector and trace-free matrix vanish.) These are the moments identifying the projections of \(F\) onto the spherical harmonics of degree zero, one and two. Because these spaces are finite dimensional, their total squared projection has norm at most \(C_n(\mathbb EF^2)^2\). Let \(f\) be the projection onto degrees at least three. Then
\[
                   \|f\|_2^2\ge(1-C_n\epsilon^2)\|F\|_2^2 .
 \tag{12}
\]
The degree-one part is included; we do not impose parity or central symmetry.

On the sphere let \(\Delta_S\) denote its Laplacian with the negative eigenvalue convention. The degree-\(l\) eigenvalue of \(-\Delta_S\) is \(\lambda_l=l(l+n-2)\). On the occupied degrees of \(f\) the first is \(\lambda_3=3(n+1)\). Put
\[
       \lambda=\lambda_3,\qquad
       V=-\lambda\nabla_S\Delta_S^{-1}f .
 \tag{13}
\]
Here \(\Delta_S^{-1}\) is the mean-zero inverse. The field satisfies \(\operatorname{div}_S V=-\lambda f\). The harmonic expansion and the integrated Bochner formula on the unit sphere give
\[
                 \|V\|_2^2\le\lambda\|f\|_2^2,\qquad
                 \|\nabla_S V\|_2^2\le\lambda^2\|f\|_2^2.     \tag{14}
\]
For the first use \(\|\nabla_S\Delta_S^{-1}f\|_2^2=\sum_{l\ge3}\lambda_l^{-1}\|f_l\|_2^2\); for the second use \(\|\nabla_S^2 u\|_2^2\le\|\Delta_S u\|_2^2\) by nonnegative Ricci curvature (also valid on the circle). The elliptic inverse and these identities can be obtained by smooth spectral approximation, with the usual Schauder estimates for the compact smooth sphere. In particular, for a fixed \(0<\alpha<1\), \(F\) has \(C^{0,\alpha}\) norm tending to zero by (8) and \(\|F\|_\infty\to0\). Projection off finitely many smooth harmonics preserves this smallness for \(f\). The Schauder estimate for the mean-zero Poisson equation gives
\[
                       \|V\|_{C^1}=o_n(1)                    \tag{15}
\]
as \(\epsilon\to0\), and \(V\in C^{1,\alpha}\). This is a regularity statement about the solution of a *linear smooth sphere equation*, not a regularity assumption on \(K\).

Take the map \(T(u)=\exp_u V(u)\) using the spherical exponential, with \(T(u)=u\) if \(V(u)=0\). Since \(T\) is \(C^1\)-close to the identity, it is a local diffeomorphism and homotopic to the identity through these small fields. A local diffeomorphism from the compact connected sphere to itself is a covering; its degree here is one, with positive orientation from closeness to the identity. Hence it is a global diffeomorphism. Write \(J_T\) for its positive spherical Jacobian. Uniformly pointwise,
\[
 J_T(u)=1+\operatorname{div}_S V(u)
                  +O_n(|V(u)|^2+|\nabla_SV(u)|^2).            \tag{16}
\]
For clarity, this expansion requires only \(C^1\) control, even at zeros of \(V\). In ambient coordinates \(T=\cos|V|\,u+\operatorname{sinc}(|V|)V\). Differentiating in a tangent frame, the original tangent component of \(dT\) is \(I+\nabla_S V+O(|V|^2+|\nabla_S V|^2)\), and the normal component is \(O(|V|+|V||\nabla_S V|)\). This follows from the Taylor expansions of cosine and sinc and \(D_eV=\nabla_e V-\langle e,V\rangle u\) on the unit sphere. Squaring to form the Gram matrix gives \(I+\nabla_SV+(\nabla_SV)^t+O(|V|^2+|\nabla_S V|^2)\); taking the square root of the determinant proves (16). The estimates at \(V=0\) hold by the smooth even scalar expressions defining the exponential.

Change variables exactly in the mean of \(F\):
\[
 \mathbb E[F(Tu)-F(u)]
     =\mathbb E[F(Tu)(1-J_T(u))]
     =\lambda\,\mathbb E[F(Tu)f(u)]+O_n\bigl(\epsilon\|f\|_2^2\bigr).
 \tag{17}
\]
For the error use (14)–(16). The geodesic displacement is at most \(|V|\), so by (8), (14) and Cauchy–Schwarz,
\[
 |\mathbb E[(F(Tu)-F(u))f(u)]|
      \le C_n\sqrt\epsilon\,\|V\|_2\|f\|_2
      \le C_n\sqrt\epsilon\,\|f\|_2^2 .
\]
There is no change-of-variables estimate for derivatives of \(F\) required here. Orthogonality gives \(\mathbb E Ff=\|f\|_2^2\). Testing (9) with \(v=T(u)\), where the angle \(|V(u)|\) is small, gives
\[
 \begin{split}
 D&\ge\mathbb E[F(Tu)-F(u)]+\mathbb E\log(\cos|V|)\\
  &\ge \lambda\|f\|_2^2-o_n(1)\|f\|_2^2
             -\tfrac12\|V\|_2^2-O_n(\|V\|_\infty^2\|V\|_2^2)\\
  &\ge\bigl(\lambda/2-o_n(1)\bigr)\|f\|_2^2 .
 \end{split}                                                \tag{18}
\]
The logarithmic penalty bound is Taylor expansion with fixed uniform constants in a neighborhood of zero, using (15). Combining (12)–(18) establishes
\[
                    D\ge(3(n+1)/2-o_n(1))\|F\|_2^2 .        \tag{19}
\]
The coefficient \(3(n+1)/2\) is strictly larger than \(n\). This quantitative margin after removing the affine degrees is important.

Because \(|K|=\kappa_n\) and \(|K^\circ|=\kappa_n\mathbb E e^{-nG}\), we can expand the volume-product deficit using (11):
\[
 \begin{split}
 \Delta
   &= n\mathbb E G-\frac{n^2}{2}\mathbb E G^2
                                  +O_n(\epsilon\mathbb E G^2)\\
   &= nD-n^2\mathbb E F^2
                   +O_n(\epsilon D+\epsilon\mathbb E F^2).
 \end{split}                                                \tag{20}
\]
For the second line, note
\(|\mathbb E G^2-\mathbb E F^2|\le2\epsilon D\) since \(G\ge F\), and then \(\mathbb E G^2\le\mathbb E F^2+2\epsilon D\). Inserting (19) into the lower side of (20), for sufficiently small fixed \(\epsilon\), gives \(\Delta\ge c_n\|F\|_2^2\). Applying (20) again gives \(D\le C_n(\Delta+\|F\|_2^2)\). We conclude
\[
                         \|F\|_2^2+\|G\|_2^2+D
                                      \le C_n\Delta .       \tag{21}
\]
This argument does not estimate curvature, or invoke a quantitative Blaschke–Santaló result. It holds in all dimensions \(n\ge2\) and for arbitrary Lipschitz radial and support functions of convex bodies in the indicated affine position.

## 4. Recovering the full gradients from the support–radial gap

We now show that for any convex body in the fixed near-ball sandwich, its support–radial gap \(D\) also controls the gradients of both logs. This uses a different shifted direction; compare the angular composition method in the companion nonpolar Petty stability manuscript [P], but we give the full argument.

Let \(h=h_K=e^G\) on the sphere, and extend \(h\) positively homogeneously to \(\mathbb R^n\), with \(h(0)=0\). This convex nonnegative function need not be even. Its square is convex since the square is convex and increasing on the nonnegative ray. The function
\[
               L(x)=(|x|^2+h(x)^2)/4
\]
is \(1/2\)-strongly convex and positively two-homogeneous. For sphere differentiability directions \(u\), define
\[
 a(u)=\nabla_SG(u),\qquad
 w(u)=\frac{\nabla L(u)}{|\nabla L(u)|}
      =\frac{u+\theta a(u)}{\sqrt{1+\theta^2|a(u)|^2}},
           \qquad \theta=\frac{h(u)^2}{1+h(u)^2}.            \tag{22}
\]
Both \(h\) and its ambient gradient are bounded on the sphere, and the radial component of \(\nabla L(u)\) is \((1+h(u)^2)/2\), uniformly positive. In particular \(\theta\) stays in a fixed compact interval inside \((0,1)\). The map \(w\) is defined on a Borel full-measure differentiability set, and arbitrary values elsewhere can be ignored. It satisfies the measure domination
\[
                  \int H(w(u))\,d\sigma(u)
                             \le C_n\int H\,d\sigma
       \quad\text{for every nonnegative Borel }H.             \tag{23}
\]
Indeed for differentiability points \(u,v\), put \(s=|\nabla L(u)|/|\nabla L(v)|>0\). Strong monotonicity of \(\nabla L\), applied to \(u,sv\), gives
\[
               |u-sv|\le 2|\nabla L(u)|\,|w(u)-w(v)|.
\]
The gradient at \(sv\) exists by homogeneity and equals \(s\nabla L(v)\). Since \(|1-s|\le|u-sv|\), we also get \(|u-v|\le C|w(u)-w(v)|\). Thus \(w\) is injective on that set and has a Lipschitz inverse on its image. The Lipschitz bound for \((n-1)\)-dimensional Hausdorff measure gives \(\sigma(w^{-1}(A))\le C_n\sigma(A)\), and hence (23). This argument uses outer Hausdorff measures if necessary; the Borel injectivity also gives a Borel image by Lusin–Souslin. No regularity of derivatives of \(h\), or of \(w\) in the forward direction, is needed.

We test the actual support point at \(u\), namely \(x(u)=h(u)u+\nabla_Sh(u)=h(u)(u+a(u))\), in direction \(w\). This gives
\[
              G(w)\ge G(u)+
                      \log\frac{1+\theta |a|^2}{\sqrt{1+\theta^2|a|^2}} .
\]
On the other hand the radial point \(\rho_K(w)w\) satisfies
\(\rho_K(w)w\cdot u\le h(u)\). Since \(w\cdot u=(1+\theta^2|a|^2)^{-1/2}>0\), we have
\[
                F(w)\le G(u)+\tfrac12\log(1+\theta^2|a|^2).
\]
Subtracting, the exact pointwise gain is
\[
 (G-F)(w)\ge\log\frac{1+\theta |a|^2}{1+\theta^2|a|^2}
                                 \ge c_n|a|^2 .             \tag{24}
\]
The final lower bound uses the fixed bounds on \(\theta\) away from zero and one, the uniform bound on \(|a|\), and \(\log(1+t)\ge t/(1+t)\) for \(t\ge0\). Since \(G-F\ge0\), integrating and applying (23) gives
\[
                         \|\nabla_SG\|_2^2\le C_n D .
\]
Apply the identical argument to \(K^\circ\); its logarithmic support is \(-F\) and its logarithmic radial function is \(-G\), so its gap is *the same* nonnegative function \(G-F\). It lies in the same fixed near-ball sandwich. This gives the other gradient:
\[
             \|\nabla_SG\|_2^2+\|\nabla_SF\|_2^2\le C_n D . \tag{25}
\]
Equations (21),(25) prove (2) for the specified centroid.

For the Santaló-point normalization, recall that \(s(K)=0\) if and only if \(K^\circ\) has centroid zero. Indeed differentiating
\(\frac1n\int_S(h_K(u)-z\cdot u)^{-n}d\mathcal H^{n-1}(u)\) with respect to \(z\) gives \((n+1)\int_{(K-z)^\circ}y\,dy\); the Santaló point is its unique interior minimum. Apply the just-proved centroid theorem to the polar and take the polar of that linear image. Its log radial and support functions are the negatives in the opposite order, and its volume is \(\kappa_n(1-\Delta)\). Scaling by \((1-\Delta)^{-1/n}\) restores volume \(\kappa_n\), changing both log functions only by \(O_n(\Delta)\) which does not affect the estimate (2). Their difference remains unchanged. Thus (2) holds for either specified center. Finally relative symmetric difference from the equal-volume ball in this position is \(\mathbb E|e^{nF}-1|\le C_n\|F\|_2\le C_n\sqrt\Delta\). Undoing the linear change gives the corresponding equal-volume ellipsoid. This proves Theorem A.

## 5. Optimal Banach–Mazur consequences

The conversion of a radial \(H^1\) estimate to the optimal dimension-dependent supremum bound uses the cap argument in [S, Section 3] and [P]. We recall it, including the critical dimension. In the volume-normalized near-ball position put \(f=\rho_L-1\), \(a=\|f\|_\infty\). By (2), since the logarithmic radial function is uniformly small and the exponential derivative is bounded, \(\|f\|_{H^1}^2\le C_n\Delta\). The polar support estimate used in (8), now applied to \((1-a)B\subset L\subset(1+a)B\), gives \(\|\nabla_S f\|_\infty\le C_n\sqrt a\). It follows that on a cap of radius \(c_n\sqrt a\) about an extremal direction, \(|f|\ge a/2\) and has constant sign. Its measure is at least \(c_n a^{(n-1)/2}\).

For \(n=2\) the one-dimensional compact Sobolev embedding gives \(a\le C\|f\|_{H^1}\le C\sqrt\Delta\).
For \(n\ge4\), set \(m=n-1>2\) and \(p=2m/(m-2)\). The compact Sobolev embedding and cap bound give
\[
       \|f\|_{H^1}^2\ge c_n\|f\|_p^2
                 \ge c_n a^2(a^{m/2})^{2/p}
                 =c_n a^{(n+1)/2}.
\]
Thus \(a\le C_n\Delta^{2/(n+1)}\).

For \(n=3\), center spherical coordinates at an extremal direction and let \(M(\theta)\) be the circular mean of \(f\) at polar angle \(\theta\). The cap sign property gives \(|M(\theta_0)|\ge a/2\) for \(\theta_0=c\sqrt a\). Jensen on the fixed range \(\theta\in[\pi/4,\pi/2]\) gives a \(\theta_1\) there where \(|M(\theta_1)|\le C\|f\|_2\). Weighted Cauchy–Schwarz and Jensen give
\[
 |M(\theta_0)-M(\theta_1)|
  \le\left(\int_{\theta_0}^{\theta_1}|M'|^2\sin\theta\,d\theta\right)^{1/2}
       \left(\int_{\theta_0}^{\theta_1}\frac{d\theta}{\sin\theta}\right)^{1/2}
  \le C\|\nabla_S f\|_2\sqrt{\log(C/a)} .
\]
Thus \(a^2\le C\Delta\log(C/a)\). If \(a\le\sqrt\Delta\) there is nothing further to prove; otherwise the logarithm is bounded by \(\log C+\frac12\log(1/\Delta)\). This gives the asserted critical scale. Finally the concentric sandwich gives \(d(K)\le\log((1+a)/(1-a))\le C a\), proving the upper bounds in (3).

### Matching examples

We give examples and the deficit estimates to ensure sharpness in the *Blaschke–Santaló* metric, not just the earlier Petty metrics. The cap cuts, fixed harmonic and logarithmic support bump are the same geometries used in [S, Sections 5–6], and recently [P]. The witness construction and cap/Sobolev conversion are credited to those manuscripts; their Blaschke–Santaló deficit estimates below are independent of the Petty results.

A useful separation principle is as follows. Suppose radial functions \(\rho_j\) of bodies satisfy
\(\|\rho_j-1\|_\infty=O(a_j)\), \(a_j\downarrow0\), and equal \(1+o(a_j)\) uniformly on a fixed nonempty relatively open subset of the sphere, but at some directions differ from one by at least \(c a_j\). Then \(d(K_j)\ge c'a_j\). Otherwise (1) supplies translated ellipsoids \(b_j+T_jB\) within Hausdorff distance \(o(a_j)\) (the distance of the two containments is bounded by \((\lambda-1)\operatorname{diam}K_j\)). Choose \(T_j\) positive definite symmetric. The support functions and their odd/even parts yield \(|b_j|+\|T_j-I\|=O(a_j)\). Solving the exact radial equation \(|T_j^{-1}(\rho u-b_j)|=1\) gives the uniform expansion
\[
                  \rho_{b_j+T_jB}(u)-1
                         =b_j\cdot u+u^t(T_j-I)u+O(a_j^2).
\]
Since the bodies contain a common ball about zero, Hausdorff distance \(o(a_j)\) gives uniform radial difference \(o(a_j)\) via multiplicative inclusion. A linear-plus-quadratic spherical polynomial uniformly \(o(a_j)\) on the fixed open set is \(o(a_j)\) everywhere: restriction to a closed smaller cap with interior is injective on the finite-dimensional space by real analyticity, and its supremum norm is therefore equivalent to the full one. This contradicts the extremal direction. A variant used below is that if \((\rho_j-1)/a_j\) converges uniformly to a nonzero function outside the linear-plus-quadratic space, the same argument using closedness of that space proves separation.

We also record a convenient *upper* estimate of the gap \(D\) for selected smooth witnesses. Let \(L\) have smooth positive-curvature support \(h\) with \(h\) bounded above and below by fixed positive constants and \(\|\nabla_S^2 h\|_\infty\) bounded. Let \(x(u)=h(u)u+\nabla_Sh(u)\) be the support parametrization and \(w(u)=x(u)/|x(u)|\) its radial direction. This is a diffeomorphism and has spherical Jacobian
\[
 J_w(u)=\frac{h(u)\det(\nabla_S^2h+hI)}{|x(u)|^n},
\]
which is bounded above uniformly under these hypotheses. Indeed radial projection multiplies tangent area by \((x\cdot u)/|x|^n\). The angle between \(w,u\) is at most \(C|\nabla_Sh(u)|\), and \(\rho_L(w)=|x(u)|\ge h(u)\). Taylor's inequality along the geodesic from \(u\) to \(w\) therefore gives
\[
 0\le h(w)-\rho_L(w)\le h(w)-h(u)
         \le C|\nabla_Sh(u)|^2 .
\]
Integrating after the radial change of variables and using the lower bound on \(\rho_L\), we get
\[
              \mathbb E(\log h_L-\log\rho_L)
                             \le C_n\|\nabla_Sh_L\|_2^2 .    \tag{26}
\]
We use this only for the smooth witnesses with the displayed uniform bounds. For the polar the gap \(D\) is unchanged, and it is also invariant under uniform scaling.

For \(n\ge4\), choose the symmetric cap cut \(K_\eta=B\cap\{|x_n|\le1-\eta\}\). Both \(h_K\) and \(\rho_K\) equal one outside the two spherical caps of angle \(\arccos(1-\eta)=O(\sqrt\eta)\), and belong to \([1-\eta,1]\) everywhere. (Outside the caps, the point \(u\in B\) lies in the cut body and attains both values.) Therefore \(D\le C_n\eta^{(n+1)/2}\). After volume normalization the radial and support logs are shifted by \(O_n(\eta^{(n+1)/2})\); this follows by bounding the volume lost by the cap measure times the maximal radial loss \(\eta\). Thus their squared \(L^2\) norms are \(O_n(\eta^{(n+3)/2})\). The expansion (20), which uses only the volume normalization and the small uniform bounds, shows
\[
                 0<\Delta(K_\eta)\le C_n\eta^{(n+1)/2}.
\]
The original radial deviation is \(-\eta\) at the poles and zero on a fixed open equatorial region, so \(d(K_\eta)\ge c_n\eta\) by separation. Symmetry makes both specified centers the origin. This proves the sharp high-dimensional order.

For \(n=3\), use the logarithmic perturbation from [S]. Let \(u\in S^2\), \(e=e_3\), \(t=1-u\cdot e\). Fix a smooth \(0\le\chi\le1\) on \([0,2]\) equal to one on \([0,1/8]\) and zero on \([1/4,2]\). For small \(r>0\), define
\[
 b_r(u)=c r^2\chi(t)\log\frac1{r^2+t},\quad
 h_r(u)=1+b_r(u)+b_r(-u),\quad L_r\text{ with support }h_r,
 \quad K_r=L_r^\circ .
\]
For \(c>0\) sufficiently small and fixed this is smooth and positively curved. Indeed \(|\nabla_St|^2\le2t,\|\nabla_S^2t\|\le1\), and on the core the Hessian of \(r^2\log(1/(r^2+t))\) is
\[
 \frac{r^2}{(r^2+t)^2}\nabla_St\otimes\nabla_St
                  -\frac{r^2}{r^2+t}\nabla_S^2t .
\]
It has uniformly bounded norm since \(r^2t/(r^2+t)^2\le1/4\); the cutoff derivative terms are \(O(r^2)\) on their fixed annulus. The two caps are disjoint. Thus \(\frac12 I\le\nabla_S^2h_r+h_rI\le C I\), which proves the claim by the support-function criterion and makes (26) applicable uniformly. The polar remains smooth and positively curved. The pole height is \(c r^2\log(1/r^2)\) and on a fixed equatorial region \(h_r=1\).

The variable \(t\) is uniform on its interval under spherical probability. Hence
\[
 \|b_r\|_2^2\le C r^4\int_0^{1/4}\log^2(1/t)\,dt=O(r^4),\qquad
 \|\nabla_Sb_r\|_2^2
     \le C r^4\left(1+\int_0^{1/4}\frac{t}{(r^2+t)^2}\,dt\right)
          =O(r^4\log(1/r)).
\]
In particular \(h_r\) meets the uniform hypotheses of (26). For \(K_r\), whose radial function is \(1/h_r\), the same gap bound by polarity is \(D=O(r^4\log(1/r))\). Its log radial function has \(L^2\) norm squared \(O(r^4)\); normalizing the volume shifts it by \(O(r^2)\), by the integrable bound \(\int_0^{1/4}\log(1/t)dt\). The \(L^2\) support log obeys the bound needed for (20), since \(\mathbb E G^2\le\mathbb E F^2+C\epsilon D\) and both logs are uniformly small. Thus
\[
                       0<\Delta(K_r)\le C r^4\log(1/r).
\]
The unnormalized radial deviation vanishes on an equatorial open region and has pole size \(\asymp r^2\log(1/r)\). Separation yields \(d(K_r)\ge c r^2\log(1/r)\). As \(x\log(1/x)\) is increasing for small positive \(x\), this gives the matching scale in (3), and \(d(K_r)/\sqrt{\Delta(K_r)}\to\infty\). In particular a quadratic lower deficit bound \(c\,d(K)^2\) is false in dimension three, even with smooth symmetric witnesses.

For \(n=2\), take \(L_\eta\) with support \(h=1+\eta\cos4\theta\) for small positive \(\eta\), and \(K_\eta=L_\eta^\circ\). The support has uniformly positive curvature and bounded second derivatives, so (26) gives \(D=O(\eta^2)\); its log radial \(F=-\log h\) has squared \(L^2\) norm \(O(\eta^2)\), and volume normalization adds \(O(\eta)\) at most to it. Equation (20) gives \(\Delta(K_\eta)\le C\eta^2\). The normalized leading radial variation is outside the linear-plus-quadratic spherical space (it is a nonzero fourth harmonic, plus a possible constant), so \(d(K_\eta)\ge c\eta\) by the separation variant. These bodies are symmetric. For all three families strict positivity of the deficits follows from the classical equality case and separation. Extract a subsequence if strictly decreasing positive deficits are desired. This proves the order-wise lower assertions and completes Theorem B.

## 6. The geometric Funk maximum at small radii

Now let \(K\) again have its centroid at the origin, as in the exact statement of [F, Conjecture 8.2]. Normalize \(|K|=\kappa_n\) and write \(\rho=\rho_K,\ h=h_K\). For \(0\le\tau<1\) put
\[
             \Psi_\tau(K)=\frac1{\kappa_n^2}\int_K
                                              |(K-\tau x)^\circ|\,dx .
\]
Changing \(z=\tau x\) in (4), one has
\(\widetilde M_\tau(K,0)=\tau^n\kappa_n^2\Psi_\tau(K)\).
Polar integration and the radial formula for \(K\) give the exact expression
\[
 \Psi_\tau(K)=
 \mathbb E_{u,v}\left[n\int_0^{\rho(v)}
             r^{n-1}(h(u)-\tau r(u\cdot v))^{-n}\,dr\right],
 \qquad \Psi_0(K)=1-\Delta(K).                              \tag{27}
\]
The normalizations follow since spherical area is \(n\kappa_n\), and polar volume at a translate is \(\kappa_n\mathbb E(h-u\cdot z)^{-n}\). We use only positive sufficiently small \(\tau\), for which uniform positive denominator bounds hold in the John sandwich (6). The original \(0\le\tau<1\) expression in (27) is legitimate since \(x\in K\) implies \(\tau x\in\operatorname{int}K\).

Define a scalar corrected kernel, for \(a,b>0,z\in[-1,1]\):
\[
 \mathcal L_\tau(a,b,z)=
    n\int_0^a r^{n-1}
       \big[(b-\tau r z)^{-n}-b^{-n}
                       -n\tau r z\,b^{-n-1}\big]\,dr .      \tag{28}
\]
The linear term integrates to zero in (27). More explicitly its integral is
\(n^2\tau/(n+1)\mathbb E_u[h(u)^{-n-1}
 u\cdot\mathbb E_v(\rho(v)^{n+1}v)]=0\) by the centroid condition. Thus the nonlinear correction to the ordinary volume product is exactly
\[
 R_\tau(K):=\Psi_\tau(K)-\Psi_0(K)
          =\mathbb E_{u,v}\mathcal L_\tau(\rho(v),h(u),u\cdot v).  \tag{29}
\]
In a fixed positive compact interval \(r_n\le a,b\le R_n\), and for \(0\le\tau\le r_n/(2R_n)\), there is a uniform estimate
\[
        \max_{|\beta|\le2}
        |\partial_{(a,b)}^\beta\mathcal L_\tau(a,b,z)|
                                        \le C_n\tau^2 .     \tag{30}
\]
Here \(z\) is any number in \([-1,1]\). To see this, at \(\tau=0\) both the bracket and its first \(\tau\) derivative vanish identically in \(a,b,r,z\); its \(\tau\) derivatives through order two, together with the finitely many \(b\) and \(r\) derivatives needed after differentiating the integral in \(a,b\), are uniformly bounded since \(b-\tau rz\ge r_n/2\) on the compact parameters. Taylor's formula in \(\tau\) with integral remainder proves (30).

First (29)–(30) give \(|R_\tau(K)|\le C_n\tau^2\) in the uniform affine sandwich for *all* centroid-centered \(K\). Such an affine image exists by (6) and \(\Psi_\tau\) and \(\Delta\) are affine invariant with the centered variables as described after (6).

There is a stronger, relative estimate near the ball:
\[
                |R_\tau(K)-R_\tau(B)|\le C_n\tau^2\Delta(K)
 \quad\text{if }\Delta(K)<c_n .                              \tag{31}
\]
To prove it use the position (7) and the coercive estimate (21); for such \(K\) the two ordinary functions \(\rho,h\) are uniformly close to 1 by the qualitative argument. Taylor expand (28) in \(a,b\) at \(a=b=1\):
\[
 \begin{split}
 \mathcal L_\tau(a,b,z)
  &=\mathcal L_\tau(1,1,z)
       +\partial_a\mathcal L_\tau(1,1,z)(a-1)
       +\partial_b\mathcal L_\tau(1,1,z)(b-1)
       +O_n(\tau^2[(a-1)^2+(b-1)^2]).
 \end{split}                                                \tag{32}
\]
When integrated over \(u,v\), the coefficient of \(\rho(v)-1\) is
\(\mathbb E_u\partial_a\mathcal L_\tau(1,1,u\cdot v)\), a constant independent of \(v\) by rotation invariance. Analogously the coefficient of \(h(u)-1\) is a constant independent of \(u\); both constants are \(O_n(\tau^2)\). The volume normalization and (11),(21) give
\[
 \begin{split}
 |\mathbb E(\rho-1)|&=|\mathbb E F+O(\mathbb E F^2)|
                             \le C_n\Delta,\\
 |\mathbb E(h-1)|&=|\mathbb E G+O(\mathbb E G^2)|
      \le D+|\mathbb E F|+C\mathbb E G^2\le C_n\Delta,\\
 \|\rho-1\|_2^2+\|h-1\|_2^2&\le C_n\Delta.
 \end{split}
\]
The last uses the bounded exponential derivative on the uniform log neighborhood. Substituting these three bounds in the integrated (32) proves (31). This is the essential reason a *uniform* small-radius result follows: the correction error is quadratic in the shape and is measured by the exact ordinary deficit, not merely by a weaker Hausdorff power of it.

If \(\Delta<c_n\), (29),(31) give
\[
                      \Psi_\tau(B)-\Psi_\tau(K)
                         \ge(1-C_n\tau^2)\Delta .
\]
If \(\Delta\ge c_n\), the all-body bound after (30) gives the same lower bound up to an error \(C_n'\tau^2\), which is at most \(\Delta/2\) for a sufficiently small fixed \(\tau_n\). By decreasing \(\tau_n\) if needed to handle both regimes and uniform denominator restrictions, we obtain
\(\Psi_\tau(B)-\Psi_\tau(K)\ge\Delta/2\)
for *every* centered \(K\) and \(0<\tau\le\tau_n\). Multiplying by \(\tau^n\kappa_n^2\) is exactly (5). If equality of the Funk volumes holds, then \(\Delta=0\) and the classical Blaschke–Santaló equality implies that \(K\) is an ellipsoid. Conversely any ellipsoid centered at its centroid is a linear image of the unit ball, so gives equality for all radii by affine invariance.

For the least-center quantity, translate each body to its centroid first. Translation invariance of (4) and \(\widetilde M_\tau(K)\le\widetilde M_\tau(K,0)\) give the same upper bound. For ellipsoids the centroid is the unique minimizing center (Faifman [F, Lemma 8.1 and the strict convexity argument for translations]); thus their least-center value is the ball's centered value, and equality in the bound forces an ellipsoid by (5). This completes Theorem C.

## 7. Interpretation and scope

The two estimates are linked but genuinely different. Theorem A is a stability theorem for the ordinary volume product at a centroid or Santaló center; it uses only the classical equality theorem and no new global Mahler input. The new transport giving (18) works for arbitrary nonsymmetric convex bodies, and the shifted gap estimate (24) upgrades the resulting \(L^2\) bound to full \(H^1\) without estimating any curvatures of the original body. Theorem C uses this quantitative local information to establish a single small-radius threshold valid across the entire class of bodies, together with a gap proportional to the ordinary Blaschke–Santaló deficit.

The conjecture in [F] for arbitrary radius remains open in this work. We do not derive the geometric assertion from the distinct coupled functional conjecture; indeed the functional counterexamples in [G] do not imply counterexamples to the indicator-function geometric problem. Nor do we claim that the small-radius threshold found here is the best possible, or dimension-free.

## 8. References and exact attribution

[B0] Károly J. Böröczky, talk report in *Convex Geometry and its Applications*, Oberwolfach Reports 2009, report 53, printed p.2863 (PDF p.13), https://publications.mfo.de/bitstream/handle/mfo/3154/OWR_2009_53.pdf . After stating a stability result with deficit power \(5n\) it says that the optimal exponent is probably \((n+1)/2\). We resolve the order in dimensions at least four and identify the critical logarithmic exception in dimension three; the statement here is about small-deficit powers and initial center as specified, not a claim of exact constants.

[B1] K. J. Böröczky, *Stability of the Blaschke–Santaló and the affine isoperimetric inequality*, Adv. Math. 225 (2010), 1914–1928; the earlier general-dimensional Banach–Mazur stability. K. Ball and K. J. Böröczky, *Stability of some versions of the Prékopa–Leindler inequality*, Monatsh. Math. 163 (2011), 1–14, improve that order. See also Fradelizi–Meyer–Zvavitch, *Volume Product*, survey (2022), stability discussion, for the pre-2026 exponents.

[I] M. N. Ivaki, *Stability of the Blaschke–Santaló inequality in the plane*, Monatsh. Math. 177 (2015), 451–459, arXiv:1405.5384, main theorem printed p.2, gives Banach–Mazur orders \(\varepsilon^{1/4}\) for general planar convex bodies and \(\varepsilon^{1/2}\) for origin-symmetric ones. The latter order and its existence are prior; our unified estimate includes nonsymmetric planar bodies and improves their exponent.

[BPS] K. J. Böröczky, K. Patsalos and C. Saroglou, *On Ball's conjectured Santaló-type inequality*, arXiv:2602.20325v3, May 23, 2026, Theorem 1.6 gives the reported sharp symmetric-difference-squared stability in the origin-symmetric class. The remark after Corollary 1.7 gives the consequent deficit lower power \(n+1\) in Banach–Mazur distance. We credit this previous sharp symmetric-difference result and do not use it in our proof. Our \(H^1\) estimate and sharp Banach–Mazur orders for general bodies, including the dimension-three logarithm, are distinct.

[F] Dmitry Faifman, *A Funk perspective on billiards, projective geometry and Mahler volume*, arXiv:2012.12159v3, https://arxiv.org/pdf/2012.12159v3 ; J. Differential Geom. 127 (2024). Section 8, Lemma 8.1 and Conjecture 8.2 give exactly the centered geometric Funk-volume question, and Theorem 8.11 proves the unconditional case. We prove its uniform small-positive-radius scope in the full class. It is not the functional Conjectures 8.7 and 8.9 of that paper.

[G] Blake Stone, *Faifman's coupled functional Santaló conjectures: nonsymmetric counterexamples and exact Gaussian instability thresholds*, January 2, 2027. Canonical https://github.com/blakestone-x/math/blob/34f0d64cdb15f852e2bf1b255395a6e61304eeb2/Geometry/Faifman-CoupledFunctionalSantalo-FullNonsymmetricCounterexamples-ExactGaussianInstabilityThreshold-20270102/proof.md . The separate all-dimensional functional counterexamples use smooth nonindicator potentials and do not settle the geometric conjecture. The present positive geometric result is deliberately restricted to small radii.

[S] Blake Stone, *Optimal Banach–Mazur stability rates for the Petty projection inequality: the critical logarithm in dimension three*, January 1, 2027, https://github.com/blakestone-x/math/blob/6f19e0ed9855c1e614809e5ddafe28d2cdaff5b3/Geometry/Boroczky-LinWu-Petty-Stability-OptimalBanachMazurRates-CriticalLogarithmicDimension-20270101/paper.md . The cap-Sobolev conversion, ellipsoid separation and logarithmic pole perturbation in Sections 5 here are reused from this earlier manuscript for the *distinct polar Petty deficit*, with the present separate Blaschke–Santaló verification. The higher-dimensional cap-power obstruction in the polar Petty context goes back to Böröczky, arXiv:1105.3251, example after Corollary 5.

[P] Blake Stone, *Sharp stability of the nonpolar Petty projection-volume inequality in every dimension*, January 2, 2027, https://github.com/blakestone-x/math/blob/4ea4497ea2cdf40ee436847e4b7c8e2143a4d8ad/Geometry/PettyOAI088-NonpolarProjectionVolume-SharpAffineIsoperimetricStability-AllDimensions-20270102/proof.md . Its shifted strong-convex-gradient co-Lipschitz sphere map is an antecedent to the angular composition step in Section 4; we fully prove that step here for the non-even support function and use a different support–radial gap identity. The Petty inequality and recent proofs are not inputs to this Blaschke–Santaló or geometric Funk theorem.

The proof imports the classical Blaschke–Santaló inequality and its ellipsoid equality, ordinary spherical harmonic decomposition, standard linear Schauder/Bochner/Sobolev results, and elementary convex polarity and support formulas. It does not assume a recent nonstandard quantitative result, differentiability of a general boundary beyond almost-everywhere Lipschitz differentiability, or symmetry.

Nearby minimum results, distinct from Theorem C: Fradelizi–Lin, *On the symmetric Mahler conjecture in Funk geometry*, arXiv:2612.35348v1, settles the all-radius minimum in the origin-symmetric class by Hanner polytopes. The recent companion nonsymmetric small-radius simplex-minimizing theorem is https://github.com/blakestone-x/math/blob/4057d6891b357e489870b74808c67110329c2788/Geometry/FaifmanVernicosWalsh-NonsymmetricFunkVolume-UniformSmallRadiusSimplexMinimization-MahlerStabilityTransfer-20270102/proof.md . These are minimization, not maximization results.

## Verification and prior-art receipt

All three independent internal mathematical review lanes reconstructed the full 41,695-byte version before the final source links and editorial credit above, reporting no gap in the transport/Jacobian gain, support–radial gradient argument, dual center transfer, sharp examples or uniform small-radius correction. This is internal cold proof review, not outside peer review. The fresh WRS 14,045 and AIRR 5,303 all-record prior-scope scans at 2027-01-02 01:21 UTC yielded no matching claim for the nonsymmetric sharp (H^1)/Banach–Mazur stability or the arbitrary-body small-radius maximal Funk result. Current exact primary-source checks found the credited earlier estimates and the geometric question. The broad own repository gate at 9545a55c located our separate functional disproof, the polar/nonpolar Petty stability work and unrelated materials, not this Blaschke–Santaló/Funk maximization theorem. The Ivaki main theorem and Böröczky–Patsalos–Saroglou v3 Theorem 1.6 and its Banach–Mazur remark were inspected directly. Appropriate credit is retained; no claim of first symmetric-difference stability in the symmetric class is made.

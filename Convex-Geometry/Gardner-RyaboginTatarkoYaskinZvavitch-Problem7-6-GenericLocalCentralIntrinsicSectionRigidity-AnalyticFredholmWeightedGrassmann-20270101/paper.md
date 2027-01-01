# Generic local rigidity from central intrinsic-section data: an elliptic normal operator and analytic paths

## 1. Main theorem and exact scope

Let \(n\ge3\), \(2\le k\le n-1\), and \(1\le i\le k\). For an origin-symmetric smooth strictly positively curved convex body \(K\subset\mathbb R^n\) containing the origin, define
\[
 S_{k,i}(K)(E)=V_i(K\cap E),\qquad E\in G(n,k),
\]
where the intrinsic volume \(V_i\) is computed in the Euclidean \(k\)-space \(E\). The case \(i=k-1\) is one half of the relative boundary area, and \(i=k\) is ordinary volume. The radial function is denoted \(\rho_K\).

**Theorem.** For every fixed triple \((n,k,i)\) there exists an open dense subset \(\mathcal U_{k,i}\) in the space of origin-symmetric \(C^\infty\) convex bodies with positive principal curvatures, with its \(C^\infty\) radial topology, such that:

1. Each \(K_0\in\mathcal U_{k,i}\) has a finite \(C^N\) radial neighborhood on which \(S_{k,i}\) is injective. In that neighborhood there is a quantitative local inverse estimate
\[
 \|\rho_{K_1}-\rho_{K_2}\|_{L^2(S^{n-1})}
 \le C\left\|R_k^*\big[S_{k,i}(K_1)-S_{k,i}(K_2)\big]
                                                    \right\|_{H^{k-1}(S^{n-1})},       \tag{1}
\]
where \(R_k\) is the probability-normalized spherical \(k\)-plane transform, and \(R_k^*\) its invariant-measure adjoint.
   Equivalently one can use the ordinary data estimate (18) with Sobolev loss ((k-1)/2), which is sharp for uniform local Lipschitz inverse estimates even at the ball.
2. The round balls lie in \(\mathcal U_{k,i}\). For **every** such body \(K\), the explicit path of convex gauges
\[
 p_t(x)=(1-t)|x|_2+t\,p_K(x),\qquad K_t=\{p_t\le1\},\qquad 0\le t\le1             \tag{2}
\]
lies in \(\mathcal U_{k,i}\) except at finitely many \(t\). In particular every smooth positively curved body is a limit of bodies with the asserted local inverse property. The finitely many possible exceptional parameters may depend on the body and on \(k,i\).
3. Since there are only finitely many \(k,i\) in fixed dimension, one may choose a single open dense set \(\mathcal U=\bigcap_{2\le k\le n-1,\ 1\le i\le k}\mathcal U_{k,i}\) on which all these local rigidity and stability statements hold simultaneously; for the paths (2) only finitely many parameters are exceptional for the simultaneous property.

These are genuinely **local** inverse statements about pairs of bodies, not global uniqueness of every smooth body. They are compatible with the known global counterexamples to determination from surface areas of central hyperplane sections.

Gardner's *Geometric Tomography*, 2nd ed. (2006), Problem 7.6, p. 289, asks about determination from intrinsic volumes of corresponding central sections. His Update 3.0 (September 2026), p. 12, records positive results in special classes and earlier noncentered counterexamples. The following December 2026 advances must be distinguished. Ryabogin, Tatarko, Yaskin and Zvavitch, *Counterexamples to uniqueness from the surface areas of central sections*, Hexagon 2612.06353v1, Theorem 3, obtain symmetric convex counterexamples in every ambient dimension at least three. Their actual full paper after Eq. (5.4), Proposition 15 and its subsequent paragraph, also explicitly obtains **local pair uniqueness near the Euclidean sphere** for the surface-area map in a sufficiently small \(H^s\) neighborhood (\(s>n+5\) even integer), via an inverse function argument. The companion arXiv:2612.37613, Theorem 1, obtains global characterization of round balls from constant surface areas of all corresponding central \(k\)-sections. We do not claim a first near-ball local surface theorem, a first ball characterization, or a global solution. The contribution here is the open-dense local inverse theorem for all intrinsic orders, the explicit finite-exception property along every gauge path, and the stability estimate with a common elliptic normal operator. The argument is also independent of a nonlinear inverse-function theorem with derivative loss.

All operators below can be considered on the real projective manifold \(M=\mathbb{RP}^{n-1}\), identifying smooth functions there with even functions on \(S^{n-1}\). We use the standard Euclidean sphere Sobolev norms of these even lifts and probability invariant measures. Write
\[
 D=n-1,\qquad l=k-1\in\{1,\ldots,D-1\}.
\]

## 2. Exact derivative of the section intrinsic volume

We first give the derivative including the dependence on the incidence variables \(E,u\), with \(u\in S(E)\). Take a smooth radial function \(\rho>0\) defining an origin-symmetric strictly positively curved body, and let \(f\) be a smooth even perturbation of it. For small \(t\), positive curvature is open in \(C^2\), so \(\rho+tf\) still defines such a body. The induced sections in the \(k\)-spaces are smooth with positive principal curvatures: the restriction of the homogeneous gauge has positive Hessian on directions not radial, and hence so does the section gauge.

Parametrize the relative boundary of the central section by
\[
 X_E(u)=\rho(u)u,\qquad u\in S(E).
\]
Let \(\nu_E\) be its outer unit normal (in \(E\)), and let \(\kappa_1(E,u),\ldots,\kappa_{k-1}(E,u)>0\) denote the relative Euclidean principal curvatures there. The radial map's tangential Jacobian and normal velocity under \(\rho+tf\) satisfy
\[
 dA_E=\frac{\rho^{k-1}}{\langle u,\nu_E\rangle}\,dS_E(u),
 \qquad
 V_{\rm normal}=f(u)\langle u,\nu_E\rangle.                    \tag{3}
\]
Indeed the Gram matrix of radial tangents in an orthonormal spherical frame is \(\rho^2I+\nabla_E\rho\,(\nabla_E\rho)^T\); \(\nu_E=(\rho u-\nabla_E\rho)/\sqrt{\rho^2+|\nabla_E\rho|^2}\). The two displayed formulas follow directly, and their product cancels the angle factor.

Normalize the intrinsic volumes by the usual Steiner polynomial
\[
 |C+\varepsilon B_E|_k=\sum_{j=0}^k\omega_{k-j}V_j(C)\varepsilon^{k-j},
 \qquad \omega_0=1.                                         \tag{4}
\]
For \(C\) smooth and positively curved, the first variation of (4) under a general smooth normal speed \(v\) gives
\[
 D V_i(C)[v]=\frac1{\omega_{k-i}}\int_{\partial C}
                   v\, e_{k-i}(\kappa_1,\ldots,\kappa_{k-1})\,dA,                  \tag{5}
\]
where \(e_j\) is the elementary symmetric polynomial, \(e_0=1\). To verify (5), the derivative of the outer parallel map \(x\mapsto x+\varepsilon \nu(x)\) has tangent determinant \(\prod_j(1+\varepsilon\kappa_j)\). The normal of the parallel surface is \(\nu(x)\); under a moving \(C\), the time derivative of \(x+\varepsilon\nu(x)\) has the same normal component \(v\), since \(\dot\nu\perp\nu\). The ordinary volume derivative is therefore \(\int v\prod_j(1+\varepsilon\kappa_j)dA\). Equating coefficients of the polynomial derivative in (4) proves (5) for \(i\ge1\) (and is consistent with \(V_0=1\)). This also proves the formula without assuming the deformation is Minkowski addition.

With \(\sigma_E=dS_E/|S^{k-1}|\), (3)–(5) give exactly
\[
 D_\rho S_{k,i}[f](E)
   =\int_{S(E)}w_\rho(E,u) f(u)\,d\sigma_E(u),\qquad
 w_\rho(E,u)=
 \frac{|S^{k-1}|}{\omega_{k-i}}\,
     \rho(u)^{k-1} e_{k-i}(\kappa_1(E,u),\ldots,\kappa_{k-1}(E,u)).                \tag{6}
\]
Thus \(w_\rho>0\) on the compact incidence manifold. It is even in \(u\). Although individual eigenvalues of a shape operator need not be smooth at multiplicities, their elementary symmetric polynomials in (6) are polynomial functions of its entries. In any local orthonormal frame in \(E\), these entries are smooth functions of \(\rho,\nabla_E\rho,\nabla_E^2\rho\), with positive metric denominators and the same strictly convex radial normal. In particular \(w_\rho\) is smooth in both \(E,u\), depends continuously in each finite \(C^a\) norm on \(\rho\) in \(C^{a+2}\), and depends real-analytically on a real-analytic smooth radial path in any finite \(C^a\) norm. These statements also follow directly from the Gram matrix in (3) and the first and second derivatives of \(X_E\). At the unit ball every principal curvature is one, so \(w_1\) is a strictly positive constant \(b_{k,i}\).

Define the weighted transform for a smooth even-in-\(u\) incidence weight \(w\) by
\[
 T_w f(E)=\int_{S(E)}w(E,u)f(u)\,d\sigma_E(u),\qquad R_k=T_1.
\]
The adjoint for invariant probabilities is
\[
 R_k^*g(u)=\int_{\{E\ni u\}}g(E)\,d\gamma_u(E),                 \tag{7}
\]
where \(\gamma_u\) is the invariant probability on the fiber of the incidence projection. Both formulas follow by disintegrating the invariant measure on the incidence manifold, in the two orders. Define the cross-normal
\[
 N_w=R_k^*T_w .
\]

## 3. The cross-normal operator is elliptic with positive principal symbol

We supply the needed kernel and symbol calculation, since positivity of a real-space kernel alone would not prove ellipticity.

**Lemma.** For every smooth incidence weight \(w\), \(N_w\) is a classical pseudodifferential operator on \(M\) of order at most \(-l\). Under the standard Euclidean identification at \(u\) of covectors with vectors orthogonal to \(u\), its principal symbol is
\[
 \sigma_{-l}(N_w)(u,\eta)=c_{n,k}|\eta|_2^{-l}
      \int_{G(\eta^\perp\cap u^\perp,l)}
               w(\operatorname{span}(u,W),u)\,d\gamma_{\eta}(W),
 \qquad \eta\ne0,                                             \tag{8}
\]
where \(c_{n,k}>0\) is a constant fixed by the measure and symbol conventions, and the displayed Grassmannian probability is on the \((D-1)\)-dimensional space perpendicular to \(\eta\) within \(u^\perp\). This includes the zero-dimensional Grassmannian of choices when \(l=D-1\), in which case there is just the whole \(\eta^\perp\cap u^\perp\). In particular \(w>0\) implies ellipticity. For every real \(s\) the map \(w\mapsto N_w\) is continuous linear from a sufficiently high finite \(C^a\) norm to the bounded operators \(H^s(M)\to H^{s+l}(M)\).

**Proof.** Fix \(u\) and identify the \(k\)-planes containing it with \(E=\mathbb R u\oplus W\), \(W\in G(u^\perp,l)\). Away from the projective diagonal the integral kernel is smooth, as can be seen explicitly. On the sphere write \(v=\cos r\,u+\sin r\,z\) with \(z\in S(u^\perp)\), \(0<r<\pi\). The uniform \(v\) on \(S(E)\) has radial density proportional to \(\sin^{l-1}r\,dr\), and \(z\) is uniform on \(S(W)\). After averaging \(W\), \(z\) is uniform on \(S(u^\perp)\) and the conditional law of \(W\) is the invariant probability on the \(l\)-planes containing \(z\). Relative to uniform sphere measure in ambient dimension \(n\), whose radial density is proportional to \(\sin^{D-1}r\,dr\), the kernel is
\[
 C_{n,k}(\sin r)^{l-D}\int_{\{W\ni z\}}
 w(\mathbb Ru\oplus W,\cos r\,u+\sin r\,z)\,d\gamma_z(W).        \tag{9}
\]
The conditional measure follows by the unique invariant measures on the flag manifold of a unit vector in an \(l\)-plane, and smooth dependence of that integral follows by local orthogonal lifts and integration over a fixed compact fiber. The only singularities are \(v=u\) and \(v=-u\), the same point in projective space. Since \(w\) and \(f\) are even in \(v\), we work in one hemisphere and use projective coordinates without a second singularity.

Near the projective diagonal, use the smooth local coordinate \(z\in T_uM=u^\perp\) defined by \(v=(u+z)/\sqrt{1+|z|^2}\). This coordinate is convenient because \(v\in E\) if and only if \(z\in W\), exactly. Its section surface Jacobian is \((1+|z|^2)^{-k/2}dz\) in \(W\) (differentiate the normalized vector map, or use the polar surface formula). Consequently the localized kernel at fixed \(u\), relative to Lebesgue \(dz\), is the weighted average
\[
 C'_{n,k}\int_{G(u^\perp,l)}
 \int_W a(u,W,z)\, f\!\left(\frac{u+z}{\sqrt{1+|z|^2}}\right)
                  dz_W\,d\gamma(W),                         \tag{10}
\]
where \(a(u,W,z)=\chi(u,z)(1+|z|^2)^{-k/2}w(\mathbb Ru\oplus W,v)\) and \(\chi\) is a smooth cutoff equal to one near zero. Any factor arising from passage from sphere to projective probability is incorporated into the positive constant \(C'_{n,k}\). Formula (10) is an identity for the localized operator, with no approximation of the integration subspaces.

In polar coordinates \(z=r\omega\) in \(T_uM\), averaging the \(l\)-plane volumes in (10) gives an ordinary locally integrable kernel
\[
 |z|^{l-D} A(u,z/|z|,|z|),                                   \tag{11}
\]
where \(A\) is smooth in the angular variables and in \(r\ge0\) on its compact support. This is the same flag disintegration as in (9), now using the flat \(l\)-dimensional polar Jacobian \(r^{l-1}\) instead of the ambient \(r^{D-1}\). In fixed local manifold coordinates, converting (10)'s moving normal coordinate into coordinate difference is a smooth diffeomorphism with invertible linear part, so it preserves the structure (11), conjugating the principal homogeneous kernel by the linear coordinate map in the standard way.

We recall briefly why a kernel (11), smooth away from the diagonal and with \(l>0\), gives a pseudodifferential operator of the asserted order; this also supplies the finite-norm continuity needed below. Taylor-expand \(A(u,\omega,r)\) in \(r\) at zero. The terms give homogeneous locally integrable kernels of degrees \(l-D+j\) and the remainder vanishes to any prescribed extra radial order. In a fixed coordinate chart, a dyadic shell \(r\asymp2^{-j}\) in the remainder of radial order \(m\) has \(z\)-Fourier transform, with \(u\)-derivatives and \(\eta\)-derivatives of multi-index \(\beta\), bounded by
\[
 C\,2^{-j(l+m+|\beta|)}
     (1+2^{-j}|\eta|)^{-L}.
\]
This follows by scaling to a fixed annulus, the \(L^1\) size of the scaled smooth amplitude, and integration by parts \(L\) times in the direction \(\eta/|\eta|\); \(u\)-derivatives on fixed coordinates preserve the same radial order. For \(L>l+m+|\beta|\), summing the shells gives the standard symbol estimates of order \(-l-m\). The smooth remainder away from the diagonal is smoothing by ordinary integration by parts. For each homogeneous term, its locally integrable polynomial-growth extension on all \(T_uM\) is a homogeneous tempered distribution. Its Fourier transform is homogeneous of the dual degree away from the origin; the same dyadic integration by parts, including the large shells after enough differentiation, shows that it is smooth there. A cutoff near zero changes its high-frequency symbol only by a lower-order (in fact rapidly decreasing away from \(\eta=0\)) term. Thus the kernel has a classical symbol whose leading term is the Fourier transform of the leading homogeneous kernel. These estimates also prove continuity of each required finite collection of symbol seminorms in finitely many derivatives of the weight on the compact incidence manifold. Combining the standard Sobolev boundedness theorem for symbols of order \(-l\) with a finite chart partition gives the stated \(H^s\to H^{s+l}\) boundedness and finite-norm continuity. For clarity, the only operator-theoretic facts imported here are the usual pseudodifferential Sobolev boundedness, composition and elliptic Fredholm/regularity theorems on compact smooth manifolds; (9)–(11) establish the needed symbol class rather than assuming an unverified normal-operator property.

It remains to calculate its leading Fourier transform; one cannot infer positivity from the pointwise kernel. The leading term of (10) is the homogeneous distribution on \(T_uM\)
\[
 K_u^{(0)}= C'_{n,k}\int_{G(u^\perp,l)}
 w(\mathbb Ru\oplus W,u)\,(\text{Lebesgue measure on }W)\,d\gamma(W).
                                                                    \tag{12}
\]
With Fourier convention \(e^{-iz\cdot\eta}\), the transform of Lebesgue measure on \(W\) is \((2\pi)^l\) times the delta imposing \(P_W\eta=0\). Hence, for \(\eta\ne0\), the Fourier transform of (12) is a positive constant times the weighted coarea integral over the \(W\)'s perpendicular to \(\eta\). More explicitly, at a plane \(W\subset \eta^\perp\), choose local smooth frames in \(W\). The map assigning the \(l\) components of \(P_W\eta\) has derivative of rank \(l\): varying the plane by an arbitrary linear map from \(W\) to \(W^\perp\) with image in the line of \(\eta\) changes these \(l\) components independently. In orthonormal frame and Grassmann tangent coordinates the resulting normal Jacobian is a positive constant times \(|\eta|^l\). Rotations fixing \(\eta\) act transitively on the zero fiber \(G(\eta^\perp,l)\), and preserve all measures and the coarea Jacobian, so its remaining measure is precisely a positive constant times invariant probability. This proves (8) including the \(|\eta|^{-l}\) normalization; the constant is independent of \(u,\eta,w\). The calculation holds also for complex weights by linearity. Ellipticity for positive weights follows because the average in (8) is bounded below by \(\min w>0\) on unit covectors. \(\square\)

In particular, writing \(N_1=R_k^*R_k\), the unweighted operator is self-adjoint and nonnegative on \(L^2(M)\) and elliptic of order \(-l\). We claim it is an isomorphism
\[
 N_1:H^s(M)\longrightarrow H^{s+l}(M)                         \tag{13}
\]
for every real \(s\). Ellipticity implies Fredholmness and smoothness of its distributional kernel. A smooth \(f\) in that kernel satisfies \(\int_M fN_1f= \|R_k f\|_2^2=0\), so \(R_k f=0\) on all \(k\)-planes by continuity. Restrict \(f\) to the unit sphere of any \((k+1)\)-plane; it is even and all its hyperplane great-sphere means are zero. The classical spherical Funk transform on even functions in dimension \(k+1\) is injective (its eigenvalue on degree \(2a\) spherical harmonics is \((-1)^a(1/2)_a/(k/2)_a\), nonzero for every \(a\)). Thus the restriction is zero, and these subspaces cover the sphere. This proves trivial kernel. The distributional cokernel is the kernel of the adjoint, which is the same elliptic self-adjoint operator; it too is smooth and zero by the same argument. Consequently (13) is a bounded inverse isomorphism. This proof does not assume pointwise restrictions of an arbitrary \(L^2\) function to a selected section; the elliptic regularity step comes first.

## 4. Local inverse estimate at a regular body

For a radial function \(\rho\) defining a smooth positive-curvature centrally symmetric body put
\[
 L_\rho=N_{w_\rho}:L^2(M)\to H^l(M),\qquad
 A_\rho=N_1^{-1}L_\rho:L^2(M)\to L^2(M).                       \tag{14}
\]
These are bounded linear maps, and \(L_\rho\) is elliptic Fredholm of order \(-l\), by (6) and the lemma. The positive weight and a homotopy of positive weights to \(1\) show that its Fredholm index is zero; equivalently \(A_\rho\) is elliptic of order zero with positive principal symbol relative to that of \(N_1\). Let \(\mathcal U_{k,i}\) consist exactly of smooth positively curved bodies for which \(A_\rho\) is invertible (this is a sufficient regularity condition, not a characterization of every locally injective body). Since \(w_\rho\) depends continuously in finite \(C^a\) norms on \(\rho\), and the lemma gives operator-norm continuity, invertibility is open in a sufficiently high finite \(C^N\) radial topology. At every round ball \(w_\rho\) is a positive constant, so \(A_\rho\) is a positive multiple of the identity.

Let a base body \(K_0\in\mathcal U_{k,i}\) be fixed and write \(\rho_0=\rho_{K_0}\). Choose a sufficiently small \(C^N\) ball about \(\rho_0\), within the even smooth functions, on which every radial function is positive and has positive curvature (the latter is open in \(C^2\) and \(N\ge2\)). The ball is convex as a set of functions, so the straight radial segment \(\rho_t=(1-t)\rho_{K_2}+t\rho_{K_1}\) stays inside it. By the preceding continuity take the ball small enough also that for every \(\rho\) in it
\[
 \|L_\rho-L_{\rho_0}\|_{L^2\to H^l}
               \le (2\|L_{\rho_0}^{-1}\|_{H^l\to L^2})^{-1}.                    \tag{15}
\]
All estimates are uniform on that ball. Integrate the exact first variation (6) along the segment and apply the fixed adjoint:
\[
 R_k^*[S_{k,i}(K_1)-S_{k,i}(K_2)]
       =\int_0^1 L_{\rho_t}(\rho_{K_1}-\rho_{K_2})\,dt.          \tag{16}
\]
For smooth inputs, this follows first pointwise on the Grassmannian by the ordinary fundamental theorem of calculus; smooth dependence on the compact incidence gives the equality in \(H^l\). The Bochner integral of operators exists in norm by the same continuity. The operator on the right is within the bound (15) of \(L_{\rho_0}\), so its inverse exists by a Neumann series, with norm at most \(2\|L_{\rho_0}^{-1}\|_{H^l\to L^2}\). Apply this to (16) to obtain (1). If the section data agree, their radial functions agree in \(L^2\) and hence everywhere by continuity. This argument does not use an inverse function theorem between nonlinear spaces or require surjectivity of the full nonlinear data map. It is a direct difference estimate on pairs.

### 4.1. Usual data Sobolev estimate and optimal derivative loss

The estimate (1) in fact yields an ordinary Sobolev norm on the Grassmannian,
\[
 \|\rho_{K_1}-\rho_{K_2}\|_{L^2(S^{n-1})}
 \le C'\,\|S_{k,i}(K_1)-S_{k,i}(K_2)\|_{H^{l/2}(G(n,k))},\qquad l=k-1.           \tag{18}
\]
The loss of \(l/2\) derivatives cannot be decreased in a uniform local Lipschitz inverse estimate of this form, even at the round ball.

To prove this, equip both \(M\) and \(G(n,k)\) with their invariant probability measure and the nonnegative \(SO(n)\)-Casimir \(\mathcal L=-\sum_{a<b}X_{ab}^2\), where \(X_{ab}\) is differentiation along rotations in the \(a,b\) coordinate plane. On \(M\) this is the nonnegative spherical Laplacian on even functions; on the Grassmannian it is an invariant positive elliptic Laplace operator, since the infinitesimal rotations span every tangent space by transitivity, and are divergence-free for invariant measure. The Sobolev norm defined spectrally by \((I+\mathcal L)^{s/2}\) agrees up to equivalence of norms with the standard Sobolev norm from any smooth metric on the compact Grassmannian. By rotational equivariance \(R_k\) intertwines the two Casimirs and \(N_1\) commutes with the spherical Laplacian, first on smooth functions and then spectrally.

Choose an orthonormal basis \(\{e_j\}\) of real even spherical harmonics, diagonalizing \(N_1\) within each finite-dimensional Laplace eigenspace (self-adjointness permits this). Write
\[
 \mathcal L_M e_j=\mu_j e_j,\qquad N_1e_j=\lambda_j e_j,\qquad
 \lambda_j>0.
\]
Positivity and the strict inequality follow from \(N_1=R_k^*R_k\) and (13). The boundedness of \(N_1:L^2\to H^l\) gives
\[
             \lambda_j(1+\mu_j)^{l/2}\le C.
\]
The functions \(g_j=R_k e_j/\sqrt{\lambda_j}\) are orthonormal in \(L^2(G(n,k))\), since \(R_k^*R_k=N_1\), and are smooth Grassmannian Casimir eigenfunctions with eigenvalues \(\mu_j\). They do not need to be a complete basis of the data space. For smooth \(Y\) on the Grassmannian, adjointness therefore gives
\[
 \begin{split}
 \|R_k^*Y\|_{H^l(M)}^2
 &=\sum_j (1+\mu_j)^l\lambda_j|\langle Y,g_j\rangle|^2\\
 &\le C\sum_j (1+\mu_j)^{l/2}|\langle Y,g_j\rangle|^2
 \le C\|Y\|_{H^{l/2}(G(n,k))}^2 .
 \end{split}                                                   \tag{19}
\]
The last Bessel inequality is applied to \((I+\mathcal L_G)^{l/4}Y\). This proves (18) from (1).

Finally, suppose some \(\epsilon>0\) allowed (18) with \(H^{l/2-\epsilon}\) in place of \(H^{l/2}\), in a fixed finite \(C^N\) neighborhood of the unit ball and a uniform constant. For each \(e_j\), the radial functions \(1+t e_j\) and \(1\) define bodies in this neighborhood for sufficiently small \(t\) depending on \(j\). Divide the alleged estimate by \(|t|\) and let \(t\to0\) with \(j\) fixed. Smoothness of that path and (6), with \(w_1=b_{k,i}\), give
\[
 1\le C b_{k,i}\|R_k e_j\|_{H^{l/2-\epsilon}(G(n,k))}
 = C b_{k,i}\sqrt{\lambda_j}\,(1+\mu_j)^{(l/2-\epsilon)/2}
 \le C''(1+\mu_j)^{-\epsilon/2}.
\]
Along harmonics of increasing degree this tends to zero, a contradiction. Thus the half-fiber-dimension loss in the ordinary data estimate is sharp in this local Lipschitz sense. No claim about other nonlinear error measures follows from this optimality statement.

## 5. Analytic gauge paths: only finitely many exceptional parameters

Let \(K\) be any smooth origin-symmetric body as in the theorem, with homogeneous gauge \(p_K\). Its restriction to the unit sphere is positive and smooth. Positive principal curvatures of \(K\) imply that the Hessian of \(p_K\) on \(\mathbb R^n\setminus\{0\}\) is positive on every nonradial tangent direction and has the radial direction as its kernel: by homogeneity the radial direction is in the kernel, and on the tangent plane to a level surface the Hessian is the positive second fundamental form multiplied by \(|\nabla p_K|\). Any vector splits uniquely into a tangent vector and a radial vector since \(\langle\nabla p_K,x\rangle=p_K(x)>0\). This proves the Hessian assertion. The same holds for the Euclidean norm.

For \(0\le t\le1\), (2) is a positive norm (a convex combination of norms), is smooth off zero, and has positive Hessian on nonradial directions. Its unit surface has strictly positive principal curvatures by the converse of the same level-set Hessian formula. Moreover positivity and a uniform transverse Hessian lower bound on the unit sphere along the compact parameter interval extend to a slightly larger real open interval containing \([0,1]\). On this slightly larger interval \(p_t\) remains positive, convex and positively curved: the off-zero Hessian is nonnegative with exact radial kernel, and convexity on lines crossing zero follows from evenness and positive homogeneity. It follows that the smooth radial functions
\[
                    \rho_t(u)=\frac1{(1-t)+t\,p_K(u)}        \tag{17}
\]
are well defined and form a real-analytic path in every finite \(C^N(S^{n-1})\) norm on this interval.

There is also a common complex neighborhood of \([0,1]\) on which the family \(t\mapsto w_{\rho_t}\) is holomorphic in each fixed finite \(C^a\) norm. Indeed (17) has a denominator uniformly bounded away from zero for real parameters in a slightly enlarged compact interval; its reciprocal and all finitely many spatial derivatives extend holomorphically for nearby complex parameters. The section metric matrix and the positive square root of \(\rho_t^2+|\nabla_E\rho_t|^2\) in the normal formula, with the squares interpreted by bilinear polynomial expressions in the complex continuation, have denominators and arguments bounded away from zero on that real compact set. Thus their inverses and the branch of the square root positive on the real axis continue to a sufficiently small common complex neighborhood. The second fundamental form and elementary shape-operator polynomials in (6) are algebraic expressions in these entries, so they give the claimed holomorphic extensions. Compactness of the incidence manifold and the finite differentiability norm permit one common neighborhood and uniform bounds (equivalently use local convergent power series in the Banach algebra \(C^a\)). No complex body or complex curvature interpretation is needed; only the weight is continued analytically.

By the lemma, for sufficiently large fixed \(a\) the maps \(t\mapsto L_{\rho_t}\) and \(t\mapsto A_{\rho_t}\) in (14) are therefore holomorphic in operator norm. For each real \(t\) in the enlarged compact interval they are elliptic Fredholm; the index is zero. Fredholmness is stable under sufficiently small bounded operator perturbations, so by compactness there is a connected complex open neighborhood of \([0,1]\) on which all \(A_{\rho_t}\) remain Fredholm of index zero and holomorphic. For example, choose a finite chain of small overlapping open disks centered on the real interval, each within the holomorphic and Fredholm domains, and take their union; shrink them if necessary. At \(t=0\), \(\rho=1\), so \(A_{\rho_0}=b_{k,i}I\) is invertible.

Now the analytic Fredholm theorem for a holomorphic Fredholm family of index zero on a connected complex domain states that either it is nowhere invertible, or its inverse is meromorphic and the failure of invertibility is a discrete subset. We recall the local reason to specify the version being used: at a parameter where a Fredholm operator is singular, choose finite-dimensional kernel and cokernel complements; the infinite-dimensional complementary block stays invertible nearby. Block elimination reduces invertibility to the determinant of a holomorphic square matrix of the common finite dimension. If there is an invertible nearby parameter, its isolated zeros give the exceptional set. If that determinant vanishes identically on a neighborhood, every parameter there is singular; analytic continuation of these local reductions along any path in the connected domain from an invertible point rules out such an open region, since at its first boundary the local determinant would both vanish on an open set and not identically. This proves the stated discreteness, and is the usual analytic Fredholm argument. We only need this discreteness, not meromorphic residues.

Applying it to \(A_{\rho_t}\) shows that its noninvertible parameters are discrete in the complex neighborhood and hence **finite** on the compact real interval \([0,1]\), including the endpoints. In particular, a sequence \(t_j\uparrow1\) avoiding those finitely many parameters gives \(K_{t_j}\in\mathcal U_{k,i}\), with \(\rho_{t_j}\to\rho_K\) in \(C^\infty\) by (17). This proves density and the exact path assertion. The simultaneous statement follows by intersecting finitely many open dense sets; on a given path the union of the finitely many exceptional sets is still finite.

This completes the theorem. \(\square\)

## 6. Comments on regularity and attribution

The new local class is all smooth positively curved centrally symmetric bodies except a closed exceptional set with empty interior in the smooth topology (or relative finite \(C^N\) topology locally wherever the argument is applied). The construction is not merely a perturbation of the round ball: every target body has a whole gauge path whose regular points fail only at finitely many parameters. In particular the general counterexamples from the December 2026 work cannot imply that local inverse failure is generic. It remains possible for distinct globally separated regular bodies to give equal section data, and the argument does not rule this out. It also does not assert that every exceptional body is locally noninjective, or classify the exceptional set.

The operative analytic tool is the explicit positive-weight cross-normal symbol (8), for **all** Grassmann section dimensions. For \(k=n-1\) one can instead regard the transform as a standard weighted Funk Fourier-integral operator on real projective space, but that special treatment would obscure the simultaneous result for \(k<n-1\). Computing the cross-normal produces a single square elliptic operator from the potentially overdetermined section data. Exact Hadamard variation makes it a genuine derivative of the nonlinear intrinsic-volume map, and the difference identity (16) avoids derivative-loss issues in nonlinear inverse function arguments.

Standard background used rather than claimed as new: the Steiner formula and mixed curvature first-variation identities (proved directly for the present normal speeds in §2); injectivity of the ordinary even spherical Funk transform; standard symbol calculus, Sobolev boundedness and elliptic regularity/Fredholmness on a compact smooth manifold; and the analytic Fredholm theorem. For classical pseudodifferential background see L. Hörmander, *The Analysis of Linear Partial Differential Operators III*, Springer, Chapters XVIII–XIX, or M. E. Taylor, *Pseudodifferential Operators*, Princeton University Press (1981), standard symbol and elliptic theory. For spherical transforms see R. J. Gardner, *Geometric Tomography*, 2nd ed. (2006), Appendix C. The actual December 2026 global and local surface-area results are cited explicitly in §1; no priority is asserted over them.

## Independent source and audit receipt

The primary December 2026 Hexagon paper was directly retrieved and read, including its actual statement after Eq. (5.4) giving local pair uniqueness near the Euclidean sphere for the surface-area map; its global nonuniqueness theorem and the companion arXiv:2612.37613 ball theorem are credited in §1. No generic analytic-path or all-intrinsic-order statement was found in that paper. An exact current literature, own-repository and registry screening found no matching generic analytic Fredholm/weighted Grassmann cross-normal theorem. Three independent cold reviews of the full mathematical body through §5 reproduced the shape derivative, flag disintegration, principal symbol and coarea positivity, elliptic Funk kernel argument, uniform difference estimate and finite-exception analytic gauge path without detecting a mathematical gap.

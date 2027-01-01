# Smooth curvature-operator resolutions of spherical joins, and fixed-sphere diameter instability

Blake Stone — January 1, 2027

## 1. Theorems and precise prior scope

Let \(k\ge2\), let \(b_1,\ldots,b_k\ge1\) be integers, and let
\[
 m+1=\sum_{j=1}^k(b_j+1).
\]
For \(0<c_j<1\), let \(J_{\boldsymbol c}\) be the metric spherical join of the round spheres \(S^{b_j}(c_j)\) of radii \(c_j\). Its underlying topological space is the standard \(S^m\); it is generally nonsmooth along join faces. Denote the volume of the unit round \(n\)-sphere by \(\sigma_n\).

**Theorem A (explicit multijoin resolution).** For every such finite collection of factors, there is an explicit family of smooth metrics \(g_{\delta,\boldsymbol c}\) on the standard \(S^m\), \(0<\delta<1/(8\sqrt k)\), with the following properties.

1. Each metric has curvature operator strictly greater than the unit spherical curvature operator \(I\), and admits the same isometric product action \(\prod_j O(b_j+1)\).
2. Identifying the underlying sphere with the join in its usual polar coordinates, the intrinsic distance obeys
\[
 0\le d_{J_{\boldsymbol c}}(x,y)-d_{g_{\delta,\boldsymbol c}}(x,y)
 \le 8\pi\sqrt k\,\delta
 \quad\text{for every }x,y.
\tag{1}
\]
In particular the metric resolves the full singular join, with a uniform GH error even when the \(c_j\) vary or tend to zero.
3. Uniformly over all \(0<c_j<1\),
\[
 \operatorname{Vol}(S^m,g_{\delta,\boldsymbol c})
 =\sigma_m\left(\prod_j c_j^{b_j}\right)
     \left(1-O_{m,k}(\delta^2\log(1/\delta))\right).
\tag{2}
\]
The relative factor in (2) is at most one. These are explicit upper error estimates, with no optimality claim for their exponents.

**Theorem B (fixed-sphere instability).** Set \(d=k-1\), and assume \(m\ge 2d+1\), equivalently choose the above block dimensions with all \(b_j\ge1\). Simultaneously reflect each block through a chosen one-dimensional axis. The resulting single fixed linear involution of \(S^m\) has exactly one fixed component, a smooth embedded totally geodesic \(S^d\) with its intrinsic metric converging uniformly to the unit round \(d\)-sphere:
\[
 0\le d_{S^d_{\rm rd}}(x,y)-d_{Y_{\delta,\boldsymbol c}}(x,y)
 \le 8\pi\sqrt k\,\delta,\qquad
 \operatorname{Vol}(Y_{\delta,\boldsymbol c})
 =\sigma_d(1-O_k(\delta)),
\tag{3}
\]
uniformly even when the \(c_j\) vary to zero. Here the distance on \(Y\) is its own Riemannian length metric, not the restricted ambient metric.

If \(c_j\to0\) for every \(j\) while \(\delta\downarrow0\), the ambient \(m\)-spheres converge in GH distance to the unit round spherical \(d\)-orthant
\[
 \{r\in S^d:r_j\ge0\}, 
\tag{4}
\]
of diameter \(\pi/2\), and their volumes tend to zero. Thus almost-maximal fixed \(d\)-volume does not force ambient diameter close to \(\pi\). This failure also occurs without ambient volume collapse: for fixed \(0<c_j\le1/2\), the same fixed volumes tend to \(\sigma_d\), the ambient volumes tend to the positive value \(\sigma_m\prod c_j^{b_j}\), and the ambient diameter tends to \(\pi/2\). More generally the limiting ambient diameter in Theorem A at fixed \(c_j\) is
\[
 \max\{\pi/2,\ \pi\max_j c_j\}.
\tag{5}
\]
Every limiting diameter in \([\pi/2,\pi]\) can therefore occur along near-maximal fixed-volume sequences. No impossibility claim is made for smaller limiting diameters. For every exact fixed volume \(u\sigma_d\) with \(0<u<1\), one can additionally achieve ambient collapse to the spherical \(d\)-orthant of radius \(u^{1/d}\) by an overall metric scaling in (4).

In particular for \(d=1\), all \(m\ge3\) admit smooth metrics with curvature operator \(>I\), with one fixed embedded closed geodesic of length tending to \(2\pi\), while their ambient GH limit is the interval \([0,\pi/2]\). For every exact prescribed length \(\ell\in(0,2\pi)\) the corresponding collapse interval is \([0,\ell/4]\). This gives an upper construction, not a universal diameter lower bound of \(\ell/4\).

Prior credit is essential. Bin Shen and Hui Zhang, *Fixed geodesics of involutions on 3-spheres*, [arXiv:2610.29796v1](https://arxiv.org/html/2610.29796v1), Theorems 1.1–1.2, prove the sharp bound \(\operatorname{Vol}(Y^d)\le\sigma_d\) under the same curvature-operator hypothesis, including Petrunin's original fixed-geodesic question in dimension three. Our separate [weak-equivariant-smoothing rigidity result](https://github.com/blakestone-x/math/blob/306d74e27c7a06b7a923c9efe6c2b6d05346c7fe/Geometry/ShenZhang-Petrunin-FixedVolumeEqualityRigidity-WeakEquivariantRicciConeSmoothing-20270101/paper.md) gives exact equality only in the unit round ambient sphere. We do not assert either of those results as new here.

Smooth collapsing spheres under a common lower bound on the curvature operator are also prior. L. Lavoyer and L. T. Peachey, *Steady Gradient Ricci Solitons with O(p)×O(q) Symmetry*, [arXiv:2509.25081v2](https://arxiv.org/html/2509.25081v2), J. Geom. Anal. (2026), DOI 10.1007/s12220-026-02567-x, Theorem 3.1 and its explicit proof in §3, construct smooth doubly warped spheres with \(\mathcal R\ge I\) converging to a lower-dimensional unit hemisphere, by smoothing the collapse of one round factor. Their first fixed singular sphere has radius tending to one. Our [separate spherical-ellipsoid construction](https://github.com/blakestone-x/math/blob/306d74e27c7a06b7a923c9efe6c2b6d05346c7fe/Geometry/HeintzeKarcher-ShenZhang-FixedSphereAmbientVolume-ExactJointSpectrum-SphericalEllipsoids-CapCollapse-20270101/paper.md) gives an exact joint fixed-sphere/ambient-volume range and its cap-collapse endpoint, but not the multi-factor orthant collapse here. Thus near-maximal fixed volume and ambient volume collapse are already jointly possible; we explicitly credit this and make no first claim for that coexistence. A unit hemisphere in dimension at least two has diameter \(\pi\). Our main result is different: a uniform smoothing of an **arbitrary finite spherical join with all factors independently scaled**, using a single complete-intersection construction instead of one warped interpolation, and the fixed sphere arises from simultaneous one-axis reflections in every block. Its intrinsic metric is nearly unit round while the ambient orbit quotient may be the spherical orthant of diameter \(\pi/2\). The elementary inverse-normal-Gram argument below establishes the full curvature operator, not merely sectional curvature. In §6 we also give an independent doubly warped construction with exact four-arc fixed length, preserving the useful one-dimensional formula behind this phenomenon.

## 2. Smooth complete intersections resolving the join

Write a point of \(S^m\) as \(U=(U_1,\ldots,U_k)\), \(U_j\in\mathbb R^{b_j+1}\), \(\sum_j|U_j|^2=1\). Set
\[
 Z_\delta=1+k\delta^2,\qquad
 \iota_{\delta,\boldsymbol c}(U)=\frac1{\sqrt{Z_\delta}}
     \left(c_j U_j,\sqrt{(1-c_j^2)|U_j|^2+\delta^2}\right)_{j=1}^k .
\tag{6}
\]
The sum of the squares of the output coordinates is one, so this maps into \(S^{m+k}\) of the ambient Euclidean dimension \(m+k+1\). It is a smooth embedding: the first vector coordinates of every block are an invertible diagonal scaling of the original coordinates, determining \(U\) and an injective differential; the added square roots are smooth and strictly positive since \(\delta>0\). Compactness gives the embedded image. Let \(g_{\delta,\boldsymbol c}\) be its induced metric. The product orthogonal action on the vector coordinates commutes with (6), and fixes the scalar coordinates, proving the stated metric symmetries.

For each block write the coordinates in the ambient sphere as \((X_j,Y_j)\) with \(Y_j>0\), and put
\[
 \lambda_j=c_j^{-2}-1>0,\qquad s=\delta^2/Z_\delta>0,\qquad
 f_j=Y_j^2-\lambda_j|X_j|^2.
\]
The embedded sphere lies in the complete intersection
\[
 f_j=s,\qquad j=1,\ldots,k.
\tag{7}
\]
Conversely, the equations and the unit ambient norm give
\(\sum_j|X_j|^2/c_j^2=1-ks=1/Z_\delta\), so every solution with positive \(Y_j\) is (6). To check regularity explicitly, let \(N_j=\nabla^{S}f_j\) and \(G_j=\nabla^{\mathbb R}f_j\) at \(P=\iota(U)\). Homogeneity gives
\[
 G_j=(-2\lambda_j X_j,2Y_j)\ \text{in block }j,\quad
 \langle G_j,P\rangle=2s,\quad
 N_j=G_j-2sP .
\tag{8}
\]
If \(\sum_j a_jN_j=0\), put \(a=\sum_j a_j\). From the \(Y_j\)-coordinates of (8), all of which are positive, we obtain \(a_j=sa\) for every \(j\). Thus \(a=ksa\). Since \(ks=k\delta^2/(1+k\delta^2)<1\), \(a=0\) and all \(a_j=0\). Hence these \(k\) normals are linearly independent. In particular (7) is a regular smooth codimension-\(k\) submanifold near the image.

The normal Gram matrix \(H=(\langle N_i,N_j\rangle)\) is positive definite and, by orthogonality of the Euclidean block gradients in (8), satisfies
\[
 H_{ij}=-4s^2\quad(i\ne j).
\tag{9}
\]
Every entry of \(H^{-1}\) is nonnegative. Here is an elementary proof for any real symmetric positive definite matrix with off-diagonal entries nonpositive. Solve \(Hz=e_\ell\), and decompose \(z=z^+-z^-\) into its disjoint nonnegative coordinate parts. If \(z^-\ne0\), disjoint supports and the off-diagonal signs give
\(\langle z^-,Hz^+\rangle\le0\), while \(\langle z^-,Hz^-\rangle>0\). Hence \(\langle z^-,e_\ell\rangle=\langle z^-,Hz\rangle<0\), a contradiction. Every column of the inverse is therefore nonnegative; its diagonal is strictly positive by positive definiteness.

### The curvature operator, not merely individual sectional curvatures

For \(W\) tangent to the embedded sphere, tangency to (7) gives
\[
 Y_jW_{Y_j}=\lambda_j X_j\cdot W_{X_j}.
\]
Since \(Y_j^2=\lambda_j|X_j|^2+s\), Cauchy–Schwarz implies
\[
 W_{Y_j}^2\le
 \frac{\lambda_j^2|X_j|^2}{Y_j^2}|W_{X_j}|^2
 \le \lambda_j |W_{X_j}|^2 .
\tag{10}
\]
The Euclidean Hessian of the quadratic \(f_j\) has value
\(2(W_{Y_j}^2-\lambda_j|W_{X_j}|^2)\). For its restriction to the unit sphere the spherical Hessian subtracts the radial derivative \(2s\) times the squared length of \(W\). Hence
\[
 \operatorname{Hess}^{S} f_j(W,W)\le -2s |W|^2.
\tag{11}
\]
Here and below tangent lengths are the induced metric. Let \({\rm II}\) denote the second fundamental form of the complete intersection in the ambient unit sphere. Differentiating the constant identities (7) along the submanifold gives
\[
 b_j(V,W):=\langle {\rm II}(V,W),N_j\rangle
 =-\operatorname{Hess}^{S}f_j(V,W).
\tag{12}
\]
By (11) each symmetric bilinear form \(b_j\) is positive definite, indeed at least \(2s\,g\).

Let \(B_j\) be the corresponding self-adjoint endomorphism of the tangent space, so \(b_j(V,W)=\langle B_jV,W\rangle\). The dual normal basis to \((N_j)\) has Gram matrix \(H^{-1}\). Therefore the Gauss equation expresses the curvature operator on two-forms as the unit operator plus the restriction of
\[
 \mathcal T=\sum_{i,j}(H^{-1})_{ij}\,(B_i\otimes B_j)
\tag{13}
\]
to the antisymmetric subspace of the tensor square. To see the normalization, identify a bivector \(u\wedge v\) with \((u\otimes v-v\otimes u)/\sqrt2\). Expanding (13) against \(w\wedge z\), and using the symmetry in \(i,j\), gives precisely the sum
\(\sum_{i,j}(H^{-1})_{ij}
 [b_i(u,w)b_j(v,z)-b_i(u,z)b_j(v,w)]\),
the extra term of the Gauss equation. The operator (13) preserves the antisymmetric subspace because its coefficients are symmetric in \(i,j\), even if the individual endomorphisms \(B_i\) and \(B_j\) do not commute.

Each tensor product \(B_i\otimes B_j\) is positive definite as an operator on the full tensor-square Euclidean space, by (12). All its coefficients in (13) are nonnegative by (9), with strictly positive diagonal coefficients. Consequently (13) is strictly positive, and its restriction to the antisymmetric subspace is strictly positive too. This proves
\[
 \boxed{\mathcal R_{g_{\delta,\boldsymbol c}}>I}
\tag{14}
\]
on every tangent two-form, including nondecomposable forms, everywhere including at the singular-orbit locations of the join parametrization. No commutativity of second fundamental forms or passage from a sectional bound to an operator bound is assumed. This is the main geometric advantage of the complete-intersection realization.

### A complete nested-convex realization

The same construction also produces an explicit class of metrics in the setting of Anton Petrunin's [gallery of geometry problems, arXiv:2510.11908v3, §4](https://arxiv.org/pdf/2510.11908v3), which asks about complete nested convex hypersurfaces. Indeed, set \(M_0=S^{m+k}\), and for each \(i=1,\ldots,k\) set
\[
 M_i=\{P\in M_0:f_j(P)=s,\ Y_j>0\ (1\le j\le i)\}.
\]
No restriction on the remaining scalar coordinates is imposed at an intermediate step. Eliminating the constrained positive \(Y_j\) leaves a weighted ellipsoid equation, namely
\[
 \sum_{j\le i}(1+\lambda_j)|X_j|^2+
 \sum_{j>i}(|X_j|^2+Y_j^2)=1-is>0.
\]
Thus every \(M_i\) is a smooth compact sphere of the expected dimension, with \(M_k\) precisely (6). The normal-independence argument (8) works with any initial subset (replace \(k\) by \(i\)), as does the nonnegative inverse-Gram argument (9).

For \(W\in T_PM_i\), the Hessian restriction formula for \(f_i\) on \(M_{i-1}\) gives
\[
 \operatorname{Hess}^{M_{i-1}} f_i(W,W)=
 \operatorname{Hess}^{S} f_i(W,W)+
 \langle N_i,\operatorname{II}_{M_{i-1}\subset S}(W,W)\rangle.
\]
The first term is at most \(-2s|W|^2\) by (10)–(11). In the second, the previous second fundamental form is a linear combination of \(N_1,\ldots,N_{i-1}\) with nonnegative coefficients: by (12), the column of its coefficients is the inverse previous Gram matrix times the column of positive numbers \(-\operatorname{Hess}^{S}f_j(W,W)\), for \(j<i\). Each dot product \(\langle N_i,N_j\rangle\) is \(-4s^2\), so that second term is nonpositive. When \(i=1\) the second term is zero. The differential of \(f_i\) restricted to \(M_{i-1}\) is nonzero by independence. Therefore this level hypersurface has definite second fundamental form in \(M_{i-1}\). All hypersurfaces in the chain are complete, since they are compact, and the initial round sphere is itself a strictly convex hypersurface in Euclidean space. In particular every resolution in Theorem A is isometric to such a complete nested strictly convex hypersurface. This is an explicit metric class for Petrunin's question, not a characterization of all the eligible metrics or a resolution of his Berger-sphere subquestion.

## 3. Exact metric and uniform join distance comparison

On the principal coordinates write \(U_j=r_jx_j\) with \(x_j\in S^{b_j}\), \(r_j>0\), \(\sum_jr_j^2=1\). At a face with \(r_j=0\) its corresponding angular coordinate is immaterial, as usual. Direct differentiation of (6) gives
\[
 g_{\delta,\boldsymbol c}
 =Z_\delta^{-1}\sum_j
   \left(a_j(r_j)\,dr_j^2+c_j^2 r_j^2g_{S^{b_j}}\right),\quad
 a_j(u)=1-\frac{(1-c_j^2)\delta^2}{(1-c_j^2)u^2+\delta^2}.
\tag{15}
\]
This formula is used on the tangent space to the radial positive orthant \(\sum r_j^2=1\). In deriving it, the added scalar in block \(j\) contributes \((1-c_j^2)^2r_j^2\,dr_j^2/[(1-c_j^2)r_j^2+\delta^2]\) and the first coordinates contribute \(c_j^2(dr_j^2+r_j^2g_{S^{b_j}})\), giving the displayed \(a_j\).

We have \(0<c_j^2\le a_j(u)\le1\). The singular join metric \(g_0\) has the same polar expression with the radial coefficients all one and common factor one, whose path metric is \(d_{J_{\boldsymbol c}}\). Its length can equivalently be described for absolutely continuous paths in the underlying standard sphere by the integrand from
\[
 \sum_j \left(c_j^2|dU_j|^2+(1-c_j^2)|d|U_j||^2\right).
\]
The derivative of \(U_j\) vanishes almost everywhere on the time set where \(U_j=0\), as follows for absolutely continuous vector-valued functions coordinatewise, so this description is also valid for paths meeting the collapsed faces. For every fixed strictly positive \(c_j\) it is comparable to the standard sphere length, and agrees with the usual join description on the principal region. Thus comparisons of the length integrands can be used for arbitrary paths (or by perturbing paths off the codimension-at-least-two faces and taking limits).

Because \(a_j\le1\), (15) gives
\[
 d_{\delta,\boldsymbol c}\le d_0\le d_{\rm rd}\le\pi
\tag{16}
\]
for every pair of points. To get the reverse bound uniformly even when the scales vary to zero, define
\[
 \phi_j(u)=\int_0^u\sqrt{a_j(s')}\,ds'\quad(u\ge0).
\]
The estimate
\[
 0\le1-\sqrt{a_j(u)}
 \le1-a_j(u)\le\min\{1,\delta^2/u^2\}
\]
for \(u>0\) is uniform in \(c_j\), so
\[
 0\le u-\phi_j(u)\le 2\delta,\qquad
 |\phi(r)-r|\le 2\sqrt k\,\delta=:\eta .
\tag{17}
\]
Here \(\phi(r)=(\phi_1(r_1),\ldots,\phi_k(r_k))\); in the scalar bound integrate separately up to \(\delta\) and above \(\delta\). Since \(|r|=1\), \(|\phi(r)|\ge1-\eta\). Define a comparison map in polar coordinates by
\[
 F_\delta(r,x)=\left(\frac{\phi(r)}{|\phi(r)|},x\right).
\tag{18}
\]
It preserves every zero-radius face and is continuous with its usual collapsed coordinates. In the \(U\) variables it is smooth, because the odd extension of \(\phi_j\) has \(\phi_j(u)/u\) a smooth even positive function, followed by a nonzero smooth normalization.

Differentiating vector normalization, its radial derivative has norm at most
\[
 \frac{|\operatorname{diag}(\sqrt{a_j(r_j)})\,dr|}{|\phi(r)|}.
\]
Its angular factors in the target join satisfy \(c_j\phi_j(r_j)/|\phi(r)|\le c_jr_j/|\phi(r)|\). By (15) this proves the length bound
\[
 \operatorname{Lip}(F_\delta:(S^m,g_{\delta,\boldsymbol c})\to J_{\boldsymbol c})
 \le \frac{\sqrt{Z_\delta}}{1-\eta}\le 1+2\eta
 \quad(0<\eta<1/4).
\tag{19}
\]
The last inequality follows from \(Z_\delta=1+\eta^2/4\) and \(\sqrt{1+\eta^2/4}\le1+\eta^2/8\). The same estimate holds across the collapsed faces using the length description preceding (16), or almost everywhere along smooth paths and then integrating.

Also \(|\phi(r)/|\phi(r)|-r|\le2\eta\). The two positive radial vectors can be joined by their shortest spherical arc in the positive orthant at distance at most \(\pi\eta\), since on the unit sphere angular distance is at most \(\pi/2\) times chord length. Keeping the angular coordinates \(x\) unchanged gives exactly this length in the join. Hence
\[
 d_0(u,F_\delta u)\le\pi\eta.
\tag{20}
\]
Combining (19) and (20) with (16),
\[
 d_0(u,v)\le 2\pi\eta+(1+2\eta)d_{\delta,\boldsymbol c}(u,v)
 \le d_{\delta,\boldsymbol c}(u,v)+4\pi\eta .
\]
This is (1), including the explicit uniform constant. It does not require any lower bound on the scales \(c_j\) across the approximating family, nor any approximation argument in which the number of radial boundary crossings is controlled.

### Relative volume, including moving collapse scales

On the principal part the tangent spaces split into the radial orthant tangent space \(r^\perp\) and the angular tangent spaces of dimensions \(b_j\). The volume density relative to the standard sphere there is
\[
 \frac{\prod_j c_j^{b_j}}{Z_\delta^{m/2}}\,
       \sqrt{\det\bigl(\operatorname{diag}(a_j(r_j))|_{r^\perp}\bigr)} .
\tag{21}
\]
The restriction denotes the quadratic form in an orthonormal basis of \(r^\perp\). The omitted faces have zero round and smooth volume. Its determinant factor lies in \((0,1]\). For a positive semidefinite matrix \(M\le I\) with eigenvalues \(\nu_i\in[0,1]\), we have
\[
 1-\sqrt{\det M}\le \sum_i(1-\nu_i)=\operatorname{tr}(I-M),
\]
since \(\sqrt{\prod_i\nu_i}\ge\prod_i\nu_i\ge1-\sum_i(1-\nu_i)\). Applied to the restriction in (21), the trace is at most \(\sum_j(1-a_j(r_j))\), because orthogonal restriction cannot increase the trace of a nonnegative form.

For the uniformly round point \(U\in S^m\), \(r_j=|U_j|\) has a density bounded by \(C_{m,b_j}u^{b_j}\) on \((0,1)\); explicitly its square has the beta distribution with parameters \((b_j+1)/2\) and \((m-b_j)/2\). This follows by polar integration in the block and complementary coordinates. The complementary dimension is at least two, so the additional density factor \((1-u^2)^{(m-b_j-2)/2}\) has nonnegative exponent and is bounded by one. Therefore, uniformly in \(c_j\),
\[
 {\mathbb E}[1-a_j(r_j)]
 \le C\int_0^1 u^{b_j}\min(1,\delta^2/u^2)\,du
 =O_{m,k}(\delta^2\log(1/\delta)).
\tag{22}
\]
For \(b_j>1\) this bound improves to \(O(\delta^2)\); the logarithm accommodates \(b_j=1\). Formula (21), the determinant inequality, and \(Z_\delta^{-m/2}=1-O_{m,k}(\delta^2)\) now prove (2). The estimate is relative to the product of the scales and is uniform even if their product vanishes faster than any specified rate.

## 4. Simultaneous-axis fixed spheres

In each block choose a unit vector \(e_j\) and use the orthogonal involution acting as identity on \(\mathbb R e_j\) and minus identity on its perpendicular complement. Their block-diagonal product \(\tau\) is one fixed linear involution of \(S^m\), isometric for every metric (15). Its full fixed set consists exactly of
\[
 U_j=t_j e_j,\qquad t=(t_1,\ldots,t_k)\in S^{k-1}.
\]
Indeed all nonaxis components must vanish, with no other constraints. It is a single smoothly embedded sphere, and is totally geodesic as a fixed component of an isometry. In these standard signed coordinates its induced metric is
\[
 g_Y=Z_\delta^{-1}\sum_j a_j(|t_j|)\,dt_j^2
 \quad\text{on }S^{k-1}.
\tag{23}
\]
This follows directly from (15) away from the coordinate equators and smoothly across them, since \(a_j\) is even in the signed variable.

The same distance comparison now uses the odd extensions of \(\phi_j\) in (17): map \(t\mapsto(\operatorname{sgn}(t_j)\phi_j(|t_j|))_j\) normalized to norm one, in the full round \(S^{k-1}\). Estimates (17)–(20), with no angular terms, give a \((1+2\eta)\)-Lipschitz map from \(Y\) to the round sphere with uniform displacement at most \(\pi\eta\). The induced metric (23) is bounded above by the round one, so the same triangle estimate proves the first part of (3).

For its volume, the restriction determinant estimate used in (21) is unchanged. For a uniformly round \(t\in S^{k-1}\), the law of \(|t_j|\) has bounded density on \([0,1/2]\) (for \(k=2\) the density is singular only at 1, which is irrelevant here); on \([1/2,1]\) the deficiency \(1-a_j\) is bounded by \(4\delta^2\). Thus
\(\mathbb E[1-a_j(|t_j|)]\le C_k\int_0^{1/2}\min(1,\delta^2/u^2)du+4\delta^2=O_k(\delta)\).
Integrating the determinant lower bound and the common scale in (23) gives the second part of (3), uniformly in all \(c_j\). The fixed volume approaches its near-equality threshold not because one of the singular orbit factors remains large, but because signed radial coordinates unfold the orthant into a whole round sphere.

## 5. Collapsed and noncollapsed limits and exact prescribed values

For every fixed \(\boldsymbol c\), Theorem A gives GH convergence to the full join \(J_{\boldsymbol c}\). Its diameter is (5). The standard cosine rule for a spherical join is
\[
 \cos d_{J_{\boldsymbol c}}((r,x),(r',x'))
   =\sum_j r_jr'_j\cos(c_j\,d_{S^{b_j}}(x_j,x'_j)).
\tag{24}
\]
One way to check this formula directly in the present round factors is to reduce each angular trajectory to a shortest great-circle arc of the factor, traversed with no greater angular speed. Embed these arcs as sectors of Euclidean two-planes of opening angles \(c_jd_{S^{b_j}}\le\pi\); the spherical geodesic in their direct orthogonal sum has cosine as in (24). Its positive sine-interpolation coefficients keep it in the chosen closed convex sectors, so it lifts to a join path attaining that length. The reverse distance inequality follows by the same angular-arc reduction applied to any competing path. Cases with collapsed factors follow by continuity. Since the nonnegative weights have \(\sum_jr_jr'_j\le1\), the minimum possible cosine is \(\min(0,\min_j\cos(\pi c_j))\), attained by antipodes in a maximal-scale factor or by points in distinct pure factors. This proves (5).

If all \(c_j\to0\), the join orbit projection to the radial orthant is \(1\)-Lipschitz; conversely every radial geodesic lifts along constant angular coordinates. The needed change of directions in the fibers can be made with total length at most \(\pi\sum_j c_j\), using their intrinsic diameters. Thus the distortion of that surjective correspondence is at most \(\pi\sum_j c_j\). By (1), independently of the moving \(c_j\), this gives GH convergence of the smooth metrics to (4) whenever \(\delta\downarrow0\) as well. Its diameter is \(\pi/2\) since all radial dot products are nonnegative and zero occurs at distinct coordinate vertices. The ambient volume tends to zero by (2), and the fixed volumes and distances approach the round ones by (3).

When \(m\ge2d+1\), choose \(k=d+1\) and any positive integer \(b_j\) summing to \(m-d\); this is possible precisely in that range. Thus Theorem B is established for every displayed pair of dimensions, not just for equal block dimensions. For \(\pi/2\le D<\pi\) take each \(c_j\le D/\pi\), with some \(c_j=D/\pi\) when \(D>\pi/2\). The limit diameter is \(D\), while the ambient normalized volume tends to the positive product \(\prod c_j^{b_j}\). More precisely, for every prescribed \(\beta\in(0,(D/\pi)^{m-d}]\) such choices can be made with that product exactly \(\beta\): at \(D=\pi/2\) take all the scales initially at \(1/2\) and reduce any one as needed, and at \(D>\pi/2\) keep a maximal scale on one block and reduce another. This is a realized family of limiting pairs, not an assertion of a necessary relation between limiting diameter and volume for arbitrary metrics. The limiting diameter \(\pi\) is realized, for example, by round metrics with radius tending to one from below.

For an exact fixed normalized volume \(u\in(0,1)\), take any collapsing sequence as above and, for all sufficiently small \(\delta\), multiply its metric by the constant \((u\sigma_d/\operatorname{Vol}(Y_{\delta,\boldsymbol c}))^{2/d}<1\). Its curvature operator increases, its fixed volume is precisely \(u\sigma_d\), and the length scaling tends to \(u^{1/d}\). The ambient GH limit is the spherical orthant of that radius, hence diameter \(\pi u^{1/d}/2\), with ambient volume still tending to zero. For \(d=1\), write \(u=\ell/(2\pi)\), and obtain the exact prescribed length and interval assertions following (5).

The constructions with fixed \(c_j\le1/2\) are noncollapsed while still having the limiting diameter \(\pi/2\) rather than \(\pi\). Thus both ambient-volume and diameter stability can fail, and diameter failure persists under a uniform positive ambient-volume lower bound for the given sequence. No stronger global stability or instability claim below this limiting diameter is made.

## 6. Independent doubly warped smoothing for the four-arc fixed geodesic

For two blocks (\(k=2\)), an alternative explicit construction uses only an intrinsic doubly warped metric and gives an exact simple formula for the fixed length. It may also be viewed as a useful independent check of the interval phenomenon. Let \(b_1,b_2\ge1\), choose positive \(P,Q,\epsilon\), and put for \(0\le\theta\le\pi/2\)
\[
 p(\theta)=\frac{P\epsilon^2}{\sin^2\theta+\epsilon^2}
          +\frac{Q\epsilon^2}{\cos^2\theta+\epsilon^2},\quad
 A=(1+p(\pi/2))^{-1/2},\quad c=(1+p(0))^{-1/2}.
\]
Define \(t(\theta)=\int_0^\theta (1+p)^{-1/2}d\theta\), \(L=t(\pi/2)\), with smooth increasing inverse \(\theta(t)\), and on the join set
\[
 g=dt^2+A^2\cos^2\theta(t)\, g_{S^{b_1}}
              +c^2\sin^2\theta(t)\, g_{S^{b_2}} .
\tag{25}
\]
The radial function \(p\) is even about each endpoint. Hence \(\theta(t)\) is odd near zero, and \(\pi/2-\theta(L-t)\) odd near zero. At the first endpoint the second warping function is odd with derivative \(c\sqrt{1+p(0)}=1\), the first positive even; at the other endpoint the first is odd in inward distance with derivative one, the second positive even. Thus the round collapsing fibers have smooth polar closure, giving a metric on the standard smooth join. For example \(ds^2+f(s)^2g_{S^q}\) extends smoothly across \(s=0\) if \(f\) is odd and \(f'(0)=1\), since \(f(s)^2/s^2-1\) is smooth even and vanishes to order at least two; the noncollapsing even factor is smooth in the same Cartesian normal coordinates.

The curvature operator of this doubly warped product is diagonal in its radial/round-fiber plane blocks; writing prime on \(p\) for the \(\theta\)-derivative, its five possible eigenvalues are exactly
\[
 \begin{split}
 1+p+\tfrac12\tan\theta\,p'&=1+\frac{(p\sin^2\theta)'}{2\sin\theta\cos\theta},\\
 1+p-\tfrac12\cot\theta\,p'&=1-\frac{(p\cos^2\theta)'}{2\sin\theta\cos\theta},\\
 1+p,\qquad
 1+\frac{p(\pi/2)-p\sin^2\theta}{\cos^2\theta},\qquad&
 1+\frac{p(0)-p\cos^2\theta}{\sin^2\theta}.
 \end{split}
\tag{26}
\]
The last corresponding entry is omitted for a one-dimensional factor. These follow from the usual \(-a''/a\), \(-b''/b\), \(-a'b'/(ab)\), \((1-a'^2)/a^2\), \((1-b'^2)/b^2\) doubly warped operator formulas with \(\theta'=\sqrt{1+p}\), \(\theta''=p'/2\). The rational form of \(p\) gives \((p\sin^2\theta)'>0\) and \((p\cos^2\theta)'<0\) in the interior: the two ratios \(\sin^2/(\sin^2+\epsilon^2)\), \(\sin^2/(\cos^2+\epsilon^2)\) are both strictly increasing, and their cosine analogues strictly decreasing. This proves all entries in (26) strictly exceed one. At the endpoints these inequalities remain strict by their actual limits: the derivative ratios there are sums of positive rational functions with nonzero denominators (for the sine derivative ratio, \(P\epsilon^4/(\sin^2+\epsilon^2)^2+Q\epsilon^2(1+\epsilon^2)/(\cos^2+\epsilon^2)^2\)); the last two quotient limits follow by the mean value theorem in the variable \(\sin^2\) or \(\cos^2\). Thus \(\mathcal R>I\) on the whole smooth sphere, not just on its principal orbits.

The simultaneous one-axis reflection action on the two factors has four fixed arcs, one for each pair of signs on the selected axes. At \(t=0\) the two signs in the second factor merge for each sign in the first; at \(t=L\) the first signs merge for each second sign. Their union has precisely the four-edge cycle topology \(K_{2,2}\). It is exactly the full fixed locus, which is a smooth embedded totally geodesic circle by the fixed-set theorem for isometries. Since each radial arc has length \(L\), its exact intrinsic length is \(4L\).

Taking \(P=Q=\epsilon^{-1}\) and \(\epsilon\downarrow0\) gives \(A,c\to0\), \(p(\theta)\to0\) in the interior, \(L\to\pi/2\) by dominated convergence, and the fixed length tends to \(2\pi\), while the ambient radial quotient distortion is at most \(\pi(A+c)\). This independently proves interval collapse to \([0,\pi/2]\) with the stated fixed length. More generally, one may prescribe both \(A,c\in(0,1)\) independently and let \(\epsilon\downarrow0\): with \(B_0=c^{-2}-1,B_1=A^{-2}-1\) and \(\zeta=\epsilon^2/(1+\epsilon^2)\), take
\[
 P=\frac{B_0-\zeta B_1}{1-\zeta^2},\qquad
 Q=\frac{B_1-\zeta B_0}{1-\zeta^2},
\]
which are positive for small \(\epsilon\) and give exactly the desired endpoint radii. The radial metric converges in integral to the ordinary angle coordinate and the angular warps to \(A\cos\theta,c\sin\theta\). Uniform convergence after the radial interval normalization gives GH convergence to the corresponding singular join: comparison paths may each reduce both angular trajectories to minimizing great-circle arcs of total variation at most \(\pi\), so the length errors are bounded by radial scaling and uniform warping errors times bounded variations. The diameter then has the exact formula (5). This second construction is not needed for the all-factor complete intersection theorem, but records exact curvature and exact length at finite parameters for the original four-arc setting.

## 7. Prior and scope summary

We explicitly credit Shen–Zhang's sharp fixed-component bound and Lavoyer–Peachey's earlier smooth lower-curvature sphere collapse to a hemisphere; their results and the classical join metric, Gauss equation and warped-product curvature identities are not asserted as new. Current direct searches for all-factor spherical-join smooth curvature-operator resolutions, complete-intersection quadrics with this join-collapse geometry, and near-max fixed intrinsic sphere volume with ambient orthant limit gave no exact match. Own repository searches under source IDs, authors and the same theorem synonyms were negative apart from our immediate precursors. The raw World Research State 14,045-entry and AIRR 5,191-entry catalogs gave no matching complete-intersection/orthant-collapse/fixed-volume title or source result. The distinct proofs are the multi-quadric immersion (6), its positive inverse Gram and full curvature-operator verification (7)–(14), uniform moving-scale distance/volume estimates (15)–(23), and the simultaneous-axis unfolding in (3)–(5), with the independent two-ended warped realization (25)–(26). No claim is made that every Alexandrov space or arbitrary spherical join of nonspherical factors admits such a resolution, or that the displayed lower-dimensional ambient diameter limit is universally minimal.

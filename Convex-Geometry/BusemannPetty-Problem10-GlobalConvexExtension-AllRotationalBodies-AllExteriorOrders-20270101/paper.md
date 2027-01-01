# Busemann–Petty Problem 10 for rotational bodies: global exterior extensions and exact block-dimensional reduction

## Theorem and source

**Theorem A (explicit rotational extension).** Let \(K\subset\mathbb R^d\) be an origin-symmetric convex body of revolution, with arbitrary boundary regularity, and let \(1\le k\le d-1\). The \(k\)-dimensional Busemann–Hausdorff area density on simple \(k\)-vectors,
\[
 \Phi_K(\xi)=\frac{\omega_k\,|\xi|_2}{\operatorname{vol}_k(K\cap E_\xi)},
 \qquad \xi\ne0,\quad E_\xi=\operatorname{span}(\xi),\quad
 \Phi_K(0)=0,
\]
extends to an explicitly constructed norm on the entire \(\Lambda^k\mathbb R^d\). The same holds for every invertible linear image of such a body.

In fact, Theorem B below proves global convex extension of the Busemann–Hausdorff density for every origin-symmetric body invariant under all rotations on a horizontal subspace of codimension at most two, with an arbitrary convex profile on the fixed axial subspace. More generally it gives a reduction of the k-area problem for such a body with r fixed axial dimensions to an r-area problem for an explicit lower-dimensional convex body. Theorem C gives an analogous all-order Holmes–Thompson norm extension in the single-axis case. Theorem D proves exact codimension-preserving reduction of arbitrary product rotational blocks, giving in particular global real codimension-two extension for any number of blocks of dimensions at least two.

This gives the global convex extension asked for by Busemann (1949), and Busemann–Petty Problem 10 (1956), for the entire class of axisymmetric norm unit balls in every dimension and every exterior order, including the open intermediate orders \(3\le k\le d-2\). The unrestricted problem remains open and is **not** claimed here. We use only Busemann's classical hyperplane section theorem, applied inside a fixed \((k+1)\)-dimensional subspace. The resulting higher-exterior-space calibration is not a whole-body linear projection onto the target plane.

Write the symmetry axis as the unit vector \(e\), and let \(H=e^\perp\). We assume the standard meaning that \(K\) is invariant under all rotations in the horizontal space \(H\) fixing \(e\); in dimensions with \(\dim H\ge2\), invariance under \(SO(H)\), together with origin symmetry, is enough for all the symmetries used below. Indeed membership depends only on \((|x_H|,x_e)\); it is then invariant under \(O(H)\), and origin symmetry implies the axial reflection \((x_H,x_e)\mapsto(x_H,-x_e)\) as well (horizontal inversion is a symmetry). In the trivial dimension-two case the only order is \(k=1\), already the original norm, so we can assume \(d\ge3\) when using the rotational orbit description.

## Proof

Choose an oriented orthonormal \((k-1)\)-frame \(w_1,\ldots,w_{k-1}\) in \(H\) and write \(w=w_1\wedge\cdots\wedge w_{k-1}\) (for \(k=1\), \(w=1\) in degree zero). Choose a unit \(h\in H\) perpendicular to this frame; this exists since \(k\le d-1\). The fixed subspace
\[
 U=\operatorname{span}(w_1,\ldots,w_{k-1},h,e)
\]
has dimension \(k+1\). Its central section \(K_U=K\cap U\) is an origin-symmetric convex body in \(U\).

Define the two-variable function
\[
 \psi(a,b)=\Phi_K\big(w\wedge(ah+be)\big),\qquad (a,b)\in\mathbb R^2 .
                                                                    \tag{1}
\]
The \(k\)-vector in (1) is simple, belongs to \(\Lambda^k U\), and has Euclidean norm \(\sqrt{a^2+b^2}\). Its spanning \(k\)-plane lies inside \(U\), so its intersection with \(K_U\) is exactly its intersection with \(K\), with the same Euclidean \(k\)-volume. Consequently (1) is the restriction of the \(k\)-dimensional hyperplane Busemann–Hausdorff density of \(K_U\) on \(\Lambda^k U\). By Busemann's classical convexity theorem for central hyperplane sections in dimension \(k+1\), this density is a norm on \(\Lambda^k U\): under the Euclidean Hodge identification \(\Lambda^k U\simeq U\) it is \(\omega_k\) times the gauge of the convex intersection body of \(K_U\). Here every \(k\)-vector in \(\Lambda^k U\) is simple, so the theorem directly applies on the entire space. The two vectors \(w\wedge h,w\wedge e\) are independent, hence the restriction \(\psi\) is a norm on \(\mathbb R^2\).

Moreover \(\psi\) is unconditional:
\[
 \psi(a,b)=\psi(|a|,|b|).                                       \tag{2}
\]
The horizontal reflection sending \(h\) to \(-h\) and fixing the other frame vectors and the axis preserves \(K\), hence preserves \(\Phi_K\); so does the axial reflection sending \(e\) to \(-e\). These give the two independent sign changes in (1). An unconditional norm is coordinatewise nondecreasing on the positive orthant. Indeed, if \(0\le x_i\le y_i\), the vector \(x=(x_1,x_2)\) belongs to the convex hull of the independent coordinate sign flips of \(y\), so by convexity and (2), \(\psi(x)\le\psi(y)\).

Use the canonical orthogonal decomposition
\[
 \Lambda^k\mathbb R^d=\Lambda^k H\ \oplus\
                \big(\Lambda^{k-1}H\wedge e\big).
\]
For an arbitrary exterior vector \(\xi=\xi_0+\xi_1\), with these two components, define
\[
 \boxed{\quad \widehat\Phi_K(\xi)
          =\psi\big(|\xi_0|_2,|\xi_1|_2\big).\quad}              \tag{3}
\]
This is a norm: positivity, evenness and homogeneity follow from the norm properties of \(\psi\) and the Euclidean component norms. For the triangle inequality, both component norms satisfy their triangle inequalities; coordinatewise monotonicity of \(\psi\) bounds the norm of a sum by \(\psi\) evaluated on the two sums of component norms, and the triangle inequality for \(\psi\) bounds this by the sum of the two original values in (3).

It remains to prove exact agreement on every simple vector, not merely on a fixed family of planes. Let \(E\) be any \(k\)-plane spanning a nonzero simple \(\xi\). If \(E\subset H\), choose an orthonormal \((k-1)\)-frame in \(E\) and a last horizontal unit vector; an orthogonal symmetry of \(H\) carries this frame and last vector to the fixed horizontal frame in (1), up to the already irrelevant overall orientation of \(\xi\). Its second component is zero, and (3) gives the correct density by rotational invariance.

Otherwise \(E\cap H\) has dimension \(k-1\). Choose an oriented orthonormal frame \(w'_1,\ldots,w'_{k-1}\) for it and a unit \(u\in E\) perpendicular to it. Then \(u=a h'+b e\), where \(h'\in H\) is a unit vector perpendicular to \(E\cap H\), \(|a|^2+|b|^2=1\), with the arbitrary choice of \(h'\) allowed when \(a=0\). Write
\[
 \xi=\lambda w'_1\wedge\cdots\wedge w'_{k-1}\wedge(ah'+be),
 \qquad |\lambda|=|\xi|_2 .
\]
The two canonical components are respectively its horizontal \(a\)-term and its \(e\)-term, so \(|\xi_0|_2=|\lambda a|\), \(|\xi_1|_2=|\lambda b|\). There is an orthogonal transformation of \(H\) sending the chosen horizontal frame and \(h'\) to the fixed frame and \(h\); extending it by the identity on \(e\) gives a linear isometry preserving \(K\). It carries the simple tensor to \(\lambda w\wedge(ah+be)\). Invariance of Euclidean lengths and central section volumes, homogeneity and (2) then give
\[
 \Phi_K(\xi)=\psi(\lambda a,\lambda b)
            =\psi(|\xi_0|_2,|\xi_1|_2)=\widehat\Phi_K(\xi).
\]
This covers \(a=0\), \(b=0\) and every intermediate tilt, with no regularity assumption. Formula (3) therefore gives the required exact extension.

For an invertible linear map \(T\), the map \(\Lambda^kT\) carries every simple tensor to a simple tensor. Both \(|\Lambda^k T\,\xi|_2\) and \(\operatorname{vol}_k(TK\cap T E_\xi)\) are multiplied by the same \(k\)-Jacobian of \(T|_{E_\xi}\), so
\(\Phi_{TK}(\Lambda^kT\,\xi)=\Phi_K(\xi)\).
Thus \(\widehat\Phi_{TK}(\zeta)=\widehat\Phi_K((\Lambda^kT)^{-1}\zeta)\) is a norm extending the density of \(TK\).

This proves the theorem. \(\square\)

## Explicit supporting calibrations

The construction also gives a direct supporting \(k\)-covector for every oriented target simple tensor. Write \(\xi=\xi_0+\xi_1\), \(r_i=|\xi_i|_2\). Choose a supporting functional \((s_0,s_1)\) to the unconditional norm \(\psi\) at \(r=(r_0,r_1)\ne0\), of dual norm one and with \(\sum_i s_i r_i=\psi(r)\). We may take both \(s_i\ge0\) by sign symmetry of the dual norm and replace each coefficient with its absolute value; if \(r_i=0\), we may set that coefficient to zero by averaging the two opposite signs of that coordinate. For \(r_i>0\) define the corresponding covector on its Euclidean block by the inner product with \(s_i\xi_i/r_i\), and for \(r_i=0\) take the zero covector. Summing gives a constant \(k\)-covector \(\alpha\) with
\[
 \alpha(\xi)=\widehat\Phi_K(\xi)=\Phi_K(\xi),\qquad
 |\alpha(\zeta)|\le s_0|\zeta_0|_2+s_1|\zeta_1|_2
                 \le\widehat\Phi_K(\zeta)
\]
for all exterior tensors \(\zeta\); the last bound follows by the dual norm of \(\psi\). In particular this is the precise support/calibration required by the convex-extension problem. For oriented Lipschitz \(k\)-disks or integral currents with the same oriented boundary as an affine target disk, integration of this constant closed form gives the usual area-minimization consequence: its integral equals the boundary-determined integral over the affine target, and the pointwise inequality bounds it by the Busemann–Hausdorff area of any competitor. No assertion that every such calibration comes from a whole-body linear projection is made.


## Theorem B: dimensional reduction for arbitrary fixed axial dimension

Let
\[
 V=H\oplus A,\qquad \dim V=d,\quad\dim A=r,\qquad
 1\le r\le k\le d-1,
\]
be an orthogonal decomposition. Let \(K\) be any origin-symmetric convex body invariant under the full orthogonal group of \(H\) acting trivially on \(A\). Thus the horizontal fibers are Euclidean balls centered on \(A\), but the axial profile in \(A\) need not have any rotational or coordinate-reflection symmetry. When \(\dim H\ge2\), invariance under \(SO(H)\) suffices by the same orbit observation. We use the full orthogonal group for the general statement including dimension one horizontal subspaces.

**Theorem B.** Fix \(m=k-r\) and any \(m\)-plane \(W_0\subset H\) (allow \(W_0=0\)). Put \(Z=W_0^\perp\subset V\), and define the even log-concave fiber function
\[
 F(z)=\operatorname{vol}_m(K\cap(z+W_0)),\qquad z\in Z,
\]
taking \(\operatorname{vol}_0=1\) for a point in \(K\) and zero for the empty fiber. Let \(K_F\subset Z\) be the origin-symmetric convex body with radial function
\[
 \rho_{K_F}(u)^r=r\int_0^\infty t^{r-1}F(tu)\,dt,\qquad |u|_2=1. \tag{4}
\]
If the \(r\)-dimensional Busemann–Hausdorff density of \(K_F\) has a convex norm extension on \(\Lambda^r Z\), then the \(k\)-dimensional Busemann–Hausdorff density of \(K\) has a convex norm extension on \(\Lambda^k V\).

In particular the hypothesis is unconditional for \(r=1\) (ordinary norm density) and \(r=2\) (Burago–Ivanov's 2012 theorem on 2-dimensional Hausdorff area). Hence every origin-symmetric convex body invariant under horizontal rotations on a subspace of codimension at most two has the Busemann–Hausdorff convex-extension property in **every** exterior order. For orders \(k<r\le2\) the conclusion follows directly from the classical \(k=1\) case. The conclusion remains valid for invertible linear images by the affine covariance established in Theorem A.

The proof gives a support form at every simple target \(k\)-vector from a support form on a smaller \(r\)-plane. It uses Ball's convexity theorem for radial integrals of even log-concave functions and a determinant-exact horizontal oblique-projection estimate proved by successive rank-one row scalings below.

### B.1. The effective fiber body

Write a point of \(V\) as \((h,a)\in H\oplus A\), and let \(D_A=P_AK\) be the axial projection. For \(a\in D_A\), rotational invariance makes the horizontal fiber a centered ball of radius \(R(a)\ge0\):
\[
 K=\{(h,a):a\in D_A,\ |h|_2\le R(a)\}.
\]
The function \(R\) is concave on its convex domain by convexity of \(K\), and \(R(-a)=R(a)\) by central symmetry. On \(Z=(W_0^\perp\cap H)\oplus A\), the fiber-volume function is therefore
\[
 F(z,a)=\omega_m\big(R(a)^2-|z|_2^2\big)_+^{m/2}\,
                     1_{\{a\in D_A\}}                         \tag{5}
\]
for \(m>0\). Here \(z\in W_0^\perp\cap H\). At \(m=0\) use \(F=1_K\) in the resulting \(Z=V\); this avoids ambiguity at zero to the zeroth power. The function is even, compactly supported, integrable and \(F(0)>0\). It is log-concave by the Prékopa marginal theorem for the indicator of the convex body, or directly by the Brunn–Minkowski inequality on the \(m\)-dimensional fibers. In the zero-dimensional case it is the usual log-concave indicator.

Ball's theorem, *Logarithmically concave functions and sections of convex sets in* \(\mathbb R^n\), Studia Math. 88 (1988), 69–84, DOI https://doi.org/10.4064/sm-88-1-69-84, implies that the radial prescription in (4) is an origin-symmetric convex body: it is a positive homothety of the standard Ball body (whose conventional radial normalization divides the right-hand side by \(F(0)\)). Finiteness and positive radial lower bounds follow from compact support and a positive interior neighborhood of the fiber function. In the case \(m=0\), (4) gives exactly \(K_F=K\).

For any \(r\)-plane \(L\subset Z\), polar integration in \(L\) and Fubini give
\[
 \begin{split}
 |K_F\cap L|_r
 &={1\over r}\int_{S^{r-1}\cap L}\rho_{K_F}(u)^r\,dS_L(u)\\
 &=\int_L F(z)\,dz\\
 &=|K\cap(W_0\oplus L)|_k .
 \end{split}                                                    \tag{6}
\]
The last sum is orthogonal. All these equalities are exact in the given Euclidean measures. This is where the choice of the exponent \(r\) and the constant \(r\) in (4) enter.

For a unit oriented exterior \(m\)-vector \(w_0\) spanning \(W_0\), and a simple \(r\)-vector \(\zeta\in\Lambda^r Z\), (6) gives
\[
 \Phi_K(w_0\wedge\zeta)
   =\frac{\omega_k}{\omega_r}\Phi_{K_F}(\zeta).                  \tag{7}
\]
The construction of \(K_F\) for different choices of horizontal \(W_0\) is equivalent under a horizontal orthogonal symmetry of \(K\). Thus the lower-dimensional extension hypothesis for one such \(W_0\) holds for all.

### B.2. Contraction onto a fixed horizontal frame

Fix \(W_0\) and put \(H_0=W_0^\perp\cap H\). Define the contraction of a \(k\)-vector by the oriented horizontal volume covector \(w_0^*\) to be the \(r\)-vector \(C_{W_0}\xi\in\Lambda^r Z\) determined by
\[
 \beta(C_{W_0}\xi)=(w_0^*\wedge\beta)(\xi)
 \qquad\text{for every }\beta\in(\Lambda^r Z)^*,                 \tag{8}
\]
where \(\beta\) is extended to vanish upon inserting a vector in \(W_0\) (orthogonal projection onto \(Z\)), and \(w_0^*\) is extended by orthogonal projection to \(W_0\). This is the block of \(\xi\) with all \(m\) exterior factors in \(W_0\). For \(m=0\) it is the identity. We prove that for every simple \(\xi\), \(C_{W_0}\xi\) is simple or zero, and
\[
 \frac{\omega_k}{\omega_r}\Phi_{K_F}(C_{W_0}\xi)
       \ \le\ \Phi_K(\xi).                                     \tag{9}
\]
This is the decisive comparison; it is not an assertion of volume contraction by a single ambient linear projection.

We first work with a generic \(k\)-plane \(E\) whose axial projection onto \(A\) has rank \(r\). Then \(W=E\cap H\) has dimension \(m\). In addition assume the orthogonal projection \(P_{W_0}:W\to W_0\) is invertible. Put
\[
 c=|\det(P_{W_0}|_W)|\in(0,1].
\]
All determinants here are in orthonormal frames of the indicated spaces. There is a unique linear map \(T:A\to H_1:=W^\perp\cap H\) for which
\[
 E=W\oplus\{Ta+a:a\in A\}.
\]
Indeed subtract the horizontal \(W\)-component from a representative of each axial vector in \(E\). The sum is orthogonal, the axis projection on the second summand being an isomorphism. Choose orthonormal oriented bases of \(W\) and \(A\), write \(w\) for the unit wedge of the former, and define the associated canonical graph tensor
\[
 \xi(T)=w\wedge (Ta_1+a_1)\wedge\cdots\wedge(Ta_r+a_r).
\]
All simple tensors spanning \(E\) are its scalar multiples. The parametrization \((w',a)\mapsto w'+Ta+a\) of \(E\), using Euclidean measure on \(W\times A\), has constant \(k\)-Jacobian \(|\xi(T)|_2=\sqrt{\det(I+T^TT)}\). For a fixed \(a\), the condition \(w'+Ta+a\in K\) is precisely \(|w'|^2+|Ta|^2\le R(a)^2\); hence
\[
 |K\cap E|_k=|\xi(T)|_2 I(T),\qquad
 I(T):=\int_{D_A}\omega_m\big(R(a)^2-|Ta|_2^2\big)_+^{m/2}\,da,
                                                                    \tag{10}
\]
with the already specified indicator convention when \(m=0\). In particular
\[
 \Phi_K(\xi(T))=\omega_k/I(T).
\]
All the integrals are finite and positive, since the central section is a body with interior in its plane.

Define the linear oblique map
\[
 L:H_1\longrightarrow H_0,\qquad
 Lz=z-(P_{W_0}|_W)^{-1}P_{W_0}z .                             \tag{11}
\]
The second vector belongs to \(W\), while \(z\perp W\); thus \(|Lz|\ge|z|\). The projection of \(Lz\) to \(W_0\) is zero by construction, so it lies in \(H_0\). The map is injective by this norm inequality and the two spaces have equal dimensions \(d-k\), hence it is an isomorphism. All its singular values \(\lambda_1,\ldots,\lambda_{d-k}\) are at least one. We also have the exact determinant identity
\[
 |\det L|=\prod_j\lambda_j=c^{-1}.                              \tag{12}
\]
Indeed write the orthogonal change-of-orthonormal-bases matrix on \(H\) from the decomposition \(W\oplus H_1\) to \(W_0\oplus H_0\) as \(\begin{pmatrix}Q_{11}&Q_{12}\\Q_{21}&Q_{22}\end{pmatrix}\). The upper-left block is \(P_{W_0}|_W\). The Schur complement \(Q_{22}-Q_{21}Q_{11}^{-1}Q_{12}\) is the matrix of \(L\) in (11). Since the whole matrix is orthogonal, its determinant has absolute value one, equal to \(c|\det L|\), proving (12).

Subtract from each graph basis vector \(Ta_i+a_i\) its vector \((P_{W_0}|_W)^{-1}P_{W_0}Ta_i\in W\); this leaves \(\xi(T)\) unchanged because it is wedged with the full volume tensor of \(W\). The new graph vectors \(LTa_i+a_i\) have no \(W_0\) component. Thus (8) contracts only the \(W\)-wedge, yielding exactly
\[
 C_{W_0}\xi(T)=c_s\,\zeta(LT),\qquad
 \zeta(LT)=\bigwedge_{i=1}^r(LTa_i+a_i),\qquad
 c_s=\det(P_{W_0}|_W),                                        \tag{13}
\]
with the signed determinant in the chosen oriented frames (so \(|c_s|=c\)). In particular the contraction is simple. By (6) or (10) in the fixed frame \(W_0\),
\[
 |K_F\cap\operatorname{graph}(LT)|_r=|\zeta(LT)|_2 I(LT).
\]
Therefore (9) for this canonical tensor is precisely
\[
       I(LT)\ \ge\ c\, I(T),                                   \tag{14}
\]
and homogeneity gives the comparison for its scalar multiples.

### B.3. Exact determinant compensation by one-row scaling

The integral \(I(S)\) in (10) depends only on the Euclidean lengths \(|Sa|\) in the horizontal complement and the fixed axial function \(R(a)\). In particular it is unchanged by any orthogonal change of horizontal output coordinates; this requires no symmetry of the axial profile. The singular value decomposition of \(L\) in (11) therefore reduces (14) to scaling one horizontal output coordinate (one row of a graph matrix) at a time by each \(\lambda_j\ge1\).

We prove that for any graph matrix \(S\), replacing one row by \(\lambda\) times itself with \(\lambda\ge1\) gives
\[
 I(S_\lambda)\ge\lambda^{-1}I(S_1).                            \tag{15}
\]
Fix a horizontal orthonormal coordinate frame and let \(h\) be the direction of the selected row. Keep the other rows fixed and write \(S_s=S_{\rm rest}+s\,h\otimes \ell\), where \(\ell\) is a linear functional on \(A\), and every value of \(S_{\rm rest}\) is perpendicular to \(h\). Use a fixed horizontal \(m\)-frame \(w_0\). The corresponding \(k\)-planes \(W_0\oplus\operatorname{graph}(S_s)\) are all contained in the \((k+1)\)-dimensional subspace
\[
 U=\operatorname{span}\{W_0,\ S_{\rm rest}a_1+a_1,\ldots,
          S_{\rm rest}a_r+a_r,\ h\}.
\]
The dimension is \(m+r+1=k+1\), since the \(r\) graph vectors have independent axial projections, \(W_0\) is orthogonal to their horizontal parts, and \(h\) is a separate horizontal perpendicular direction. Their \(k\)-vectors have the form
\[
 \xi_s=\xi_*+s\eta
\]
with \(\xi_*,\eta\in\Lambda^k U\), by expanding the wedge: the rank-one perturbation contributes \(h\) at most once. If the row is identically zero, \(\eta=0\) and (15) is immediate. Otherwise \(\eta\ne0\) and the two tensors are independent: the first contains no \(h\) factor, the second contains one, and expansion against the independent axial directions shows the coefficient is nonzero.

The hyperplane Busemann theorem for \(K\cap U\) gives a norm \(\Psi(a,b)=\Phi_K(a\xi_*+b\eta)\) on this two-dimensional linear space. Reflection of the horizontal coordinate \(h\), fixing the other coordinates and \(A\), preserves \(K\) and \(U\); it fixes \(\xi_*\) and negates \(\eta\). Together with evenness of the norm, this gives unconditionality. Thus by coordinatewise monotonicity and homogeneity,
\[
 \Phi_K(\xi_\lambda)=\Psi(1,\lambda)
       \le\Psi(\lambda,\lambda)=\lambda\Psi(1,1)
       =\lambda\Phi_K(\xi_1).
\]
Using (10) for the fixed frame \(W_0\) shows this is exactly (15). Applying (15) successively to the singular values of \(L\), retaining all other rows at their current values at each step, and using the horizontal orthogonal invariance before and after the diagonal scaling, gives
\[
 I(LT)\ge\frac{I(T)}{\prod_j\lambda_j}=c I(T)
\]
by (12). This proves (14), hence (9) for all the generic planes.

### B.4. Nongeneric planes and construction of a global norm

For the fixed \(W_0\), the planes used above are dense in the Grassmannian. Here is a precise justification. The rank condition on the projection to \(A\) is open dense since its failure is the vanishing of all \(r\times r\) minors, a proper algebraic locus in Grassmannian charts; equivalently approximate any frame by a frame with independent axial projections. Within this full-rank family, \(E\cap H=W\) varies continuously and every horizontal \(m\)-plane \(W\) can be perturbed inside \(H\) to one for which \(P_{W_0}|_W\) is invertible (the determinant is an algebraic function not identically zero on the connected Grassmannian, or approximate the frame by adding small components in \(W_0\)). A small horizontal orthogonal rotation carrying the perturbed \(W\) along also perturbs the whole plane \(E\), preserves axial rank and puts it in the generic family. If \(m=0\), the determinant condition is vacuous and \(c=1\).

Choose oriented simple vectors spanning approximating generic planes and converging to any given nonzero simple tensor. Formula (8) is linear continuous, and the cone of simple \(r\)-vectors plus zero is closed (unit simple tensors form a compact Grassmannian image), so its contraction is simple or zero in the limit. Both densities on simple tensors extend continuously to zero and vary continuously with their spanning planes because central section volumes of a fixed convex body containing zero in its interior are continuous (use the radial functions and rotations of the planes, or compactness and dominated convergence). Hence (9) extends over all the nongeneric cases, including rank drop and \(c=0\), without an inverse-map claim in those cases.

Now fix any target simple nonzero \(\xi_*\) with spanning plane \(E_*\). Since \(\dim(E_*\cap H)\ge k-r=m\), choose an oriented unit \(m\)-frame \(w_0\) inside it. Orthogonally split \(E_*=W_0\oplus L_*\) and write \(\xi_*=w_0\wedge\zeta_*\) with simple \(\zeta_*\in\Lambda^r Z\); then \(C_{W_0}\xi_*=\zeta_*\). Let a norm extension of the \(r\)-dimensional density of \(K_F\) be given by the theorem hypothesis, and choose a dual supporting \(r\)-covector \(\beta\) such that
\[
 \beta(\zeta_*)=\frac{\omega_k}{\omega_r}\Phi_{K_F}(\zeta_*),
 \qquad |\beta(\zeta)|\le\frac{\omega_k}{\omega_r}\Phi_{K_F}(\zeta)
\]
for every simple \(\zeta\), by Hahn–Banach for that norm. The constant \(k\)-covector \(\alpha=w_0^*\wedge\beta\) satisfies, by (7)–(9),
\[
 \alpha(\xi_*)=\Phi_K(\xi_*),\qquad
 |\alpha(\xi)|=|\beta(C_{W_0}\xi)|
          \le\frac{\omega_k}{\omega_r}\Phi_{K_F}(C_{W_0}\xi)
          \le\Phi_K(\xi)
\]
for every simple \(\xi\). The scalar equality on the target uses its actual orthogonal decomposition, not an approximation.

For completeness, the existence of these supports at every simple target produces the norm extension itself. Let \(\mathcal C\) be the collection of all constant \(k\)-covectors with \(|\alpha(\xi)|\le\Phi_K(\xi)\) on every simple \(\xi\), and set \(\widehat\Phi_K(\zeta)=\sup_{\alpha\in\mathcal C}|\alpha(\zeta)|\). Since the coordinate wedge basis consists of simple tensors, the constraints on those basis elements bound \(\mathcal C\) in the finite-dimensional dual; the supremum is finite. The original simple density is bounded below by a positive constant times Euclidean norm (central section volumes have a uniform upper bound), so \(\mathcal C\) contains a Euclidean dual ball of positive radius by Cauchy–Schwarz. Thus the supremum is positive definite and is a norm. The matching supports prove exact equality with \(\Phi_K\) on every simple tensor. This proves Theorem B. \(\square\)

For \(r=2\), the hypothesis used in the target-support step is precisely Burago–Ivanov, *Minimality of planes in normed spaces*, Geom. Funct. Anal. 22 (2012), 627–638, arXiv:1204.1543, whose abstract and main theorem explicitly assert convex extension of the two-dimensional Hausdorff area density on the full exterior square for every finite-dimensional real normed space. It applies to the real normed space with unit ball \(K_F\). For \(r=1\) convexity is automatic. For \(r\ge3\) the reduction is conditional on the effective \(r\)-body's actual extension property; it makes no claim that this unknown property is automatic.

## Theorem C: Holmes–Thompson area for the single-axis class

For the single-axis rotational class in Theorem A there is an exact parallel result for the Holmes–Thompson density
\[
 \Phi_K^{HT}(\xi)=
       \frac{|\xi|_2\,\operatorname{vol}_k((K\cap E_\xi)^\circ)}
            {\omega_k},\qquad \xi\ne0,
\]
where the polar is taken in \(E_\xi\) with its Euclidean inner product. Equivalently \((K\cap E)^\circ=P_E(K^\circ)\) for a central linear subspace \(E\); the identity follows from polar duality and the extension of a linear functional dominated by the norm from \(E\) to all of \(V\) (Hahn–Banach). In particular when \(E\subset U\), the polar within \(U\) of \(K_U=K\cap U\) is \(P_U K^\circ\), and its subsequent projection onto \(E\) is \(P_EK^\circ\), by orthogonality. Thus the Holmes–Thompson density from \(K\) on \(\Lambda^k U\) in Theorem A is exactly the hyperplane Holmes–Thompson density of \(K_U\), not a different normalization.

The latter hyperplane density is a norm: under the Hodge star of the Euclidean \((k+1)\)-space \(U\), it is \(\omega_k^{-1}\) times the homogeneous brightness support function of the projection body \(\Pi(K_U^\circ)\). The ordinary Cauchy projection formula gives this support function by
\[
 h_{\Pi C}(u)=|u|_2\operatorname{vol}_k(P_{u^\perp}C)
            =\tfrac12\int_{S^k}|u\cdot n|\,dS_C(n),
\]
which is a norm for any full-dimensional convex body \(C\) (the projection body is centrally symmetric with nonempty interior). Here \(S_C\) is the surface area measure; this formula holds without boundary smoothness. Therefore replacing \(\Phi_K\) by \(\Phi_K^{HT}\) in (1) yields another unconditional two-variable norm \(\psi_{HT}\) by the same horizontal and axial reflections. The proof of (3) and of exact orbit agreement is unchanged, giving the explicit norm on the full exterior power
\[
 \widehat\Phi_K^{HT}(\xi)=\psi_{HT}(|\xi_0|_2,|\xi_1|_2).
\]
The affine covariance also holds: on a transformed simple tensor the exterior Jacobian multiplies \(|\xi|\), while the dual polar \(k\)-volume in its transformed plane changes by the reciprocal Jacobian of the restricted linear map. Thus \(\Phi_{TK}^{HT}(\Lambda^kT\,\xi)=\Phi_K^{HT}(\xi)\), yielding the extension for all affine-linear images. The same block-norm dual support construction gives exact constant covector calibrations. We claim this Holmes–Thompson theorem only for the single-axis class; Theorem B uses the Busemann–Hausdorff fiber reciprocal and the known two-dimensional Busemann–Hausdorff extension, and does not imply the corresponding two-axis Holmes–Thompson case.

## Theorem D: exact product-block truncation at fixed codimension

The reduction just proved is actually an equivalence: conversely, if \(\Phi_K\) extends to a norm on \(\Lambda^kV\), its restriction along the injective linear map \(\zeta\mapsto w_0\wedge\zeta\), multiplied by \(\omega_r/\omega_k\), is a norm extension of \(\Phi_{K_F}\) on \(\Lambda^r Z\), by (7).

Suppose now that \(V=H_1\oplus\cdots\oplus H_s\) is an orthogonal decomposition with \(s\ge2\), \(d_i=\dim H_i\ge1\), and that \(K\) is an origin-symmetric convex body invariant under the product of all orthogonal groups \(O(H_i)\). Equivalently, membership depends only on the list of Euclidean block lengths. Fix \(q=d-k\), with \(1\le k\le d-1\). There is an explicit origin-symmetric convex body \(K_{\rm red}\) on a reduced orthogonal block space of dimensions
\[
 d_i'=\min\{d_i,q\},\qquad d'=\sum_i d_i',\qquad k'=d'-q,
\]
with the same product rotational symmetry, such that the \(k\)-dimensional density of \(K\) admits a convex extension if and only if the \(k'\)-dimensional density of \(K_{\rm red}\) does. Here \(k'\ge1\): if no block is shortened it is the original \(k\); if a block is shortened to dimension \(q\), at least one other positive-dimensional block remains.

Indeed, if \(d_i>q\), take \(H=H_i\) and \(A=\oplus_{j\ne i}H_j\) in Theorem B. Its axial dimension is \(r=d-d_i\) and its eliminated horizontal dimension is \(m=k-r=d_i-q>0\). The effective body \(K_F\) is in \(Z=W_0^\perp\), with exactly the same block decomposition except that \(H_i\) is replaced by \(W_0^\perp\cap H_i\), of dimension \(q\). Every orthogonal map acting on a residual block extends to a symmetry of \(K\) preserving \(W_0\) (and fixing \(W_0\) pointwise for a map on the shortened block). The defining fiber volume \(F\) is invariant under this map by the Euclidean change of variables on \(W_0\); its radial integral in (4) is therefore invariant also. The residual body is again convex, origin-symmetric and invariant under all the product orthogonal groups. Its exterior order is \(r=k-m\), the ambient dimension is \(d-m\), and the codimension remains \(q\). The equivalence from (7) and (9) therefore applies at this step. Shorten every oversized block, in any predetermined order, to obtain \(K_{\rm red}\), preserving the extension property in both directions at every step. No equality of the reduced bodies for different orders is needed.

**Unconditional codimension-two consequence.** If \(q=2\) and every \(d_i\ge2\), the real codimension-two Busemann–Hausdorff area density of \(K\) admits a norm extension. After the above reduction every residual block has real dimension two. Choose an orthogonal complex structure on each such block and take their direct sum \(J\); this turns the residual space into a complex vector space \(\mathbb C^s\). Since \(K_{\rm red}\) is invariant under all independent rotations of the two-dimensional blocks, it is in particular invariant under each simultaneous phase \(e^{\theta J}\). Its real Minkowski functional is consequently a complex norm:
\[
 \|(\alpha+i\beta)z\|_{K_{\rm red}}
   =|\alpha+i\beta|\,\|z\|_{K_{\rm red}}.
\]
Vasilyev's Theorem 2 in arXiv:2203.17160 (actual PDF p. 6; published in Ann. Sc. Norm. Super. Pisa, 2026) asserts exactly extendible convexity of the real codimension-two Busemann–Hausdorff density in every complex normed vector space. Apply it to this complex residual space and lift the extension through the finite sequence of Theorem B steps. For \(s=1\) the body is already a Euclidean ball and the conclusion is immediate. This includes original odd-dimensional real bodies, for example with block dimensions \(3,4,2\), which do not themselves admit a complex vector-space structure. When all blocks are already two-dimensional the consequence is an instance of Vasilyev's theorem and is credited as such.

More generally the reduction yields an unconditional conclusion whenever \(k'=\sum_i\min\{d_i,q\}-q\le2\), by the ordinary norm case and Burago–Ivanov's two-dimensional theorem; it also yields the already classical \(q=1\) case. In particular, for codimension two and at most two blocks, no restriction \(d_i\ge2\) is necessary (as long as the original exterior order is at least one). These are exact global statements for the specified block classes, not a second-order or only-coordinate-plane extension; no claim is made for arbitrary bodies in real codimension two.

## References and precise prior scope

* K. Ball, *Logarithmically concave functions and sections of convex sets in* \(\mathbb R^n\), Studia Math. 88 (1988), 69–84, DOI https://doi.org/10.4064/sm-88-1-69-84. Radial integral convexity of the even log-concave fiber function is imported, not claimed as new.
* D. Burago and S. Ivanov, *Minimality of planes in normed spaces*, Geom. Funct. Anal. 22 (2012), 627–638, https://arxiv.org/abs/1204.1543. The established two-dimensional Busemann–Hausdorff convex extension is the lower-order input to Theorem B.
* I. Vasilyev, *On Busemann–Hausdorff densities of dimension two and of codimension two, with an application to Plateau Problem*, arXiv:2203.17160; Ann. Sc. Norm. Super. Pisa 27 (2026), 1857–1876, DOI https://doi.org/10.2422/2036-2145.202401_004. Theorem 2, actual PDF p. 6, proves extendible convexity in complex normed spaces in real codimension two. This is the exact imported lower-dimensional input to Theorem D after product-block truncation, and no new claim is made about that complex class itself.

* H. Busemann, *A theorem on convex bodies of the Brunn–Minkowski type*, Proc. Nat. Acad. Sci. USA 35 (1949), 27–31, classical hyperplane convexity theorem; H. Busemann and C. M. Petty, *Problems on convex bodies*, Math. Scand. 4 (1956), 88–94, Problem 10. The hyperplane theorem is used as a standard prior result, not claimed as new.
* D. Goel, *Linear projections cannot settle Busemann's (1949) conjecture: exact 2/3 barrier on hypercubes*, Hexagon 2612.01097v1, December 2026, https://hexagonmath.org/pdf/2612.01097v1, Conjecture 1.2 and Theorems A–E. This concerns exact projection barriers, specific circuits, and stability classes in the general open range, not the present global rotational-symmetry construction.
* D. Goel, *Busemann's (1949) convex extension conjecture holds for three-dimensional area in Lp, 1.4275≤p≤3.6*, Hexagon 2612.00934v1, December 2026, https://hexagonmath.org/pdf/2612.00934v1, Theorems A–D. The global \(k=3\) \(L_p\) interval and second-variation results are distinct from the rotational all-order claim; no first claim is made about any class or instance already included in those antecedents.

The single-axis symmetry reduction requires only the density on one fixed two-dimensional pencil, where the hyperplane theorem supplies an unconditional norm. The general axial reduction uses the same hyperplane theorem row by row to compensate the exact singular determinant of a horizontal oblique map, transferring an effective fiber body's r-area support to the full k-area problem. This solves Problem 10 for every origin-symmetric body invariant under horizontal rotations of codimension at most two, with no smoothness, coordinate-box, Lp-interval or small-perturbation assumption. The general r-dimensional reduction is an exact equivalence with the effective body's r-area extension. Repeated block truncation preserves the codimension and reduces every oversized orthogonal block to that codimension, so the complex codimension-two theorem yields the broader real product-block class in Theorem D. The unrestricted intermediate-dimensional problem remains open.

## Source and independent verification receipt

The original 1956 paper was directly inspected in the scanned pages 93–94 at https://journals.msp.org/mscand/article/download/2869/2868/2900: Problem 10 explicitly introduces the Plücker-coordinate homogeneous reciprocal section-volume function, so its proposed convex extension is precisely the norm extension here up to the harmless factor \(\omega_k\). The December 2026 Goel primary paper, Theorem C on p. 5, distinguishes inherited product/cylinder second-order polyconvexity from global extension; our arbitrary-profile, every-plane support theorem and exact dimension reduction do not presume that second-order statements imply global convexity. Vasilyev's actual arXiv:2203.17160 PDF p. 6, Theorem 2, was checked for the exact real codimension-two complex-space input. Independent full cold reviews by three workers reconstructed the graph contraction, determinant and one-row compensation, Ball fiber normalization, dense limiting support, Holmes–Thompson polar covariance, and exact product block reduction without finding a mathematical gap; a separate root cold review likewise passed the core. A fresh current literature and registry screening found no matching exact rotational-profile or product-block extension theorem, while the cited classical and December 2026 antecedents are retained explicitly. No priority is asserted over those cited cases or over the still-open unrestricted conjecture.

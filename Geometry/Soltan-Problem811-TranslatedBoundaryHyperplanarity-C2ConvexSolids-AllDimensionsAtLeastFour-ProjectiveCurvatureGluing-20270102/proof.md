# Hyperplanar intersections of translated convex boundaries: Soltan's Problem 8.11 for every \(C^2\) pair in dimensions at least four

## Abstract

Soltan's Problem 8.11 (2024) asks whether two line-free convex solids \(K_1,K_2\subset\mathbb R^n\) must be homothetic convex quadrics when the intersection of their boundaries is contained in a hyperplane for every noncoincident translate of \(K_2\). Goodey's theorem answers this for compact bodies, and Soltan's preceding theorem treats a known homothetic pair. We prove the conclusion for arbitrary line-free closed convex solids with \(C^2\) boundary in every dimension \(n\ge4\), with no prior strict convexity, positive-curvature, or recession-direction hypothesis. The key is a two-family compatibility theorem for positive forms assigned to open sets of normal hyperplanes: proportionality on every cross-intersection forces restriction of one ambient quadratic form, even when the two normal domains are disjoint. A rational continuation and a three-hyperplane gluing argument establish this assertion. A reference inverse-Gauss immersion then integrates the curvature field at \(C^2\) regularity, without differentiating curvature. Existence of one positive-curvature point follows by the area formula for the Gauss map; a closed-component argument propagates the quadric to the full boundary. The general nonsmooth case and the unbounded \(n=3\) case remain outside this result.

## 1. Statement and exact source

A convex solid here means a closed convex set of full dimension, and **line-free** means it contains no affine line. For a proper such solid, its boundary may be unbounded and need not be strictly convex. By \(C^2\) boundary we mean a locally \(C^2\) embedded hypersurface at every boundary point. Principal curvatures are nonnegative for the outward normal convention used below. We do not assume they are initially positive.

**Theorem 1.** Let \(n\ge4\). Let \(K_1,K_2\subset\mathbb R^n\) be line-free convex solids with \(C^2\) boundaries. Suppose for every \(a\in\mathbb R^n\) such that \(K_1\ne a+K_2\), the set
\[
              \partial K_1\cap(a+\partial K_2)
\]
is contained in some affine hyperplane (which may depend on \(a\)). Then \(K_1\) and \(K_2\) are homothetic, and their boundaries are convex quadrics. More explicitly, there is an invertible common affine coordinate change and translations of the individual bodies such that both are members of the same one of the following families:
1. ellipsoids with the same positive definite quadratic form and possibly different positive radii;
2. convex solids bounded by individual sheets of two-sheeted elliptic hyperboloids with the same Lorentz-signature quadratic form and possibly different positive parameters (the two bodies may use opposite sheets);
3. elliptic paraboloid solids, whose positive definite transverse quadratic forms are proportional and whose axes are parallel (possibly oppositely oriented).

In item 2 the solid is the convex side of a sheet of a two-sheeted hyperboloid, not a one-sheeted hyperboloid; in item 3 it is the convex side of the paraboloid graph. The proof produces nonzero homothety factors, whose sign may differ if sheets or axes are opposite.

**Source and prior scope.** The problem is literal Problem 8.11 on printed p.158 of V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135, available October 8, 2024. We inspected the author text https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf, actual pp.157–158. The preceding Theorem 8.9 is Goodey's already established compact-body characterization, and Theorem 8.10 describes the single-body homothetic-copy hypothesis for line-free solids. The problem asks for arbitrary line-free pairs, not just compact sets or already-known homothetic pairs. Our contribution is the \(C^2\) unbounded/general-solid regime in \(n\ge4\); it does not resolve the literal arbitrary-boundary problem, nor its remaining unbounded three-dimensional case. The source's canonical list of line-free convex quadrics includes elliptic cone nappes; the \(C^2\)-at-every-point hypothesis here excludes the cone apex, and we derive the three remaining cases directly.

We use notation \(u^\perp=\{x:\langle u,x\rangle=0\}\) for a unit normal \(u\), and \(P_{u^\perp}\) for its orthogonal projection. If \(A\) is a symmetric operator, \(A_T=P_T A|_T\) denotes its associated symmetric operator on a subspace \(T\). Its bilinear form is simply the restriction \(\langle A\cdot,\cdot\rangle|_T\). Operator inverses of such restrictions are always taken just on \(T\).

## 2. A compatibility theorem for two normal domains

The following linear algebra statement is independent of convex geometry. The dimension assumption is essential for the argument: in ambient dimension three the cross-intersection of two normal hyperplanes is only a line, so all positive forms on it are automatically proportional.

**Lemma 2 (two-family gluing).** Let \(n\ge4\), and let \(U,V\) be nonempty open subsets of the unit sphere \(S^{n-1}\). For each \(u\in U\) let \(B(u)\) be a continuous family of positive definite symmetric bilinear forms on \(u^\perp\); for \(v\in V\) let \(C(v)\) be such a family on \(v^\perp\). Continuity is in local continuous frames. Suppose that whenever \(u\) and \(v\) are not parallel,
\[
       B(u)|_{u^\perp\cap v^\perp}
       \quad\text{and}\quad
       C(v)|_{u^\perp\cap v^\perp}
       \quad\text{are proportional}.
 \tag{1}
\]
Then there is one real symmetric ambient matrix \(A\) such that
\[
   B(u)=c(u) A|_{u^\perp},\qquad
   C(v)=d(v) A|_{v^\perp},\qquad c(u)>0,\ d(v)>0,
 \tag{2}
\]
and every indicated restriction of \(A\) is positive definite. The ambient matrix has positive index at least \(n-1\); it need not be positive definite on all of \(\mathbb R^n\).

The two sets \(U,V\) need not intersect, and no differentiability of the forms beyond continuity is used. We give the continuation step in detail.

### 2.1 Rational reconstruction of one family from three fixed members of the other

Choose linearly independent vectors \(v_1,v_2,v_3\in V\), possible since \(V\) is open in the sphere. Let \(C_j=C(v_j)\) on \(v_j^\perp\). Choose a point \(u_*\in U\) outside \(\operatorname{span}\{v_1,v_2,v_3\}\); it exists since \(n\ge4\) and \(U\) is open. Use one affine coordinate chart for normal directions containing \(u_*\): choose an index \(i\) with \((u_*)_i\ne0\). For all normals with \(u_i\ne0\), choose an unnormalized representative with \(u_i=1\). This makes \(u\) an affine variable in \(\mathbb R^{n-1}\). The two signs of the unit vector have the same hyperplane, and in step 2.1 we only use the local portion of \(U\) near \(u_*\) with the chosen sign; sign will not be relevant to the rational hyperplane expressions.

The hyperplanes
\[
        H(u)=u^\perp,\qquad
        W_j(u)=u^\perp\cap v_j^\perp
\]
have rationally varying frames for generic \(u\), as do their intersections. Here and below "generic" means outside a finite union of real polynomial zero sets with empty interior in the affine coordinate chart. To see the frame assertion explicitly, solve linear equations for the coordinates indexed by a nonzero minor of the row matrix of the relevant normals, leaving the remaining coordinates as free variables. This yields a basis rational in \(u\) on the open set where that minor is nonzero. We may choose the needed minors to be nonzero at \(u_*\), because there the normals \(u_*,v_1,v_2,v_3\) are independent and all involved subspaces have their expected dimensions. Each such minor polynomial is then not identically zero. Equivalently, rational frames can be obtained by projection onto kernels using the inverse of the row Gram matrix.

For \(j=2,3\), the subspace \(W_1(u)\cap W_j(u)\) has dimension \(n-3\ge1\) generically. Choose a fixed ambient vector whose orthogonal projection onto that subspace is nonzero at \(u_*\), and let \(z_j(u)\) be that projection. It depends rationally on the normal coordinates, by the kernel projection formula \(I-L^t(LL^t)^{-1}L\) for the row matrix \(L\) with rows \(u,v_1,v_j\). The vectors \(z_j(u)\) are nonzero generically. Define positive rational functions
\[
           r_1(u)=1,\qquad
           r_j(u)=\frac{C_1(z_j(u),z_j(u))}
                         {C_j(z_j(u),z_j(u))},\quad j=2,3 .
 \tag{3}
\]
Both numerator and denominator are strictly positive where that vector is nonzero, since \(z_j\) lies in both fixed hyperplanes. To interpret these expressions as rational functions, extend each \(C_j\) to an ambient symmetric form by composing with the fixed orthogonal projection onto \(v_j^\perp\).

For actual \(u\in U\) near \(u_*\), normalize \(B(u)\) by the positive factor making
\[
                \widehat B(u)|_{W_1(u)}=C_1|_{W_1(u)}.
\]
The cross condition (1), evaluated at \(z_j(u)\), forces its restrictions on the other two subspaces to be exactly
\[
             \widehat B(u)|_{W_j(u)}
                      =r_j(u) C_j|_{W_j(u)},\quad j=1,2,3.
 \tag{4}
\]
Conversely these three restriction equations determine at most one quadratic form on \(H(u)\) when \(W_1,W_2,W_3\) are distinct hyperplanes of \(H(u)\). Indeed the difference of two candidates is a homogeneous quadratic polynomial on \(H(u)\) vanishing identically on each of three distinct hyperplanes. Vanishing on a linear hyperplane implies divisibility by its defining linear polynomial (choose coordinates with that polynomial the first coordinate). Three pairwise nonassociate linear factors cannot divide a nonzero quadratic. Thus the difference is zero. This argument needs \(\dim H(u)=n-1\ge3\) for the three subspaces and the overlaps used in (3).

In the rational frame of \(H(u)\), write (4) as a linear system for the \(\binom n2\) independent symmetric matrix entries of a form on that \((n-1)\)-space. Coefficients and right sides are rational in \(u\), obtained from rational frames of the \(W_j\). At \(u_*\) the system has a unique solution, so its coefficient matrix has full column rank; select a square nonsingular submatrix at \(u_*\). Solving those rows gives a symmetric form \(R(u)\) on \(H(u)\), with rational coefficients for generic \(u\). It coincides with \(\widehat B(u)\) on a neighborhood of \(u_*\) in \(U\). The remaining equations of (4) also hold for every generic \(u\): they are rational identities valid on that nonempty open set and hence everywhere their denominators are defined, upon clearing denominators. In particular,
\[
                        R(u)|_{W_1(u)}=C_1|_{W_1(u)}           \tag{5}
\]
for generic \(u\). This proves nonzero positive restriction on \(W_1(u)\), **not** positivity on all of \(H(u)\) at this stage.

Let \(\mathcal D\) be the domain on unit normal directions \(u\) where the chart, the chosen minors, frame coordinates, selected matrix inverse and denominators above are defined, and where \(u\notin\operatorname{span}\{v_1,v_2,v_3\}\), \(z_j(u)\ne0\). This is a dense open subset of the sphere, since the excluded chart complement is a proper hyperplane section, and the other excluded sets are zero sets of rational-coordinate polynomials not identically zero in the chart (as witnessed by \(u_*\)). We use the same unnormalized representative for both \(u\) and \(-u\) in this domain. The form \(R(u)\) is now a well-defined continuous rational family on \(\mathcal D\). No assertion of a continuous extension through its excluded poles is required.

### 2.2 Extending cross identities and recovering the second family

Fix any \(v\in V\). For \(u\) variable, \(u\not\parallel v\), the proportionality assertion
\[
       R(u)|_{H(u)\cap v^\perp}
                  \quad\text{is proportional to}\quad
       C(v)|_{H(u)\cap v^\perp}
 \tag{6}
\]
is the vanishing of all \(2\times2\) minors of the array consisting of the two lists of coefficients of the restricted symmetric forms in any common basis of the intersection. In this identity we allow a zero multiple of \(C(v)\); since the latter form is positive definite, the minors are exactly the required linear dependence. Choose rational bases for this intersection on any nonempty generic chart (same linear-equation argument), and observe that the minors are rational functions of \(u\). They vanish on a nonempty open subset of \(U\) near \(u_*\), perhaps after avoiding \(u\parallel v\), by (1) and the equality \(R=\widehat B\). Thus by clearing denominators they vanish for all generic \(u\) in that chart. The chart's exceptional poles can be removed **within** \(\mathcal D\cap\{u:u\not\parallel v\}\) by continuity: both the original forms and the intersection subspaces vary continuously there, and their proportionality is a closed condition. Equivalently every such \(u\) is approached by directions in the generic chart. This proves (6) on that whole domain. We have proved a rational identity separately for every fixed \(v\), which is legitimate even though the family \(C(v)\) was not assumed analytic.

Now fix \(v\in V\cap\mathcal D\). Since \(R\) is continuous near this \(v\), take any unit \(a\in v^\perp\) and the directions
\[
        u_\epsilon=\frac{v+\epsilon a}{|v+\epsilon a|}
\]
for nonzero sufficiently small \(\epsilon\). They lie in \(\mathcal D\) and are not parallel \(v\). The intersections \(u_\epsilon^\perp\cap v^\perp\) equal precisely \(v^\perp\cap a^\perp\) for every such \(\epsilon\). Letting \(\epsilon\to0\) in (6) shows
\[
       R(v)|_{v^\perp\cap a^\perp}
          \text{ is a scalar multiple of }
       C(v)|_{v^\perp\cap a^\perp}
       \quad\text{for every }a\in v^\perp,\ |a|=1 .
 \tag{7}
\]
This statement allows each scalar to be real, potentially zero; positivity of \(R(v)\) is not assumed. The following elementary fact completes the recovery: in a space of dimension at least three, if a symmetric form \(R\) restricts on every linear hyperplane to a scalar multiple of a positive definite form \(C\), then \(R\) itself is a scalar multiple of \(C\). Indeed take a \(C\)-orthonormal basis diagonalizing \(R\). Every pair of its eigenvectors lies in a hyperplane of that space, hence the two eigenvalues are equal by the hypothesis. All eigenvalues agree. Our space \(v^\perp\) has dimension \(n-1\ge3\), so (7) applies. Moreover \(R(v)\) has a strictly positive restriction on \(W_1(v)\) by (5), so its common scalar relative to \(C(v)\) is strictly positive. Thus
\[
                          R(v)=\eta(v) C(v),\qquad \eta(v)>0
                             \quad(v\in V\cap\mathcal D).
 \tag{8}
\]

For \(v,w\in V\), \(v\not\parallel w\), first take \(v\in V\cap\mathcal D\) and use (6) with fixed second normal \(w\) and (8). It yields
\[
            C(v)|_{v^\perp\cap w^\perp}
                   \text{ proportional to }
            C(w)|_{v^\perp\cap w^\perp}.
 \tag{9}
\]
Both forms are positive. Since \(V\cap\mathcal D\) is dense in \(V\), continuity gives (9) for every such pair, including at a pole of the auxiliary rational reconstruction. At a parallel pair \(v,-v\in V\), approach \(-v\) along any transverse tangent direction as in (7); the same diagonalization fact gives proportionality on the whole common hyperplane \(v^\perp\). This observation is useful only if opposite normals occur in \(V\); our geometric application below uses just a small connected positive-curvature normal patch or a connected proper normal image, and the proof does not otherwise depend on antipodal issues.

### 2.3 Gluing a single ambient quadratic form

We now have internal proportionality (9) for the second family. Fix one normal \(v_0\in V\). For each \(v\) not parallel \(v_0\), normalize \(C(v)\) by the unique positive multiplier making its restriction on \(v^\perp\cap v_0^\perp\) equal to that of \(C(v_0)\). Denote the normalized forms \(D(v)\), and set \(D(v_0)=C(v_0)\). For an opposite normal if present choose its multiplier making \(D(-v_0)=C(v_0)\) on the full common hyperplane. Any two nonparallel normalized forms agree on their common hyperplane intersection: (9) says they are proportional there; their restrictions agree on the triple intersection \(v^\perp\cap w^\perp\cap v_0^\perp\) by normalization, and this triple intersection has dimension at least \(n-3\ge1\). Evaluating on any nonzero vector there, where both forms are positive, forces the proportionality factor to be one. Parallel cases already follow by normalization and (9). Thus every pair agrees on the entire intersection.

Choose three independent normals \(w_1,w_2,w_3\in V\), none parallel \(v_0\) if desired. Let \(\ell_j(x)=\langle w_j,x\rangle\). First glue \(D(w_1)\) and \(D(w_2)\): in linear coordinates whose first two coordinates are \(\ell_1,\ell_2\), choose the coefficients of an ambient quadratic polynomial on \(\ell_1=0\) and \(\ell_2=0\) to be the prescribed coefficients. Agreement on the intersection ensures consistency of every shared coefficient, and only the coefficient of \(\ell_1\ell_2\) is undetermined. Call one such extension \(A_0\). On \(w_3^\perp\), the difference between \(D(w_3)\) and \(A_0|_{w_3^\perp}\) vanishes on the two distinct hyperplanes defined by the restrictions of \(\ell_1,\ell_2\). These restrictions are independent because \(w_1,w_2,w_3\) are independent. Thus that homogeneous quadratic difference is a scalar times \((\ell_1\ell_2)|_{w_3^\perp}\). Adding the corresponding scalar multiple of \(\ell_1\ell_2\) to the ambient polynomial gives a symmetric ambient form \(A\) agreeing with all three.

For any \(v\in V\) such that \(v,w_i,w_j\) are independent for every distinct pair \(i,j\), the restrictions of these three linear functions to \(v^\perp\) are nonzero pairwise nonproportional. The quadratic difference \(D(v)-A|_{v^\perp}\) vanishes on the three associated distinct hyperplanes, since \(D(v)\) agrees with each \(D(w_i)\) on its intersection. By the three-factor argument, the difference is identically zero. This suffices on a dense set of \(v\) (each excluded span is a two-dimensional proper subspace). To remove the exceptions without any continuity assumption on the normalized factors at \(v_0\), observe that the original forms \(C(v)\) are continuous and the relation \(C(v)=d(v) A|_{v^\perp}\) on the dense set extends as a relation of linear dependence with positive scale. To check the scale is nonzero and finite, note that for every \(v\), at least one of \(w_i\) is not parallel to it; on a nonzero vector of \(v^\perp\cap w_i^\perp\) the restriction of \(A\) equals \(D(w_i)>0\). Thus \(A|_{v^\perp}\) is nonzero and has a positive direction, and the limiting proportionality to \(C(v)>0\) forces a strictly positive multiple and full positive definiteness. This proves the asserted representation of \(C\) at all \(v\).

Finally fix \(u\in U\). For all \(v\in V\) not parallel \(u\), (1) and the representation just proved yield proportionality of \(B(u)|_{u^\perp\cap v^\perp}\) and \(A|_{u^\perp\cap v^\perp}\). Here \(A|_{u^\perp}\) is not yet known positive definite. The fact that these restrictions are proportional for all \(v\) in a nonempty open set implies proportionality on **every** linear hyperplane of \(u^\perp\): use the same polynomial continuation of the \(2\times2\) minors on rational frames of the hyperplane kernel, now in the variable \(a=P_{u^\perp}v\). The projection of the open cone of normals from \(V\) onto \(u^\perp\) contains an open set (linear surjection is open), so these polynomial identities hold on a nonempty open set of nonzero \(a\) and extend by rational-chart identity and continuity to all \(a\ne0\). The diagonalization fact of (7), now with \(B(u)>0\) as the reference positive form, gives \(A|_{u^\perp}\) a scalar multiple of \(B(u)\). The scalar is strictly positive since \(A\) has a positive direction on any \(u^\perp\cap v^\perp\) with \(v\in V\) nonparallel \(u\), by its already proved restriction on \(v^\perp\). This completes (2). Since \(A\) is positive on at least one hyperplane of dimension \(n-1\), its positive inertia index is at least \(n-1\). \(\square\)

## 3. Translated boundary intersections give the cross condition

Let \(x\) be a boundary point of \(K_1\) whose principal curvatures are all positive, and let \(y\) be such a point of \(K_2\). Write \(u=\nu_1(x)\), \(v=\nu_2(y)\) for their outward unit normals. With the outward convention, the second fundamental form at \(x\) is
\[
           B_x(X,Y)=\langle D_X\nu_1,Y\rangle,\quad X,Y\in u^\perp,
\]
and analogously \(C_y\) on \(v^\perp\); these are positive definite by assumption. Translate \(K_2\) by \(x-y\). If \(u\not\parallel v\), the two \(C^2\) boundaries intersect transversely at \(x\); in particular they are not coincident translated solids, because coincident smooth boundaries would have identical outward normals at \(x\). The intersection near \(x\) is a \(C^2\) submanifold of dimension \(n-2\), tangent to \(W=u^\perp\cap v^\perp\). By the hypothesis it lies in an affine hyperplane. A nonzero normal \(N\) of that hyperplane is perpendicular to \(W\), hence \(N=\alpha u+\beta v\). For any \(X\in W\), choose a \(C^2\) curve \(\gamma\) in the local intersection with \(\gamma(0)=x\), \(\gamma'(0)=X\); tangent vectors of a submanifold are realized by curves in a local chart. Differentiating the tangency identity for each boundary gives
\[
       \langle u,\gamma''(0)\rangle=-B_x(X,X),
       \qquad
       \langle v,\gamma''(0)\rangle=-C_y(X,X).
\]
The translate has unchanged second form. Also \(N\cdot\gamma''(0)=0\) by hyperplanarity. Therefore \(\alpha B_x(X,X)+\beta C_y(X,X)=0\) for all \(X\in W\). Polarization gives equality of the restricted bilinear forms with these coefficients. Because both are positive on every nonzero \(X\in W\), neither coefficient can be zero and their signs are opposite. We have proved precisely (1) at the corresponding normal points.

Consequently, whenever the two Gauss normal maps are restricted to nonempty open patches of positive curvature on their respective boundaries, their inverse-Gauss second forms satisfy Lemma 2. The Gauss map is \(C^1\) and locally invertible at each positive-curvature point by the inverse function theorem. Moreover it is one-to-one on the set of positive-curvature points, even if the full body is not strictly convex: if the same outward normal supported at two distinct points, the joining segment would lie in the support face and hence boundary. Its direction is tangent at either endpoint, and a straight boundary segment starting there forces zero second fundamental form in that nonzero direction (differentiate from the segment side using \(C^2\) at the endpoint). This contradicts positive curvature. A local graph also gives the same contradiction by its strictly positive Hessian at the endpoint. Thus on every connected component of the positive-curvature set, the normal image is open and connected, the Gauss map a \(C^1\) diffeomorphism onto that image (local inverses glue), and the second forms are continuous in those coordinates.

## 4. Integration by reference inverse-Gauss immersions

We show that (2) identifies each connected positive-curvature boundary patch with an open part of a single quadric, at \(C^2\) regularity. Let \(U\) be its connected open normal image, and write \(x:U\to\partial K\) for the inverse Gauss map. By (2),
\[
        D\nu_{x(u)}=c(u)A_{u^\perp},\quad c(u)>0,\qquad
        D x(u)=c(u)^{-1}(A_{u^\perp})^{-1},
 \tag{10}
\]
where the derivative is a linear map between the tangent spaces \(u^\perp\) of the normal sphere and of the boundary. Here \(c\) is continuous since both forms are continuous and proportional with positive denominator (take a trace in local orthonormal frames). In particular, \(A_{u^\perp}\) is positive definite throughout \(U\).

Because \(A\) has positive index at least \(n-1\), exactly three cases are possible: \(A\) positive definite, \(A\) invertible of inertia \((n-1,1)\), or \(A\) positive semidefinite of rank \(n-1\). We construct a common reference for either of the invertible cases, and separately a reference for the singular case.

### 4.1 Invertible \(A\)

Let \(s(u)=\sqrt{|u^t A^{-1}u|}\). It is nonzero on \(U\). For instance, in an orthonormal basis with first vector \(u\), the cofactor corresponding to the first diagonal entry gives
\[
              \det(A)\,u^t A^{-1}u=\det(A_{u^\perp})>0.
 \tag{11}
\]
Thus its sign is the sign of \(\det A\), positive in the definite case and negative in the Lorentz-inertia case. Define
\[
              X_A(u)=\frac{A^{-1}u}{s(u)}.
 \tag{12}
\]
For a tangent vector \(h\perp u\), differentiation shows \(D_hX_A\in u^\perp\). Explicitly, with \(\epsilon=\operatorname{sgn}(u^t A^{-1}u)\) and \(s^2=|u^t A^{-1}u|\),
\[
       D_h X_A=\frac{A^{-1}h}{s}
                 -\frac{\epsilon\,u^t A^{-1}h}{s^3}A^{-1}u,
\]
and taking the inner product with \(u\) makes the two terms cancel. Applying \(P_{u^\perp}A\) to this formula gives \(h/s\). Hence
\[
                   D X_A(u)=s(u)^{-1}(A_{u^\perp})^{-1}.
 \tag{13}
\]
It is a smooth immersion on the normal domain with positive \(A\)-restriction. Comparing (10) and (13) yields \(Dx=\lambda(u)DX_A\), with \(\lambda(u)=s(u)/c(u)>0\) continuous.

### 4.2 Rank \(n-1\) positive semidefinite \(A\)

Let \(e\) be a fixed unit generator of \(\ker A\), and let \(F=e^\perp\). The restriction of \(A\) to \(F\) is positive definite. Positivity of \(A_{u^\perp}\) is equivalent to \(t(u)=u\cdot e\ne0\): if \(t=0\) then \(e\) is a null tangent vector, and conversely a nonzero tangent vector can have zero quadratic value only if it is a multiple of \(e\). Its sign is fixed on the connected \(U\). Set
\[
       z(u)=(A|_F)^{-1}\frac{P_F u}{t(u)},\qquad
       X_A(u)=z(u)-\tfrac12 z(u)^t A z(u)\,e .
 \tag{14}
\]
Then \(A X_A(u)+e=u/t(u)\) and
\[
                  \tfrac12 X_A(u)^t A X_A(u)+e\cdot X_A(u)=0 .
\]
Consequently \(DX_A(u)\) takes values in \(u^\perp\) by differentiating the last level equation. Differentiating \(A X_A+e=u/t\) and projecting tangentially shows \(A_{u^\perp} DX_A(u)h=h/t(u)\). Thus
\[
           DX_A(u)=t(u)^{-1}(A_{u^\perp})^{-1}.
 \tag{15}
\]
Again this is a smooth immersion, and (10) gives \(Dx=\lambda(u)DX_A\) with \(\lambda(u)=t(u)/c(u)\), nonzero and possibly negative.

### 4.3 A \(C^1\) immersion with pointwise scalar derivative ratio has constant scale

We use the following elementary integration fact. If \(X,Y\) are \(C^1\) immersions of a connected \(m\)-manifold, \(m\ge2\), into \(\mathbb R^n\), and \(DY(z)=\lambda(z)DX(z)\) for a continuous nonzero scalar function \(\lambda\), then \(\lambda\) is constant and \(Y=\lambda X+b\) (provided the derivative equality is everywhere). To prove it locally, choose a linear map \(L:\mathbb R^n\to\mathbb R^m\) for which \(L DX\) is invertible at the given point. The inverse function theorem gives local coordinates \(r=L X(z)\). In a small open box in these coordinates, the map \(L Y\circ (LX)^{-1}\) has derivative \(\lambda((LX)^{-1}(r))I_m\). The off-diagonal component derivatives are zero, so each component function depends on its corresponding coordinate alone: fix that coordinate and vary the others along axis-parallel segments in the box, along which its derivatives vanish. Its diagonal derivative then also depends just on that one coordinate. The equality of all diagonal derivatives and the availability of at least two independently varying coordinates force them to be constant in the box. Thus \(\lambda\) is locally constant, hence constant on the connected domain. The derivative of \(Y-\lambda X\) vanishes, so that vector-valued function is locally constant and then constant globally. No differentiability of the scalar \(\lambda\) is required.

Apply this fact to \(x\) and \(X_A\) in (12) or (14), with \(m=n-1\ge2\). We obtain on each connected normal domain in question
\[
                           x(u)=\lambda X_A(u)+b
 \tag{16}
\]
for a constant nonzero scalar \(\lambda\) and constant vector \(b\). In the invertible case \(\lambda>0\), and in the rank-\((n-1)\) case its sign agrees with that of \(t\). This provides the desired integration without requiring the Gauss curvature or the second form to be differentiable.

## 5. Existence and propagation to the entire boundary

For each of the two given convex solids, there exists a positive-curvature point. To verify it for an arbitrary \(C^2\) line-free convex solid \(K\), first choose \(p\in\operatorname{int}K\). Let \(R=\operatorname{rec}K=\{r:x+tr\in K\text{ for every }x\in K,\ t\ge0\}\) denote its recession cone. It is a closed pointed convex cone because \(K\) is line-free. Its strict negative dual
\[
                  R^{-\circ}=\{u:\langle u,r\rangle<0
                                    \text{ for every }0\ne r\in R\}
\]
has nonempty interior; this is the standard dual characterization of pointedness of a closed cone (if \(R=\{0\}\), the condition is vacuous). It can also be seen by strict separation of the compact convex hull of unit recession directions from zero: if a convex combination of such directions were zero, then some nonzero direction and its negative would both belong to \(R\). Strict separation yields a linear functional negative on all those directions.

Every \(u\in R^{-\circ}\cap S^{n-1}\) has a finite attained maximum of \(\langle u,x\rangle\) over \(K\). In detail, any unbounded sequence \(x_j\in K\) with \(\langle u,x_j\rangle\) bounded below gives, after normalizing \(x_j-p\) and taking a subsequence, a unit vector \(r\in R\) with \(\langle u,r\rangle\ge0\), impossible. To see the recession assertion, for every \(s\ge0\) the points \(p+(s/|x_j-p|)(x_j-p)\in K\) for sufficiently large \(j\) converge to \(p+s r\in K\). A ray from one point of a closed convex set gives a recession direction from every point: for \(x\in K\), convex combinations \((1-s/t)x+(s/t)(p+t r)\), \(t\to\infty\), converge to \(x+s r\). Thus the claim follows. This escape argument bounds any maximizing sequence, and rules out an infinite supremum as well; closedness then gives attainment. At a maximizing boundary point the normal is \(u\), since the boundary has a unique supporting normal at smooth points.

The Gauss map \(\nu:\partial K\to S^{n-1}\) consequently has image containing a nonempty open part of the sphere, of positive \((n-1)\)-dimensional area. It is \(C^1\). If its derivative determinant vanished everywhere, the area formula on a countable cover of local \(C^1\) coordinate charts (restricted to compact pieces, hence Lipschitz) would imply that its image has zero \((n-1)\)-area. This is a contradiction. Since the solid is convex, all principal curvatures are nonnegative; a nonzero Gauss determinant at a point means all are strictly positive there. The positive-curvature set is therefore nonempty and open.

The full boundary of a line-free convex solid in our dimensions is connected. Here is a direct justification, including unbounded sets. Translate \(p\in\operatorname{int}K\) to zero, and use the finite continuous sublinear gauge \(g(x)=\inf\{s>0:x\in sK\}\); it may vanish in some directions, but it is Lipschitz by containment of an inner Euclidean ball. One has \(g(x)=0\) exactly for \(x\in R\): if \(g(x)=0\), for every \(t>0\), \(tx\in K\) by the gauge definition, closedness and radial star-shapedness; thus the whole ray lies in \(K\), giving recession as above. The reverse is immediate. Also \(K=\{g\le1\}\), \(g<1\) gives interior (write a point as a strict convex combination with an interior ball about zero), and \(g=1\) is boundary by radial scaling. Consequently
\[
                 u\mapsto u/g(u)
\]
is a continuous radial bijection from the sphere minus \(R\cap S^{n-1}\) onto \(\partial K\). If \(R=\{0\}\) its domain is the entire connected sphere. Otherwise fix \(0\ne r_0\in R\). Since \(R\) is pointed, \(-r_0\notin R\). For any \(u\notin R\) use the separation theorem for a closed convex cone to choose a linear functional \(\ell\ge0\) on \(R\) but \(\ell(u)<0\). The line segment from \(u\) to \(-r_0/|r_0|\) lies outside \(R\) except possibly at its endpoint by this inequality; the endpoint is also outside by pointedness. The segment does not contain zero (if it did, \(u\) would be the positive unit direction of \(r_0\in R\)). Normalizing it gives a path in the complement to the common point \(-r_0/|r_0|\). Thus the radial domain, and hence the boundary, is connected.

Now choose one connected component \(M_1\) of positive-curvature points of \(\partial K_1\), and \(M_2\) of \(\partial K_2\). Such components are nonempty open sets of the respective boundaries, since a hypersurface is locally connected. Apply Section 3 and Lemma 2 to their normal images \(U_1,U_2\). We obtain one same symmetric matrix \(A\) and apply Section 4 on each. Thus for \(x\in M_i\) with normal \(u\in U_i\),
\[
                          x=\lambda_i X_A(u)+b_i,\qquad
                     \lambda_i\ne0\quad(i=1,2),
 \tag{17}
\]
with the same reference \(X_A\) in (12) or (14).

We prove each \(M_i\) is closed in its full boundary. Take a sequence \(x_j\in M_i\) converging to a finite point \(x\in\partial K_i\). The unit normals \(u_j\) converge to \(u=\nu_i(x)\) by \(C^2\) regularity. In the invertible case the denominator \(s(u_j)\) in (12) cannot converge to zero along a subsequence: the numerator \(A^{-1}u_j\) is bounded away from zero since \(A\) is invertible and the \(u_j\) are unit, so the reference points would have norm tending to infinity, contradicting (17) with fixed nonzero \(\lambda_i\). Thus \(s(u)>0\). By continuity \(A_{u^\perp}\) is positive semidefinite, since it is the limit of positive definite restrictions after identifying tangent spaces with local orthonormal frames. Formula (11) gives its determinant nonzero, so it is positive definite. Comparing (10), (13) and the constant scale in (17) shows that the second forms along the sequence are
\[
                       B_{x_j}=\frac{s(u_j)}{\lambda_i}\,
                                   A|_{u_j^\perp}.
\]
Here \(\lambda_i>0\). Their limit is strictly positive definite; by continuity of second forms on the full \(C^2\) hypersurface, \(x\) is a positive-curvature point.

For singular \(A\), the denominator \(t(u_j)=u_j\cdot e\) in (14) cannot tend to zero along a subsequence. Indeed \(|P_F u_j|\to1\) in this event, and \(z(u_j)=(A|_F)^{-1}P_F u_j/t(u_j)\) tends to infinity in norm (positive definite fixed inverse); the component of \(X_A\) in \(F\) is exactly \(z\). This would again contradict (17). Hence \(t(u)\ne0\), which is equivalent to positivity of \(A_{u^\perp}\). Comparison of (10), (15) and (17) gives the second form \(t(u_j) A|_{u_j^\perp}/\lambda_i\), with sign ratio positive; its limit remains strictly positive. Thus \(x\) is again a positive-curvature point.

In both cases \(x\) actually belongs to the same component \(M_i\): a small connected coordinate neighborhood of \(x\) lying in the open positive-curvature set must meet \(M_i\) along the sequence, and so is contained in its component. This proves the desired closedness. As the full boundary is connected and \(M_i\) is nonempty and open as well as closed, \(M_i=\partial K_i\). In particular both boundaries are everywhere positively curved, a conclusion rather than an assumption of Theorem 1.

## 6. Identification and homothety of the solids

The global representation (17) places both full boundaries on regular quadrics sharing the reference matrix \(A\). We check the exact connected components and signs, avoiding a possible inference from merely local quadric containment.

If \(A>0\), then for \(X_A\) from (12) we have \(X_A^t A X_A=1\). The quadric is an ellipsoid, connected and regular. The full \(\partial K_i\) lies in its dilation and translation \(\lambda_i\{z:z^tA z=1\}+b_i\), with \(\lambda_i>0\). It is relatively open there: both hypersurfaces have dimension \(n-1\), and (17) gives an immersion or equivalently the same tangent plane; the inverse function theorem in local manifold charts gives an open submanifold. It is also closed there as the boundary of a closed set, and is nonempty. Hence it is the full ellipsoid. A convex solid with boundary that ellipsoid is its closed inside, uniquely. For completeness, the inside is the only convex component of the complement (the outside is not convex, by two opposite points whose midpoint lies inside). The interior of the solid is connected and is an entire component of the complement of the boundary (it is open and closed in that complement); closing it gives the solid. This yields the first family.

If \(A\) has inertia \((n-1,1)\), (11) gives \(X_A^t A X_A=-1\). An invertible linear change diagonalizes \(A\) to \(\operatorname{diag}(1,\ldots,1,-1)\). The level \(z^t A z=-1\) has two connected regular components, the sheets \(z_n=\pm\sqrt{1+|z'|^2}\). The normal image \(U_i\) is connected, and so is the image in (17); it lies in one component. The same relative openness (local immersion) and closedness argument proves that it equals the entire corresponding sheet, dilated by \(\lambda_i>0\) and translated. For the upper sheet the only convex complementary component is the upper epigraph of the strictly convex function \(\sqrt{1+|z'|^2}\); the other component is not convex (take two points at equal large positive height just below the graph at opposite horizontal vectors, whose midpoint is above the graph). The lower sheet has the corresponding convex hypograph by reflection. Thus each \(K_i\) is the convex side of its sheet. The fixed quadratic form gives homothety with positive scale ratio if they use the same sheet, and with negative ratio if they use opposite sheets, adjusting translations.

If \(A\) has rank \(n-1\), (14) places \(X_A\) on the connected regular paraboloid
\[
                   \mathcal P_A=\{z:\tfrac12 z^t A z+e\cdot z=0\}.
\]
Indeed its graph over the full \(F=e^\perp\) is the graph of the negative definite quadratic \(-z_F^t A z_F/2\). Both \(\partial K_i\) lie on \(\lambda_i\mathcal P_A+b_i\), \(\lambda_i\ne0\). The same openness and closedness argument gives equality with the full paraboloid. The unique convex side is its hypograph before scaling, since the other side of a strictly concave quadratic graph is not convex; scaling by negative \(\lambda_i\) exchanges the corresponding orientation. Thus each \(K_i\) is \(\lambda_i\) times the fixed paraboloid solid, plus \(b_i\). They are homothetic by the nonzero ratio \(\lambda_2/\lambda_1\). These are all possible inertia cases, so Theorem 1 is proved.

Notice that no cone, cylinder or other degenerate level surface was hidden in the reference constructions. The determinant and positive-index facts force exactly the three listed types; the possible rank-\((n-1)\) matrix explicitly produced a genuine paraboloid with nonzero linear term along its kernel. The component argument rules out any truncation by supporting planes or an extra disconnected boundary piece.

## 7. Limits and discussion

The proof answers Soltan's Problem 8.11 under \(C^2\) everywhere and \(n\ge4\). Compact-body configurations in any \(n\ge3\) are already covered by Goodey as stated in Soltan's Theorem 8.9. Theorem 8.10 supplies the known homothetic-pair direction. Our proof does not assume the bodies are homothetic, or that their recession cones or normal domains coincide or meet, and does not use that preceding homothety classification as a proof shortcut. Their homothety is proved from the common ambient form.

The two-family lemma fails as an argument in \(n=3\): the cross intersections then carry only one-dimensional positive forms, so the second-variation proportionality is vacuous and one would need higher-order information from hyperplanarity. Similarly no \(C^2\) replacement is claimed for arbitrary nonsmooth convex boundaries; the area-formula entry into a positive-curvature patch and the local transverse curvature identities used here explicitly rely on this hypothesis.

## References

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135. Actual pp.157–158, Theorems 8.9 and 8.10, Problem 8.11. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf .

[S2] V. Soltan, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159. The single-body homothety characterization is credited, not assumed for the unknown pair.

We use standard finite-dimensional convex geometry (support planes, recession cones, separation), the inverse function and regular submanifold theorems, the signed shape derivative identity with the stated orientation, and the ordinary Lipschitz area formula for the Gauss map. The rational compatibility/gluing, \(C^1\) scalar immersion integration, and positive-patch closedness arguments are supplied in full here.

## Verification and prior scope receipt

Independent cold mathematical reconstruction: director/root, combinatorics, discovery and prior all returned HARD for the complete 40,952-byte mathematical draft (root read the 40,889-byte editorial version, differing only in the terminology of the two-sheeted hyperboloid). The director reconstructed the algebraic cross-form compatibility, inverse-Gauss integration, and global curvature propagation. The current exact prior check inspected the 2024 author paper, printed p.158 Problem 8.11, pp.157–158 Goodey and single-body homothetic-copy theorems, and the actual 2015 antecedent. Fresh broad and statement-ranked WRS/AIRR screening (WRS 14,045; AIRR 5,391) found no matching (C^2) all-domain (nge4) theorem. Scope here is not arbitrary nonsmooth or the remaining unbounded three-dimensional case. This is a scoped prior check, not an exhaustive priority claim or external peer review.

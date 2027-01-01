# Affine projection measures: first variation, global uniqueness, closed range and the local Minkowski problem

## 1. Main results and attribution

Cai–Leng–Wu–Xi, *Affine dual Minkowski problems*, Advances in Mathematics 467 (2025), 110184, DOI 10.1016/j.aim.2025.110184, Open Problem 1, ask for a spherical geometric measure representing the Minkowski first variation of the affine quermassintegrals, and ask what methods can be used for the associated Minkowski problem. Their dual section functional is treated in that paper. We deal with the projection functional, with its usual negative-power mean. We use the dimension of projection as subscript, so the functional below is also denoted \(\Phi_{n-m}\) when indexed by codimension.

Let \(1\le m<n\), \(n\ge2\), \(\omega_j=|B_2^j|\), \(G=G(n,m)\) the Grassmannian with Haar probability \(\nu\), and \(P_E\) orthogonal projection. For a full-dimensional compact convex body \(K\), write

$$v_K(E)=|P_EK|_m,\quad Z_K=\int_G v_K(E)^{-n}d\nu(E),\quad F_m(K)=\frac{\omega_n}{\omega_m}Z_K^{-1/n}.\tag{1}$$

Let \(\sigma\) be probability spherical measure on \(S^{n-1}\). We prove:

**A (first variation).** There exists a unique finite positive spherical Borel measure \(M_m(K)\) such that for every compact convex \(Q\),

$$\left.\frac{d}{dt}\right|_{0+} F_m(K+tQ)=\int_{S^{n-1}}h_Q\,dM_m(K).\tag{2}$$

Its explicit formula is (3) below. It varies weakly continuously with full-dimensional \(K\), has zero first moment, is not supported in a closed hemisphere, and is affine contravariant with the scaling weight in (5). It is comparable as a measure to the classical area measure \(S_{m-1}(K)\). In particular it is absolutely continuous relative to \(\mathcal H^{n-m}\), and is atomless.

**B (global uniqueness and range).** For \(m\ge2\), equality \(M_m(K)=M_m(L)\) implies that \(K,L\) differ by translation. The measure map, modulo translations, has a continuous inverse on its image for weak convergence of measures and Hausdorff convergence of bodies. Its image is closed relative to positive finite measures with support spanning \(\mathbb R^n\). The usual centroid and nonhemisphere conditions alone are not sufficient for the projection Minkowski problem: even some smooth everywhere positive even densities are not realizable.

**C (rank one).** For \(m=1\) the range and all solutions have an explicit exact characterization in terms of the width function (Section 4).

**D (local Minkowski problem at every positive-curvature support).** Fix \(2\le m<n\), integer \(k\ge0\), and \(0<\alpha<1\). All \(C^{k,\alpha}\) densities sufficiently close to the constant \(m\omega_n\), with zero first moment, occur as \(M_m(K)=f\sigma\) for a unique body up to translation. Its support function is \(C^{k+2,\alpha}\), with positive curvature matrix, and depends real analytically on \(f\) in the indicated Banach spaces after translation normalization. More generally the same analytic local inverse exists at every positive-curvature support function in the indicated Hölder class (Section 5.3). There even exist smooth strictly positive even realizable densities whose unique support cannot simultaneously be positive-curvature and \(C^{2,\alpha}\) for any \(\alpha>0\) (Section 5.4). This is local existence and global uniqueness, not global existence for all smooth densities.

Classical affine Brunn–Minkowski (Lutwak), affine invariance (Grinberg), the ordinary mixed-volume first variation, and ordinary area measures are antecedents, not claimed here. The first-variation algebra for mixed affine/Orlicz quermassintegrals is also prior (Zhao–Cheung, see references). The hyperplane-projection case \(m=n-1\) is closely related to the affine \((n-2)\)-area derivative discussed by Xi–Zhao in Oberwolfach Report 2024/58, pp. 44–45, and is expressly credited. The present representation treats every projection dimension and includes the measure-theoretic properties, exact inverse in rank one, closed-range/global uniqueness and the local inverse problem.

## 2. First variation and geometric measure

Denote by \(S^{E}_C\) the ordinary \((m-1)\)-dimensional surface area measure of a convex body \(C\subset E\), regarded as a measure on the ambient sphere supported on \(E\cap S^{n-1}\). When \(m=1\) and \(C\) is an interval, this is the sum of two unit point masses at the unit endpoints of the line, exactly the measure representing the derivative of interval length.

The formula is

$$M_m(K)=\frac{\omega_n}{\omega_m} Z_K^{-(n+1)/n}\int_G v_K(E)^{-n-1} S^{E}_{P_EK}\,d\nu(E).\tag{3}$$

For full dimensional \(K\), take a translate so \(rB\subset K\subset RB\) for \(0<r<R<\infty\). Then all \(P_EK\) contain \(rB_E\) and lie in \(RB_E\). Their volumes lie between \(\omega_m r^m\) and \(\omega_m R^m\), and total masses of their surface area measures are bounded by \(m\omega_m R^{m-1}\); the latter follows by the ordinary monotonicity of surface area (or Cauchy's projection formula), with the interval convention as above. For a continuous test function on the ambient sphere, the integral against \(S^E_{P_EK}\) depends continuously on \(E\): in a neighborhood of any fixed \(E\), choose continuous orthogonal maps identifying the moving subspace with the fixed one, then apply Hausdorff continuity of projection and ordinary weak continuity of surface area measures. Thus the right hand side of (3) is a finite positive functional on continuous functions. Riesz representation supplies its finite Borel measure.

Projection commutes with Minkowski addition, and the usual first variation in \(E\) gives

$$v'_{K+tQ}(E)|_{0+}=\int_{E\cap S^{n-1}}h_Q(u)dS^{E}_{P_EK}(u).\tag{4}$$

The identity uses \(h_{P_EQ}=h_Q|_E\). For \(t\in[0,1]\), translate \(Q\) if necessary so it contains 0 and is contained in \(R'B\); translations affect neither the projection volume nor its first variation. The mixed-volume polynomial in \(t\), together with volume bounds from the enclosing balls, uniformly bounds the difference quotients of \(v_{K+tQ}\). The lower bound on \(v_K\) and monotonicity give uniform domination for differentiating \(v^{-n}\). The chain rule in (1) gives (2)–(3).

Smooth functions on the sphere can be written as differences of support functions: for a smooth \(\psi\), add a sufficiently large constant so \(\nabla_S^2\psi+\psi I\) becomes positive definite and the resulting homogeneous function is a support function. Smooth functions are dense in continuous functions. Thus knowing (2) for every \(Q\) determines the measure uniquely.

For \(K_j\to K\) full-dimensional, after choosing translates, all sufficiently large \(K_j\) have common inner and outer balls. The same fixed-subspace weak continuity and uniform bounds yield \(Z_{K_j}\to Z_K\) and convergence against every continuous test function in (3) by dominated convergence.

Each ordinary surface measure has zero vector moment; hence so does \(M_m(K)\). The classical scaling and affine invariance of \(F_m\) give \(F_m(AK)=|\det A|^{m/n} F_m(K)\) for invertible \(A\). Differentiate \(AK+tQ=A(K+tA^{-1}Q)\). For every continuous test function \(\psi\), uniqueness and the homogeneous support transformation imply

$$\int\psi\,dM_m(AK)=|\det A|^{m/n}\int |A^{-T}u|\,
  \psi\!\left(\frac{A^{-T}u}{|A^{-T}u|}\right)dM_m(K)(u).\tag{5}$$

Indeed this first holds for support functions and then for their dense linear span. Translations leave the measure fixed. In particular positive dilation by \(a\) multiplies it by \(a^{m-1}\). Taking \(Q=K\) in (2) gives the Euler identity

$$\int h_K\,dM_m(K)=m F_m(K). \tag{6}$$

### 2.1. Comparison with ordinary area measures

Differentiating the classical Kubota formula gives an unweighted version of (3):

$$\int_G S^E_{P_EK}\,d\nu(E)=\frac{m\omega_m}{n\omega_n}S_{m-1}(K),\tag{7}$$

where the area measures have the Schneider normalization \(S_j(B)=n\omega_n\sigma\). To verify the normalization, the ordinary identity
\[
  \int_G |P_EK|_m\,d\nu(E)=\frac{\omega_m}{\omega_n}V(K[m],B[n-m])
\]
is Kubota's formula, with \(V\) normalized so \(V(K[n])=|K|_n\). Differentiate in direction \(Q\); multilinearity and the defining mixed area measure identity \(V(Q,K[m-1],B[n-m])=\frac1n\int h_Q\,dS_{m-1}(K)\) give (7) using uniqueness on support functions. The derivative and domination used above apply equally without the inverse power.

In (3) the weight \(v_K(E)^{-n-1}\) lies between strictly positive finite constants. Hence \(M_m(K)\) and \(S_{m-1}(K)\) bound each other up to strictly positive finite constants depending on \(K\). This is an inequality of measures, not merely a total mass comparison.

For any unit vector \(a\), almost every \(E\) has \(P_Ea\ne0\). Ordinary Cauchy projection formula in \(E\) yields
\[
  \int |a\cdot u|dS^E_{P_EK}(u)
   =2|P_Ea|\,\big|P_{E\cap a^\perp}(P_EK)\big|_{m-1}>0 .
\]
For \(m=1\) the projected zero-dimensional volume is 1. Thus the integral of \(|a\cdot u|\) against \(M_m(K)\) is positive. Combined with its zero first moment, it cannot be supported in a closed hemisphere.

### 2.2. A dimensional obstruction on allowable measures

If \(A\subset S^{n-1}\) is Borel and \(\mathcal H^{n-m}(A)=0\), almost every \(E\in G\) is disjoint from \(A\). To see this, for fixed \(u\) and \(0<\epsilon<1/2\), the probability that \(E\) meets the Euclidean \(\epsilon\)-ball about \(u\) is at most the probability that \(|P_{E^\perp}u|<\epsilon\). Rotational invariance replaces \(u\) by a uniform sphere point with the coordinate subspace fixed. Its squared length in an \((n-m)\)-dimensional coordinate block has the beta distribution with parameters \((n-m)/2,m/2\), obtained by splitting independent standard Gaussian coordinates and dividing their squared lengths by the total. On \([0,\epsilon^2]\) the beta density is bounded by a constant times \(s^{(n-m)/2-1}\). Hence the probability is at most \(C\epsilon^{n-m}\). Cover \(A\) by countably many balls of radii \(\epsilon_j<1/2\) with \(\sum\epsilon_j^{n-m}\) arbitrarily small. The union bound shows that the set of \(E\) meeting \(A\) has outer probability zero. Now (3) gives \(M_m(K)(A)=0\). In particular no atom is possible, since \(n-m\ge1\).

For context the exponent \(n-m\) is attained by polytopes: for almost every \(E\), every facet of \(P_EK\) is the projection of an exposed \((m-1)\)-dimensional face of \(K\). To verify this, for each face of affine dimension \(d\), outside a Haar-null set, the projection of its direction space onto \(E\) has rank \(\min(d,m)\) (the contrary is a determinantal condition in an orthonormal frame and is not identically true). If the face exposes a facet with ambient normal \(u\in E\), its projected rank equals \(m-1\), so \(d=m-1\). Its normal vectors lie in the sphere of the orthogonal complement of its direction space, of dimension \(n-m\). Finitely many such spheres therefore carry \(M_m(K)\), a nonzero measure. The exact dimensional obstruction is consequently sharp.

## 3. Global uniqueness and weakly closed range

### 3.1. Strict affine Brunn–Minkowski inequality and injectivity

The classical affine Brunn–Minkowski inequality states that \(J(K)=F_m(K)^{1/m}\) is concave and homogeneous of degree one under Minkowski addition. Here is the equality argument relevant to us, including the strictness for \(m\ge2\). The positive functions \(a(E)=v_K(E)^{1/m}\) obey \(a_{K+L}\ge a_K+a_L\) pointwise by ordinary Brunn–Minkowski in \(E\). The power mean
\[
 {\cal P}(a)=\left(\int_G a^{-nm}\,d\nu\right)^{-1/(nm)}
\]
is increasing, homogeneous, and superadditive: normalize positive \(a,b\) by their means, use strict convexity of \(s^{-nm}\) pointwise on a weighted arithmetic mean, and integrate. Equality requires the normalized functions to agree almost everywhere. Explicitly for \(A={\cal P}(a)\), \(B={\cal P}(b)\), Jensen gives \(\int[(a+b)/(A+B)]^{-nm}\le1\), with equality only if \(a/A=b/B\) a.e. Strict monotonicity if positive continuous functions differ at any point then follows from Haar full support. Thus equality in \(J(K+L)\ge J(K)+J(L)\) forces both equality of every projection Brunn–Minkowski inequality, and a single positive ratio of projection volumes to the power \(1/m\). For \(m\ge2\), ordinary Brunn–Minkowski equality says \(P_EK\) and \(P_EL\) are homothetic up to a translation in \(E\), with the same scale ratio \(\lambda\) for all \(E\). Hence \(h_K-\lambda h_L\), viewed as a positively homogeneous function on \(\mathbb R^n\), restricts to a linear function on each \(m\)-plane. Any two vectors lie in a common such plane, so the difference is additive and homogeneous, hence globally linear. Thus the bodies themselves are homothetic. This argument is the classical strict affine Brunn–Minkowski mechanism.

By concavity and homogeneity, for any \(K,L\),

$$J(L)\le\left.\frac d{dt}\right|_{0+}J(K+tL)
  =\frac1m F_m(K)^{1/m-1}\int h_L\,dM_m(K). \tag{8}$$

Equality implies \(J(K+tL)=J(K)+tJ(L)\) for all \(t>0\): superadditivity gives the lower bound and concavity gives the tangent upper bound. If \(M_m(K)=M_m(L)\), then (6) and (8) give
\[
 F_m(L)^{1/m}\le F_m(K)^{1/m-1}F_m(L).
\]
For \(m>1\) this implies \(F_m(L)\ge F_m(K)\). Interchanging the bodies gives equality. Then equality in (8) forces \(K,L\) homothetic; their equal \(F_m\) forces the scale equal to one. This proves global uniqueness up to translation.

### 3.2. Compact inverse and closed range for \(m>1\)

Suppose \(\mu_j=M_m(K_j)\) converges weakly to a finite positive measure \(\mu\) whose support spans \(\mathbb R^n\). Its mass is positive. By John's ellipsoid theorem, each \(K_j\) may be written after translation as \(A_jL_j\), where \(A_j\) is positive definite symmetric, \(B\subset L_j\subset nB\). Choose a subsequence on which \(L_j\to L\) by Blaschke selection; then \(B\subset L\subset nB\), and \(\nu_j=M_m(L_j)\to\nu_0=M_m(L)\) by (3). The support of \(\nu_0\) spans by Section 2.1.

Let \(r_j\) be the smallest eigenvalue of \(A_j\), \(B_j=r_j A_j^{-T}\), and \(c_j=(\det A_j)^{m/n}/r_j\). Then \(B_j\) is symmetric positive definite with operator norm one. After a subsequence \(B_j\to B_0\), a nonzero symmetric positive semidefinite matrix of norm one. Define
\[
 T_B\varphi(u)=
  \begin{cases}|Bu|\varphi(Bu/|Bu|),&Bu\ne0,\\0,&Bu=0.\end{cases}
\]
For any continuous \(\varphi\) on the sphere, \(T_{B_j}\varphi\to T_{B_0}\varphi\) uniformly, because the positively homogeneous extension \(x\mapsto |x|\varphi(x/|x|)\), zero at 0, is uniformly continuous on the closed unit ball. Equation (5) now says
\[
  \int\varphi\,d\mu_j=c_j\int T_{B_j}\varphi\,d\nu_j .
\]
With \(\varphi=1\) the right integral converges to \(\int|B_0u|d\nu_0>0\), since \(B_0\ne0\) and the support of \(\nu_0\) spans. Since \(\mu\) has positive mass, \(c_j\) converges to a positive finite number \(c_0\). Thus
\[
  \int\varphi\,d\mu=c_0\int T_{B_0}\varphi\,d\nu_0 .
\]
If \(B_0\) were singular, the right hand measure would be supported in the proper subspace \(\operatorname{im}B_0\), contradiction. Consequently \(B_0\) is positive definite, so \(B_j^{-1}\) stays bounded. Since \(A_j=r_j B_j^{-1}\), the identity \(c_j=r_j^{m-1}(\det B_j)^{-m/n}\) and \(m>1\) show that \(r_j\) is bounded above and below away from zero and actually converges on this subsequence. Therefore \(A_j\to A\) positive definite, and translated \(K_j\to AL\) along it. Weak continuity of the map gives \(\mu=M_m(AL)\).

This proves its range is relatively closed among positive measures whose support spans. Moreover normalize bodies by their Steiner points (a continuous, translation-covariant point). The subsequence argument above ensures every subsequence has a further convergent subsequence of the normalized bodies, and the uniqueness in 3.1 makes every such limit equal if \(\mu=M_m(K)\). Standard sequential compactness then gives convergence of the entire normalized sequence to the normalized \(K\). Thus the inverse is continuous on its range.

### 3.3. Smooth nonexistence examples

Let \(\mu_0\) put equal unit mass at the \(2n\) points \(\pm e_i\). It has zero moment and spans but cannot be \(M_m(K)\) because it has atoms. Let \(\mu_j\) be its convolution with spherical heat kernels at times \(1/j\). These finite measures have smooth strictly positive even densities and zero moment, and converge weakly to \(\mu_0\). They remain nondegenerate. If infinitely many were realizable, relative closedness would imply that \(\mu_0\) is realizable, contradiction. Hence for all sufficiently large \(j\) these smooth strictly positive even densities have no solution. This is an existence-of-counterexamples theorem, not an explicit numerical threshold on \(j\). Notice the contrast with ordinary surface area measure in dimension \(n\).

## 4. Exact rank-one Minkowski problem

For \(E=\mathbb Ru\), its projection length is the positive even width \(w_K(u)=h_K(u)+h_K(-u)=h_{K-K}(u)\). Formula (1) gives
\[
 Z_K=\int_{S^{n-1}}w_K(u)^{-n}\,d\sigma(u),\qquad F_1(K)=\tfrac12\omega_n Z_K^{-1/n}.
\]
The two interval endpoints in (3) yield the continuous everywhere positive even density
$$f_K(u)=\omega_n Z_K^{-(n+1)/n} w_K(u)^{-n-1}.\tag{9}$$

Thus every realizable measure has a continuous positive even density \(f\) satisfying both
$$\int f^{n/(n+1)}d\sigma=\omega_n^{n/(n+1)},\qquad
         f^{-1/(n+1)}\ \text{is the support function of an origin-symmetric convex body}.\tag{10}$$
The normalization follows immediately from (9), and the body in (10) is a positive dilation of \(K-K\). Conversely if \(f\) satisfies (10), let \(C\) be the symmetric body with support \(f^{-1/(n+1)}\). It contains the origin in its interior, since that support is continuous and strictly positive, and is full dimensional. Choose \(K=C/2\), so \(K-K=C\). Equations (9)–(10) give precisely \(f_K=f\). All solutions are exactly the convex bodies with \(K-K\) a positive dilation of \(C\): (9) recovers the width up to scale, and its factor is invariant under scaling of width. This also explains why uniqueness up to translation cannot hold for \(m=1\). In particular there is a scale degree zero and the data normalization is necessary.

## 5. Local smooth Minkowski inversion near the ball for \(2\le m<n\)

We give full details of the derivative and its invertibility. Use the usual support-function chart: for \(h\in C^{k+2,\alpha}(S^{n-1})\) near 1, the symmetric curvature matrix
\[
 {\cal A}_h(u)=\nabla_S^2h(u)+h(u)I\quad\text{ on }u^\perp
\]
is positive definite. The positively homogeneous extension of \(h\) is convex (its Hessian off the origin is the positive tangential matrix divided by the radius, with radial null direction; on a line through the origin the one-sided slopes are ordered by \(h(u)+h(-u)>0\)). It is the support of a full-dimensional \(C^{2}\)-regular body in the support-function sense. For \(E\ni u\), the curvature matrix of the restricted support function on \(E\cap S^{n-1}\) is the restriction of \({\cal A}_h(u)\) to \(W=E\cap u^\perp\), because this is a totally geodesic great subsphere. Thus the projected surface measure density relative to probability \(\sigma_E\) is
\[
   m\omega_m\det({\cal A}_h(u)|_{W}).
\]
Let \(\nu_u\) denote Haar probability on all \(E\ni u\), equivalently on \(G(u^\perp,m-1)\). Haar flag disintegration says
\[
 \int_G\int_{S\cap E}g(E,u)d\sigma_E(u)d\nu(E)
  =\int_S\int_{E\ni u}g(E,u)d\nu_u(E)d\sigma(u);
\]
both are the unique rotation-invariant probability on this compact transitive flag space. Consequently (3) yields the density operator

$$\mathcal M(h)(u)=m\omega_n Z_h^{-(n+1)/n}
  \int_{E\ni u}v_h(E)^{-n-1}\det({\cal A}_h(u)|_{E\cap u^\perp})\,d\nu_u(E).\tag{11}$$

Here the projected volume may also be written explicitly by the ordinary support/surface formula:
\[
 v_h(E)=\omega_m\int_{S\cap E}h(u)\det({\cal A}_h(u)|_{E\cap u^\perp})\,d\sigma_E(u).
\]
In particular \(\mathcal M(1)=m\omega_n\).

The operator \(\mathcal M\) is real analytic from a neighborhood of 1 in \(C^{k+2,\alpha}\) to \(C^{k,\alpha}\). To check this in Banach norms, cover the sphere and Grassmannian by finitely many smooth local orthogonal trivializations of the moving subspaces. The pullback of a \(C^{k,\alpha}\) function under a fixed smooth map on these compact charts is bounded in \(C^{k,\alpha}\), as is multiplication, and integration of a fixed compact fiber with its fixed probability measure is bounded into \(C^{k,\alpha}\) on the base. The curvature restriction determinant is a polynomial in the order-two derivatives of \(h\) with smooth coefficients; the displayed volume formula is likewise polynomial followed by fixed-fiber integration. The maps \(w\mapsto w^{-n-1}\) and \(w\mapsto w^{-n}\) on functions uniformly near the constant positive value \(\omega_m\) are analytic by their convergent Banach algebra power series on a sufficiently small neighborhood. Finally \(Z_h>0\) is scalar and analytic and the same holds for its negative power. This establishes (11)'s asserted analytic mapping property, including the case \(k=0\).

### 5.1. Exact linearized operator

Let \(R_m f(E)=\int_{S\cap E}f\,d\sigma_E\), with \(R_m^*\) its adjoint in the probability measures. Let \(\overline f=\int_S f\,d\sigma\), and let \(\Delta_S\) be the nonpositive Laplace–Beltrami operator. For smooth support increments \(f,g\), the first and mixed second volume derivatives at the unit ball in \(E\) are
\[
  v'_f(E)=m\omega_m R_m f(E),\quad
  v''_{f,g}(E)=m\omega_m\int_{S\cap E}
  \big((m-1)fg-\langle\nabla_E f,\nabla_E g\rangle\big)\,d\sigma_E .
\]
Indeed the first variation of volume pairs the support increment with the surface measure; differentiating its determinant at the identity gives \(\Delta_E g+(m-1)g\), and integration by parts gives the expression.

Differentiating (1) twice at the ball and substituting these formulas gives
$$\begin{aligned}
\frac{D^2 F_m(1)[f,g]}{m\omega_n}
={}&(m-1)\int fg\,d\sigma-\frac{m-1}{n-1}\int\langle\nabla f,\nabla g\rangle\,d\sigma\\
&-(n+1)m\int_G R_m f\,R_m g\,d\nu+(n+1)m\,\overline f\,\overline g .
\end{aligned}\tag{12}$$
For clarity, the two inverse-power contributions before substitution are the terms
\[
 -(n+1)\frac{\omega_n}{\omega_m}Z^{-(n+1)/n}
 \int v^{-n-2}v'_f v'_g,\qquad
 (n+1)\frac{\omega_n}{\omega_m}Z^{-(2n+1)/n}
 \left(\int v^{-n-1}v'_f\right)\left(\int v^{-n-1}v'_g\right) .
\]
The remaining one is \((\omega_n/\omega_m)Z^{-(n+1)/n}\int v^{-n-1}v''_{f,g}\). At \(v=\omega_m\), \(Z=\omega_m^{-n}\) these give the coefficients in (12). The gradient average in (12) follows by the flag formula: for fixed \(u\), the average of the orthogonal projection onto the random \((m-1)\)-plane in \(u^\perp\) is \((m-1)/(n-1)\) times its identity by orthogonal invariance and trace.

By (2) extended to signed small smooth support variations in this open support-function chart, (12) identifies the density derivative as

$$\frac{D\mathcal M(1)}{m\omega_n}
 =(m-1)I+\frac{m-1}{n-1}\Delta_S-(n+1)mR_m^*R_m+(n+1)mP_0,\tag{13}$$

where \(P_0f=\overline f\). The identity is valid for all \(C^{k+2,\alpha}\) supports: the determinant-derived formula likewise yields it pointwise, by averaging the restricted Hessian at each \(u\) and the volume derivative just computed. Thus no appeal to density of smooth functions in the same Hölder norm is necessary.

### 5.2. Invertibility modulo translations

Use the closed Banach subspaces
\[
 X=\{f\in C^{k+2,\alpha}:\int u f(u)d\sigma=0\},\qquad
 Y=\{f\in C^{k,\alpha}:\int u f(u)d\sigma=0\}.
\]
The condition means removal of spherical harmonics of degree one, i.e. the linear support increments associated to translations. Equation (11), by zero first moment from Section 2, takes \(1+X\) into \(Y\). First harmonics are annihilated by (13), since \(\Delta_Sf=-(n-1)f\), \(R_m f=0\) by oddness, and \(P_0f=0\).

The differential operator \(L_0=(m-1)(I+\Delta_S/(n-1)):X\to Y\) is an isomorphism by standard elliptic Fredholm and Schauder theory for the Laplacian on the compact sphere; its only unrestricted kernel and cokernel are the degree-one harmonics. The remaining terms in (13) are compact maps \(X\to Y\): the inclusion \(C^{k+2,\alpha}\hookrightarrow C^{k,\alpha}\) is compact, and \(R_m^*R_m\) is bounded on \(C^{k,\alpha}\) by the same fixed-fiber local rotation argument used above (the adjoint is the flag average). It maps into \(Y\) because \(R_m\) annihilates all first harmonics. Thus (13) has Fredholm index zero on \(X\to Y\).

Its kernel there is zero. On constants, \(R_m^*R_m=P_0=I\), giving eigenvalue \(m-1>0\). For any \(f\) orthogonal to constants and first harmonics, the spherical spectral gap gives
\[
 \int|\nabla f|^2d\sigma\ge 2n\int f^2d\sigma.
\]
Hence its quadratic form under (13) is at most
\[
 (m-1)\left(1-\frac{2n}{n-1}\right)\int f^2d\sigma<0\quad(f\ne0).
\]
The remaining term \(-(n+1)m\|R_mf\|_2^2\) is also nonpositive. Constants are invariant under (13) and it is selfadjoint for the probability \(L^2\) pairing, so the decomposition into constants and their orthogonal complement is preserved. This proves injectivity, hence bounded invertibility by Fredholm index zero and the open mapping theorem.

The analytic Banach inverse function theorem applied to (11) now gives the asserted local inverse around 1 on \(1+X\) onto an open neighborhood of the constant \(m\omega_n\) in \(Y\). Supports are strictly positive and have positive curvature matrix by taking the initial neighborhood sufficiently small. Global uniqueness from Section 3 ensures that no other body, even a nonsmooth one away from this chart, realizes these data except translates. Affine covariance (5) is an invertible smooth angular map and positive smooth weight, acting boundedly on the same Hölder spaces and preserving zero first moment, so it transfers the local theorem from the ball to every ellipsoid.

## 5.3. Local analytic inverse at every positive-curvature support

Theorem D actually extends from balls and ellipsoids to every positive-curvature support \(h\in C^{k+2,\alpha}(S^{n-1})\), with \(k\ge0\), \(0<\alpha<1\), and \({\cal A}_h=\nabla_S^2h+hI\) everywhere positive definite. Fix such a support, translating it if necessary so its Steiner point is zero. Since the Steiner point of a full-dimensional convex body lies in its interior, \(h\) is then strictly positive. Equivalently one can initially translate to contain the origin, carry out the argument in an arbitrary translation slice, and normalize afterwards. The density map (11) remains real analytic on its open positive-curvature neighborhood by the same Banach algebra argument: each strictly positive volume function has bounded inverse in \(C^{k,\alpha}\), and a small perturbation is handled by its local power series.

### Strict Hessian of the homogeneous functional

Set \(J=F_m^{1/m}\), \(p=-nm\), and \(a(E,t)=|P_EK_{h+tf}|^{1/m}\), for any signed increment \(f\in C^{k+2,\alpha}\). Small \(|t|\) keeps positive curvature and a full-dimensional support. Then \(J(h+tf)=c(\int a(E,t)^p d\nu)^{1/p}\), with \(c=(\omega_n/\omega_m)^{1/m}\). At \(t=0\), write \(s=a'/a\) and let \(\pi\) be the probability on \(G\) having density \(a^p/\int a^p\) relative to \(\nu\). Two derivatives, all justified by the uniform positive volume bounds and (11)'s Banach differentiability, give
$\frac{D^2J(h)[f,f]}{J(h)}=\int_G\frac{a''}{a}\,d\pi+(p-1)\operatorname{Var}_{\pi}(s).\tag{14}$
For verification, the first logarithmic derivative is \(\mathbb E_\pi s\); its derivative is \(\mathbb E_\pi(a''/a-s^2)+p\operatorname{Var}_\pi(s)\). Adding the square of the first logarithmic derivative gives (14).

For each \(E\), let \(C=P_EK_h\), \(f_E=f|_{S\cap E}\), and let \(V\) denote mixed volume in \(E\), extended linearly to differences of support functions. Ordinary mixed-volume derivatives give
\[
 v'=mV(f_E,C[m-1]),\qquad v''=m(m-1)V(f_E,f_E,C[m-2]).
\]
Thus directly differentiating \(a=v^{1/m}\),
$a''=(m-1)v^{1/m-2}
       \left(vV(f_E,f_E,C[m-2])-V(f_E,C[m-1])^2\right)\le0 .\tag{15}$
The inequality is Minkowski's quadratic inequality for signed support directions: add a sufficiently large multiple \(A h_C\) to \(f_E\), obtaining the support of a full-dimensional body (positive curvature and width). The discriminant expression in parentheses is unchanged by this addition, so the ordinary inequality applies. Equality holds exactly when \(f_E=\lambda_Eh_C+\ell_E\), with \(\ell_E\) linear on \(E\). Indeed \(C\) has positive curvature matrix, so its boundary is smooth and every normal direction is \(1\)-extreme. In dimension \(m\ge3\) the equality case of Minkowski's quadratic inequality for repeated \(C\) then forces the added body and \(C\) to be homothetic. This is classical Hilbert/Schneider and also follows directly from Shenfeld–van Handel, *The extremals of Minkowski's quadratic inequality*, Theorem 2.2 and §2.2, actual full primary https://web.math.princeton.edu/~rvan/yairm210408.pdf pp.6–8, where all normals of smooth \(C\) are explicitly \(1\)-extreme. For \(m=2\) it is the ordinary mixed-area inequality with equality only for homothetic plane bodies. Conversely scaling plus a linear increment gives equality by translation invariance and one-homogeneity of \(a\).

Since \(p-1<0\), equality in (14) requires equality in (15) on \(\pi\)-almost all \(E\) and \(s\) constant \(\pi\)-a.e. Continuity in \(E\) and full Haar support extend both facts to every \(E\). For \(f_E=\lambda_Eh_C+\ell_E\), the homogeneity and translation invariance of \(a\) give \(a'=\lambda_Ea\), so \(\lambda_E=s\) is a common constant \(\lambda\). Thus \(f-\lambda h\), viewed as a positively homogeneous function, is linear on each \(m\)-plane. Any two vectors lie in such a plane; the function is therefore globally linear. We have proved the precise Hessian null condition
$D^2J(h)[f,f]=0\quad\Longleftrightarrow\quad f=\lambda h+\ell,\quad \ell\text{ linear}.\tag{16}$

### Elliptic Fredholm property for the density derivative

Differentiate (11) at the fixed \(h\). Its local differential part is
$T_h f(u)=m\omega_n Z_h^{-(n+1)/n}
   \int_{E\ni u}v_h(E)^{-n-1}
     \operatorname{tr}\!\left[\operatorname{cof}({\cal A}_h|_W)\,{\cal A}_f|_W\right]d\nu_u(E),\quad W=E\cap u^\perp.\tag{17}$
The cofactor of the positive \((m-1)\)-matrix is uniformly positive definite, with uniform spectral lower bound because all restrictions have eigenvalues between two positive constants (when \(m=2\), cofactor of the \(1\times1\) matrix is 1). The principal quadratic form in the covector \(\eta\in u^\perp\) of (17) is thus bounded below by \(c\int_{E\ni u}|P_W\eta|^2d\nu_u=c(m-1)|\eta|^2/(n-1)\), with \(c>0\) uniform. Coefficients are in \(C^{k,\alpha}\) by compact flag integration. Consequently (17) is a uniformly elliptic second-order differential operator from \(C^{k+2,\alpha}(S)\) to \(C^{k,\alpha}(S)\) and has Fredholm index zero: use the standard compact-manifold Schauder/Fredholm theorem, and the straight homotopy of principal coefficients and lower-order terms to \(\Delta_S-1\), remaining uniformly elliptic along the homotopy.

The other derivative terms in (11) arise from the variations of \(v_h(E)^{-n-1}\) and scalar \(Z_h^{-(n+1)/n}\). The projected-volume first derivative is
\[
 Dv_h(E)[f]=m\omega_m\int_{S\cap E}
           f(u)\det({\cal A}_h(u)|_{E\cap u^\perp})d\sigma_E(u).
\]
This is bounded as a map of \(f\) in \(C^{k,\alpha}(S)\) to \(C^{k,\alpha}(G)\), by fixed compact-fiber averaging and smooth local rotations; it contains no derivative of \(f\). All fixed weights in these other derivative terms are \(C^{k,\alpha}\), so these terms also map \(C^{k,\alpha}(S)\) boundedly to itself. Composing with the compact inclusion from \(C^{k+2,\alpha}\) makes them compact perturbations of (17). Hence \(D\mathcal M(h)\) is Fredholm of index zero on the full Hölder spaces.

### Exact kernel and inverse function theorem

The derivative of the density represents the Hessian of \(F_m\):
\[
  D^2F_m(h)[f,g]=\int_S g\,D\mathcal M(h)[f]\,d\sigma .
\]
This holds for signed variations because the chart is open; (2) first holds for support directions, extends by linearity to differences of supports, and (11) shows differentiability.

If \(D\mathcal M(h)[f]=0\), then testing with \(g=h\) and using the degree-\(m\) homogeneous identity gives
\[
 0=D^2F_m(h)[f,h]=(m-1)DF_m(h)[f].
\]
The last equality is Euler's identity differentiated in direction \(f\). Therefore \(DJ(h)[f]=0\), and by differentiating \(F_m=J^m\) twice and testing with \(g=f\),
\[
 0=D^2F_m(h)[f,f]=mJ(h)^{m-1}D^2J(h)[f,f].
\]
By (16), \(f=\lambda h+\ell\), and \(DJ(h)[f]=\lambda J(h)\) by translation invariance and homogeneity. Hence \(\lambda=0\), i.e. \(f\) is linear. Conversely linear increments are in the kernel by translation invariance. Thus the full kernel is exactly the \(n\)-dimensional space of degree-one harmonics. Since the Fredholm index is zero, the range has codimension \(n\); it lies in \(Y\) by the first moment identity, so it equals \(Y\). Restricting the domain to \(X\) removes exactly the kernel and gives a bounded isomorphism \(X\to Y\).

The analytic Banach inverse theorem now gives, at this arbitrary fixed positive-curvature support, a locally unique positive-curvature \(C^{k+2,\alpha}\) solution for every \(C^{k,\alpha}\) density sufficiently close to \(\mathcal M(h)\) with zero first moment. Global uniqueness up to translation still follows from Section 3. In particular the smooth positive-curvature image is open in the zero-moment Hölder space of densities, but the image of all convex bodies remains a proper relatively closed subset of the nondegenerate weak measure space by Section 3. No global existence from this local result is implied.


### 5.4. A regularity obstruction at smooth everywhere positive data

The non-surjectivity in Section 3.3 and the local inverses above imply a stronger qualitative fact: there exist smooth strictly positive even densities which are realizable, but whose unique body up to translation cannot have a positive-definite \(C^{2,\alpha}\) curvature support for any \(\alpha>0\).

Indeed let \(\mu_0\) put unit mass at each \(\pm e_i\) and let \(\mu_t\) be its spherical heat evolution for \(t>0\). For \(t\downarrow0\) it converges weakly to \(\mu_0\). For \(t\to\infty\) it converges in every \(C^k\) norm to constant density \(2n\). Multiply each \(\mu_t\), including the limit at zero, by the constant \(m\omega_n/(2n)\), so its large-time limit is \(\mathcal M(1)=m\omega_n\) times \(\sigma\). Heat densities are smooth, strictly positive, and even, and depend continuously on \(t>0\) in every \(C^{k,\alpha}\). The small-time data are not realizable by Section 3.3 (the proof there applies to every sequence \(t_j\downarrow0\)); all sufficiently large times are realizable by Section 5.2. By the relative closed range theorem, the set of realizable times is closed in \((0,\infty)\); its infimum \(t_*>0\) is thus attained. If its unique body had positive-definite curvature support of \(C^{2,\alpha}\) regularity for any \(\alpha>0\), the local inverse at that body from Section 5.3 with \(k=0\) and a smaller exponent in \((0,1)\) would realize the data for times just below \(t_*\). Contradiction. This proves the qualitative regularity obstruction without asserting that the boundary of that body is nonsmooth: the obstruction may instead be loss of positive curvature support.

## References and scope receipts

- X. Cai, G. Leng, Y. Wu, D. Xi, *Affine dual Minkowski problems*, Advances in Mathematics 467 (2025), 110184, DOI 10.1016/j.aim.2025.110184. Actual publisher Introduction and Open Problem 1 directly inspected, explicitly says the authors did not establish the projection first-variation measure; their Theorem A concerns the dual section functional. https://www.sciencedirect.com/science/article/pii/S0001870825000829
- Lutwak, affine quermassintegrals; Grinberg, equiaffine invariance. Classical affine Brunn–Minkowski and mixed-volume results credited.
- Chang-Jian Zhao, *Orlicz multiple affine quermassintegrals*, Journal of Applied Analysis and Computation 11 (2021), 632–655, DOI 10.11948/20190154, actual primary Lemma 3.6 equation (3.8) and its proof equations (3.9), (3.10), and projected mixed ordinary area representation (3.1); https://www.jaac-online.com/data/article/jaac/preview/pdf/jaac-11-2-632.pdf. Specializing the Orlicz function to the identity and repeating the input \(K\), its one-mixed-slot derivative yields the scalar first variation in (2) after multiplying by \(m\) (all equal mixed slots varied). This is the prior scalar derivative calculation. Here the explicit Borel measure, its affine geometry and inverse theory are the focus. Also see prior mixed affine work of Zhao–Cheung, https://emis.de/ft/28931.
- Y. Shenfeld and R. van Handel, *The extremals of Minkowski’s quadratic inequality*, actual Theorem 2.2 and §2.2 pp.6–8, https://web.math.princeton.edu/~rvan/yairm210408.pdf. Used for the classical smooth repeated-body equality consequence in §5.3, not claimed anew.
- Xi–Zhao, fractional affine area measures and endpoint affine projection area measures, Oberwolfach Report 2024/58, printed contribution pp.44–45, https://publications.mfo.de/bitstream/handle/mfo/4274/OWR_2024_58.pdf?isAllowed=y&sequence=1. Hyperplane case related derivative credited.
- Later dual-section existence work, arXiv:2609.20003, and centro-sectional Minkowski problems, distinguished by sections rather than projections.

No full global solvability characterization for \(2\le m<n\) is asserted. In fact Section 3.3 shows why the classical surface-area centroid/support criterion alone cannot suffice here. 

## Independent review and prior-screen receipt (1 January 2027, 22:02 UTC)

- The base 26,996-byte proof and integrated proof 37,605 bytes independently passed cold mathematical reconstruction by the prior, combinatorial and discovery reviewers. They checked the first variation and Kubota constants, Haar incidence dimensional obstruction, polytope face ranks, John's affine normalization and nondegenerate mass limit, global uniqueness, rank-one exact formula, ball Hessian and full arbitrary-base weighted Hessian/nullity, elliptic Fredholm index zero, moment constraints, and earliest heat-time smooth-data regularity obstruction. The smooth repeated-body equality input was directly verified in its primary source.
- Live source screen of WRS 14,045 and AIRR 5,288 records found no matching spherical affine projection-measure inverse theorem. The current targeted search found the exact 2025 Open Problem 1, the 2021 Zhao scalar-variation antecedent, the hyperplane projection derivative in Xi–Zhao, and nearby section-functional Minkowski problems; all are credited. Earlier mixed-affine first variation is not claimed as novel. The associated uniqueness/local existence/closed range/nonexistence theorem is distinct in the inspected scope. No claim of peer review or exhaustive priority.


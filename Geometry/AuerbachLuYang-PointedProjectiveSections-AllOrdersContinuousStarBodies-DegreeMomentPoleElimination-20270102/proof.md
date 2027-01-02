# Pointed projective equivalence of central sections characterizes ellipsoids in every order

## Abstract

Let \(K\) be a continuous star body about an interior point \(o\) of \(\mathbb R^N\), and let \(2\le k<N\). Suppose every two \(k\)-dimensional sections through \(o\) are equivalent by a real projectivity taking \(o\) to \(o\). We prove that \(K\) is an ellipsoid, not necessarily centered at \(o\). No convexity, smoothness, or symmetry is assumed. For the even part of the reciprocal radial function, pointed projectivities act linearly; on its odd part they act by adding a linear function. After a covariance normalization this gives a compact principal bundle of exact pointed projectivities. For even \(k\) its tangent clutching forces transitivity. For odd \(k\), a finite-degree pullback of the bundle gives an exact family of projectivities; a boundary-support argument first forces convexity. The degree-polynomial mechanism of Lu and Yang then reduces the even part to the Euclidean norm; we give the argument directly for our exact bundle. A new signed degree-moment identity makes the odd part rational, and an all-moments pole-elimination argument forces it to be linear. We also prove the corresponding result for convex bodies directly. The hypothesis is *pointed* projective equivalence; the unrestricted unpointed odd-order question is not asserted here.

## 1. Statement and antecedents

A **star body about the origin** \(K\) in an \(N\)-dimensional real vector space is determined by a continuous strictly positive radial function \(\rho_K\) on the Euclidean unit sphere:
\[
 K=\{r u: u\in S^{N-1},\ 0\le r\le \rho_K(u)\}.
\]
It is compact, contains a neighborhood of zero, and is the closure of its interior. For a real projective map \(T\) between two affine spaces of the same dimension, "takes a star body onto another" means that the whole body is in its finite chart of definition and its image is precisely the other body. In particular, no denominator vanishes on that body.

**Theorem 1.** Let \(N\ge3\), let \(2\le k<N\), and let \(K\subset\mathbb R^N\) be a star body about \(o\). Suppose that for every two \(k\)-dimensional affine subspaces \(E,F\) through \(o\), there is a real projectivity \(T:E\to F\) taking \(K\cap E\) onto \(K\cap F\) and satisfying \(T(o)=o\). Then \(K\) is an ellipsoid. Conversely, every ellipsoid has this property about every interior point \(o\).

The converse includes noncentral \(o\). We prove it explicitly below.

The historical antecedents are Auerbach's Scottish Book Problem 84 (1935), about projectively equivalent plane sections of a convex body through one interior point, and Banach's 1932 isometric section question (linear equivalence of centrally symmetric sections). Our earlier manuscript [A] treats unpointed projective plane sections, and its even-order companion treats unpointed projective equivalence in every even dimension. The present new odd-order mechanism uses the stronger pointed hypothesis and does not claim the unpointed odd-order theorem. The star-body class also extends the convex-body hypothesis of those manuscripts.

The actual latest revision of Lu and Yang, arXiv:2608.13536v3, December 23, 2026, Theorems 1.1–1.3, proves the real Banach theorem for all orders, using Gromov's result for even orders and their own degree proof for odd orders. Section 3.3 (Theorem 3.1) gives the finite-degree globalization of the exact linear section bundle; Section 4 uses signed Jacobians and polynomial identities for a norm. We reproduce their short degree-polynomial argument for the even gauge using the exact pointed projective bundle constructed here, and extend their degree-moment mechanism to the odd part modulo linear functions. Thus the proof below does not require the reported Banach theorem itself as an imported assumption. The classical compact Lie group homotopy and degree results used by Lu and Yang remain standard inputs. No unpointed projective conjecture is invoked.

An unsigned September 2026 draft hosted on Richard Gardner's research page [G] gives a proposed solution to Gardner's Geometric Tomography Problem 7.4 for *affinely* equivalent central sections of star bodies, using the finite-degree pullback and an affine convexification lemma. It is explicitly acknowledged here; our convexification argument is the projective pointed adaptation. We do not claim the affine star-body problem as a first result.

Translate \(o\) to zero from now on. Define the gauge (reciprocal radial function)
\[
 p(x)=
 \begin{cases}|x|/\rho_K(x/|x|),&x\ne0,\\0,&x=0.\end{cases}
\]
It is continuous, positively one-homogeneous, strictly positive off zero, and \(K=\{x:p(x)\le1\}\). It need not be convex. For a linear subspace \(F\), the gauge of \(K\cap F\) is precisely \(p|_F\). Write
\[
 q(x)=\tfrac12[p(x)+p(-x)],\qquad
 f(x)=\tfrac12[p(x)-p(-x)].
 \tag{1}
\]
Thus \(q\) is even, \(f\) is odd and both are continuous and one-homogeneous. The function \(q>0\) off zero. The term \(q\) here is a function, not the degree of a covering.

## 2. Pointed projectivities and the compact exact-equivalence group

Let \(S,T\) be two star bodies about zero in spaces \(E,F\) of equal dimension. Every projectivity taking zero to zero has a unique representation
\[
       \mathcal T(y)=\frac{A y}{1+b(y)},\qquad A:E\to F
       \text{ invertible},\quad b\in E^*.
 \tag{2}
\]
Indeed, in homogeneous coordinates a matrix with invertible projectivity and fixed zero has a zero translation column above its nonzero bottom scalar, which we normalize to 1. If \(\mathcal T\) is defined on all of \(S\), the denominator is positive on \(S\), since it is continuous, nonzero and equal to one at zero. Applying it to the boundary point \(y/p_S(y)\), and using homogeneity of the gauge of \(T\), gives the exact identity
\[
            p_T(Ay)=p_S(y)+b(y)
            \quad(y\in E).
 \tag{3}
\]
Conversely, if an invertible \(A\) and a linear \(b\) satisfy (3), the denominator in (2) is positive on \(S\). In fact on each boundary point \(y\) of \(S\) it equals \(p_T(Ay)>0\) and on every radial segment it is linear in the radial parameter and equal to one at zero. The projectivity sends the endpoint of each such segment to the boundary of \(T\), and sends that full segment bijectively onto the corresponding segment along \(Ay\); invertibility of \(A\) then gives \(\mathcal T(S)=T\). Thus (3) is equivalent to exact pointed projective equivalence.

Taking even and odd parts of (3) yields
\[
       q_T(Ay)=q_S(y),\qquad f_T(Ay)=f_S(y)+b(y).
 \tag{4}
\]
The even part therefore defines a star body \(Q_S=\{q_S\le1\}\) carried linearly to \(Q_T=\{q_T\le1\}\). It is origin-symmetric, but not yet known convex.

### 2.1 Covariance and the odd residual

The covariance of \(Q_S\) with its uniform probability measure is
\[
       C_S=|Q_S|^{-1}\int_{Q_S}x x^t\,dx.
\]
It is positive definite since \(Q_S\) has interior. A linear equivalence \(A Q_S=Q_T\) gives \(C_T=A C_S A^t\) by a change of variables. Consequently covariance normalization \(Q_S^\flat=C_S^{-1/2}Q_S\) converts the first identity of (4) into an orthogonal equivalence.

More explicitly, define \(q_S^\flat(y)=q_S(C_S^{1/2}y)\), and likewise define \(f_S^\flat\). For a continuous odd one-homogeneous function \(g\) on a \(k\)-space let
\[
 \mathcal L g(y)=
      k\int_{S^{k-1}} g(v)\langle v,y\rangle\,d\sigma(v),
      \qquad \mathcal Rg=g-\mathcal Lg,
 \tag{5}
\]
where \(\sigma\) is spherical probability. Then \(\mathcal L\) is the orthogonal projection onto the linear functions, since \(k\int vv^t d\sigma=I\), and it commutes with orthogonal transformations. The normalized pair
\[
        (q_S^\flat,\ \mathcal R f_S^\flat)
\]
therefore characterizes the pointed projective equivalence class under the action of \(O(k)\). Precisely, if an orthogonal \(U\) transports the pairs, then the first identity of (4) holds with \(A=C_T^{1/2}U C_S^{-1/2}\); the difference of the two transported odd functions is linear by (5), and is the unique possible \(b\) in (4). Conversely any pointed projective equivalence yields such a \(U\).

Choose the model \(S\) covariance-normalized, so \(C_S=I\), by an initial linear change. Its exact pointed projective automorphism group is isomorphic, via the derivative \(A\) at zero, to the closed subgroup
\[
 G=\{U\in O(k):q_S^\flat(Uy)=q_S^\flat(y),\
             \mathcal Rf_S^\flat(Uy)=\mathcal Rf_S^\flat(y)
             \text{ for all }y\}.
 \tag{6}
\]
It is compact and is a Lie subgroup. Indeed \(b=f_S^\flat\circ U-f_S^\flat\) is uniquely determined by \(U\) and is linear; (2)–(4) give the automorphism. The derivative of a composition of maps fixing zero is the product of derivatives, so this is a group isomorphism, not just a bijection. The coefficient \(b\) is continuous in \(U\) by taking its values on a fixed basis. Note that we do not assert that the projective group acts linearly in the original star-body chart; its *derivatives* have the orthogonal representation (6).

### 2.2 Exact bundle and continuity

First take \(N=k+1\) and let \(E\) be a fixed model \(k\)-space. For \(u\in S^k\) write \(S_u=K\cap u^\perp\). The exact linear parts \(A:E\to u^\perp\) of the pointed projectivities from \(S\) to \(S_u\) form a fiber \(P_u\), a right \(G\)-torsor under \(A\mapsto AU\). Once \(A\) is specified, the coefficient \(b\) is uniquely determined from (4). We show that
\[
               P=\{(u,A):A\in P_u\}\ \longrightarrow S^k
 \tag{7}
\]
is a locally trivial principal \(G\)-bundle.

On a small neighborhood of any \(u_0\), choose a smooth orthogonal frame \(J_u:E\to u^\perp\). In these coordinates \(p_u(y)=p(J_u y)\), so the gauges and their even and odd parts vary continuously in the uniform norm on the unit sphere. Covariance varies continuously as well: for positive radial functions the polar-coordinate formulas for volume and second moment integrate \(\rho^k/k\) and \(\rho^{k+2}vv^t/(k+2)\), respectively, and the radial function of \(Q_{S_u}\) is \(1/q_u\). These functions have uniform positive upper and lower bounds on compact parameter sets. Taking the positive square root and inverse square root of a positive definite matrix is continuous. It follows that the normalized pairs are continuous in the product of the two spaces of continuous spherical functions. They all belong to the compact orthogonal orbit of the fixed pair of \(S\).

The orbit map \(O(k)/G\to O(k)\cdot(q_S^\flat,\mathcal Rf_S^\flat)\) is a continuous bijection from a compact space to a Hausdorff space, hence a homeomorphism. The quotient \(O(k)\to O(k)/G\) has smooth local sections, since \(G\) is a closed Lie subgroup. Thus the normalized-pair map has locally continuous lift \(U_u\in O(k)\). Undoing covariance and the frame gives a continuous \(A_u=J_u C_{S_u}^{1/2}U_u\) in \(P_u\) (with the covariance of the model normalized to \(I\)). Explicitly the coordinates \(C_{S_u}\) in this formula are taken in the chart \(J_u\). The linear coefficient \(b_u\) is continuous by (4). Every exact linear part in the fiber is uniquely \(A_u U\) for \(U\in G\). The inverse parameter \(U=A_u^+ A\), with \(A_u^+=(A_u^*A_u)^{-1}A_u^*\), is continuous. These are the required local product charts.

### 2.3 Lipschitz lifts when \(p\) is Lipschitz

We need a stronger version in the odd proof, *after* establishing convexity. Suppose \(p\) is Lipschitz on the unit sphere (equivalently Lipschitz on bounded sets by homogeneity). Then in the local chart \(J_u\) all above normalized-pair maps are locally Lipschitz in \(u\) for the uniform function norm: composition with \(J_u\), reciprocal uniformly positive radial functions, integrating bounded powers, positive definite matrix square roots on compact positive spectra, and projection (5) preserve this property.

We justify that the inverse orbit map on the fixed compact orbit can also be taken locally Lipschitz; we do not assume this follows just from compactness. Let \(v=(q_S^\flat,\mathcal R f_S^\flat)\) as a pair of continuous functions on \(S^{k-1}\). For any smooth test pair \(\psi=(\psi_1,\psi_2)\), the moment
\[
          M_\psi(Uv)=
          \sum_{i=1}^2\int v_i(U^{-1}\theta)\psi_i(\theta)\,d\sigma(\theta)
          =\sum_{i=1}^2\int v_i(\theta)\psi_i(U\theta)\,d\sigma(\theta)
\]
is smooth in \(U\in O(k)\). Its dependence on the functions \(Uv\) is bounded linear for the uniform norm. Let \(X\) be a skew-symmetric matrix. If every such moment derivative at \(I\) in direction \(X\) is zero, then every moment of \(\exp(tX)v\) is constant in \(t\): its derivative is the original derivative tested against the transported smooth functions \(\psi_i(\exp(tX)\theta)\), since the same one-parameter flow commutes with itself. Smooth tests separate continuous functions, hence \(\exp(tX)v=v\) for all \(t\). Conversely this equality forces every derivative zero. Thus the common kernel of moment derivatives is exactly the Lie algebra of \(G\).

Choose a linear complement \(W\) to that kernel, dimension \(d=\dim O(k)-\dim G\). There are \(d\) smooth test pairs with collectively invertible derivative on \(W\): the linear functionals of all tests span \(W^*\), by their common zero kernel. The selected moments give a smooth coordinate chart of the orbit near \(v\), by the inverse function theorem applied to \(X\mapsto(M_{\psi_j}(\exp(X)v))_{j=1}^d\) for \(X\in W\); \(\exp(W)\) is a local cross-section of the homogeneous quotient. The topology established above ensures these coordinates cover all orbit elements sufficiently close to \(v\). At another orbit point use its rotation to transport the chart. The inverse moment-coordinate map is smooth, thus locally Lipschitz, and the moments themselves are bounded linear functions of the pair. Consequently a Lipschitz family in the orbit has local Lipschitz lifts to \(O(k)\). Applying this to the normalized pair proves that (7) admits locally Lipschitz \(A_u\) when \(p\) is Lipschitz. This proof also covers a zero-dimensional quotient, for which the local lift is constant.

## 3. Two consequences of the exact bundle

The derivative \(A:E\to u^\perp=T_u S^k\) identifies the vector bundle associated to (7) by the standard orthogonal representation of \(G\) with the tangent bundle of \(S^k\). This statement is independent of the choice of local frame or covariance metric: on overlaps exact frames differ by right multiplication by \(G\), precisely the associated-bundle relation.

### 3.1 Even order

Suppose \(k\) is even. Trivialize (7) over the two closed hemispheres, which are disks, and denote the continuous transition function on the equator by \(h:S^{k-1}\to G\). (A locally trivial principal bundle over a contractible paracompact space is trivial.) Since the equator is connected for \(k\ge2\), its image lies in a single connected component of \(G\). A constant right change of one hemisphere's trivialization makes the transition lie in the identity component, though this is not needed in the following direct argument.

Fix a unit vector \(v\in E\). If \(Gv\) is a proper subset of the unit sphere \(S^{k-1}\) of \(E\), take a unit vector outside that compact orbit. The map \(w\mapsto h(w)v\) then misses a point of \(S^{k-1}\) and is nullhomotopic there (the punctured sphere is contractible). It therefore extends as a continuous unit-vector-valued map on one disk, and the constant section \(v\) on the other disk glues via \(h\) to a continuous nowhere zero section of the associated tangent bundle. This contradicts the hairy-ball theorem on the even-dimensional sphere \(S^k\). Thus \(G\) acts transitively on the unit sphere of \(E\).

Both functions in (6) are invariant under \(G\), so \(q_S^\flat(y)=c|y|\) with \(c>0\), and \(\mathcal R f_S^\flat\) is constant on the unit sphere. Since it is odd, it vanishes. We conclude that the model gauge, in its chosen linear coordinates, has the form
\[
                  p_S(y)=c|y|+\ell(y)
 \tag{8}
\]
for a linear functional \(\ell\). Positivity gives \(\|\ell\|<c\). In fact the residual in (5) is zero, which exactly says that \(f_S^\flat\) is linear. A gauge of form (8) defines an ellipsoid: (8) equals one on the boundary, and its inequality is equivalent to
\[
        c^2 |y|^2\le (1-\ell(y))^2.
 \tag{9}
\]
To see equivalence including the sign, set \(H=c^2 I-\ell\otimes\ell>0\). The quadratic region (9) is the ellipsoid \(y^t H y+2\ell(y)-1\le0\), connected and containing zero. It has no point where \(1-\ell(y)=0\), since (9) would force \(y=0\), which does not have that property. Hence \(1-\ell>0\) throughout it. The desired equivalence follows.

By (3), any model pointed projectivity yields a target gauge of the same form after an invertible linear map: its even part is a positive definite quadratic norm and its odd part is linear. Thus every \(k\)-section of \(K\) is an ellipsoid in the case \(N=k+1\). Section 5 below shows that this forces \(K\) itself to be an ellipsoid.

### 3.2 Odd order: finite-degree exact family

Suppose \(k\ge3\) is odd. The compact Lie group \(G\) has finite \(\pi_{k-1}(G)\), where the homotopy group is at the identity (only its identity component matters). Indeed a connected compact Lie group has finitely generated homotopy groups in positive degrees, and its rational homotopy in positive even degrees is zero; equivalently it has the familiar rational homotopy type of a product of odd spheres and circles. This is the classical Serre/Borel fact used explicitly in [LY, Lemma 2.2]. Since \(k-1\) is positive and even, the homotopy exact sequence of (7) gives
\[
 \pi_k(P)\longrightarrow \pi_k(S^k)\simeq\mathbb Z
       \stackrel{\partial}{\longrightarrow}\pi_{k-1}(G).
\]
A positive multiple of the identity generator lies in the kernel of \(\partial\), hence is the image of a class represented by a continuous map from \(S^k\) into \(P\). We obtain continuous maps
\[
    \phi:S^k\to S^k,\qquad
    w\mapsto A_w:E\to \phi(w)^\perp,\qquad
    \deg\phi=D>0,\quad A_w\in P_{\phi(w)}.
 \tag{10}
\]
The coefficients \(b_w\) determined by (3) are continuous. There is therefore a continuous exact projective family
\[
        T_w(y)=A_w y/(1+b_w(y)): S\to K\cap\phi(w)^\perp,
        \qquad T_w(0)=0.
 \tag{11}
\]

The resulting family can be made Lipschitz if \(p\) is Lipschitz. Here are details of this modification, also useful for keeping the proof independent of a regularity assumption on the original boundary. When the local exact frames are locally Lipschitz as in Section 2.3, embed \(P\) into \(S^k\times\operatorname{Hom}(E,\mathbb R^{k+1})\) as in (7). Let \(\mathcal U\) be a sufficiently small tubular neighborhood of the compact matrix group \(G\subset\operatorname{End}(E)\), on which the nearest-point projection \(R:\mathcal U\to G\) is smooth and unique. The Frobenius norm is invariant under left multiplication by orthogonal matrices, so \(\mathcal U\) can be chosen invariant under left \(G\), and \(R(gX)=gR(X)\). For \((u,A)\) with \(B^+ A\in\mathcal U\) for some \(B\in P_u\), put
\[
                     \Psi(u,A)=B R(B^+ A).
 \tag{12}
\]
If \(B'=Bg\), \(g\in G\), then \(B'^+=g^{-1}B^+\), and equivariance of \(R\) gives the same value in (12). Thus this is well-defined, with image in \(P_u\), and equals \(A\) when \(A\in P_u\). The domain is an open neighborhood of \(P\), using the locally continuous exact frames, and \(\Psi\) is locally Lipschitz there by selecting the local Lipschitz frame \(B_u\) in (12) and using smoothness of \(B^+\) and \(R\). Approximate the continuous map (10) into this open neighborhood uniformly by a smooth map \((\tilde\phi(w),C_w)\) into the same neighborhood. Smooth approximation of maps into a manifold on a compact domain and sufficiently close homotopy can be obtained in finitely many charts (or use standard Whitney approximation). In particular \(\deg\tilde\phi=\deg\phi\). Replace \(A_w\) by \(\Psi(\tilde\phi(w),C_w)\). This is a globally Lipschitz family on the compact sphere, by local Lipschitz continuity and a finite chart cover, and remains exact. This is the tubular retraction form of the globalization method in [LY, Lemma 3.4 and Theorem 3.1], now applied to the pointed projective exact bundle. We may also take \(\tilde\phi\) smooth. The function \(b_w\) is Lipschitz by evaluating the gauge difference (3) at the fixed model basis vectors, since all relevant gauge and frame expressions are Lipschitz.

## 4. Odd order: convexification, Euclidean even part and pole elimination

### 4.1 Convexification for a continuous star body

The initial continuous family (10)–(11) is sufficient. Fix any boundary point \(y\in\partial S\). Since the projectivity is an isomorphism onto the section, \(T_w(y)\in\partial K\cap\phi(w)^\perp\) and \(T_w(y)\ne0\). Indeed the relative boundary of a central section of a continuous star body is exactly its radial boundary. Hence the unit-vector map
\[
                   \gamma_y(w)=T_w(y)/|T_w(y)|\in S^k
\]
is continuous and perpendicular to \(\phi(w)\). The homotopy
\[
        H(w,t)=\cos(\pi t/2)\phi(w)+\sin(\pi t/2)\gamma_y(w),
        \qquad 0\le t\le1,
\]
has unit length by perpendicularity. It proves \(\deg\gamma_y=D>0\). A map of a sphere to itself of nonzero degree is onto, so by radial uniqueness the points \(T_w(y)\), as \(w\) varies, cover all of \(\partial K\).

Choose a unit linear functional \(a\) of the ambient Euclidean space and let \(h=\max_{x\in K}a(x)>0\), attained at some \(x_0\in\partial K\) (since a maximizer cannot be interior). The body \(K\) lies in \(a(x)\le h\), whether or not it is convex. For each \(y\in\partial S\), choose \(w\) so \(T_w(y)=x_0\). Since \(1+b_w>0\) on \(S\), pull this inequality back through \(T_w\):
\[
         a(A_w z)-h b_w(z)\le h\quad(z\in S),\qquad
         a(A_w y)-h b_w(y)=h.
 \tag{13}
\]
The linear functional on the left is nonzero since its value at \(y\) is \(h>0\). Thus every radial boundary point of \(S\) has a global supporting halfspace. This forces convexity without any smooth boundary assumption: if \(z\notin S\), write \(z=t y\) on its ray with \(y\in\partial S,\ t>1\). The halfspace (13) for \(y\) excludes \(z\); since it contains \(S\), it also contains its convex hull. Hence \(z\notin\operatorname{conv} S\), proving \(S=\operatorname{conv} S\). Each exact projectivity maps this convex \(S\) to a convex body, as its denominator is positive on \(S\): projectivities preserve each segment in such a chart, bijectively. Therefore all central hyperplane sections of \(K\) are convex. Any two points of \(K\) lie in some central hyperplane (their span has dimension at most two, while \(k\ge3\)), so \(K\) is convex as well.

This adaptation of [G, Lemma 3.1] uses only continuity and pointed projectivity. For an initially convex \(K\), this step is unnecessary.

### 4.2 The even gauge becomes Euclidean

The gauge \(p\) of the now-convex \(K\) is sublinear, with \(p(x)\le |x|/r\) for a fixed ball \(rB\subset K\). By subadditivity applied in both directions, it is Lipschitz: \(|p(x)-p(y)|\le |x-y|/r\). Thus \(q=(p+p\circ(-I))/2\) is an even sublinear positive homogeneous function, i.e. a norm. Its symmetric convex unit body \(Q=\{q\le1\}\) has all its central \(k\)-sections linearly equivalent by (4). For completeness, we prove that it is an ellipsoid directly from our exact bundle, by the degree argument in [LY, Section 4]. This avoids any need to import the reported full Banach theorem as an assumption.

Since \(p\) is now Lipschitz, choose the exact family (10) with \(A_w\) Lipschitz and \(\phi\) smooth, by Section 3.2, before making any further change of coordinates. Fix \(y\in E\setminus\{0\}\) and set \(s=q_S(y)>0\). On the unit ball of \(\mathbb R^{k+1}\) define
\[
      \mathscr F_y(tw)=t A_w y\quad(0\le t\le1,\ w\in S^k).
\]
This is Lipschitz: the radial extension of a bounded Lipschitz function on the sphere is Lipschitz on the ball, by comparing the two radii and then the directions at the smaller radius. The same argument applies to the entire matrix-valued radial extension \(\mathscr A(tw)=tA_w\). By the first identity in (4) and positive homogeneity, \(q(\mathscr F_y(tw))=ts\). Hence the ball maps into \(sQ\), with boundary map in \(\partial(sQ)\). Its direction on the unit sphere is perpendicular to \(\phi(w)\), so, by the same homotopy as in Section 4.1, has degree \(D>0\). It follows that the Brouwer degree of \(\mathscr F_y\) at zero is \(D\), and likewise throughout \(\operatorname{int}(sQ)\), since this interior is connected and no boundary point maps into it. Outside \(sQ\) the degree is zero.

The signed Lipschitz change-of-variables formula, for \(j=0,1\), gives
\[
 \int_{B^{k+1}}|\mathscr F_y(z)|^{2j}
                 \det D_z\mathscr F_y(z)\,dz
     = D\,s^{k+1+2j}\int_Q |x|^{2j}\,dx.
\]
Here the boundary of the convex body \(sQ\) has Lebesgue measure zero. On the left, \(\mathscr F_y(z)=\mathscr A(z)y\), and outside a common null set where the Lipschitz matrix map \(\mathscr A\) is not differentiable, every column of \(D_z\mathscr F_y\) is linear in \(y\). The left side is thus a homogeneous polynomial in \(y\) of degree \(k+1+2j\), its bounded measurable coefficients being integrable. The constants on the right other than \(s\) are strictly positive. Consequently \(U(y)=q_S(y)^{k+1}\) and \(V(y)=q_S(y)^{k+3}\) are real polynomials. Their identity \(V^{k+1}=U^{k+3}\) holds in the real polynomial ring and unique factorization implies \(U\mid V\). The quotient is a degree-two homogeneous polynomial, and away from zero equals \(q_S^2\); continuity gives equality at zero as well. It is positive definite. By the first identity of (4), every central \(k\)-section of \(Q\) has the same quadratic-norm property. The parallelogram identity holds on every pair of ambient vectors, because every pair lies in one such section. Polarization gives a global positive definite quadratic form \(q^2\), so \(Q\) is an origin-centered ellipsoid.

Applying one invertible linear transformation to the ambient space, and choosing Euclidean coordinates on the model section accordingly, we have
\[
                     q(x)=|x|\quad(x\in\mathbb R^{k+1}).
 \tag{14}
\]
When the model's covariance had earlier been normalized to \(I\), this final step may change its scalar Euclidean scale; we now simply take \(S\) as one of the actual sections in the ambient coordinates of (14), with its inherited Euclidean metric. All even-body covariances of these sections are then the same scalar matrices. Thus \(G\) is again an orthogonal group as in (6), and by the first identity of (4) every exact \(A:E\to u^\perp\) is an isometric linear embedding. The preceding bundle proof applies with this new choice of coordinates. Since the gauge is Lipschitz, we take the family (10) Lipschitz with smooth \(\phi\) using Section 3.2.

Write \(f=f_K\) for the odd part of the ambient gauge. On the model \(E\) let \(F=f|_E\). The second identity in (4) becomes
\[
                   f(A_w y)= F(y)+b_w(y)\quad(y\in E),
 \tag{15}
\]
where \(A_w^*A_w=I_E\), so \(|A_w y|=|y|\). This preservation of the Euclidean norm is critical: no denominator appears when varying the unit direction.

### 4.3 Signed degree moments

For \(y\ne0\), let \(\gamma_y(w)=A_w y/|y|\) (the denominator in the projectivity does not affect this direction). As above it is a map \(S^k\to S^k\) perpendicular pointwise to \(\phi\), so has degree \(D>0\). It is Lipschitz. Choose on \(S^k\) at almost every \(w\) an oriented orthonormal tangent frame \(v_1,\ldots,v_k\) with \((w,v_1,\ldots,v_k)\) positively oriented in \(\mathbb R^{k+1}\), and let
\[
 J_w(y)=\det\bigl(A_w y,\ (D_{v_1}A_w)y,\ldots,(D_{v_k}A_w)y\bigr).
 \tag{16}
\]
This does not depend on the oriented orthonormal frame, since two such frames differ by determinant-one orthogonal matrices. Each \(J_w\) is a homogeneous polynomial in \(y\) of degree \(k+1\), almost everywhere in \(w\); its coefficients are measurable and uniformly essentially bounded by Lipschitz continuity of \(A\). Rademacher differentiability of the entire matrix-valued \(A\) gives one common null set independent of \(y\). Since \(\gamma_y\) is unit length, its signed spherical Jacobian is \(J_w(y)/|y|^{k+1}\), with the indicated sphere orientations.

For every integer \(j\ge0\), the signed area formula for a Lipschitz map between compact oriented manifolds of the same dimension integrates the pullback of a continuous top-degree density by the degree of the map (the usual degree formula, valid by smooth approximation or the signed Lipschitz area formula). Applied to the continuous function \(f(\theta)^j\) on the target sphere and using (15) and homogeneity,
\[
 \int_{S^k} [F(y)+b_w(y)]^j J_w(y)\,d\omega(w)
       = c_j |y|^{k+1+j},
 \qquad c_j=D\int_{S^k} f(\theta)^j\,d\omega(\theta).
 \tag{17}
\]
Here \(\omega\) is ordinary sphere area. In particular \(c_0=D|S^k|>0\), and \(c_j=0\) for odd \(j\) because the ambient \(f\) is odd.

For each \(i\ge0\) define
\[
       P_i(y)=\int_{S^k} b_w(y)^i J_w(y)\,d\omega(w).
\]
These are genuine real homogeneous polynomials of degree \(k+1+i\) (or zero): the uniformly bounded coefficients in (16) and the bounded linear coefficients of \(b_w\) allow termwise integration. The binomial expansion of (17) gives for every \(y\in E\)
\[
       \sum_{i=0}^j {j\choose i}F(y)^{j-i}P_i(y)
           =c_j |y|^{k+1+j}.
 \tag{18}
\]
At \(y=0\) all terms vanish, so there is no problem there. Let \(a=(k+1)/2\in\mathbb N\), and set \(Q(y)=|y|^2\). Taking \(j=0\) and \(j=1\) gives
\[
                P_0=c_0 Q^a,\qquad
                F(y)=-\frac{P_1(y)}{c_0 Q(y)^a}
                   \quad(y\ne0).
 \tag{19}
\]
Thus the odd part, on the model, is the restriction of a homogeneous rational function, whose possible denominator is a power of the positive definite quadratic \(Q\).

### 4.4 All-moments pole elimination

We now show that no nontrivial denominator can remain; this is the new algebraic step. Work in the unique factorization ring \(\mathbb R[y_1,\ldots,y_k]\) and its fraction field. The polynomial \(Q\) is irreducible in this ring for \(k\ge2\): a real factorization of a quadratic without constant term would be into two homogeneous linear forms (any constant terms are forced zero by comparing the degree-zero and degree-one terms), whose zero sets contain a nonzero vector; this contradicts positive definiteness. Let \(v\) denote the discrete valuation at \(Q\), normalized by \(v(Q)=1\), and put \(v(0)=+\infty\). The local ring at the prime ideal \((Q)\) has residue field \(\operatorname{Frac}(\mathbb R[y]/(Q))\), of characteristic zero. Write a nonzero element of valuation zero with a bar for its nonzero residue in this field.

If \(P_1=0\), (19) gives \(F=0\) and there is nothing to prove. Otherwise regard \(F\) as the rational function in (19). Suppose for contradiction \(v(F)=-r<0\), \(r\in\mathbb N\). Since \(P_i\) are polynomials, \(v(P_i)\ge0\). Define
\[
       \mu=\min_{i\ge0}\bigl(v(P_i)+ir\bigr).
\]
The minimum is finite and at most \(v(P_0)=a\), and is attained on a finite nonempty set \(I\) of indices \(i\) (indeed \(ir\le a\) is necessary). For any integer \(j\) at least \(\max I\), the terms on the left of (18) have valuations
\[
       -jr+v(P_i)+ir\quad(0\le i\le j)
\]
for nonzero terms, because the real nonzero binomial coefficients have valuation zero. Put \(F_0=Q^r F\), with \(v(F_0)=0\). For \(i\in I\) put \(P_{i,0}=Q^{-v(P_i)}P_i\), also of valuation zero. Multiply the left of (18) by \(Q^{jr-\mu}\) and pass to the residue field. All terms of higher valuation vanish, leaving exactly
\[
          \overline{F_0}^{\,j}
                \sum_{i\in I}{j\choose i}
                   \overline{F_0}^{\,-i}\overline{P_{i,0}}.
 \tag{20}
\]
The sum is the evaluation at \(j\) of a fixed nonzero polynomial over the residue field: the polynomials \({X\choose i}=X(X-1)\cdots(X-i+1)/i!\) have distinct degrees, and each displayed coefficient is nonzero. A nonzero polynomial has only finitely many roots; characteristic zero ensures the positive even integers give infinitely many distinct field elements. Choose a sufficiently large even \(j\ge\max I\), with \(jr>\mu\), for which (20) is nonzero. Then the left of (18) has valuation \(-jr+\mu<0\). The right has nonnegative valuation, since \(j\) is even and \(k+1=2a\), so it is the polynomial \(c_j Q^{a+j/2}\) (it could even vanish, which would only strengthen the contradiction).

We are entitled to read (18) as a rational-function identity: after (19) the two sides for even \(j\) are rational functions equal on every real \(y\ne0\); multiplying by a common denominator gives a polynomial zero on a nonempty open subset, hence identically zero. Thus our valuation contradiction is valid. It proves \(v(F)\ge0\). Since \(Q\) was the only possible irreducible denominator in (19), \(F\) is actually a polynomial. It is homogeneous of degree one, as the numerator in (19) has degree \(k+2=2a+1\) and the denominator degree \(2a\). Therefore \(F\) is a linear functional, including the zero case.

By (14)–(15) the gauge of the model, and of every target section, is the sum of a Euclidean norm and a linear functional, positive off zero. Equation (9) proves that each section is an ellipsoid. This finishes the odd-order codimension-one proof.

## 5. From section ellipsoids to the ambient ellipsoid; the converse

Suppose every central \(k\)-section, \(k\ge2\), of a continuous star body has become an ellipsoid. In a given section \(E\) its gauge is of the form
\[
       p|_E(x)=\sqrt{x^t H_E x}+\ell_E(x)
 \tag{21}
\]
with \(H_E>0\) and \(\ell_E\) linear. To verify (21) for an arbitrary ellipsoid containing zero, express the boundary as \(x^t Mx+2b(x)=1\) with \(M>0\) (rescale the defining quadratic to constant \(-1\)); for its gauge,
\(p(x)^2-2b(x)p(x)-x^t Mx=0\), giving
\(p(x)=b(x)+\sqrt{b(x)^2+x^t Mx}\).
Thus the odd part is linear and the square of the even part is a positive definite quadratic on every section.

Every pair of vectors lies in a \(k\)-space, so the global function \(f\) in (1) is additive (and is real homogeneous by oddness and positive homogeneity). It is therefore linear. Similarly \(q^2\) satisfies the parallelogram identity on every pair of vectors. By the standard polarization theorem for a continuous even two-homogeneous function satisfying the parallelogram identity, \(q^2\) is a quadratic form globally, positive definite since \(q>0\) off zero. (Alternatively polarize \(q^2\) and use the parallelogram identity to prove bilinearity.) Hence \(p=\sqrt{H}+\ell\) globally. Its strict positivity gives \(|\ell(x)|<\sqrt{H(x)}\) for \(x\ne0\), so \(H-\ell\otimes\ell\) is positive definite. The sign argument of (9) proves \(K\) is an ellipsoid.

For \(N>k+1\), restrict the hypothesis to each \((k+1)\)-dimensional linear subspace \(L\). The body \(K\cap L\) is a continuous star body about zero and has the same exact pointed projective-equivalence hypothesis on its \(k\)-sections, so the codimension-one conclusions above apply. Every pair of vectors belongs to such a subspace \(L\), and hence to sections where (21) gives the just-proved global polarization. This deals with all ambient dimensions.

Conversely take an ellipsoid containing zero. Its gauge on the ambient space is \(p=q+\ell\) with \(q\) a positive definite quadratic norm and \(\ell\) linear, as above. For any two \(k\)-dimensional spaces \(E,F\) through zero choose a linear \(q\)-isometry \(A:E\to F\). Then
\[
            p|_F(Ay)=p|_E(y)+[\ell(Ay)-\ell(y)].
\]
This is (3) with a linear \(b=\ell\circ A-\ell|_E\). Its converse proof provides the exact pointed projectivity from (2), defined with positive denominator on the entire source section. This proves the converse of Theorem 1.

## 6. Scope

The proof of the even-order theorem uses only compact-group topology and covariance normalization; convexification is not needed there. The odd-order theorem uses the classical finite even homotopy of compact groups, the pointed version of the degree convexification idea in [G], and the even-norm degree-polynomial argument of [LY], reproduced directly in Section 4.2 rather than imported as an unproved qualitative theorem. The new signed identities (17)–(19) and the residue argument (20) are what remove the remaining odd gauge modulo linear functions. Their use is essential: the even part alone does not force a nonsymmetric body to be an ellipsoid.

For the stronger **unpointed** equivalence of arbitrary projective central sections, the derivative at zero need not represent the relevant projective equivalences, since the maps may move zero. Our argument does not assert that this can be rectified in odd orders. The earlier unpointed plane and even-order result [A] is separate.

## References

[A] B. Stone, *Auerbach's Scottish Book Problem 84: projectively equivalent central plane sections characterize ellipsoids*, Jan. 2, 2027, immutable repository version https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Geometry/Auerbach-ScottishBook84-FullProjectivePlaneSectionEllipsoidCharacterization-AllDimensions-MomentTransverseLieLifting-20270102/proof.md ; even-order companion in the same repository. No odd unpointed claim is used from these papers.

[LY] X. Lu and K. Yang, *A proof of Banach's isometric conjecture*, arXiv:2608.13536v3, Dec. 23, 2026. https://arxiv.org/html/2608.13536v3. Actual Theorems 1.1–1.3 and sections 3–4, especially Lemma 2.2, Lemma 3.4, Theorem 3.1 and signed degree formulas. The present proof reproduces the even-gauge argument for the pointed exact bundle, without importing the full real Banach theorem as a separate hypothesis, and adapts rather than reclaims the exact-bundle globalization.

[G] *Affinely Equivalent Central Sections of Star Bodies*, unattributed draft for mathematical verification and discussion, Sept. 2026, hosted by R. J. Gardner, https://faculty.gardner.wwu.edu/problem_7_4_solution.pdf . Actual Theorem 1.1 and Lemma 3.1. The affine degree convexification mechanism is acknowledged and extended to the pointed projective setting.

[M] L. Montejano, *Convex bodies all whose sections (projections) are equal*, 8ECM (2023), DOI 10.4171/8ECM/24, https://ems.press/content/book-chapter-files/28269?nt=1 . Affine equivalence, compact group/tangent bundle discussion and Gromov antecedents.

## Verification and scope receipt

Independent cold mathematical checks: director/root, prior, combinatorics and discovery each independently reconstructed the integrated 38,354-byte mathematical text, including the direct even-gauge degree proof and odd residue-field pole elimination; all returned HARD with no gap identified. The root's own-path screening found the earlier Auerbach plane and even-order papers, not the odd pointed all-order result. The independent current prior search read Lu–Yang v3 (December 23, 2026), and Gardner's actual unsigned September 2026 affine star-body draft; these are explicitly credited for their exact scopes. Fresh normalized directional and unordered aliases across WRS (14,045 records) and AIRR (5,391 records) identified no exact pointed projective all-order theorem as of January 2, 2027. The neighboring entries concern distinct tomography/ridge-function or affine ellipsoid questions. This is scoped prior screening, not an exhaustive priority or external peer-review claim. No odd-order unpointed assertion is made.

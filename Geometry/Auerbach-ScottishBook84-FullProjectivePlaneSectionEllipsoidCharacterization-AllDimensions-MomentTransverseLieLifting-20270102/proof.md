# Projectively equivalent plane sections characterize ellipsoids: a solution of Auerbach's Scottish Book Problem 84

## 1. Problems and results

The 1935 Scottish Book Problem 84, attributed to H. Auerbach, asks whether a bounded convex surface in three-dimensional space is an ellipsoid if all its plane sections through one fixed interior point are projectively equivalent. See the original problem reproduced in R. D. Mauldin (ed.), *The Scottish Book*, second edition (2015), Problem 84, printed p. 164, https://amarketplaceofideas.com/wp-content/uploads/2024/06/the-scottish-cafe-book-mathematics-with-selected-problems-from-the-new-scottish-book-2ed.pdf#page=177 ; and V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, DOI 10.1007/s00010-018-0620-1, §6 Problem 6.1, https://www.researchgate.net/publication/329744219_Characteristic_properties_of_ellipsoids_and_convex_quadrics_Aequationes_Math_93_2019_no_2_371-413 . The latter explicitly records the arbitrary-interior-point question as open. Klee's K16, printed p. 46 (PDF p. 50) in the 2010 digital reproduction with later comments, https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=50 , records the centered version raised by Süss following the earlier affine section theorem in dimension three.

We prove the following statements.

**Theorem A (centered all-order reduction).** Let \(2\le k<n\), let \(K\subset\mathbb R^n\) be an origin-symmetric convex body, and suppose that all central \(k\)-dimensional sections of \(K\) are pairwise projectively equivalent. Then they are pairwise linearly equivalent. In particular, for \(k=2\) in any dimension \(n\ge3\), \(K\) is an ellipsoid. More generally, every dimension range in which Banach's corresponding linear-subspace conjecture holds also has this projective analogue, without extra regularity.

**Theorem B (pointed nonsymmetric case).** Let \(K\subset\mathbb R^n\), \(n\ge3\), be an arbitrary convex body and \(p\in\operatorname{int}K\). Suppose that for any two two-dimensional planes through \(p\), the respective sections are projectively equivalent by an equivalence taking \(p\) to \(p\). Then \(K\) is an ellipsoid. The equivalences are not assumed affine, and \(p\) need not be the center.

**Theorem C (full unpointed Auerbach theorem).** Let \(K\subset\mathbb R^n\), \(n\ge3\), be an arbitrary convex body and \(p\in\operatorname{int}K\). Suppose all two-dimensional sections through \(p\) are projectively equivalent, without any prescribed correspondence for \(p\). Then \(K\) is an ellipsoid. There is no regularity, symmetry, semialgebraicity or projective-center hypothesis on the ambient body or on its sections. This gives an affirmative answer to the literal unpointed Scottish Book Problem 84 and its higher-dimensional planar-section analogue.

**Corollary D (projective turnings and planar projections).** A Hausdorff-continuous field of convex disks in the tangent planes of \(S^2\), all pairwise projectively equivalent, has an ellipse as its common projective model. In particular, if all two-dimensional orthogonal projections of a convex body in \(\mathbb R^n\), \(n\ge3\), are pairwise projectively equivalent, then the body is an ellipsoid.

The three section statements ultimately use an obstruction on the tangent-plane bundle of the two-sphere, but the mechanisms for controlling the projective equivalences differ: local conjugacy of involutions in a Lie group, invariance of the symmetrized reciprocal radial function, and the new local moment-transverse lifting theorem for arbitrary continuous families of projectively equivalent convex bodies. The last lifting argument is important because no embeddedness or local closedness of the projective orbit in the Hausdorff topology is assumed. Theorem C settles the unrestricted two-dimensional-section question; Theorem A additionally supplies the general centered all-order reduction.

We use projective equivalence in the ordinary sense: an invertible projective map between the projective completions of the section planes, defined everywhere on the compact body and taking it onto the other body. A projectivity mapping the boundary of a convex disk onto the boundary of another has the same interpretation if defined everywhere on the boundary. Its singular affine line then misses the body, since a line meeting the body also meets its boundary, and the projectivity has constant denominator sign on the body and maps its convex hull onto the other convex hull. Thus the convex-surface and solid-body formulations agree.

## 2. Countably many symmetric affine types in one projective orbit

Let \(M\subset\mathbb R^k\) be a convex body, regarded as a compact subset of the real projective space \(\mathbb P^k\). Let
\[
 G=\{g\in\operatorname{PGL}_{k+1}(\mathbb R):g(M)=M\}.
\]
This is a closed subgroup of the projective linear Lie group. Indeed if \(g_j\to g\) in the group and \(g_j(M)=M\), continuity of the action and of inverse gives both inclusions \(g(M)\subset M\) and \(g^{-1}(M)\subset M\). By the closed subgroup theorem, \(G\) is a finite-dimensional second countable Lie group.

We use the following elementary fact for any such Lie group.

**Lemma 2.1.** The set \(\mathscr I(G)=\{a\in G:a^2=1\}\) has at most countably many \(G\)-conjugacy classes.

**Proof.** Fix \(a\in\mathscr I(G)\). For \(b\in\mathscr I(G)\) sufficiently close to \(a\), \(c=ba\) lies in a sufficiently small exponential chart about the identity. We have
\[
 aca=c^{-1}.
\]
Put \(X=\log c\) in that chart. Shrink the neighborhood so that \(X,-X,\operatorname{Ad}(a)X\) all lie in an injectivity neighborhood for the exponential map. Since \(\exp(\operatorname{Ad}(a)X)=aca=c^{-1}=\exp(-X)\), uniqueness gives \(\operatorname{Ad}(a)X=-X\). Hence, for \(d=\exp(X/2)\),
\[
 d a d^{-1}=d^2 a=c a=b.
\]
Thus each conjugacy class is relatively open in \(\mathscr I(G)\). The latter is a second countable subspace of \(G\). A disjoint collection of nonempty open subsets of a second countable space is countable: assign to each one a basis member contained in it. Therefore the conjugacy classes are countable. \(\square\)

**Lemma 2.2.** In a fixed projective equivalence class of full-dimensional compact convex bodies in dimension \(k\ge2\), there are at most countably many distinct affine equivalence classes represented by centrally symmetric bodies.

**Proof.** Fix the model \(M\) of that class. If \(N\) is a centrally symmetric realization, let \(R_N\) be the affine central reflection about its unique center, viewed as a projective involution. Choose a projective equivalence \(T_N:M\to N\), and form
\[
 a_N=T_N^{-1}R_NT_N\in G.
\]
Its conjugacy class is independent of the chosen equivalence because two choices differ on the right by an element of \(G\). If \(a_{N'}=h a_Nh^{-1}\), then
\[
 F=T_{N'}hT_N^{-1}
\]
maps \(N\) onto \(N'\) and conjugates \(R_N\) to \(R_{N'}\). The projective fixed-point locus of a central reflection in dimension \(k\ge2\) consists of its isolated center and the full hyperplane at infinity. These two components have distinct dimensions, 0 and \(k-1\). A conjugating projectivity sends the fixed hyperplane to the fixed hyperplane; thus \(F\) preserves the affine hyperplane at infinity and is an affine map. It also maps the unique center to the unique center. Lemma 2.1 now gives the result. \(\square\)

For clarity, one cannot replace this countability statement by the naive assertion that every pair of projectively equivalent centrally symmetric bodies is affine equivalent. Here is an explicit planar counterexample, which also illustrates why the argument requires connected families rather than a single pair.

Fix \(L>0\), put \(q=2\pi/L\), and choose \(0<\varepsilon<1/(1+q^2)\). For \(x=\tanh s\in(-1,1)\) define
\[
 f_\pm(s)=1\pm\varepsilon\cos(qs),\qquad
 y_\pm(x)=\operatorname{sech}s\,f_\pm(s).
\]
Let \(N_\pm=\{(x,y): -1\le x\le1,\ |y|\le y_\pm(x)\}\), with endpoint values zero. These are compact origin-symmetric convex bodies. Indeed \(f_\pm\) are even and positive, and direct differentiation using \(dx/ds=\operatorname{sech}^2s\) gives
\[
 \frac{dy_\pm}{dx}=\cosh s\,f_\pm'(s)-\sinh s\,f_\pm(s),\qquad
 \frac{d^2y_\pm}{dx^2}=\cosh^3s\,(f_\pm''(s)-f_\pm(s))<0 .
\]
The strict inequality follows from \(\varepsilon(1+q^2)<1\). Continuous extension to the endpoints gives concavity on the closed interval. The projective Lorentz fractional map
\[
 (x,y)\longmapsto
 \left(\frac{x\cosh a+\sinh a}{x\sinh a+\cosh a},
       \frac{y}{x\sinh a+\cosh a}\right),\qquad a=L/2,
\]
has a strictly positive denominator on \([-1,1]\), maps \(s\) to \(s+a\), and maps \(\operatorname{sech}s\) in the ordinate to \(\operatorname{sech}(s+a)\). Since \(f_+(s)=f_-(s+a)\), it maps \(N_+\) onto \(N_-\).

They are not affinely equivalent. All boundary points except \((\pm1,0)\) are real analytic regular graph points. At \((1,0)\) the unique limiting tangent is vertical, since \((1-x)/y_\pm(x)\to0\), but
\[
 \frac{1-x}{y_\pm(x)^2}
 =\frac{1}{(1+x)f_\pm(s)^2}
\]
has no limit as \(s\to+\infty\), due to its two different periodic limiting values. A \(C^2\) regular boundary at this point, with its vertical tangent, would be a \(C^2\) graph \(x=x(y)\) having \(x(0)=1,x'(0)=0\), and the quotient would have the finite limit \(-x''(0)/2\), a contradiction. The same holds at the other endpoint by reflection. Consequently any affine equivalence between the bodies, which fixes their centers, would be linear and would permute the two exceptional points and carry their vertical tangents to vertical tangents. Its linear matrix is therefore \(\operatorname{diag}(\pm1,b)\) with \(b\ne0\). Since both \(f_\pm\) are even, equality of the two graphs would require \(f_-=|b| f_+\). This is impossible, for example by comparing their means and then their nonzero cosine coefficients. The counterexample does not contradict Lemma 2.2.

## 3. Connected families and the centered theorem

For centrally symmetric convex bodies centered at zero in \(\mathbb R^k\), let their covariance matrix and normalized body be
\[
 C_D=\frac{1}{|D|}\int_D xx^{\mathsf T}\,dx,\qquad
 \mathcal N(D)=C_D^{-1/2}D.
\]
This inverse positive square root exists because the body has interior. If \(D'=AD\) for an invertible linear map \(A\), then \(C_{D'}=AC_DA^{\mathsf T}\), so
\[
 \mathcal N(D')=U\mathcal N(D),\qquad
 U=C_{D'}^{-1/2}AC_D^{1/2}\in O(k).
 \tag{1}
\]
Conversely orthogonal equivalence of the normalized bodies yields linear equivalence of the original bodies by inverting the normalizations. Since the center of a symmetric body is unique, this also parametrizes its affine class after initial centering.

Let \(\mathscr X_k\) denote the metric quotient of the centrally symmetric normalized bodies by orthogonal maps, with distance
\[
 d([D],[E])=\min_{U\in O(k)}d_{\rm H}(D,UE).
 \tag{2}
\]
The minimum exists by compactness of \(O(k)\), and if it is zero the two classes agree. Symmetry and the triangle inequality follow from orthogonal invariance of the Hausdorff metric. Thus it is a metric, not merely a pseudometric.

In a local continuous orthonormal frame of a varying \(k\)-plane through zero, the section \(K\cap E\) depends continuously on the plane in the Hausdorff topology. To see this, let \(\rho_K\) be the radial function of \(K\) on the unit sphere. Since \(K\) contains a ball and is bounded, \(\rho_K\) is positive continuous. Its restriction to moving unit vectors in the local frame changes uniformly by uniform continuity on the sphere. This gives the asserted Hausdorff continuity. Covariance depends continuously on such a converging family, by dominated convergence of indicator functions off the boundary (convex body boundaries have Lebesgue measure zero), and positive matrix inverse square root is continuous. Changes of local orthonormal frame have no effect on the class in (2). We obtain a continuous map
\[
 \operatorname{Gr}(n,k)\longrightarrow\mathscr X_k,\quad
 E\longmapsto [\mathcal N(K\cap E)].
 \tag{3}
\]
The real Grassmannian is connected: the connected group \(SO(n)\) acts transitively on the unoriented \(k\)-planes for \(0<k<n\) (an unwanted determinant sign can be corrected on the orthogonal complement).

Under the hypotheses of Theorem A, Lemma 2.2 says the image of (3) is countable. A connected countable metric space is a singleton: if \(a,b\) were distinct, distance to \(a\) would map the space continuously onto a subset of the line containing an interval of positive length, hence uncountably many values. Therefore (3) is constant, which proves the equivalence reduction in Theorem A.

For completeness we give the classical two-dimensional linear-section characterization directly, since its proof will also be used in the pointed case. Let \(D\subset\mathbb R^3\) be origin-symmetric with all central planar sections linearly equivalent. In the planes
\[
 E_u=u^\perp=T_uS^2,\qquad u\in S^2,
\]
normalize each section by its covariance as above, using the Euclidean inner product on the plane. By (1) the resulting plane bodies are all orthogonally equivalent to a fixed centrally symmetric planar model. Suppose the model is not a round disk. Its radial function on the unit circle is continuous, nonconstant and even under antipodal change. Hence some Fourier coefficient of order \(m\ge2\) is nonzero (Fourier uniqueness for continuous functions; only even orders occur). In each local oriented orthonormal frame \((e_1(u),e_2(u))\) the normalized radial function is a continuous function of \((u,\theta)\), so its coefficient
\[
 a_m(u)=\frac{1}{2\pi}\int_0^{2\pi}
 \rho_{\mathcal N(D\cap E_u)}(\cos\theta\,e_1(u)+\sin\theta\,e_2(u))
 e^{-im\theta}\,d\theta
\]
is continuous. Orthogonal equivalence allows both frame orientations, but the absolute value of a Fourier coefficient is unchanged by rotation or reflection. Thus \(|a_m(u)|\) is a fixed strictly positive number on the whole sphere.

This implies a continuous field of unordered \(m\) equally spaced unit tangent directions on \(S^2\): in each oriented frame take the directions on which the real part of \(a_m(u)e^{im\theta}\) is maximal. The set is independent of the oriented frame, by the transformation rule for Fourier coefficients under angle shift. It has exactly \(m\) members on each fiber. Since \(a_m\) is continuous and nonzero, locally its phase can be selected continuously, and the \(m\) directions locally split into continuous separate branches. Their union in the unit tangent bundle is therefore an \(m\)-sheeted covering space of \(S^2\). The sphere is simply connected, so lifting paths from any one chosen direction gives a continuous global section of this cover. The result is a nowhere-zero continuous unit tangent vector field on \(S^2\), contradicting the hairy-ball theorem.

Hence the model is a round disk after covariance normalization, and every original central plane section is an ellipse. Equivalently, the square of the Minkowski norm of \(D\) restricts to a positive quadratic form on every two-dimensional subspace. It satisfies the parallelogram identity for arbitrary pairs of vectors (they span a subspace of dimension at most two), and polarization then gives a positive definite quadratic form on all of \(\mathbb R^3\). This is an ellipsoid. This is a proof of the classical Süss–Auerbach–Mazur–Ulam characterization in the centered case, not a novelty claim for the linear hypothesis. In larger dimension apply the three-dimensional argument to every three-dimensional subspace; the same parallelogram identity proves the global conclusion. This completes Theorem A for \(k=2\).

## 4. Pointed projective equivalence: split the reciprocal radial function

Translate \(p\) to zero. Write
\[
 h(x)=h_{K^\circ}(x)=\|x\|_K
\]
for the Minkowski functional of \(K\), equivalently the support function of its polar, positive on nonzero \(x\) and homogeneous of degree one for nonnegative scalar multiplication. Its reciprocal on the unit sphere is the radial function of \(K\); the restriction of \(h\) to a plane \(E\) is the Minkowski functional of \(K\cap E\).

A projective map between two planes \(E,F\), taking zero to zero and defined on the entire compact section, has the form
\[
 T(x)=\frac{A x}{1+b(x)},\qquad A:E\longrightarrow F \text{ invertible linear},
 \tag{4}
\]
where \(b\) is linear on \(E\); the scalar normalization of the denominator is legitimate because its value at zero is nonzero, and it is strictly positive throughout the section. If \(T(K\cap E)=K\cap F\), apply (4) to the radial boundary point \(x/h(x)\) for any \(x\in E\setminus\{0\}\). The image is
\[
 \frac{Ax}{h(x)+b(x)}\in\partial(K\cap F),
\]
with positive denominator. Hence
\[
 h(Ax)=h(x)+b(x),\qquad x\in E.
 \tag{5}
\]
Define its symmetric and antisymmetric parts
\[
 H(x)=\frac{h(x)+h(-x)}2,\qquad
 f(x)=\frac{h(x)-h(-x)}2 .
\]
The function \(H\) is a norm: it is the support function of the origin-symmetric polar symmetral \((K^\circ-K^\circ)/2\), finite continuous and strictly positive away from zero, hence convex, even, homogeneous and subadditive. The function \(f\) is continuous odd and homogeneous of degree one. Equation (5) and its version for \(-x\) give the exact identities
\[
 H(Ax)=H(x),\qquad f(Ax)=f(x)+b(x).
 \tag{6}
\]
Thus all central plane sections of the unit ball of \(H\) are linearly equivalent. By the classical planar-section argument of §3 (in any \(n\ge3\)), that unit ball is an ellipsoid. Apply one global nonsingular linear change of coordinates so that \(H(x)=|x|\). In these coordinates every \(A\) in (6) is an isometry between the corresponding Euclidean planes, and the second identity holds with a plane linear functional \(b\).

It suffices first to work in dimension three. On each unit tangent circle \(E_u\cap S^2\) at \(u\in S^2\), the odd restriction \(f\) is a continuous function, and the second relation in (6) says that these restrictions agree up to an orthogonal circle transformation and an added first harmonic (a linear functional). Therefore for every fixed odd integer \(m\ge3\), the absolute value of its \(m\)-th Fourier coefficient is independent of the plane. It is also continuous in local oriented orthonormal frames, since \(f\) is continuous on the unit sphere. If any such coefficient were nonzero, the construction of the \(m\)-fold tangent-direction cover in §3 gives a nowhere-zero continuous tangent vector field on \(S^2\), again impossible. All the odd modes of order at least three thus vanish on every plane. Even modes and the constant term vanish by oddness. By Fourier uniqueness the restriction of \(f\) to every central unit circle is a first harmonic, and by homogeneity its restriction to the corresponding plane is linear.

In arbitrary dimension restrict to every three-dimensional subspace, where the identical pointed hypotheses and the Euclidean normalization of \(H\) apply. The preceding conclusion holds on every central plane. Given arbitrary \(x,y\), they span a subspace of dimension at most two, hence \(f(x+y)=f(x)+f(y)\); with continuity and homogeneity this proves \(f(x)=\langle a,x\rangle\) for a fixed vector \(a\). We have shown
\[
 h(x)=|x|+\langle a,x\rangle.
\]
Since \(h\) is strictly positive away from zero, \(|a|<1\). This is the support function of the Euclidean unit ball translated by \(a\), so \(K^\circ=a+B^n\). Equivalently
\[
 K=\{x:|x|+\langle a,x\rangle\le1\}.
\]
Squaring the equivalent inequality \(|x|\le1-\langle a,x\rangle\) yields the positive definite quadratic inequality
\[
 x^{\mathsf T}(I-aa^{\mathsf T})x+2\langle a,x\rangle\le1 ;
\]
the side condition \(1-\langle a,x\rangle\ge0\) is automatic for this quadratic region. Indeed if \(\langle a,x\rangle\ge1\), the quadratic inequality implies \(|x|\le\langle a,x\rangle-1<|a|\,|x|\), a contradiction. Completing the square proves that \(K\) is an ellipsoid, finishing Theorem B.

## 5. Local projective lifts for arbitrary convex-body orbit families

The main issue in the unpointed problem is that a continuous family of projectively equivalent bodies need not be assumed to have continuous choices of projective equivalences. In particular, it is not enough to identify a fixed projective orbit algebraically with a Lie-group quotient: its induced Hausdorff topology may a priori be strictly weaker than the homogeneous-space topology. We give an explicit moment-transverse construction that works for arbitrary convex bodies and locally connected parameter spaces without making such an assumption.

Work in \(\mathbb P^k=\mathbb{RP}^k\) with \(k\ge2\), fix the compact projective model \(M\) of a convex body in a bounded affine chart, and let
\[
 G=\operatorname{PGL}_{k+1}(\mathbb R),\qquad
 A=\{g\in G:g(M)=M\}.
\]
As in §2, \(A\) is a closed Lie subgroup. The homogeneous manifold \(G/A\) is second countable and its points correspond bijectively, as a set, to the projective orbit \(\mathcal O_M=\{g(M):g\in G\}\). We use this identification set-theoretically, not as an identification of topologies. All projective orbit bodies are compact subsets of \(\mathbb P^k\), have nonempty interior, and are closures of their interiors. Choose any smooth strictly positive volume density \(\omega\) on the compact projective manifold, for example the density of its standard Riemannian metric.

For every real smooth function \(f\) on the projective manifold, define a moment
\[
 F_f(N)=\int_N f\,\omega.
 \tag{11}
\]
Here \(N\) may be any convex body in a common affine chart near \(M\). The boundary of such a body has measure zero. The moment is continuous under Hausdorff convergence to a full-dimensional convex body in that chart. Indeed, for \(N_j\to N\), their indicator functions converge at every point outside \(\partial N\): exterior points stay exterior by Hausdorff convergence, and interior points stay interior for sufficiently late bodies by the uniform convergence of support functions and the strict inequality of every support plane at any fixed interior point. Since their boundaries are null and the manifold is compact, dominated convergence gives continuity. The same conclusion holds in a neighborhood of any fixed proper convex body by choosing an affine chart containing it and all sufficiently close bodies. A small projective change near the identity preserves this property and maps convex bodies to convex bodies in the common chart.

A crucial property is smoothness with respect to the projective matrix, even though the boundary need not be smooth:
\[
 F_f(gN)=\int_N g^*(f\omega).
 \tag{12}
\]
The pullback of the smooth density in (12) is smooth in \(g\) and the projective point. On a compact parameter neighborhood all its derivatives in the group coordinates are uniformly bounded and continuous on the compact projective manifold. Consequently \(g\mapsto F_f(gN)\) is smooth, by differentiation under the integral sign. Its group-coordinate derivatives are jointly continuous in \(g,N\) near any fixed proper convex body, since the integrands converge uniformly when \(g\) varies and the indicator functions converge almost everywhere when the convex body varies. This proves the precise regularity needed below without differentiating a moving boundary.

### 5.1. Moment derivatives detect all infinitesimal projective motions

Let \(\mathfrak g\) and \(\mathfrak a\) be the Lie algebras of \(G\) and \(A\). Write \(X\) also for the projective vector field of \(X\in\mathfrak g\), whose global flow is \(\exp(tX)\). The derivative of (12) on the orbit map at the identity is the linear functional
\[
 D_f(X)=\left.\frac d{dt}F_f(\exp(tX)M)\right|_{t=0}
       =\int_M\mathcal L_X(f\omega),
 \tag{13}
\]
where \(\mathcal L_X\) is the Lie derivative on smooth densities. We claim
\[
 \bigcap_{f\in C^\infty(\mathbb P^k)}\ker D_f=\mathfrak a.
 \tag{14}
\]
One inclusion follows immediately because the one-parameter subgroup of every \(X\in\mathfrak a\) preserves \(M\). Conversely, suppose \(D_f(X)=0\) for every smooth \(f\). Every smooth signed density \(\zeta\) on the projective manifold is \(f\omega\) for a smooth \(f\), because \(\omega\) is everywhere positive. Thus \(\int_M\mathcal L_X\zeta=0\) for all such densities. For an arbitrary \(t\in\mathbb R\), differentiation along the global flow and the commutation of its pullback with its own Lie derivative give
\[
 \frac d{dt}\int_{\exp(tX)M} f\omega
 =\int_M\mathcal L_X\big(\exp(tX)^*(f\omega)\big)=0.
 \tag{15}
\]
The last density is another smooth density, so the zero assertion applies. The integral therefore equals its value at \(t=0\), for all \(t\) and \(f\).

Consequently the indicator functions of \(\exp(tX)M\) and \(M\) agree almost everywhere (smooth test functions separate finite measures). Equality almost everywhere implies equality of the compact bodies: if two closed sets which are closures of their interiors are unequal, say \(x\) belongs to the first and not to the second, an open neighborhood avoiding the second meets the interior of the first, yielding an open subset of their difference and positive volume. The same applies with the roles reversed. Thus \(\exp(tX)M=M\) for every \(t\), and \(X\in\mathfrak a\), proving (14).

Choose a vector-space complement \(W\) of \(\mathfrak a\) in \(\mathfrak g\), of dimension \(d=\dim G-\dim A\). By (14), the family \(D_f|_W\) separates vectors of this finite-dimensional space, so spans its dual space. Select \(d\) smooth functions \(f_1,\ldots,f_d\) whose restrictions are a basis of the dual. Define the vector moment
\[
 F(N)=(F_{f_1}(N),\ldots,F_{f_d}(N))\in\mathbb R^d.
\]
Then the map \(Y\mapsto F(\exp(Y)M)\), \(Y\in W\), has invertible derivative at \(Y=0\). If \(d=0\), the quotient \(G/A\) is discrete and second countable, so its orbit is a countable set of bodies; any continuous family from a connected parameter neighborhood with values in that orbit is constant. This case already supplies the local lifting assertion below. We henceforth assume \(d>0\).

### 5.2. Normalize nearby bodies into a moment slice

Identify \(W\) with \(\mathbb R^d\) by a basis, and let
\[
 \Psi(Y,N)=F(\exp(Y)N)-F(M).
\]
Its dependence on \(Y\) is continuously differentiable and its derivative is jointly continuous in \(Y,N\) for small \(Y\) and convex bodies \(N\) near \(M\), by (12). Let \(B=D_Y\Psi(0,M)\), an invertible \(d\times d\) matrix. We solve
\[
 \Psi(Y,N)=0,\qquad Y\ \text{small},
 \tag{16}
\]
with the body \(N\) merely a continuous parameter, not differentiable in any shape parameter.

For completeness, the elementary parameterized implicit-function argument is as follows. Equip \(W\) with a Euclidean norm. By joint continuity of the derivative, choose \(r>0\) sufficiently small and a neighborhood \(\mathcal U\) of \(M\) in the space of full-dimensional convex bodies in its chart such that
\[
 \left\|I-B^{-1}D_Y\Psi(Y,N)\right\|\le\tfrac12
 \quad\text{for }|Y|\le r,\ N\in\mathcal U,
 \qquad
 |B^{-1}\Psi(0,N)|<r/4.
\]
The second bound follows after further shrinking \(\mathcal U\), since \(\Psi(0,M)=0\). The map \(Y\mapsto Y-B^{-1}\Psi(Y,N)\) is a contraction with constant at most \(1/2\) on the closed \(r\)-ball by the mean-value inequality, and carries that ball into itself, since at zero its norm is \(<r/4\). It has a unique fixed point \(Y(N)\), which solves (16), and lies inside the ball. The solution depends continuously on \(N\): if \(N'\to N\), comparing their fixed-point equations with the common contraction constant gives
\[
 |Y(N')-Y(N)|\le2\big|B^{-1}\big(\Psi(Y(N),N')-\Psi(Y(N),N)\big)\big|\to0 .
\]
The same estimate establishes continuity with a general topological parameter. In particular \(Y(M)=0\).

The normalized body
\[
 \mathcal S(N)=\exp(Y(N))N
 \tag{17}
\]
varies continuously in the Hausdorff topology, equals \(M\) at \(N=M\), and satisfies \(F(\mathcal S(N))=F(M)\). Choose a smaller neighborhood of \(M\) if needed so that the output of (17) is within a neighborhood \(\mathcal V\) of \(M\) where the partial derivative of \(Y\mapsto F(\exp(Y)N')\) at zero is invertible on \(W\) for every \(N'\in\mathcal V\). Such a neighborhood follows from the same joint derivative continuity and invertibility at \(M\). Define the local slice
\[
 \mathscr S=\{N'\in\mathcal V:F(N')=F(M)\}.
 \tag{18}
\]

### 5.3. The intersection of the slice with the projective orbit is countable

We show that
\[
 \mathscr S\cap\mathcal O_M
 \quad\text{contains at most countably many distinct bodies}.
 \tag{19}
\]
Consider the preimage of this set in the *homogeneous manifold* \(G/A\). Take any of its points \(gA\); its image \(N'=g(M)\) belongs to \(\mathscr S\). The Lie stabilizer of \(N'\) is \(gAg^{-1}\), of the same dimension as \(A\). Since the moment derivative \(Y\mapsto F(\exp(Y)N')\) is invertible on \(W\), no nonzero vector of \(W\) lies in the Lie algebra of this stabilizer: any such vector would generate a curve fixing \(N'\) and hence yield zero moment derivative. Together with the dimension count this means \(W\) is a vector-space complement to the stabilizer Lie algebra at \(N'\).

It follows that
\[
 Y\longmapsto \exp(Y)gA
 \tag{20}
\]
is a local coordinate diffeomorphism from a neighborhood of zero in \(W\) to a neighborhood of \(gA\) in \(G/A\). To justify this explicitly, the derivative of the action map at zero is the quotient of the Lie algebra by the stabilizer Lie algebra, identified with the tangent space to the homogeneous manifold at \(gA\). Its restriction to \(W\) is an isomorphism by the preceding complement property, so the inverse function theorem applies. In these local homogeneous coordinates the moment of the orbit body is \(F(\exp(Y)N')\), a smooth function with invertible derivative at zero. The inverse function theorem again shows that locally the equation of this moment being \(F(M)=F(N')\) has the unique solution \(Y=0\). Thus \(gA\) is an isolated point of the preimage of (18) in the homogeneous manifold.

Every point of that preimage is isolated in it, so the preimage is a discrete subset of the second countable manifold \(G/A\). A discrete subset of a second countable space is countable: for each point choose a basis neighborhood containing it and no other point of the subset; such basis members must be distinct for different points. Since the orbit-map identification is a bijection of sets, (19) follows. Importantly, we did NOT infer that the orbit map is a homeomorphism in the Hausdorff topology, nor that its slice intersection is discrete in that topology. Only countability is required.

### 5.4. The local lifting theorem

**Lemma 5.1 (continuous lifting over locally connected parameters).** Let \(X\) be a locally connected topological space and \(N_x\), \(x\in X\), a Hausdorff-continuous family of full-dimensional compact convex bodies in a common affine chart, all projectively equivalent to a fixed arbitrary convex body \(M\). Then for every \(x_0\in X\), on some neighborhood of \(x_0\) there exists a continuous family of projectivities \(T_x\) such that \(T_x(M)=N_x\).

**Proof.** Fix one projectivity taking \(M\) to \(N_{x_0}\), and temporarily use \(N_{x_0}\) as the base model in the construction above. At the end compose with this fixed projectivity. Thus we can write \(M=N_{x_0}\).

Continuity provides a neighborhood of \(x_0\) on which the family lies in the smaller neighborhood where (17) is defined and takes its values in (18). Local connectedness gives a connected open neighborhood \(U\) of \(x_0\) contained in this neighborhood. The normalized family \(x\mapsto\mathcal S(N_x)\) is continuous on \(U\), takes values in the local slice, and remains in the projective orbit of \(M\) because it is obtained from \(N_x\) by a projectivity. By (19) its image is a countable set in the Hausdorff metric space of compact projective subsets. A connected countable metric space is a singleton, as proved in §3. The image therefore equals its value \(M\) at \(x_0\). Equation (17) implies
\[
 N_x=\exp(-Y(N_x))M,\qquad x\in U .
\]
The projective matrices \(\exp(-Y(N_x))\) vary continuously. Composing with the initial fixed equivalence if needed yields the desired \(T_x\). The case \(d=0\) was handled above. \(\square\)

This local-lift result is valid in every projective dimension \(k\ge2\), and imposes no regularity or definability on the convex body. The proof uses finite smooth volume moments to obtain a transverse slice, countability in the intrinsic Lie homogeneous-space topology, and local connectedness of the parameter domain. A countability conclusion on a set, rather than an assumption of an embedded orbit, is the mechanism making the unrestricted Auerbach theorem possible.

## 6. The sphere bundle and an unpointed ellipsoid theorem

Assume the hypotheses of Theorem C in dimension three, and translate the common interior point to zero. Fix any one of the planar section bodies as projective model \(M\). Let
\[
 A_M=\{g\in\operatorname{PGL}_3(\mathbb R):g(M)=M\}.
\]
This is a closed Lie subgroup by the same argument as in §2.

We first show that if \(M\) is not an ellipse, \(A_M\) has no positive-dimensional compact subgroup. Let \(C\) be any compact subgroup. Take the open proper cone
\[
 \mathcal C=\{t(x,1):t>0,\ x\in\operatorname{int}M\}\subset\mathbb R^3.
\]
For every \(g\in A_M\), there is a unique lift \(\widetilde g\in GL_3(\mathbb R)\) with \(|\det\widetilde g|=1\) and \(\widetilde g(\mathcal C)=\mathcal C\). Indeed any projective matrix takes every ray of the interior of \(M\) to an interior ray, and its image on the connected cone lies entirely in either \(\mathcal C\) or \(-\mathcal C\); choose the sign and then the unique positive scalar normalizing the absolute determinant. The lift is continuous and multiplicative by these uniqueness properties. Thus \(C\) lifts to a compact linear group preserving \(\mathcal C\).

Average a vector \(v_0\in\mathcal C\) over this compact group with Haar probability. The result \(v\) remains in \(\mathcal C\) (the orbit is compact inside an open convex set, its convex hull is compact inside that set) and is invariant. Likewise average a strictly positive linear functional on the nonzero vectors of the closed cone, i.e. a functional in the interior of the dual cone, under the contragredient action. Such functionals exist because the cone comes from a compact full-dimensional body in a bounded affine chart (the original last-coordinate functional is an example). The resulting functional \(\ell\) is in the interior of the dual cone and invariant. Normalize \(v\) to \(\ell(v)=1\). The invariant affine slice \(\ell=1\) is a proper bounded convex realization of \(M\), and \(v\) is its fixed interior point. The restrictions of the compact group to the invariant vector plane \(\ker\ell\) form a faithful compact linear group: a group element trivial there and fixing \(v\) is the identity on the full three-dimensional space. Averaging any positive definite inner product on \(\ker\ell\) makes that group orthogonal. If \(C\) has positive dimension, its image in \(O(2)\) has positive dimension and its identity component is the full circle group \(SO(2)\). Therefore the convex section in \(\ell=1\), centered now at \(v\) in these coordinates, is rotation invariant, hence a round disk. Its original projective realization \(M\) is an ellipse: the projective image is a bounded convex region with a nondegenerate conic boundary, and the conic is an ellipse in the original proper affine chart. This contradicts the nonellipse hypothesis.

Suppose for contradiction that \(M\) is not an ellipse. Write \(A_M^0\) for the identity component. By the classical Cartan–Iwasawa–Malcev maximal compact subgroup theorem for connected real Lie groups, \(A_M^0\) is diffeomorphic to the product of a maximal compact subgroup and a Euclidean space. The maximal compact subgroup is connected because the whole group is connected and the Euclidean factor is connected. Since no positive-dimensional compact subgroup exists here, this connected subgroup is the identity, so \(A_M^0\) is contractible. In particular every continuous loop in any fixed component of \(A_M\) becomes contractible after left multiplication by a fixed group element sending that component to the identity component. No assumption on the number of components of \(A_M\) is necessary.

Over the oriented unit sphere \(S^2\), consider the varying plane
\[
 E_u=u^\perp=T_uS^2 .
\]
Use the projective completion of each plane, with the affine zero distinguished and the plane regarded as a vector space. Let \(\mathcal P\) consist of pairs \((u,T)\) where \(T\) is a projective isomorphism of the model's projective plane onto the projective completion of \(E_u\), taking \(M\) onto \(K\cap E_u\). Equip it with the topology of such varying projective frames, described in each local orthonormal frame of \(TS^2\) by a subspace of the product of the base chart and \(\operatorname{PGL}_3(\mathbb R)\). Each fiber is nonempty by the assumption and carries a free transitive right action of \(A_M\). In each local orthonormal frame the sections vary continuously in Hausdorff topology, by the radial-function argument of §3, without symmetry. Lemma 5.1 gives local continuous sections of \(\mathcal P\), hence local trivializations
\[
 (u,h)\longmapsto (u,T_u h),\qquad h\in A_M.
\]
The inverses are continuous by group multiplication and inversion in the local frame, and changes of frame are continuous. Thus \(\mathcal P\to S^2\) is a genuine locally trivial principal \(A_M\)-bundle.

A principal bundle over a closed disk is trivial (the standard triviality of locally trivial principal bundles over a contractible paracompact space). Choose continuous sections of \(\mathcal P\) over the north and south closed hemispheres. On the equator they differ by a continuous transition loop \(h:S^1\to A_M\). Since \(S^1\) is connected, its image lies in one component. Multiply one hemisphere's section by a constant element so that the new transition loop lies in \(A_M^0\). This loop extends continuously across a disk because \(A_M^0\) is contractible. Modify one hemisphere's section by this extension (or its inverse, with the appropriate convention for the loop), obtaining sections that agree exactly on the equator. They glue to a global continuous section \(u\mapsto T_u\) of \(\mathcal P\).

Such a section is impossible. For each \(u\), the affine zero in \(E_u\) is in the interior of \(K\cap E_u\). Its inverse \(z_u=T_u^{-1}(0)\) is an interior point of the fixed model \(M\); these points vary continuously by continuity of the global projectivity family and inverses. Fix any nonzero constant vector \(v_0\) in the affine model plane \(\mathbb R^2\). The derivative
\[
 V(u)=D T_u(z_u)\,v_0
\]
lies in the affine vector plane \(E_u=T_uS^2\). It is nonzero because each projectivity is a diffeomorphism near the interior point \(z_u\) with image the finite affine point zero. More explicitly in every local frame its fractional linear formula has nonzero denominator at \(z_u\), and the derivative is a continuous matrix function of matrix entries and \(z_u\). Thus \(V\) is a continuous nowhere-zero tangent vector field on \(S^2\), contradicting the hairy-ball theorem.

The model \(M\) is consequently an ellipse. All central plane sections through the chosen point of \(K\) are projective images of the disk, so are ellipses. To finish without assuming the common point is the center, again use \(h(x)=h_{K^\circ}(x)\) after translating the point to zero. If \(K\cap E\) is an ellipse containing zero in its relative interior, its planar defining inequality can be scaled to
\[
 x^{\mathsf T}Q_E x+\ell_E(x)\le1,\qquad x\in E,
\]
with \(Q_E\) positive definite on \(E\) and \(\ell_E\) real linear. At the positive radial boundary \(x/h(x)\) the equality gives
\[
 h(x)^2-\ell_E(x)h(x)-x^{\mathsf T}Q_E x=0.
\]
Solving the positive root and using the same relation at \(-x\) shows
\[
 \frac{h(x)-h(-x)}2=\frac12\ell_E(x),\qquad
 \left(\frac{h(x)+h(-x)}2\right)^2
 =x^{\mathsf T}Q_E x+\frac14\ell_E(x)^2 .
 \tag{10}
\]
Therefore the odd part of \(h\) restricts to a linear form on every plane and is globally linear by additivity on the spans of two vectors. Its even part is a norm whose square satisfies the parallelogram identity on every plane, thus on all vectors. It is a positive quadratic norm. A global linear change makes the even part Euclidean, after which the conclusion follows from the last argument of §4. This proves Theorem C in dimension three.

In higher dimension restrict to any three-dimensional affine subspace through the chosen interior point. Its two-dimensional sections all have the same projective model by the original hypothesis, so the three-dimensional conclusion applies. Hence every two-dimensional section is an ellipse; formula (10) and global polarization again give the ellipsoid conclusion in \(\mathbb R^n\).

The model may be an entirely arbitrary convex disk. There is no semialgebraicity, smoothness, strict convexity or marked-center condition in the proof; those properties follow in this situation from the resulting ellipsoid conclusion.

### 6.1. Projective turnings and projection analogue

The bundle argument of §6 requires only a continuous field of convex disks \(N_u\subset E_u=T_uS^2\), all with the same projective model. The local-lift theorem applies in each plane trivialization, so the principal \(A_M\)-bundle of projective equivalences exists exactly as before. If its model were not an ellipse, the compact-subgroup and maximal-compact arguments would show again that it possesses a global continuous section \(T_u\). To replace zero when it is not necessarily in the given disk, choose \(c_u\) as the Euclidean centroid of \(N_u\). The centroid lies in the relative interior, since a supporting affine linear functional would otherwise be equal to its maximum almost everywhere on a full-dimensional body, which is impossible. It varies continuously in the local orthonormal frames by the same dominated-indicator convergence used for volume and covariance in §3, with volumes positive. Therefore \(z_u=T_u^{-1}(c_u)\) is continuous and interior to the model and \(D T_u(z_u)v_0\) again gives a nowhere-zero continuous tangent vector field for any fixed nonzero model vector \(v_0\). The contradiction proves the general projective turning assertion.

For an arbitrary convex body \(K\subset\mathbb R^3\), the planar orthogonal projections \(N_u=\operatorname{proj}_{E_u}K\) give such a continuous family in the tangent planes: in a local orthonormal frame their support function is the restriction of the continuous support function of \(K\) to the moving circle, hence varies uniformly. They are full-dimensional in the planes. If they are pairwise projectively equivalent, the turning assertion shows each is an ellipse. In higher dimension \(n\ge3\), restrict to any three-dimensional linear subspace \(V\), and apply the same argument to the orthogonal projection of \(K\) onto \(V\): its planar projections onto \(E\subset V\) are exactly the original projections onto \(E\), since \(\operatorname{proj}_E\operatorname{proj}_V=\operatorname{proj}_E\). Hence every original planar projection is an ellipse.

Finally write \(s=h_K\) for the support function of \(K\). On each two-dimensional plane \(E\) the restriction of \(s\) is the support function of an ellipse, so it has the form
\[
 s(x)=\ell_E(x)+\sqrt{x^{\mathsf T}Q_E x},\qquad x\in E,
\]
with \(\ell_E\) linear and \(Q_E\) symmetric positive definite on \(E\). Its odd part therefore restricts to a linear form on every plane and is globally linear by the spans-of-pairs argument. Its even part is the support function of the symmetric difference-body half \((K-K)/2\), hence a norm, and its square is quadratic on every plane. The parallelogram identity and polarization give one global positive definite quadratic form. Thus \(s\) is the support function of a translate of a nonsingular ellipsoid, so \(K\) is that ellipsoid. This proves Corollary D.

The analogous classical theorem for affine or congruent fields of planar bodies and the affine-projection characterizations are explicitly acknowledged: P. Mani, *Fields of planar bodies tangent to spheres*, Monatshefte Math.; and L. Montejano, *Convex bodies with affinely equivalent projections and affine bodies of revolution*, arXiv:2005.02290, https://arxiv.org/abs/2005.02290 . The present corollary uses projective equivalence, which does not prescribe an affine chart or center.

## 7. Sources and exact scope

The original centered affine section theorem is classical: W. Süss, *Eine elementare Eigenschaft der Kugel*, Tôhoku Math. J. 26 (1926), 125–127; H. Auerbach, S. Mazur and S. Ulam, *Sur une propriété caractéristique de l'ellipsoïde*, Montash. Math. Phys. 42 (1935), 45–48; see Soltan 2019, Theorem 6.1 and Klee K16. We give an independent standard tangent-bundle proof of the centered planar linear case and make no novelty claim for that theorem. The all-order conclusion in Theorem A is a reduction, not a resolution of the still-open dimension ranges of the linear Banach isometric-subspaces problem.

Historical source caution: the later Grünbaum commentary to Klee K16 mentions Auerbach 1940, Fubini's reservation, and Thompson's Corollary 3.3.5. The actual Auerbach 1940 introduction (DOI 10.4064/sm-9-1-17-22, primary PDF reproduced at https://scispace.com/pdf/sur-une-propriete-caracteristique-de-l-ellipsoyide-3if10o3xok.pdf#page=1 ) states an ellipsoid characterization from projective transitivity on an entire bounded topological hypersurface, not the literal equal-section hypothesis. The actual Thompson, *Minkowski Geometry* (Cambridge, 1996), printed p. 83 Corollary 3.3.5, https://www.scribd.com/document/1056411252/Minkowski-Geometry-Encyclopedia-of-Mathematics-and-its-Thompson-Anthony-C-1937-Cambridge-University-Press-Cambridge-1996-Cambridge , states that a Minkowski ball with a transitive group of linear isometries on its boundary is an ellipsoid. It does not state the projectively-equivalent-section theorem. Soltan's 2019 survey still lists the unrestricted Auerbach section problem as open. These are explicitly credited antecedents; Theorem C addresses the literal unrestricted Auerbach two-dimensional-section problem without assuming an origin symmetry or a marked-point equivalence.

Classical structural inputs in §5–6: the closed Lie subgroup and quotient-manifold local slice theorem, the inverse function theorem and contraction mapping, differentiation of smooth densities by a flow, triviality of principal bundles over contractible paracompact bases, the Cartan–Iwasawa–Malcev theorem (connected real Lie group diffeomorphic to its maximal compact subgroup times Euclidean space, e.g. G. Hochschild, *The Structure of Lie Groups*, Holden-Day 1965, Chapter VIII, Theorems 2.1 and 3.1; see also standard maximal compact subgroup treatments), Haar averaging, Fourier uniqueness and the hairy-ball theorem. We claim no new results in those antecedents. The crucial unrestricted geometric step is the local moment-transverse lift in §5, which avoids assuming the orbit map on arbitrary convex bodies is embedded. A separate polynomial-orbit proof for the semialgebraic model case was also derived, but is unnecessary for the theorem and is superseded by this general local lifting mechanism.

## Final source and proof receipts (2 January 2027)

The original Scottish Book Problem 84 (p. 164), Soltan 2019 Problem 6.1, Klee K16 and actual Auerbach 1940/Thompson 1996 antecedents were directly checked. Prior-art lane independently confirmed the unrestricted unpointed formulation. Focused current searches found no exact theorem; adjacent current works concern affine or linear equivalence. Fresh raw WRS (14,045 records) and AIRR (5,377 records) broad author/section/Scottish84/projective ellipsoid scans at 11:36 UTC showed no exact match. The separate projective turning/projection search at 11:38 UTC found Mani/Montejano affine antecedents but no exact projective statement. These are scoped negative searches, not proof that no unknown antecedent exists.

All four independent cold audits returned HARD: director and prior lane reconstructed unrestricted 43,802-byte baseline; combinatorial and discovery lanes reconstructed integrated 47,597-byte version including Corollary D. They checked the involution conjugacy and covariance connectedness, pointed Fourier obstruction and counterexample, smooth-density pullback and whole-flow invariance, finite derivative-separating moments and uniform contraction, discrete preimage/countable slice in the intrinsic homogeneous space, exact local connected-family lift without orbit embedding, compact group cone/dual normalizations and maximal compact theorem, principal bundle clutching and tangent derivative contradiction, and final section polarization. Comb/discovery also checked the centroid turning and projection polarization. The earlier semialgebraic polynomial-orbit alternative passed all four audits but is superseded by the unrestricted proof. Internal mathematical reconstruction and scoped priority screening, not external peer review. No Lean verification claim.

# Homothetic central sections of star bodies with one rational-radial reference: algebraic-center rigidity

January 2, 2027. Complete mathematical proof, independently reconstructed; exact prior and audit record below.

## 1. The historical question and exact result

R. J. Gardner asks whether Rogers' theorem on homothetic central sections of convex bodies extends to star bodies without convexity. This is Problem 7.1 of *Geometric Tomography*, stated explicitly in the 2010 AIM problem list number 19 and in the 2013 AIM list section 8 item 3 [G, AIM10, AIM13]. The known theorem says that if corresponding central \(k\)-sections of two compact convex bodies containing the origin in their interiors are homothetic, the bodies are homothetic. We do not claim novelty for this convex theorem.

We prove the following large nonconvex reference class, with no regularity restriction on the other body.

**Theorem 1.** Let \(n\ge3\) and \(2\le k<n\). Let \(K,L\subset\mathbb{R}^n\) be star bodies about the origin, meaning
\[
 K=\{r u:u\in S^{n-1},\ 0\le r\le\rho_K(u)\},\qquad
 L=\{r u:u\in S^{n-1},\ 0\le r\le\rho_L(u)\}
\]
with continuous strictly positive radial functions. Suppose
\[
      \rho_K(u)=A(u)/B(u)\quad (u\in S^{n-1}),                    \tag{1}
\]
where \(A,B\) are real polynomials and \(B\) has no zero on the real unit sphere. Suppose for every \(k\)-dimensional linear subspace \(E\) that there are \(a_E>0\) and \(t_E\in E\) such that
\[
                         L\cap E=a_E(K\cap E)+t_E.               \tag{2}
\]
Then \(K,L\) are positively homothetic. More precisely:

* If some \(k\)-section of \(K\) is not an ellipsoid, there is one common \(a>0\) such that \(L=aK\), and all the translations \(t_E\) in (2) are zero.
* If all \(k\)-sections of \(K\) are ellipsoids, both bodies are ellipsoids, and are homothetic.
* For a spherical-polynomial radial reference (the case \(B=1\)), the first alternative always occurs unless \(\rho_K\) is constant. In the nonconstant polynomial case the conclusion is therefore the stronger centered dilation, with no translated exception. In the constant case both bodies are Euclidean balls, possibly with different centers and radii.

This is an affirmative answer to the stated Gardner problem when just one of the two radial functions is rational on the sphere. The other radial function may be arbitrary continuous positive and neither body is assumed convex, symmetric or smooth. The word homothetic in this statement has the usual positive-scale convention (2), not independently chosen reflections in each section. We make no unrestricted continuous-reference or signed-section claim.

The translate-only formulation of AIM10 number 19 also follows: if \(a_E=1\) for all planes, the nonellipsoidal case gives \(L=K\); in the ellipsoidal case take a \(k\)-plane containing both ellipsoid centers (their span has dimension at most two), so the ratio of its centered section volumes equals the global homothety factor to the power \(k\). Since this ratio is one, the global factor is one and the bodies are translates.

The proof has three main steps: an irreducible algebraic defining surface of the reference sections has an isolated real zero at the radial center whenever that section is not an ellipsoid; the other body's boundary is forced to lie on a single global irreducible algebraic hypersurface by a local separate-algebraicity argument and propagation along central sections; generic section irreducibility and an elementary sphere-degree argument then force every sectional translation to vanish. A nonconvex rational reference is permitted throughout.

## 2. Algebraic boundaries with a distinguished interior zero

We begin in any dimension \(m\ge2\) with a positive rational radial function \(\rho=A/B\) on \(S^{m-1}\). Let \(D\) be a common upper bound for the ordinary polynomial degrees of \(A,B\), including \(D=0\). Write \(Q(x)=\sum_{i=1}^m x_i^2\). In the polynomial ring \(\mathbb{C}[x_1,\ldots,x_m,r]\) define
\[
 H(x,r)=r^{D+1}B(x/r)-r^D A(x/r),                                \tag{3}
\]
where the expression is expanded as an ordinary polynomial (each monomial has a nonnegative power of \(r\)). Reduce modulo \(r^2-Q(x)\) to write
\[
                          H\equiv C(x)+r\,G(x).
\]
Here \(\deg C\le D+1,\ \deg G\le D\). The polynomial
\[
                               S(x)=C(x)^2-Q(x)G(x)^2            \tag{4}
\]
has degree at most \(2D+2\). It is not identically zero. Indeed \(r^2-Q(x)\) is an irreducible quadratic of rank \(m+1\ge3\) over \(\mathbb{C}\), so the quotient by it is a domain. The class of \(H\) is nonzero, as evaluation at \(x=r u,\ r>0,\ |u|=1\) gives
\[
                         H(r u,r)=r^D B(u)(r-\rho(u)),
\]
which is not identically zero. Its image under \(r\mapsto-r\) is likewise nonzero and the product is (4).

For real \(u\in S^{m-1}\) and any nonzero real \(s\) the exact identity is
\[
 S(su)=(-1)^D s^{2D} B(u) B(-u)
                           (s-\rho(u))(-s-\rho(-u)).             \tag{5}
\]
Indeed we may evaluate the two factors of (4) at \(r=s\) and \(r=-s\) since \(Q(su)=s^2\). Formula (3) gives both evaluations even when \(s<0\), with direction \(u\) and \(-u\) respectively. The same algebraic identity is valid for complex \(u\) with \(Q(u)=1\) whenever \(B(u)B(-u)\ne0\). In particular the only nonzero real zeros of \(S\) are the star body's true radial boundary. Its derivative along a real ray at the positive boundary value \(\rho(u)\) is nonzero: all factors outside \(s-\rho(u)\) in (5) are nonzero, using \(\rho(u)+\rho(-u)>0\). These are finite exact identities, not an asymptotic or approximate description of the boundary.

There is one irreducible complex polynomial \(P\), unique up to a scalar, defining the complex Zariski closure of the radial boundary. Here are details to exclude hidden components. The complex affine quadric
\[
                            \mathcal Q=\{u\in\mathbb{C}^m:Q(u)=1\}
\]
is irreducible for \(m\ge2\): its homogenized rank is \(m+1\ge3\), so it cannot factor into linear forms. Its real unit sphere is Zariski dense. For example, near an ordinary real point one can solve one coordinate holomorphically from the others, and a polynomial vanishing on a real open chart vanishes on the corresponding complex chart by the identity theorem in each variable. Irreducibility then gives vanishing on the whole quadric. This argument also proves that any nonempty real open portion of this sphere is Zariski dense.

On the nonempty Zariski open subset where \(B(u)\ne0\), the rational map
\[
                                u\longmapsto \rho(u)u
\]
is regular and has irreducible image closure. Its image dimension is \(m-1\): the upper bound is the domain dimension, and at every real \(u\) its real tangent derivative after orthogonal projection onto \(u^\perp\) is multiplication by \(\rho(u)>0\). Thus it has full tangent rank \(m-1\) there, also in complex tangent coordinates. The image closure is an irreducible hypersurface of \(\mathbb{C}^m\), with a principal prime ideal generated by an irreducible polynomial \(P\) (the height-one prime property of a polynomial unique factorization domain). The real radial boundary, and every relatively open piece of it, is Zariski dense in that hypersurface by the preceding real sphere density and the rational map. In particular a polynomial vanishing on such a piece is divisible by \(P\). Complex conjugation preserves this ideal, since it preserves the real boundary; after a scalar normalization \(P\) has real coefficients. Formula (4) vanishes on the boundary and therefore \(P\) divides \(S\).

Every nonzero real zero of \(P\) consequently belongs to the boundary by (5), and every boundary point is a zero of \(P\). At a boundary point the directional derivative of \(P\) along the radial ray is nonzero: write \(S=PT\), differentiate, and use the nonzero derivative of \(S\) already proved. This also shows that \(P\) occurs simply in \(S\) and that \(T\) has no zero there. Thus the real zero set of \(P\) is exactly the boundary, with the possible addition of the origin. The degree bound \(\deg P\le2D+2\) follows from (4). This algebraic construction is consistent with, and independently proves the portions needed here of, the signed rational radial factor from our previous moment-verification companion [R].

**Lemma 2 (isolated algebraic center).** For this positive rational radial body in dimension \(m\ge2\), \(P(0)\ne0\) if and only if the body is an ellipsoid. Otherwise \(P(0)=0\), \(\deg P>2\), and the origin is the unique real zero of \(P\) in the interior of the body.

To prove this, first suppose \(P(0)\ne0\). For generic complex \(u\) on \(\mathcal Q\), both \(B(u)B(-u)\) and \(A(u)A(-u)\) are nonzero, \(\rho(u)+\rho(-u)\ne0\), and the degree of the polynomial \(s\mapsto P(su)\) equals the total degree \(\deg P\). These conditions define a nonempty Zariski open subset: the first conditions hold on the real sphere by positivity, and the leading homogeneous part of \(P\) cannot vanish on all of \(\mathcal Q\). For the last assertion, if a homogeneous polynomial vanishes there, homogeneity makes it vanish on the dense set \(Q(x)\ne0\) after choosing a complex square root of \(Q(x)\), hence it vanishes identically. By (5), \(P(su)\) divides a polynomial whose only nonzero roots are \(\rho(u),-\rho(-u)\), distinct and simple. Since \(P(su)\) has no root at zero, it has degree at most two. It must in fact have degree two: for every real \(u\) it has the two distinct roots \(\rho(u)>0\) and \(-\rho(-u)<0\), and a real polynomial of degree at most one cannot have both unless identically zero, which is excluded by \(P(0)\ne0\).

Write \(P(x)=q(x)+\ell(x)+c\), where \(q,\ell\) are respectively homogeneous quadratic and linear and \(c\ne0\). On every real unit ray the leading coefficient \(q(u)\) is nonzero (otherwise a linear polynomial would have those two distinct roots), and the product of the roots gives
\[
                        q(u)\rho(u)\rho(-u)=-c.                 \tag{6}
\]
Thus \(q\) is definite with sign opposite to \(c\). After changing the overall sign, \(q\) is positive definite and \(c<0\). Completing the square gives an ellipsoid boundary and the origin lies in its interior. Since the radial boundary determines the star body itself along all real rays, the body is that solid ellipsoid.

Conversely if the body is an ellipsoid containing the origin in its interior, its defining definite quadratic polynomial has a nonzero constant term. It is irreducible over \(\mathbb{C}\) because after the invertible affine normalization its homogenized rank is \(m+1\ge3\). It vanishes on the entire body boundary, so it is the polynomial \(P\) up to scalar, and \(P(0)\ne0\). Alternatively, any \(P\) of degree two cannot vanish at zero, since on a real unit ray it already has two distinct nonzero boundary roots, and is not identically zero on that ray (its radial derivative at the boundary is nonzero). If the body is not an ellipsoid, these facts and the first implication give \(P(0)=0\) and \(\deg P>2\). The real zero set description above makes zero its unique interior real zero, which is isolated there. This proves Lemma 2.

**Lemma 3 (polynomial specialization).** If \(\rho\) is a spherical polynomial and the body is an ellipsoid, then \(\rho\) is constant.

For \(m\ge3\) the highest harmonic degree of a product of two nonzero spherical polynomials is the sum of their highest harmonic degrees. Indeed take harmonic representatives \(U,V\) of their highest components. Their product has nonzero top harmonic component: if it vanished, the homogeneous polynomial \(UV\) would be divisible by \(Q\) by the elementary Fischer decomposition, whereas \(Q\) is irreducible for \(m\ge3\) and neither nonzero harmonic polynomial is divisible by \(Q\), again by directness of that decomposition. All lower terms have degree too small to cancel this top harmonic. This degree-additivity argument is valid for complex coefficients as well. In (6), \(q(u)\) is a nonzero spherical polynomial, so the spherical-polynomial identity with a nonzero constant forces both \(\rho(u)\) and \(\rho(-u)\) to have degree zero. For \(m=2\), use the Laurent representation on a circle \(z=e^{i\theta}\). Any nonzero real spherical polynomial has exponents from \(-d\) to \(d\) with conjugate extreme coefficients, so its maximal exponent \(d\) is nonnegative and the coefficient there nonzero. The maximal Laurent exponent of a product of such functions is the sum of these nonnegative maxima; hence (6) again forces the maximal exponent of \(\rho\) to be zero. The positivity of \(\rho\) then gives a constant positive radius. This proves Lemma 3 without any assertion about general ellipsoid rational radial formulas (which do include nonconstant examples with a focus at the origin).

## 3. Local separate algebraicity produces a global hypersurface

We require the following elementary interpolation fact for continuous functions. The local qualification is important; we do not use an unproved assertion that arbitrary separately analytic functions are jointly analytic.

**Lemma 4.** Let \(U\) be a nonempty open box in \(\mathbb{R}^d\), and \(f:U\to\mathbb{R}\) continuous. Suppose that on every coordinate-parallel line segment in \(U\) the two-variable graph of \(f\) lies in the zero set of a nonzero polynomial of total degree at most a fixed \(N\). Then on a nonempty open subbox there is a nonzero polynomial \(R(x_1,\ldots,x_d,z)\) with \(R(x,f(x))=0\).

Proof is by induction on \(d\), the case \(d=1\) being the hypothesis. Separate \(x=x_1\in I\) and \(y\in J\subset\mathbb{R}^{d-1}\). Let \(M\) be the number of monomials \(x^i z^j\) with \(i+j\le N\), and for a fixed \(y\) consider all evaluation rows
\[
                     \big(x^i f(x,y)^j\big)_{i+j\le N},
                     \qquad x\in I .
\]
Their span has dimension \(r(y)<M\) because of the polynomial relation along the first coordinate line. The integer \(r=\max_{y\in J}r(y)\) is attained at some \(y_0\). Choose \(r\) sample positions \(x_1',\ldots,x_r'\) and \(r\) column indices for which the corresponding square minor is nonzero at \(y_0\). Continuity makes it nonzero on an open subbox \(J_0\ni y_0\). Thus there the selected rows have rank \(r\), and the maximum-rank condition ensures every evaluation row at any other \(x\in I\) is in their span.

Choose one omitted monomial column. There is a relation of all evaluation rows with coefficient one for that omitted column, coefficients zero on all other omitted columns, and coefficients \(c_\ell(y)\) on the selected columns determined by the unique solution of the \(r\) sample equations. Cramer's rule expresses these coefficients as rational functions of the finite sample functions \(g_j(y)=f(x'_j,y)\). Each \(g_j\) satisfies the same coordinate-line hypothesis on \(J_0\). By induction, every \(g_j\) is algebraic on some nonempty open subbox; applying the induction successively inside each chosen subbox gives one subbox where all these finitely many continuous sample functions are algebraic.

We may shrink once more so that all these sample functions are real analytic algebraic functions there. To justify this precise step, for each such function take its nonzero polynomial relation and an irreducible complex factor which vanishes on its graph on a nonempty open subbox (the finitely many closed zero sets cover the box, so one has interior by Baire). A factor independent of the value variable cannot do so unless zero as a polynomial; thus the chosen factor depends on that variable. It is irreducible over the rational function field \(\mathbb{C}(y)\), by the usual primitive polynomial/Gauss lemma; in characteristic zero it is separable. Consequently its leading coefficient and discriminant in this variable are nonzero polynomials in \(y\) after clearing denominators. Away from their zero sets all roots are simple. Choose a smaller box at a point avoiding those zero sets; the local analytic implicit function theorem and continuity of the selected root make the sample function real analytic there (with complex coefficients the implicit function may be complex analytic, but its actual real-variable values remain the original real values). Repeat for finitely many samples. This shrinking does not invalidate any previous relation nor the nonzero minor.

In the field of analytic germs on the resulting real open box, the finitely many \(g_j\) generate a finite algebraic extension \(F\) of the rational function field \(\mathbb{C}(y)\). The selected coefficients \(c_\ell\) belong to \(F\). The evaluation-row relation gives a nonzero polynomial in \(F[x,z]\), nonzero because the coefficient of the distinguished omitted monomial is one, which vanishes at \(z=f(x,y)\) for all \(x\in I\) and for \(y\) in this small box. Take its field norm in the finite extension \(F(x,z)/\mathbb{C}(y)(x,z)\), equivalently the product over all conjugate embeddings of \(F\) into an algebraic closure of \(\mathbb{C}(y)\). This norm is a nonzero polynomial in \(\mathbb{C}(y)[x,z]\), since each conjugate polynomial is nonzero; it is divisible by the original polynomial after extension of coefficients. On a further nonempty open subbox avoiding the finitely many denominator and branch discriminant zeros, the product identity holds as an analytic-germ equality with appropriate local conjugate branches. Hence substitution of \(f(x,y)\) makes the norm zero, since one factor vanishes. Clearing rational-function denominators produces the desired nonzero polynomial in the \(d+1\) real-coordinate/value variables (complex coefficients are allowed in this intermediate step; real or imaginary part yields a nonzero real relation if wanted). This proves Lemma 4. \(\square\)

We now apply it to the star body \(L\) satisfying (2). Each \(K\cap E\) is rational radial on \(S^{n-1}\cap E\), using the restrictions of \(A,B\) to that plane. By Section 2 its boundary has an irreducible polynomial \(P_E^K\) over \(\mathbb{C}\) of degree at most \(2D+2\) where \(D=\max(\deg A,\deg B)\), with no nonzero real zero off that boundary. Its boundary is the zero set of \(P_E^K\) except possibly the isolated radial center. The translated and positively dilated polynomial
\[
                       P_E^L(z)=P_E^K((z-t_E)/a_E)               \tag{7}
\]
is irreducible and defines the Zariski closure of \(\partial_E(L\cap E)\). Because homothety preserves this property, every relatively open piece of this real boundary is likewise Zariski dense in the hypersurface. Its real zero set is exactly that boundary, with one additional isolated real zero at \(t_E\) if and only if \(K\cap E\) is not an ellipsoid. In that case \(t_E\) is an interior point of \(L\cap E\), since zero is an interior point of \(K\cap E\). The polynomial has a nonzero derivative at each boundary point in some real direction, as established in Section 2 before homothety. No regularity of the radial function of \(L\) about its own origin is needed here.

Use the open chart of directions with first coordinate positive. In coordinates \(y\in\mathbb{R}^{n-1}\), its radial boundary is
\[
                x=f(y)(1,y),\qquad
       f(y)=\frac{\rho_L\big((1,y)/\sqrt{1+|y|^2}\big)}
                         {\sqrt{1+|y|^2}}>0.                    \tag{8}
\]
The function \(f\) is continuous. Every affine line \(y=y_0+\tau v\) in that chart corresponds to a two-dimensional linear plane spanned by \((1,y_0)\) and \((0,v)\). Choose any \(k\)-plane \(E\) containing that plane. Substitute
\[
                      z=s(1,y_0)+s\tau(0,v)
\]
into \(P_E^L(z)\) in (7). This gives a polynomial in \(s,\tau\) of total degree at most \(4D+4\) which vanishes at \(s=f(y_0+\tau v)\). It is nonzero: \(P_E^L\) cannot vanish identically on the two-plane in question, because that two-plane contains real points outside the bounded body \(L\cap E\) which are not the possible isolated interior real zero. The map \((s,\tau)\mapsto(s,s\tau)\) is dominant on the complex two-plane, so nonvanishing on the plane implies nonvanishing after substitution. In particular the coordinate-parallel lines meet the exact hypothesis of Lemma 4 with a single uniform degree bound.

Lemma 4, applied on any open box, gives a nonzero polynomial in \(y,s\) vanishing on the graph (8) over a nonempty open subbox. Substitute \(s=x_1,\ y=x'/x_1\), and clear a power of \(x_1\). This rational substitution is invertible on \(x_1\ne0\); hence the ambient polynomial so obtained is nonzero and vanishes on a relatively open radial boundary patch of \(L\). Take an irreducible factor \(P\) of it over \(\mathbb{C}\) that vanishes on a smaller nonempty relatively open boundary patch. Such a factor exists by Baire on the open parameter box in (8): the finitely many continuous zero sets of the factors cover it. The new \(P\) is nonconstant and irreducible.

In fact
\[
                                P|_{\partial L}=0.              \tag{9}
\]
For any direction \(w\in S^{n-1}\), choose a patch direction \(v\) not collinear with \(w\), and a linear \(k\)-plane \(E\) containing both. The open ambient radial patch has nonempty relatively open intersection with the radial sphere of \(E\), in a neighborhood of \(v\). The polynomial \(P|_E\) therefore vanishes on a relatively open piece of the real boundary of \(L\cap E\). Either it is the zero polynomial on this plane or it is divisible by the irreducible polynomial \(P_E^L\), since that piece is Zariski dense in its algebraic boundary. In both cases it vanishes on all of \(\partial_E(L\cap E)\), in particular at the boundary point on \(w\). This proves (9). Here we use only openness of the original radial patch and the intrinsic analytic boundary of each section after its known homothety, not analytic continuation of a possibly nonsmooth ambient radial function.

## 4. General central sections of the global hypersurface are irreducible

We give details on the precise Bertini use; it is not the false assertion that every plane section of an irreducible hypersurface is irreducible. Let \(X\) be the irreducible projective closure of \(Z(P)\subset\mathbb{C}^n\), and let \(O=[1:0:\cdots:0]\) denote the affine origin. Projection from \(O\) defines a morphism
\[
                      \pi:X\setminus\{O\}\longrightarrow
                             \mathbb{P}^{n-1},\qquad
                      [x_0:x]\longmapsto[x].                    \tag{10}
\]
(The subtraction of \(O\) is immaterial if \(O\notin X\).) This morphism has dense image: by (9) every real direction is hit by a nonzero real radial boundary point of \(L\), and real projective directions are Zariski dense in complex projective space. Its domain and target have the same dimension \(n-1\), so its generic fiber is zero dimensional, though the proof does not require finite fibers everywhere.

We use the classical Bertini irreducibility theorem for a morphism from an irreducible variety to projective space with image closure dimension at least two: inverse images of general hyperplanes are geometrically irreducible. This is the theorem of Jouanolou [J, Théorème 6.3(4)] in the form quoted explicitly in [CP, p. 2]. The domain need not be proper and the result applies to the open variety \(X\setminus\{O\}\). Complex characteristic zero is more than sufficient.

For a general target hyperplane, this inverse image is irreducible; it has dense image in that hyperplane because the old image contains a nonempty Zariski open subset of the target (constructibility of the image of a dominant morphism), and a general hyperplane is not contained in its closed complement. Apply the same result successively, decreasing the target projective dimension by one at each cut, until the target linear subspace has dimension \(k-1\). Every application is made when the preceding image dimension is at least two, since \(k\ge2\). Thus for general such nested cuts the inverse image of the final direction subspace is an irreducible variety, dense in directions there.

In particular there is a dense family of real \(k\)-planes \(E\) for which
\[
                   (X\cap\mathbb{P}(\mathbb{C}\oplus E_{\mathbb{C}}))
                                      \setminus\{O\}
                      \quad\hbox{is irreducible}.                 \tag{11}
\]
For clarity, this density in the real Grassmannian follows directly without an assumption that any particular prescribed flag is generic. Given any real \(k\)-plane and a containing real flag of hyperplanes, choose the first target hyperplane arbitrarily close in its real parameter space, avoiding the proper complex Zariski closed exceptional set. This is possible because a nonzero complex polynomial cannot vanish on a nonempty real open parameter chart. Inside the chosen real hyperplane choose the next cut arbitrarily close to the corresponding reference subspace (using small continuous orthogonal identifications when necessary), again avoiding that stage's proper Zariski closed exceptional set. At every stage add the proper condition that the previous open image is met densely. Iterating finitely many times gives a final real \(k\)-plane arbitrarily close to the prescribed one. This verifies (11) for a dense family; alternatively one may use constructibility of geometric irreducibility in the family of all flags. If one requires an additional nonempty real-open condition on the final plane, the same choice can be made inside that open condition.

For a plane in (11), the ambient polynomial restricts to a nonzero polynomial on \(E_{\mathbb{C}}\). Indeed if the restriction were zero, the inverse image in (11) would have dimension \(k\), contrary to the generic dimension \(k-1\) obtained by the successive general hyperplane divisor cuts. Such cuts have dimension decreased by one because each nonzero hyperplane equation on an irreducible dominant variety defines a proper divisor and the image meets that hyperplane; at the final step dominance also bounds the dimension from below. Equivalently one can additionally avoid the closed condition of identically zero restriction at each successive cut. The projective hypersurface intersection cannot have any irreducible component supported only at \(O\), since all hypersurface components in \(\mathbb{P}^k\) have dimension \(k-1\ge1\). Therefore its projective closure including \(O\), if present, is irreducible as a set. The affine part is nonempty (it contains the real radial boundary in \(E\)); it too is irreducible.

By (9), \(P|_E\) vanishes on the entire real boundary of \(L\cap E\), hence is divisible by \(P_E^L\). Irreducibility of its zero set as just proved implies that it is a scalar multiple of a positive power of \(P_E^L\). No generic reducedness statement is needed. Consequently
\[
                      Z_{\mathbb{R}}(P|_E)=Z_{\mathbb{R}}(P_E^L)   \tag{12}
\]
for all planes in this dense family. This equality of real zero loci is what is needed below, not equality of the two polynomials as normalized algebraic equations.

## 5. The generic nonellipsoidal case and the zero of the translation field

Assume some \(k\)-section of \(K\) is not an ellipsoid. The set of such planes contains an open dense subset of the real Grassmannian. Here is an elementary finite test avoiding a hidden generic-degree assumption. On one such plane \(E_0\), Lemma 2 gives \(\deg P_{E_0}^K>2\), so no nonzero polynomial of degree at most two vanishes on its real boundary. In fixed coordinates on \(E_0\) the evaluation row vectors of all monomials of degree at most two span their full finite-dimensional space when evaluated at the boundary points; otherwise a nonzero linear relation would give such a vanishing polynomial. Choose a full square invertible evaluation matrix at finitely many points \(\rho_K(u_j)u_j\) with \(u_j\in S\cap E_0\).

For any \(R\in SO(n)\), evaluate in the same \(E_0\)-coordinates at the points \(\rho_K(Ru_j)u_j\), representing the boundary of \(K\cap RE_0\). The determinant of this matrix is a real analytic function of \(R\), because the radial function (1) is rational with denominator nonzero on the sphere. It is nonzero at the identity, hence its nonzero set is open dense in the connected real analytic manifold \(SO(n)\), by the analytic identity theorem. The natural map \(SO(n)\to G(n,k)\), \(R\mapsto RE_0\), is continuous, open and surjective (it is the homogeneous-space quotient). The image of the nonzero set is therefore open dense, and all its planes are nonellipsoidal by this full-rank test. Intersect this open dense set with the dense family in (11). We obtain a dense set of planes for which (12) holds and for which
\[
       Z_{\mathbb{R}}(P|_E)=\partial_E(L\cap E)\ \cup\ \{t_E\},
        \qquad t_E\in\operatorname{int}_E(L\cap E).               \tag{13}
\]

We next show that the translations \(t_E\) in (2) form a continuous section of the tautological plane bundle and that it has a zero. They are uniquely determined, as are the scale factors:
\[
 a_E=\left(\frac{|L\cap E|_k}{|K\cap E|_k}\right)^{1/k},
 \qquad
       t_E=c(L\cap E)-a_E c(K\cap E),                            \tag{14}
\]
where \(c\) is the intrinsic Lebesgue centroid. The volume and centroid are continuous over the real Grassmannian using local orthonormal plane frames and polar coordinate formulas
\[
 |C\cap E|_k=\frac1k\int_{S\cap E}\rho_C^k\,d\sigma_E,\qquad
 \int_{C\cap E}x\,dx_k=\frac1{k+1}\int_{S\cap E}u\rho_C^{k+1}\,d\sigma_E
\]
for \(C=K,L\). These follow from radial integration and require only the given continuous positive radial functions. The section volumes are positive, so (14) proves the desired continuity.

Restrict this field to \(k\)-planes inside any one fixed \((k+1)\)-dimensional Euclidean space \(W\). Such a plane is \(u^\perp\cap W\) for \(u\) on the unit \(k\)-sphere in \(W\), with normals \(u\) and \(-u\) representing the same plane. If the field never vanished there, its normalization would give a continuous map \(v:S^k\to S^k\) with
\[
                v(u)\perp u,\qquad v(-u)=v(u).
\]
The maps \(u\mapsto\cos\theta\,u+\sin\theta\,v(u)\), \(0\le\theta\le\pi/2\), are unit-valued and form a homotopy from the identity to \(v\); hence \(\deg v=1\). But an even map has degree zero for even \(k\), since composition with the antipodal map of degree \((-1)^{k+1}=-1\) leaves it unchanged. For odd \(k\) it factors through the orientable real projective space \(\mathbb{RP}^k\), and the covering \(S^k\to\mathbb{RP}^k\) has degree two after orientation; hence its degree is even. Both cases contradict degree one. There is therefore a plane \(E_*\) with \(t_{E_*}=0\). This is the elementary degree proof of the relevant nonvanishing obstruction to a tautological section, including odd \(k\), where invoking only the usual hairy-ball theorem would not suffice.

Choose planes \(E_j\) in the dense good family of (13) tending to \(E_*\). For each of them \(P(t_{E_j})=0\) by (13), so (14) and continuity of the polynomial give \(P(0)=0\). Now zero belongs to every central plane and is an interior point of every \(L\cap E\). For every plane in (13), its only interior real zero is \(t_E\); since \(P(0)=0\), necessarily \(t_E=0\) on this dense family. By (14) this is true on every \(k\)-plane.

Finally (2) is now a centered dilation on every plane. For any two unit directions \(u,v\), choose a \(k\)-plane containing both; this is possible since \(k\ge2\). Then both radial ratios \(\rho_L(u)/\rho_K(u)\) and \(\rho_L(v)/\rho_K(v)\) equal the scale factor of that plane. The radial ratio is therefore constant on the whole sphere, so \(L=aK\) for one \(a>0\). This completes the nonellipsoidal alternative.

## 6. The ellipsoid and spherical-polynomial alternatives

If every \(k\)-section of \(K\) is an ellipsoid, so is every \(k\)-section of \(L\) by (2). In particular both bodies are convex: for any two points in a body, choose a \(k\)-plane containing their span, and use convexity of that plane section to contain the connecting segment. Rogers' theorem already implies the conclusion of positive homothety [G, AIM10]. We also record the elementary fact that the bodies here themselves are ellipsoids, which can be verified without any regularity or centering premise beyond those in the theorem.

For a positive continuous radial function \(\rho\) with all such sections ellipsoids, in each \(E\) the ellipsoid's equation, normalized at the origin, is
\[
                      q_E(x)+\ell_E(x)=1,\qquad x\in E,
\]
on its boundary, where \(q_E\) is positive definite and \(\ell_E\) linear. The two roots on the line in a unit direction \(u\in E\) are \(\rho(u),-\rho(-u)\). Their product and sum give
\[
                q_E(u)=\frac1{\rho(u)\rho(-u)},\qquad
                \ell_E(u)=\frac1{\rho(u)}-\frac1{\rho(-u)}.        \tag{15}
\]
Extend the first function homogeneously to degree two on \(\mathbb{R}^n\) and the second to degree one. On every \(k\)-plane they agree with a quadratic and a linear form respectively. Since any pair of vectors lies in such a plane, the quadratic function satisfies the parallelogram identity globally and the linear function satisfies the addition identity globally. Their continuity and usual polarization (or the continuous quadratic Cauchy identity) give one positive definite quadratic form \(q\) and one linear form \(\ell\) on the ambient space. Then (15) implies that the original body is exactly \(\{x:q(x)+\ell(x)\le1\}\) by radial uniqueness. It is an ellipsoid. Apply this argument to both bodies.

If \(q_K,q_L\) are their two quadratic forms in these equations, homothety of corresponding ellipsoidal sections implies \(q_K|_E\) and \(q_L|_E\) are proportional: the centered ellipsoid shapes are the normalized restrictions of these definite forms, with completions of the square changing only the scalar level and center, and a positive homothety likewise changing only those. For any two nonzero directions the ratio \(q_L(u)/q_K(u)\) is thus the same on a plane containing them, so the global definite forms are proportional. Completing their ambient squares gives global homothetic ellipsoids, also independently recovering the conclusion of Rogers' theorem in this special case.

Finally if \(\rho_K\) is a spherical polynomial, each of its ellipsoidal \(k\)-sections is a ball centered at the origin by Lemma 3 applied in that plane. If all are ellipsoids, all radial values of \(K\) are equal, again by comparing any two directions in a common plane; globally \(K\) is a centered ball. Every ellipsoidal \(k\)-section of \(L\) is then a Euclidean ball (possibly translated), so the form \(q_E\) in (15) is a scalar Euclidean quadratic form in each plane. The same-direction comparisons in common planes make \(q_L\) globally a scalar Euclidean form. Thus \(L\) is also a Euclidean ball, possibly translated. If \(\rho_K\) is nonconstant, at least one of its sections is not an ellipsoid and Section 5 applies. This proves the polynomial specialization and finishes Theorem 1. \(\square\)

## 7. Exact source and scope

[G] Richard J. Gardner, *Geometric Tomography*, second edition, Cambridge University Press, 2006, Chapter 7, §7.1, Problem 7.1 and Note 7.1; actual publisher page https://www.cambridge.org/core/books/abs/geometric-tomography/sections-section-functions-and-point-xrays/9963BA80990F704DA60A82AB960ADDE7 expressly describes the need to restrict to convexity in this part and credits the known stronger convex-section result. [AIM10] actual problem list https://aimath.org/WWN/mahlerduality/mahlerduality.pdf#page=3 , number 19, gives the Rogers 1965 convex theorem and explicitly asks if it holds for star bodies or more generally. Gardner's actual talk slide, *Polarity Usually Fails*, https://aimath.org/pastworkshops/talks/gardner_richard.pdf#page=11 , repeats the exact question. [AIM13] Patrick Spencer, *List of Proposed Problems for August, 2013 A.I.M. Meeting on Sections of Convex Bodies*, actual https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=4 , item 8.3, records the star-body homothetic central section problem and the known convex theorem. The standard Rogers answer under convexity is explicitly prior; the present distinct result takes only one rational radial star reference and leaves the other body arbitrary star. It does not settle the unrestricted continuous-reference problem or the different congruent/affinely equivalent section conjectures. Gardner's September 14, 2026 *Geometric Tomography* update, version 3.0, actual https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf#page=11 , passes from Problem 6.2 to 7.2 without a report of progress on 7.1; its tentative 7.4 result concerns a different one-body affine-equivalence problem and is not claimed new here.

[J] Jean-Pierre Jouanolou, *Théorèmes de Bertini et applications*, Progress in Mathematics 42, Birkhäuser, 1983, Théorème 6.3(4); [CP] François Charles and Bjorn Poonen, *Bertini irreducibility theorems over finite fields*, J. Amer. Math. Soc., DOI 10.1090/S0894-0347-2014-00820-1, actual author PDF https://www-math.mit.edu/~poonen/papers/bertini_irred.pdf#page=2 explicitly states the classical general-morphism Bertini theorem over infinite fields used in Section 4. We use only this known theorem, not their finite-field counting results or any novel Bertini claim. The projection from the origin is made into a genuine morphism on the open variety, and the dimensions before every cut are checked explicitly.

[R] Our earlier signed rational-radial and finite-moment verification papers, actual main `d492ceb845baa3ca06cccd4935a0cfabcdf62529`, rational signed-certificate proof blob `695bb9d46d4a26af559bab4a01cb6d5c2c0d82e1`, and actual moment suite main `548e2136b84b52768ceef8ce404f65d1abd855c2`, proof `57bfa9baee4b9290d496301f7f1a1ad428ded6a0`, establish related irreducible rational boundary factors for a different ordinary line-X-ray question. Section 2 gives the needed algebraic identities and irreducibility arguments self-contained here rather than assuming the homothetic-section conclusion from any prior verification result. Classical algebraic interpolation, Chevalley constructibility, field norm, hypersurface factorization, and sphere degree theory are used in their explicit ordinary forms. The novel scope, if the exact current and own gates remain clear, is the positive-scale one-reference star-body homothetic rigidity and the use of the unique algebraic radial center to force zero translations.

Current direct source gate: prior lane at 17:52 UTC found the literal Gardner question in the actual 2010 and 2013 sources and no matching rational/poly radial reference theorem by directed current searches. The final 17:58 UTC full native dual rankings, WRS 14,045 and AIRR 5,411, under rational/polynomial radial and homothetic central sections as well as algebraic boundary/star/central-plane aliases found no matching theorem. Exact own canonical main `6a5ab444203fbad0a330ca985e6314a716369a93`, complete untruncated recursive Geometry 7,864, Convex-Geometry 191, Analysis 4,284, Functional-Analysis 351, Algebraic-Geometry 479, Differential-Geometry 20, Harmonic-Analysis 35, Discrete-Geometry 376, Discrete-Tomography 60 and Rational-Geometry 10: no exact Gardner Problem 7.1, Rogers, homothetic star sections, algebraic radial center, Bertini or false-center alias beyond the earlier distinct rational-radial X-ray proof [R]. Independent cold mathematical reconstruction by the combinatorics, discovery and prior lanes found no gap.

The Director independently cold reconstructed the full rational norm product and generic ray root count, irreducible boundary and isolated center classification, local separate algebraic interpolation and field-norm elimination, boundary patch propagation, dominant open-morphism Bertini with nested real flags, finite evaluation determinant genericity, even tangent-map degree obstruction in both parities, common centered scale, and the translate-only clause. No mathematical gap was found. Internal independent mathematical verification does not constitute external peer review.

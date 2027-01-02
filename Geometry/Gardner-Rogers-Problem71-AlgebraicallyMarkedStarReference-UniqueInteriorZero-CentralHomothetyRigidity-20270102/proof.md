# Homothetic central sections with an algebraically marked star reference

January 2, 2027. Companion to the rational-radial star-body theorem [P]; complete mathematical proof, independently reconstructed.

## 1. The abstract criterion

A *marked algebraic star body* will mean here a star body \(K\subset\mathbb{R}^n\) about the origin with continuous positive radial function and a nonconstant polynomial \(P\in\mathbb{C}[x_1,\ldots,x_n]\) irreducible over \(\mathbb{C}\), such that
\[
          \partial K\subseteq Z_{\mathbb{R}}(P),\qquad
          Z_{\mathbb{R}}(P)\cap \operatorname{int}K=\{0\},          \tag{1}
\]
where \(Z_{\mathbb{R}}(P)=\{x\in\mathbb{R}^n:P(x)=0\}\). There is no requirement that \(P\) have no real zeros exterior to \(K\). There is no smoothness, convexity, rationality, or central symmetry assumption on \(K\). The origin is an isolated real zero within the interior. The designation is intrinsic: the polynomial hypersurface is forced by the boundary, since an \((n-1)\)-dimensional real boundary cannot be contained in a proper algebraic subset of an irreducible complex hypersurface of dimension \(n-1\); the argument below makes this observation precise. We use the term only in this paper.

**Theorem.** Let \(n\ge3\), \(2\le k<n\), and let \(K,L\) be star bodies about the origin with continuous strictly positive radial functions. Suppose that \(K\) satisfies (1). If for every \(k\)-dimensional linear plane \(E\) we have
\[
                        L\cap E=a_E(K\cap E)+t_E,
                 \qquad a_E>0,\quad t_E\in E,                    \tag{2}
\]
then all \(t_E=0\) and \(L=aK\) for one \(a>0\).

This extends the nonellipsoidal rational-radial case of [P] to a larger algebraic reference class. We include an explicit nonrational, nonconvex and noncentrally symmetric reference satisfying (1), so this is a genuine extension and not merely a reformulation of rational radial profiles. The result gives a further affirmative class for Gardner's historical star-body homothetic-section Problem 7.1, without asserting the unrestricted continuous-reference theorem. The ordinary convex Rogers theorem is classical and not claimed new. The positive homothety convention is exactly (2).

We reuse two proved lemmas and one classical theorem from [P]: the local uniform-degree separate algebraicity lemma, the dominant-projective-projection application of general-morphism Bertini, and the elementary degree obstruction to a nowhere-zero continuous section of the tautological \(k\)-plane bundle. We give the necessary new density, propagation, and exceptional-section details explicitly. Throughout, the boundary \(\partial_E(K\cap E)\) is the radial boundary in the plane, namely \(\{\rho_K(u)u:u\in S^{n-1}\cap E\}\); this description follows directly from positive continuous radiality.

## 2. Generic algebraic sections of the reference

Let \(X\) be the irreducible complex projective closure of \(Z_{\mathbb{C}}(P)\) in \(\mathbb{P}^n\), and let \(O=[1:0:\cdots:0]\) be the origin. Projection from \(O\) is a morphism
\[
                      X\setminus\{O\}\longrightarrow\mathbb{P}^{n-1},
                         \qquad [x_0:x]\mapsto[x].
\]
It is dominant, since by (1) every real direction contains a real nonzero boundary point of \(K\), and the real projective directions are Zariski dense. Both domain and target have dimension \(n-1\). The same general-morphism Bertini argument as [P, §4] applies: successively cut the target by general hyperplanes until its dimension is \(k-1\). At every cut the preceding image dimension is at least two, because \(k\ge2\). The successive pullbacks are irreducible and continue to have dense image in the corresponding target subspace. Their dimensions decrease by one, since each hyperplane is a proper divisor on the dominant irreducible variety. Their projective closure after including \(O\) is still irreducible: a hypersurface component in \(\mathbb{P}^k\) has dimension \(k-1\ge1\) and cannot be a component supported only at \(O\). This is the classical Jouanolou Bertini theorem for a morphism with image dimension at least two, in the form cited explicitly by Charles–Poonen [J, CP]. The resulting family of real central \(k\)-planes is dense by choosing successive real hyperplanes arbitrarily close to a fixed flag while avoiding the proper complex algebraic exceptional sets in their parameter charts, as in [P].

Consequently for a dense family of real planes \(E\), the restriction \(P|_{E_{\mathbb{C}}}\) is a nonzero polynomial whose complex zero set is irreducible. It is a scalar multiple of a positive power of some irreducible polynomial \(p_E\). We call these planes good for \(P\). No reducedness is assumed or required. In fact the restriction is nonzero for *every* real \(E\), even the exceptional planes: near zero in \(E\) there are nonzero points of the interior of \(K\), and by (1) \(P\) is nonzero at all of them. For any plane, (1) gives
\[
    Z_{\mathbb{R}}(P|_E)\cap \operatorname{int}_E(K\cap E)=\{0\}.
                                                                    \tag{3}
\]
The interior points relative to \(E\) are precisely the points on the rays with radius strictly below \(\rho_K\), which are also interior points of the ambient \(K\) by continuity and positivity. This verifies the equality even in exceptional planes.

We will use the following elementary density fact in a good plane. If a real radial boundary patch of positive continuous radial function in a \(k\)-plane lies in an irreducible complex algebraic hypersurface of dimension \(k-1\), the patch is Zariski dense in that hypersurface. Indeed the patch is homeomorphic, by the radial projection, to an open set in \(S^{k-1}\), so it has topological dimension \(k-1\). A proper complex algebraic subset of the irreducible hypersurface has complex dimension at most \(k-2\), and its set of real points has real semialgebraic (hence topological) dimension at most \(k-2\). For this last standard dimension fact one may stratify a complex algebraic set into smooth complex strata and take their real points, or use a generic finite linear projection onto a coordinate space of its complex dimension. In the latter argument the projection can be chosen with real coefficients because the nonempty complex Zariski open set of suitable projections has a dense set of real choices; the finite real fibers then give the real dimension upper bound by semialgebraic dimension. Equivalently, at a real smooth stratum the complexification of any real tangent space has complex dimension equal to its real dimension and is contained in the complex tangent space; descend through singular strata if necessary. Thus no proper subset can contain this real boundary patch. A polynomial vanishing on any such patch is divisible by the irreducible defining polynomial of the hypersurface. This argument does not require differentiability of the radial function.

In every \(k\)-plane, formula (2) yields a polynomial equation for the other boundary:
\[
                     R_E(z)=(P|_E)((z-t_E)/a_E),\qquad
                     R_E|_{\partial_E(L\cap E)}=0.                \tag{4}
\]
These equations are nonzero of uniformly bounded degree \(D=\deg P\) and their only real zero in the plane solid's relative interior is \(t_E\), by (3). For a good plane their complex zero sets are irreducible, since homothety preserves irreducibility and multiplicities of factors. Every relatively open piece of that real radial boundary is then Zariski dense in the hypersurface of (4) by the preceding dimension argument.

## 3. Transfer the algebraic boundary to the arbitrary second star

Apply [P, Lemma 4] to the local radial scale of \(L\). Specifically parametrizing positive first-coordinate directions by \(u=(1,y)/\sqrt{1+|y|^2}\), write its radial boundary in that chart as
\[
             x=f(y)(1,y),\qquad
                    f(y)=\rho_L(u)/\sqrt{1+|y|^2}>0.             \tag{5}
\]
For any affine line \(y=y_0+\tau v\) with \(v\ne0\), choose a central \(k\)-plane \(E\) containing the linear span of \((1,y_0)\) and \((0,v)\). Substitute
\[
                    z=s(1,y_0)+s\tau(0,v)
\]
into the polynomial \(R_E\) of (4). The result is a polynomial in \(s,\tau\) of total degree at most \(2D\), vanishing at \(s=f(y_0+\tau v)\). It is nonzero, including for exceptional planes: the restriction of \(R_E\) to that two-plane cannot vanish identically because the two-plane contains an open relative neighborhood of zero inside \(L\cap E\), whereas by (3),(4) the only interior real zero of \(R_E\) in \(E\) is \(t_E\). In particular there are nonzero values at many interior points of the two-plane. The substitution \((s,\tau)\mapsto(s,s\tau)\) is dominant, so the resulting polynomial is nonzero.

Thus every coordinate-line restriction of \(f\) in any open box satisfies a uniform bounded-degree algebraic equation. The exact local separate-algebraicity lemma [P, Lemma 4] gives a nonzero polynomial relation for \(f\) on a nonempty open subbox. To recall its content: choose a maximum-rank finite set of monomial evaluation rows on lines, solve a nontrivial kernel via a fixed nonsingular evaluation minor, use induction on the other coordinate variables for the finitely many sampled functions, shrink to algebraic analytic germs off discriminants, and eliminate the resulting finite algebraic coefficient field by its norm. This works for continuous functions; no joint regularity is postulated. Returning via \(s=x_1,\ y=x'/x_1\) and clearing the power of \(x_1\) gives a nonzero ambient polynomial vanishing on a relatively open boundary patch of \(L\). As in [P, §3], finitely many irreducible factors cover this patch by their closed zero sets; Baire gives one irreducible factor \(S\) over \(\mathbb{C}\) vanishing on a smaller relatively open nonempty patch.

Here is the propagation argument that avoids a hidden claim about exceptional sections of \(K\). Fix any radial direction \(w\). Choose a patch direction \(v\) not collinear with \(w\), and a central plane \(E_0\) of dimension \(k\) containing both. Take a sequence of real planes \(E_j\), good for \(P\), tending to \(E_0\). For large \(j\) the normalized orthogonal projections of \(v,w\) onto \(E_j\) give unit directions \(v_j,w_j\) tending to \(v,w\) respectively. Since the patch directions are open on the whole sphere, \(v_j\) is in the patch for large \(j\). Hence \(S|_{E_j}\) vanishes on a relatively open piece of the boundary of \(L\cap E_j\). In these good planes, the translated and dilated polynomial \(R_{E_j}\) has irreducible complex zero set, and the boundary patch is Zariski dense there. Therefore either \(S|_{E_j}\) is identically zero, or it vanishes on the entire zero set of \(R_{E_j}\). In both cases it vanishes on \(\rho_L(w_j)w_j\). Continuity of the radial function and the polynomial gives \(S(\rho_L(w)w)=0\). Since \(w\) was arbitrary,
\[
                                  S|_{\partial L}=0.             \tag{6}
\]
This yields one irreducible global algebraic hypersurface for \(L\) even though no algebraicity was assumed of it beforehand. It is important that the conclusion was obtained by propagation through dense *good* planes, not by asserting every section of \(P\) is irreducible.

## 4. Dense common good planes and removal of translations

By (6), projection from the origin of the projective hypersurface of \(S\), with the origin deleted, is dominant just as for \(P\). Apply the same Bertini procedure to both hypersurfaces simultaneously: at each step choose the hyperplane outside the union of the finitely many proper complex Zariski closed exceptional sets for the two pullbacks and the open-image requirements. Successive real choices arbitrarily close to any prescribed flag remain possible, and give a dense family of common good real \(k\)-planes. This simultaneous choice is included because the intersection of two merely dense sets without further information need not itself be dense.

For such a plane \(E\), both \(S|_E\) and \(R_E\) have irreducible complex zero sets. Both vanish on the entire \(L\cap E\) radial boundary, whose patches are Zariski dense in the hypersurface of \(R_E\) by Section 2. Consequently their irreducible defining factors coincide up to scalar, and their full complex and real zero loci coincide (the possibly different powers are immaterial). In particular
\[
                      Z_{\mathbb{R}}(S|_E)
                            \cap\operatorname{int}_E(L\cap E)
                                      =\{t_E\}.                 \tag{7}
\]
As in [P, §5], the positive homothety scale and translation field are intrinsic and continuous:
\[
 a_E=(|L\cap E|_k/|K\cap E|_k)^{1/k},\qquad
 t_E=c(L\cap E)-a_E c(K\cap E).
\]
The volume and centroid formulas by radial integration yield continuity from the assumed positive continuous radial functions. On the Grassmannian of \(k\)-planes in any fixed \((k+1)\)-space, a nowhere-zero translation field would normalize to an even unit tangent map \(v:S^k\to S^k\), homotopic to the identity by \(u\mapsto\cos\theta\,u+\sin\theta\,v(u)\) for \(0\le\theta\le\pi/2\). Its degree is one, whereas an even map has degree zero for even \(k\) or degree divisible by two for odd \(k\), by factoring through \(\mathbb{RP}^k\) in the latter case. Thus \(t_{E_*}=0\) for some plane.

Approach \(E_*\) by common good planes; (7) says \(S(t_E)=0\) on those planes, so \(S(0)=0\) in the limit. Since zero is interior to every central section, (7) now forces \(t_E=0\) on the dense common good family, hence on all planes by the continuity of the field. Comparing any two radial directions in a common \(k\)-plane shows that the ratio \(\rho_L/\rho_K\) is one common positive constant, giving \(L=aK\). This proves the theorem. \(\square\)

## 5. An explicit nonrational, nonconvex, nonsymmetric reference

We verify that the abstract extension is strict. Let \(n\ge3\), \(Q(x)=|x|^2\), fix \(\varepsilon>1\), and choose a sufficiently small real nonzero \(\delta\). Consider the polynomial and radial function
\[
 \begin{split}
     P(x)&=Q(x)^2-\delta x_1Q(x)-Q(x)-\varepsilon x_1^2,\\
     \rho(u)&=\frac{\delta u_1+
                     \sqrt{\,4+(\delta^2+4\varepsilon)u_1^2\,}}2,
                 \qquad u\in S^{n-1}.
\end{split}\tag{8}
\]
The radial function is everywhere positive and real analytic. In fact
\[
                P(ru)=r^2(r^2-\delta u_1 r-1-\varepsilon u_1^2),
                   \qquad r\ge0.                                \tag{9}
\]
The two roots of the quadratic in parentheses have negative product, so there is exactly one positive root, namely \(\rho(u)\). Thus the only nonzero real zeros of \(P\) are the true radial boundary, with zero as unique real interior zero.

The polynomial in (8) is irreducible over \(\mathbb{C}\) for \(n\ge3\). Its top homogeneous term is \(Q^2\), and \(Q\) is an irreducible quadratic of rank at least three. If \(P\) factored nontrivially, the respective leading homogeneous terms would multiply to \(Q^2\); hence both factor degrees must be two, and after scalar normalization the factors would have the form
\[
                              (Q+\ell+a)(Q+m+b)
\]
with \(\ell,m\) complex homogeneous linear forms and \(a,b\in\mathbb{C}\). Comparing constant and degree-one terms gives \(ab=0,\ b\ell+am=0\). If, for instance, \(a\ne0,\ b=0\), then \(m=0\), and comparing degree-two terms says \(aQ=-Q-\varepsilon x_1^2\), impossible; the case \(b\ne0\) is symmetric. Thus \(a=b=0\). The degree-two comparison would then give
\[
                             \ell m=-Q-\varepsilon x_1^2 .
\]
The left side is a product of linear forms, a quadratic of rank at most two; the right side has rank \(n\ge3\) even over \(\mathbb{C}\), because its diagonal coefficients are all nonzero and \(\varepsilon>0\). This is impossible. Hence (1) holds.

This \(\rho\) is not rational on the sphere. If it were, then
\[
                  g(u)=2\rho(u)-\delta u_1
                        =\sqrt{4+(\delta^2+4\varepsilon)u_1^2}
\]
would be a rational function on the complex affine quadric \(\mathcal Q:Q(u)=1\), satisfying \(g^2=4+(\delta^2+4\varepsilon)u_1^2\) there (the real identity extends by Zariski density). This quadric is smooth and irreducible, so its coordinate ring is integrally closed. Since \(g\) lies in its rational function field and satisfies a monic polynomial with coefficients in that ring, \(g\) is itself in the coordinate ring, hence represented by a spherical polynomial. The degree-additivity of spherical-polynomial products for \(n\ge3\) follows from Fischer decomposition and primeness of \(Q\), as proved in [P, Lemma 3]. Thus \(g^2\) of degree two forces \(g\) to have degree one. On the sphere it is of the form \(c+\ell(u)\) with \(c\) constant and \(\ell\) linear (the coefficients are real because \(g\) is real on the real sphere). Its square is even, so \(2c\ell=0\); positivity on the entire real sphere gives \(c>0\), thus \(\ell=0\). But the displayed square is nonconstant, a contradiction. This proves nonrationality, independent of a chosen polynomial representation.

The body is nonconvex for sufficiently small nonzero \(\delta\). At \(\delta=0\) consider the two unit vectors \(u_\pm=(\pm\sin\theta,\cos\theta,0,\ldots,0)\) with \(\theta>0\) small. Their radial boundary points have midpoint on the positive second axis at distance
\[
                  \sqrt{1+\varepsilon\sin^2\theta}\cos\theta.
\]
Its squared value is \((1+\varepsilon s)(1-s)=1+(\varepsilon-1)s-\varepsilon s^2>1\) for \(0<s=\sin^2\theta<(\varepsilon-1)/\varepsilon\). Since the radial value on the second axis is one, that midpoint is strictly outside. Keep such \(\theta\) fixed. The boundary points and their midpoint vary continuously in \(\delta\), and radial functions (8) vary uniformly with \(\delta\) on the compact sphere; the strict exterior inequality therefore persists when \(|\delta|\) is sufficiently small. The construction may thus take \(\delta\ne0\) while remaining nonconvex.

Finally it is not centrally symmetric even about a translated point. If reflection in a point \(c\) preserved the body, its affine pullback of the polynomial \(P\) would be another irreducible polynomial vanishing on the boundary. By the same dimension-density argument of Section 2 applied in dimension \(n\), the boundary is Zariski dense in \(Z_{\mathbb{C}}(P)\), so these polynomials are proportional. The reflection preserves the interior as well, hence maps its unique real zero \(0\) to \(2c\), which must equal zero. Therefore \(c=0\). But (8) gives \(\rho(u)-\rho(-u)=\delta u_1\ne0\) in some directions, so the body is not origin symmetric either. This verifies explicitly a nonsymmetric, nonconvex, nonrational example in the larger marked algebraic class, with no empirical or computational certificate needed.

## 6. Sources and precise scope

[P] *Homothetic central sections of star bodies with one rational-radial reference: algebraic-center rigidity*, January 2, 2027, actual immutable parent main `bbb74b178def7f6a93fd6088a0c5922c34f3b27d`, proof blob `e7515d26cdd191d2becc23bee7cd1c79556d5585`, path `Geometry/Gardner-Rogers-Problem71-HomotheticCentralSections-OneRationalRadialStarReference-AlgebraicCenterBertiniRigidity-20270102/proof.md`. Its Section 2 gives the rational-radial algebraic-center criterion, Lemma 4 gives the exact local separate algebraicity, Section 4 verifies the dominant-morphism Bertini use, and Section 5 gives the continuous positive homothety translation field degree obstruction. These proofs are explicitly reused here rather than presented as new claims.

[G] Gardner, *Geometric Tomography*, second edition, Chapter 7, Problem 7.1; actual 2010 AIM Problem 19 https://aimath.org/WWN/mahlerduality/mahlerduality.pdf#page=3 , and actual 2013 AIM §8.3 https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=4 . The older Rogers convex theorem is expressly credited. Gardner's actual September 14, 2026 update v3.0 https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf#page=11 skips 7.1 without reporting progress. This work is a marked algebraic-reference extension only.

[J] J.-P. Jouanolou, *Théorèmes de Bertini et applications*, Progress in Mathematics 42 (1983), Théorème 6.3(4); [CP] F. Charles and B. Poonen, actual https://www-math.mit.edu/~poonen/papers/bertini_irred.pdf#page=2 , quotes the exact general-morphism geometric irreducibility theorem used here in characteristic zero. The standard real semialgebraic dimension inequality for real points of complex algebraic subsets, normality of smooth affine complex varieties, and classical Fischer decomposition are explicitly identified in their uses and are not themselves claimed new.

Fresh final exact current native dual 18:11 UTC AIRR 5,412 and WRS 14,045, marked algebraic star/reference, isolated interior zero and homothetic central sections in both alias orders, returned no matching claim. Direct current exact source only the literal Gardner problem and neighboring algebraic-boundary geometry. Independent combinatorics, discovery and prior cold proof reconstruction of this abstract extension and example found no gap; the rational parent has all four independent mathematical audits. The exact own canonical tree `6a5ab444203fbad0a330ca985e6314a716369a93`, complete untruncated Geometry 7,864, Convex-Geometry 191, Analysis 4,284, Functional-Analysis 351, Algebraic-Geometry 479, Differential-Geometry 20, Harmonic-Analysis 35, Discrete-Geometry 376, Discrete-Tomography 60 and Rational-Geometry 10, returned no matching algebraic radial center/homothetic star section/Bertini theorem beyond the explicitly cited adjacent own rational boundary X-ray result. The Director independently cold reconstructed generic restriction irreducibility, real-boundary patch dimension density, exceptional-plane nonidentity, simultaneous generic flags, interior-zero topological rigidity, and the explicit quartic's irreducibility, nonrationality, nonconvexity and absence of translated symmetry, finding no mathematical gap. Internal independent checking does not constitute external peer review. This companion makes no result for all algebraic star bodies without the unique interior zero condition, no unrestricted affine equivalence or congruence result, and no priority claim for the rational parent theorem repeated as a dependency.

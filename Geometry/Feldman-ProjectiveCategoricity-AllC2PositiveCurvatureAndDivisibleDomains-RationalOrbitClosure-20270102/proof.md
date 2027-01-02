# Projective categoricity beyond semialgebraic bodies: all strongly convex and cocompact domains

## 1. Statement and antecedents

David Victor Feldman's *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1, 27 July 2026, https://arxiv.org/html/2607.25064v1, asks in Conjecture 1.2 whether elementary equivalence of compact full-dimensional convex bodies in the pure betweenness language implies projective equivalence. Its Theorem 9.31 proves this for planar analytic positively curved nonconic bodies, using a finite definable conic-cluster set, and §9.4 explains an obstruction to compact projective frame reconstruction in domains with noncompact projective automorphism groups. Problem P2 asks about finiteness of that cluster set under weaker smoothness, and P8 concerns the more general open/noncompact situation.

In the companion virtual-projective interpretation theorem we gave a parameter-free interpretation of the full real projective space and its ordinary real field, with the predicate of the original convex set, in its pure betweenness structure. That theorem supplies all-dimensional categoricity of semialgebraic convex sets, but it does not settle arbitrary pairs of bodies. We now use the same interpretation to obtain a **different** reconstruction through geometric orbit closure, without any assumption of semialgebraicity.

**Theorem A (strongly convex bodies).** Let \(n\ge2\), and let \(C\subset\mathbb R^n\) be a compact full-dimensional convex body whose boundary is \(C^2\) and whose Euclidean second fundamental form is positive definite everywhere. If \(K\subset\mathbb R^n\) is any compact full-dimensional convex body and \(C\equiv_{\mathcal L_{\rm B}}K\), then C and K are projectively equivalent.

In particular the positive-curvature \(C^2\) class in every dimension is projectively categorical against arbitrary compact convex bodies, with no analytic or semialgebraic assumption on either body. This extends the source's planar analytic result; we do not assert that the conic-cluster set is finite for smooth bodies, so we do not claim the literal finiteness question in P2.

**Theorem B (cocompact automorphism action).** Let \(C\subset\mathbb R^n\) be a compact full-dimensional convex body whose projective automorphism group acts cocompactly on its interior, in the sense that some compact subset of \(\operatorname{int}C\) meets every orbit. If \(K\) is any compact full-dimensional convex body with \(C\equiv_{\mathcal L_{\rm B}}K\), then C and K are projectively equivalent.

Consequently, the closures of all divisible properly convex domains are projectively categorical among compact convex bodies. A properly convex open set is divisible when a discrete subgroup of its projective automorphism group acts cocompactly on it, in the standard terminology (see Y. Benoist, *A survey on divisible convex sets*, https://www.imo.universite-paris-saclay.fr/~yves.benoist/prepubli/06beijing.pdf). We do not claim the existence or classification of divisible domains as new. The closed orbit of a divisible domain is a classical geometric fact, a consequence of Benzécri properness recorded explicitly in L. Marquis, *Around groups in Hilbert geometry*, Proposition 9.18, https://marquis.pages.math.cnrs.fr/ludo-marquis/pdf/Around_Groups_Hilbert_Geo.pdf. Our result combines such geometric closure with the new definable orbit-closure mechanism, giving categoricity even in these noncompact symmetry cases.

**Theorem C (open properly convex domains).** Both conclusions extend to interiors: if \(\Omega=\operatorname{int}C\) is of either class above, and an arbitrary full-dimensional open convex set \(\Omega'\subset\mathbb R^n\) is elementarily equivalent to \(\Omega\) in pure betweenness, then \(\Omega'\) is projectively equivalent to \(\Omega\). The target need not be bounded or properly convex in its original affine chart; it acquires a properly convex bounded chart by a definable witness. The source may likewise be given in any projective chart, provided it is projectively equivalent to the stated bounded-chart domain.

For clarity, the orbit-closure argument does not use the semialgebraic parameter-dimension step of the earlier companion except in one case: if a geometric escape limit is an ellipsoid, that ellipsoid is already categorical (indeed the separate direct Pascal proof of Conjecture 9.17 established this in the compact case). The fundamental new logical observation is that elementary equivalence implies mutual proper Hausdorff projective-orbit closure, by transfer of finite rational containment and sampling sentences. The geometric arguments are given self-containedly below; the classical Benzécri, Sasaki, Socié-Méthou and related precedents on proper actions, strong convexity and orbit degeneration are explicitly credited. We claim no resolution of Conjecture 1.2 for all remaining arbitrary bodies.

## 2. Elementary equivalence implies mutual proper projective orbit closure

We use the following precise input from the earlier virtual-projective interpretation: for any fixed \(n\ge2\), the pure betweenness structure of any full-dimensional convex set L, whether compact or not, interprets \(\mathbb{RP}^n\), its collinearity relation, and its original membership predicate \(\operatorname{InL}\). In any quantified virtual projective frame, it defines the frame's finite affine chart and standard real coordinates of all its finite points, with exact ordered-field arithmetic. In particular polynomial relations and rational-coordinate finite box membership in that chart are parameter-free first-order expressible in the original language, with the frame quantified. We use this result exactly in the form proved in the companion §§2–6 and noncompact extension §9. It is not an assumption that arbitrary real coordinates are constants in the original structure.

### 2.1 Finite rational approximations

Let \(K\subset\mathbb R^n\) be a compact convex body. For any \(\epsilon>0\), choose finitely many rational-coordinate points
\[
 x_1,\ldots,x_m\in\operatorname{int}K
 \quad\text{such that}\quad
 \sup_{x\in K}\min_i |x-x_i|<\epsilon.
 \tag{1}
\]
This is possible because the interior of a full-dimensional convex body is dense in K (join any boundary point to an interior point), rational points are dense in the open interior, and K is compact. Also choose a finite union Q of closed rational-coordinate boxes containing K and lying inside its Euclidean \(\epsilon\)-neighborhood. For example use all boxes from a sufficiently fine rational grid that meet K; each has diameter less than \(\epsilon\) and only finitely many are needed as K is bounded.

For a convex set L with nonempty interior, formulate the following first-order sentence:
\[
 \exists\text{ virtual projective frame }F:
 \begin{cases}
 \text{every point of L is finite in the affine chart of }F,\\
 \text{every point of L has its }F\text{-coordinates in }Q,\\
 \text{for each }i,\text{ the unique virtual point with }F
    \text{-coordinates }x_i\text{ belongs to L}.
 \end{cases}
 \tag{2}
\]
This is exactly expressible by the companion interpretation: the finite list of rational inequalities for Q and equalities to the fixed rational tuples \(x_i\) are finite ordered-field formulas, and the body predicate is the original membership predicate. All coordinates are relative to the quantified frame; the rational data are definable from its 0 and 1. Sentence (2) has no external parameters.

The standard frame makes (2) true in K and also in \(\operatorname{int}K\). If another convex set L is elementarily equivalent to one of these, it has a frame from (2). The projective coordinate change to that frame sends all of L into the standard affine chart, inside the bounded set Q. Its projective map has nonzero denominator throughout L in the original chart. Since L is convex and connected, the denominator has constant sign there, and the map preserves segments and convexity. Let \(K_\epsilon\) be the Euclidean closure of the coordinate image. This is a compact convex set containing the sample points and contained in Q (which is closed). Thus (1)–(2) imply
\[
 d_H(K_\epsilon,K)\le\epsilon .
 \tag{3}
\]
It has nonempty interior, since L has nonempty interior and the projective map is a local homeomorphism on its affine chart.

For compact L, its projective image is compact and hence already equals \(K_\epsilon\). For open L, its projective image is an open set (projective transformations are homeomorphisms and the image lies in the affine chart). The image is therefore the interior of its Euclidean closure, since an open full-dimensional convex set equals the interior of its closure. Its closure as a subset of real projective space is also \(K_\epsilon\), because Q lies compactly in the finite chart; projective transformations commute with taking projective closures. These observations justify comparison of the compact closures in the open case.

Taking \(\epsilon_j\downarrow0\) proves:

**Lemma (definable proper orbit approximation).** For two elementarily equivalent compact full-dimensional convex bodies, each is a Hausdorff limit in a fixed bounded affine chart of projective copies of the other. The same holds for closures of two elementarily equivalent properly convex open domains, after placing each in a bounded affine chart. If the source is a properly convex open domain and the target is arbitrary open convex, one application of (2) places the target in such a bounded chart, so this assertion applies as well.

For the last statement, there is not even a need to assume openness of the target beforehand if it is merely full-dimensional and convex: the companion formula \(\operatorname{Int}(x)\) defines the original Euclidean interior, and the sentence \(\forall x\,\operatorname{Int}(x)\) transfers from an open set to an elementarily equivalent set. The coordinate image in a frame witnessing (2) is then an open bounded convex set whose closure remains in the affine chart. Replacing the target by that projectively equivalent bounded image is legitimate because the segment-preserving projective maps give isomorphisms in the betweenness language. The lemma applies in both directions by symmetric elementary equivalence.

The lemma is the logical ingredient used below. It gives orbit closure, not orbit equality for general properly convex domains; the latter implication is false without further geometric hypotheses in related projective compactness settings.

## 3. Uniform projective matrix bounds at an interior base point

We record a direct elementary version of the compact-chart properness consequence of the classical Benzécri theorem (properness and cocompactness on the space of pointed properly convex domains). See for instance Marquis, *Around groups in Hilbert geometry*, Theorem 9.1. Our direct lemma avoids invoking any deeper compactness theory.

Suppose \(E_j,D_j\) are compact full-dimensional convex bodies in fixed affine charts, \(E_j\to E\), \(D_j\to D\) in Euclidean Hausdorff distance, and \(E,D\) contain the origin in their interiors. Suppose projective transformations \(G_j\) map \(E_j\) onto \(D_j\) and map 0 to 0. Then some subsequence of \(G_j\) converges to a projective transformation \(G\) defined everywhere on E with \(G(E)=D\).

Indeed after dropping finitely many indices there are uniform positive \(r,R\) such that
\[
 B_r\subset E_j,D_j\subset B_R.
 \tag{4}
\]
For the lower inclusion, uniform support convergence in a Hausdorff-convergent sequence of convex compact bodies preserves any slightly smaller ball in the interior of the limit. The upper inclusion is immediate. A projective map fixing the origin can be represented in these affine coordinates as
\[
 G_j(x)=\frac{A_j x}{1+b_j\cdot x},
 \tag{5}
\]
where \(A_j\in GL_n(\mathbb R)\) and \(b_j\in\mathbb R^n\). To see this, take homogeneous coordinates with affine point \((1,x)\) and normalize the first column of the projective matrix to \((1,0)\), since the origin is fixed. Its remaining blocks give (5), and invertibility of the homogeneous matrix implies invertibility of \(A_j\).

Because \(G_j\) maps the entire compact \(E_j\) into the finite affine chart, the denominator in (5) is nonzero on \(E_j\) and is positive there by connectedness and its value at 0. Applying this to points \(\pm r u\), \(|u|=1\), gives \(|b_j|\le 1/r\). For the sign choice with \(b_j\cdot(\pm r u)\le0\), one has \(0<1+b_j\cdot(\pm r u)\le1\). Since the image is in \(B_R\), (5) yields \(r|A_j u|\le R\). Thus \(\|A_j\|\le R/r\). Applying the same argument to \(G_j^{-1}\), which also fixes 0 and interchanges the two bodies, bounds \(\|A_j^{-1}\|\le R/r\) (the linear derivative at zero of the inverse map is \(A_j^{-1}\)). Extract a subsequence \(A_j\to A\), \(b_j\to b\), with A invertible because the inverses are bounded.

The limiting denominator \(1+b\cdot x\) cannot vanish on E. If it vanished at some \(x\in E\), then \(x\ne0\); choose \(x_j\in E_j\to x\). Its numerator tends to the nonzero vector \(Ax\), whereas its denominator tends to zero, contradicting the bounded-image condition \(G_j(x_j)\in B_R\). Thus the denominator is strictly positive on the compact E and uniformly bounded away from zero in a neighborhood of E. The maps in (5) converge uniformly there to \(G(x)=A x/(1+b\cdot x)\). If \(x\in E\), approximate it by points of \(E_j\) to see \(G(x)\in D\); conversely for any \(y\in D\), choose \(y_j\in D_j\to y\), write \(y_j=G_j(x_j)\), and extract a limit \(x\in E\) of these bounded preimages to see \(y=G(x)\). This proves the lemma.

A useful special case is the following. Fix one compact convex C and a sequence of projective maps \(T_j\) whose images \(T_j C=D_j\) are compact convex and converge in a bounded chart to a compact full-dimensional convex body D. Choose \(o\in\operatorname{int}D\). Then \(o\in\operatorname{int}D_j\) for large j by (4) after translation, and its preimage \(p_j=T_j^{-1}o\) lies in \(\operatorname{int}C\). If a subsequence of \(p_j\) tends to \(p\in\operatorname{int}C\), translate input by \(p_j\) and output by o. The bodies \(C-p_j\) converge to \(C-p\), and \(D_j-o\) to \(D-o\), both with 0 in their interiors; the modified maps fix zero. The lemma shows that C and D are projectively equivalent. Thus the only possible nontrivial proper orbit limits arise when the preimages of an interior point escape toward the boundary of C.

## 4. Strongly convex bodies: every proper escape limit is an ellipsoid

We prove this exact escape classification under the \(C^2\) positive-curvature hypothesis. Closely related geometric facts are classical: Benzécri's boundary rescaling at a twice differentiable nondegenerate Hessian boundary point produces an ellipsoid in the orbit closure, and Sasaki–Socié-Méthou rigidity says that a strongly convex domain with noncompact automorphism group is an ellipsoid (see Marquis, *Around groups in Hilbert geometry*, Theorem 8.1). We give the uniform moving-point version needed here and the compactification details so no geometric boundary-limit theorem is left implicit.

Let C be compact with \(C^2\) boundary and positive definite second fundamental form everywhere. Suppose \(p_j\in\operatorname{int}C\) tends to the boundary. Choose \(q_j\in\partial C\) minimizing Euclidean distance to \(p_j\), and let \(\delta_j=|p_j-q_j|>0\), so \(\delta_j\to0\). At \(q_j\) the minimizing difference vector is orthogonal to the tangent plane by the ordinary first-order condition on the smooth boundary, and pointing inward by the supporting plane property. Translate \(q_j\) to 0 and rotate its inward normal to the final coordinate direction. Write the resulting coordinates as \((x',x_n)\in\mathbb R^{n-1}\times\mathbb R\). Then
\[
 q_j=0,\qquad p_j=(0,\delta_j),
\]
and C lies in \(x_n\ge0\). These are j-dependent Euclidean coordinates, not a change in the fixed body.

The lower boundary of C near \(q_j\) is a \(C^2\) graph
\[
 x_n=f_j(x'),\qquad f_j(0)=0,\quad \nabla f_j(0)=0,\quad
 D^2f_j(0)=H_j>0 .
\]
The body lies locally above the graph. By compactness of the \(C^2\) positively curved boundary, the eigenvalues of \(H_j\) lie in a fixed compact interval \([\lambda,\Lambda]\subset(0,\infty)\), and the Taylor expansion
\[
 f_j(x')=\frac12 x'^{\,T}H_jx'+o(|x'|^2)
 \tag{6}
\]
has remainder uniform over all such base points and orthonormal tangent charts. More explicitly, use finitely many \(C^2\) local boundary graph charts on the compact boundary; rotation into the tangent frame at any point in a smaller chart is a smooth coordinate change with uniformly nonsingular graph projection, so the second derivatives of these regraphed functions have a common local modulus of continuity. Taylor's integral remainder gives (6). The same local charts have a uniformly positive size in the inward normal direction: sufficiently close to q, membership in C is exactly being on or above its boundary graph within that fixed chart.

There is also a **global** inequality valid for every point of C in every such tangent chart,
\[
 x_n\ge c |x'|^2
 \tag{7}
\]
for a constant \(c>0\) depending only on C. For points sufficiently near q, (6) and the uniform curvature bound prove this, after shrinking the chart radius by a universal-in-q amount. For the remaining pairs \((q,x)\), with \(q\in\partial C\), \(x\in C\), and \(|x-q|\ge\eta>0\) fixed, the inward normal scalar product \((x-q)\cdot\nu_{\rm in}(q)\) is strictly positive. Indeed the supporting tangent plane meets C only at q: a second point would give a nontrivial boundary segment, impossible since its interior would have a zero tangent curvature in the segment direction, contrary to positive second fundamental form. The scalar product is continuous on this compact family of pairs, so it has a positive minimum there. Since \(|x'|\le\operatorname{diam}C\), decreasing c gives (7) also for distant pairs.

Now use the j-dependent positive affine scaling
\[
 y'=\delta_j^{-1/2}(H_j/2)^{1/2}x',
 \qquad y_n=\delta_j^{-1}x_n .
 \tag{8}
\]
The image \(C_j'\) lies in
\[
 y_n\ge c_0 |y'|^2
 \tag{9}
\]
for a fixed \(c_0>0\), by (7) and the uniform upper bound on \(H_j\). The scaled interior point is exactly \((0,1)\). On every fixed bounded set of y-coordinates, (6), (8), and the local graph membership give convergence of the scaled lower graph to
\[
 y_n=|y'|^2 .
 \tag{10}
\]
Indeed \(x'=\sqrt{\delta_j}\,(H_j/2)^{-1/2}y'\); thus the quadratic term divided by \(\delta_j\) is exactly \(|y'|^2\) and the remainder divided by \(\delta_j\) tends uniformly to zero on bounded \(y'\). On bounded y, all original coordinates tend to the boundary chart origin, so no other boundary piece enters the membership test. Consequently every point with \(y_n>|y'|^2\) belongs eventually to \(C_j'\) and an interior point below (10) does not. Also a bounded sequence of points of \(C_j'\) can limit only to the closed epigraph of (10).

To recover compact Hausdorff convergence, apply the fixed projective transformation
\[
 z'=\frac{2y'}{1+y_n},\qquad
 z_n=\frac{y_n-1}{1+y_n}.
 \tag{11}
\]
It is well-defined on every \(C_j'\) since \(y_n\ge0\), and maps the scaled point \((0,1)\) to zero. On the limiting paraboloid epigraph, the identity
\[
 |z'|^2+z_n^2\le1
 \quad\Longleftrightarrow\quad
 4|y'|^2+(y_n-1)^2\le(1+y_n)^2
 \quad\Longleftrightarrow\quad y_n\ge|y'|^2
 \tag{12}
\]
shows that its image is the closed unit ball minus the one north pole \(N=(0,1)\). Its strict epigraph maps to the open unit ball. This can also be checked by the inverse formulas \(y'=z'/(1-z_n)\), \(y_n=(1+z_n)/(1-z_n)\) for \(z_n<1\).

Let \(E_j\) be the image of \(C_j'\) by (11). They are compact convex sets, since the projective change has strictly positive denominator on each convex \(C_j'\) and maps segments to segments. The lower bound (9) gives a uniform boundedness of \(E_j\), and also precise tail control: if \(y_n\to\infty\) then
\[
 |z'|\le\frac{2\sqrt{y_n/c_0}}{1+y_n}\longrightarrow0,\qquad
 1-z_n=\frac2{1+y_n}\longrightarrow0.
 \tag{13}
\]
Therefore every limit of points selected from these compact sets is in the closed unit ball: if the corresponding y-coordinates have unbounded \(y_n\), take a subsequence and use (13), and otherwise (9) makes all y bounded and (10)–(12) apply. Conversely every point of the open unit ball is eventually in \(E_j\), since its unique preimage under (11) satisfies strict (10) and is bounded, as established from the local graph expansion. Density of the open ball in the closed ball and compactness now give
\[
 E_j\longrightarrow\overline B_2^n
 \quad\text{in Euclidean Hausdorff distance}.
 \tag{14}
\]
For example, to make the second inclusion uniform, take a finite \(\epsilon\)-net for the closed ball consisting of points in its interior; all these points are in \(E_j\) for large j. The first inclusion follows by contradiction and a subsequence from their common bounded range. This proves (14), including the infinity pole, without assuming an a priori global parabolic model for C.

We have constructed projective transformations \(\Phi_j\) (the affine changes (8) with translation/rotation followed by (11)) such that
\[
 \Phi_j C=E_j\to\overline B_2^n,\qquad \Phi_j p_j=0 .
\]
Now suppose \(T_j C=D_j\to D\) is a given proper orbit limit in a bounded chart as in §3, with \(p_j=T_j^{-1}o\) escaping toward the boundary. The projective maps
\[
 (x\mapsto x-o)\circ T_j\circ\Phi_j^{-1}
\]
send \(E_j\) onto \(D_j-o\) and fix the origin. Their two limits are the closed unit ball and \(D-o\), both containing zero in their interiors. The matrix compactness lemma of §3 therefore shows that D is projectively equivalent to the ball.

We have proved the following precise orbit-closure statement: every proper compact full-dimensional projective Hausdorff limit of a \(C^2\) positively curved convex body C is either projectively equivalent to C (if the interior preimages have an interior accumulation point) or is an ellipsoid (if they escape to the boundary). In particular every such proper limit of a nonellipsoidal C outside its own orbit is an ellipsoid. This suffices for categoricity.

## 5. Categoricity and the cocompact case

**Proof of Theorem A.** Apply the definable proper orbit approximation of §2 to \(C\equiv_{\mathcal L_{\rm B}}K\), using the reverse transfer direction that produces projective copies of C converging to K. By §§3–4, K is either projectively equivalent to C or is an ellipsoid. In the latter case K is semialgebraic. The earlier companion all-semialgebraic categoricity theorem, equivalently the separate direct Pascal proof of Conjecture 9.17 in the compact case, then implies that C and K are projectively equivalent as well. This proves Theorem A.

**Proof of Theorem B.** In fact the projective orbit of C is closed among proper full-dimensional compact bodies under its cocompact-interior-automorphism hypothesis. Let \(T_j C\to D\) be any proper Hausdorff orbit limit. Choose \(o\in\operatorname{int}D\); for large j its preimage \(p_j=T_j^{-1}o\) lies in \(\operatorname{int}C\). Choose automorphisms \(g_j\) of C with \(g_jp_j\) in the fixed compact interior subset guaranteed by cocompactness, and replace \(T_j\) by \(T_jg_j^{-1}\). The images of the body do not change; the preimages of o are now \(g_j p_j\), which possess an interior accumulation point. Section 3's matrix compactness lemma gives an actual projective map from C onto D. This establishes the closed-orbit assertion directly and agrees with the classical Benzécri/Marquis divisible-domain consequence cited above.

Now take \(C\equiv_{\mathcal L_{\rm B}}K\) and apply §2 to approximate K by projective copies of C. The closed-orbit assertion gives projective equivalence. Finally, for a divisible properly convex open domain the dividing group has compact quotient of its interior, hence a compact subset meets every orbit. To see this from the quotient definition, cover the interior by relatively compact open neighborhoods contained in it; their quotient images form an open cover of the compact quotient (the group action makes the quotient projection an open map). Choose a finite subcover and take the union of the closures of those neighborhoods, a compact subset of the interior. The projective group preserving the open domain also preserves its compact projective closure. Thus the hypothesis of Theorem B applies to that closure, yielding the asserted all-divisible scope. No assertion that the stabilizer is discrete, or that the body is strictly convex, is needed.

**Proof of Theorem C.** By the definable interior predicate and bounded-chart witness in §2, normalize the elementarily equivalent target as a bounded full-dimensional open convex set. Let K be its compact Euclidean closure. The corresponding direction of §2's open-domain orbit approximation gives projective copies of C converging to K. If the source belongs to the cocompact class, §5's closed-orbit argument immediately yields projective equivalence of C and K. If the source is strongly convex, §§3–4 show that either they are already projectively equivalent or K is an ellipsoid. In the latter case the target open domain \(\operatorname{int}K\) is an open ellipsoid, hence semialgebraic; the earlier companion theorem applies to arbitrary open semialgebraic convex sets and their elementarily equivalent target, proving projective equivalence of the two open domains. In the first case as well, a projective transformation between the compact full-dimensional closures maps their interiors onto each other, since it is a homeomorphism on the projective space. Undoing the target's coordinate normalization gives the original projective equivalence. This proves the open proper-domain extension without an assumption of closedness or semialgebraicity on either original open-domain structure.

## 6. Exact scope and attribution

Primary logic source: David Victor Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v1. Its Theorem 9.31 is the planar analytic positive-curvature nonconic theorem, and §9.4 Remarks 9.22–9.24 identify the compact-gauge and noncompact symmetry difficulties. P2 asks specifically about conic-cluster finiteness; the present alternative does not assert that finiteness. P8 and the proper-domain aspect of the source are addressed only in the proven strongly convex and cocompact cases, not for arbitrary properly convex open domains.

Geometric antecedents: Y. Benoist, *A survey on divisible convex sets*, https://www.imo.universite-paris-saclay.fr/~yves.benoist/prepubli/06beijing.pdf, for the divisible definition and the classical geometry of those domains; L. Marquis, *Around groups in Hilbert geometry*, https://marquis.pages.math.cnrs.fr/ludo-marquis/pdf/Around_Groups_Hilbert_Geo.pdf, Theorem 8.1 (Sasaki–Socié-Méthou automorphism rigidity of strongly convex domains), Theorem 9.1 (Benzécri properness and cocompactness on pointed domains), and Proposition 9.18 (closed projective orbit of divisible domains). The boundary paraboloid rescaling and orbit-closure viewpoint are classical; we have supplied the uniform moving-basepoint compactification proof needed for the categoricity application. We explicitly do not claim first discovery of Benzécri properness, the geometric closed-orbit fact, divisible domains, or strongly convex noncompact-symmetry rigidity.

The new contribution here is the exact first-order implication to proper projective orbit approximation by rational frame sentences, combined with these geometric regimes to obtain projective categoricity against arbitrary compact/open convex targets. The complete prior virtual-projective interpretation theorem is the dependency; its immutable repository pin will be inserted before final release. Current exact priority and independent cold audits pending. No Lean verification claim.

## Final dependency and verification receipts (January 2, 2027)

Immutable parent: https://github.com/blakestone-x/math/blob/849e7540e5ddc14a4069fac91411bda87596c2d2/Geometry/Feldman-ProjectiveCategoricity-AllSemialgebraicConvexBodies-ProblemP7-VirtualDesarguesInterpretation-20270102/proof.md . This is the complete virtual projective interpretation and all-semialgebraic affine/projective categoricity, including open/noncompact sets. The independent compact ellipsoid/Pascal result is https://github.com/blakestone-x/math/blob/82ad00b3e56d302f0783d5cea96ee5d6b32ff870/Geometry/Feldman-ProjectiveBetweenness-EllipsoidCategoricity-Conjecture917-InteriorCrossingPascal-20270102/proof.md .

All four independent cold mathematical audits (research director, comb, discovery, prior) reconstructed the exact 27,948-byte companion without a gap. They checked rational frame containment/sampling transfer including arbitrary open targets, origin-fixing projective matrix and inverse bounds, limiting denominator nonvanishing, uniform moving tangent charts and positive-quadratic support barriers, parabolic rescaling and global projective compactification tails, cocompact interior recentering and the ellipsoid categoricity case. Classical Marquis Proposition 9.18 and Benzécri properness were directly checked and explicitly credited as geometric antecedents; the novelty scope is logical categoricity via the new rational frame transfer, not the geometric closed orbit of a divisible domain. Broad current primary/topic and raw Feldman registry gate found no all-dimensional C² positive curvature/divisible categoricity result; actual source's planar analytic theorem and unresolved P2 finiteness, P8 proper-domain questions are distinguished. The result does not claim a positive answer to P2's literal conic-cluster finiteness question or all-body Conjecture 1.2. These are independent internal mathematical and scoped priority checks, not external peer review or formal verification.

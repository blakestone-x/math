# Exact closed-projection classification in every order: the higher-order cone alternative disappears in Soltan's Problem 7.1

January 2, 2027. Companion to the [immutable complete proof of Soltan's Problem 7.1](https://github.com/blakestone-x/math/blob/f3d26df4a8cf49e42ff061da213f16d717384ab0/Geometry/Soltan-Problem71-ClosedOrthogonalProjectionQuadrics-FullConvexSolidClassification-RankFreeConicSupportRigidity-20270102/proof.md); independent audit pending.

## 1. Statement and scope

V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI 10.1007/s00010-018-0620-1](https://doi.org/10.1007/s00010-018-0620-1), [author full text](https://www.researchgate.net/publication/329744219_Characteristic_properties_of_ellipsoids_and_convex_quadrics_Aequationes_Math_93_2019_no_2_371-413), Section 7, Problem 7.1, asks whether a convex solid whose closed orthogonal projections of a fixed order \(2\le r\le n-1\) are solid convex quadrics has to be a cone or a solid convex quadric. The parent manuscript establishes this implication even under the weaker convention that only the **proper, actually closed** projections must be convex quadric solids. Here we sharpen the classification and give its converse under that convention.

For a proper closed full-dimensional convex set \(K\subset\mathbb R^n\), \(n\ge3\), write \(\mathcal P_r(K)\) for the property that for every \(r\)-dimensional linear subspace \(P\), if the orthogonal projection \(K|P\) is closed and is not the whole \(P\), it is a solid convex quadric in \(P\). (Using affine rather than linear target planes changes only a translation.) A full-dimensional projection is automatic, since \(K\) has interior.

**Theorem.** For \(2\le r\le n-1\) one has the following exact classification:
* If \(r=2\), \(\mathcal P_2(K)\) holds if and only if \(K\) is a convex cone, up to translation, or a solid convex quadric.
* If \(r\ge3\), \(\mathcal P_r(K)\) holds if and only if \(K\) is a solid convex quadric.

In particular even for the source's original hypothesis, the cone alternative disappears in every projection order \(r\ge3\): the convex solid must itself be a convex quadric, including elliptic cones and their cylinders. The displayed equivalences use the parent manuscript's explicit proper-projection convention; if a formulation also disallows any closed projection that is the entire target plane, that extra condition must separately be imposed. No claim is made that all projections of a quadric are automatically closed, nor that all its projections must be proper. Soltan's example just after Problem 7.1 explicitly illustrates a nonclosed Lorentz-cone projection, and remains valid.

The additional ingredients here are elementary conic duality and the classical ellipsoid section characterization; they are credited and not claimed as novel. The main new implication from the projections to a cone or quadric is the parent rank-free conic graph theorem; this short companion supplies the exact sharpening and converse.

We use Soltan's full definition of convex quadrics, including hyperplanes, pairs of parallel hyperplanes, ellipsoids, paraboloids, elliptic cone nappes, sheets of elliptic hyperboloids of two sheets, and every both-way unbounded cylinder over their lower-dimensional versions (2019 Corollary 2.1).

## 2. Eliminating the arbitrary cone for \(r\ge3\)

By the parent theorem, \(\mathcal P_r(K)\) implies that \(K\) is either a solid convex quadric or a translated convex cone. It remains only to classify such cones when \(r\ge3\). Translate the cone apex to zero, without changing the projection property.

### 2.1 Pointed full-dimensional cone

Let \(C\subset\mathbb R^n\) be a proper closed full-dimensional pointed convex cone, and write its positive conic dual
\[
C^*=\{y:y\cdot x\ge0\ \text{for all }x\in C\}.
\tag{1}
\]
It is again a closed full-dimensional pointed cone. Let \(P\) be any \(r\)-dimensional subspace meeting \(\operatorname{int}C^*\). Then \(P^\perp\cap C=\{0\}\). Indeed any \(y\in P\cap\operatorname{int}C^*\) has strictly positive inner product with each nonzero element of \(C\): if equality held at a nonzero \(x\), an arbitrarily small perturbation of \(y\) in the direction \(-x\) would violate duality. This contradicts orthogonality for a nonzero \(x\in C\cap P^\perp\).

Consequently \(C|P\) is actually closed. If \(x_j\in C\), \(P x_j\to z\in P\), and \((x_j)\) were unbounded, normalize a divergent subsequence by \(|x_j|\) and take its unit-sphere limit; this is a nonzero element of \(C\cap P^\perp\), a contradiction. Thus a bounded subsequence converges to a point of \(C\) projecting to \(z\). Also \(C|P\) is pointed: if \(z,-z\) belong to it, choose \(x,y\in C\) projecting to them; then \(x+y\in C\cap P^\perp=\{0\}\), and pointedness of \(C\) gives \(x=y=0\). It is full-dimensional in \(P\), by surjectivity of the orthogonal projection and interior of \(C\). In particular it is a proper convex solid cone.

Assume \(\mathcal P_r(C)\). For every such \(P\) the closed pointed full-dimensional cone \(C|P\) is a solid convex quadric. The canonical classification in Soltan 2019 Corollary 2.1 forces it to be an elliptic cone with apex zero. Indeed it cannot be an ellipsoid by unboundedness, a cylinder by pointedness, or a nonconical paraboloid or hyperboloid sheet. One can also exclude the latter by observing that at the apex the tangent cone is the entire pointed cone, whereas a smooth boundary point of a full-dimensional convex body has a tangent halfspace. The nonconical line-free quadrics have smooth boundaries everywhere. The only remaining line-free pointed quadric cones in dimension \(r\ge3\) are elliptic cones.

Positive conic duality within \(P\) gives
\[
(C|P)^*=C^*\cap P ,
\tag{2}
\]
because inner products with an element of \(P\) are unchanged by orthogonal projection. The dual of an elliptic cone is elliptic: every full-dimensional pointed elliptic cone is an invertible linear image of the Euclidean self-dual Lorentz cone \(\{(u,t):t\ge|u|\}\), and linear duality sends the image to its inverse-transpose image. Therefore every \(r\)-subspace section \(C^*\cap P\) meeting \(\operatorname{int}C^*\) is an elliptic cone.

Fix \(v\in\operatorname{int}C\). It is strictly positive on every nonzero element of \(C^*\), and the affine base
\[
B=C^*\cap\{y:v\cdot y=1\}
\tag{3}
\]
is a compact convex body in its \((n-1)\)-dimensional defining hyperplane. Compactness follows because a diverging sequence on that level would yield, after normalization, a nonzero element of \(C^*\) annihilated by \(v\). Full relative dimension follows from the interior of \(C^*\), since normalizing any interior point to level one preserves interiority in conic space.

Choose \(b\in\operatorname{relint}B\), so \(b\in\operatorname{int}C^*\). For every \((r-1)\)-dimensional affine plane \(F\) in the base hyperplane containing \(b\), its linear span \(P=\operatorname{span}F\) has dimension \(r\) and meets \(\operatorname{int}C^*\) at \(b\). Moreover
\[
F=P\cap\{y:v\cdot y=1\}.
\]
By (2), \(C^*\cap P\) is an elliptic cone. Its base section at this positive level is a compact ellipsoid, since the hyperplane normal is strictly positive on every nonzero vector in the cone. To see the last assertion directly, apply a linear transformation carrying the cone to \(t\ge|u|\). Then the linear functional specifying the base is \(a t+b'\cdot u\) with \(a>|b'|\); eliminating \(t\) at level one gives a bounded ellipsoidal quadratic inequality in \(u\) (the matrix \(a^2 I-b'b'^{\mathsf T}\) is positive definite), and the sign condition \(t=(1-b'\cdot u)/a\ge0\) is automatic: if \(b'\cdot u>1\), the squared inequality would imply \(a|u|\le b'\cdot u-1\le |b'||u|-1\), a contradiction to \(a>|b'|\). Equivalently this is the classical compact affine base of a Lorentz cone.

We have shown that all sections of \(B\) by \((r-1)\)-planes through \(b\) are ellipsoids. Since \(r-1\ge2\), every two-plane through \(b\) in the base hyperplane extends to such a plane, and its intersection is consequently an ellipse. The classical central-section theorem of Busemann (Soltan 2019 Theorem 3.1) now gives that \(B\) is an ellipsoid. This theorem concerns a compact convex body in dimension at least three, as is the case here because \(r\ge3\) and \(n\ge r+1\). An ellipsoidal compact base generates an elliptic cone under the rays from zero: coning an affine bijection of bases extends to an invertible linear map of their ambient cones. Hence \(C^*\), and then \(C=(C^*)^*\), are elliptic cones. In particular \(C\) itself is a solid convex quadric.

### 2.2 Cones with lineality

For a general full-dimensional proper closed convex cone \(C\), let
\[
L=C\cap(-C),\qquad E=L^\perp,\qquad C_0=C\cap E.
\]
Then \(C=L+C_0\); subtracting the \(L\)-component of a cone point stays in \(C\), since both signs of every element of \(L\) belong to \(C\). The cone \(C_0\) is proper, closed, pointed and full-dimensional in \(E\). For full relative dimension, project an interior ball of \(C\) onto \(E\), whose image lies in \(C_0\). Write \(d=\dim E\ge1\), since \(C\) is proper.

If \(d>r\ge3\), the property \(\mathcal P_r\) passes to \(C_0\) by taking subspaces \(P\subset E\), because \(C|P=C_0|P\). Section 2.1 applies to the pointed cone \(C_0\), so it is elliptic. Therefore \(C\) is the corresponding cylinder and is a solid convex quadric.

If \(d\le r\), choose an \((r-d)\)-dimensional subspace \(L'\subset L\) and take \(P=E\oplus L'\). This subspace exists because \(r\le n-1\). Then
\[
C|P=C_0+L'
\]
is a proper closed full-dimensional cone in \(P\). By \(\mathcal P_r(C)\) it is a solid convex quadric. If \(d\ge2\), its section by \(E\) properly meets it in the relative sense in that subspace, and by the proper-section property of convex quadrics, \(C_0\) is a solid convex quadric as well (Soltan 2012 chapter *Convex quadrics and their characterizations by means of plane sections*, Lemma 1, [DOI 10.1007/978-1-4614-4559-3_12](https://doi.org/10.1007/978-1-4614-4559-3_12)). Indeed \(E\) contains both interior points of \(C_0+L'\) and boundary points, since \(C_0\) is full-dimensional and proper in \(E\). If \(d=1\), \(C_0\) is a halfline. In every case \(C\) is a cylinder over a convex quadric (a halfspace in the last case), hence a solid convex quadric.

This completes the necessity sharpening in every order \(r\ge3\).

## 3. Converse: proper closed linear images of convex quadric solids

We prove more than needed: for any surjective linear map from the ambient space onto another Euclidean space, any proper closed image of a full-dimensional convex quadric solid is a solid convex quadric in the target. Translations and invertible affine coordinate changes in source or target do not affect the assertion.

Use the canonical classification in Soltan 2019 Corollary 2.1. In each case the solid, up to affine equivalence, is the sum of its lineality space \(L\) and one of the standard active quadrics in a complementary space: a solid ellipsoid, halfspace, slab, elliptic paraboloid, Lorentz cone or its upper hyperboloid sheet. Let \(A\) be the surjective linear map to a target \(F\), and \(S=A(L)\). The image is invariant under addition of \(S\); upon projecting \(F\) orthogonally to \(S^\perp\), it is the full inverse image of its quotient image there. The original image is closed if and only if this quotient image is closed, by the quotient topology (the orthogonal projection is an open surjection); and it is proper if and only if the quotient image is proper. Its lineality cylinder over a convex quadric quotient is again a convex quadric. Thus it suffices to analyze the corresponding surjective active linear map into a nonzero quotient target. We use the same letter \(A\) for that map.

For the solid ellipsoid, a surjective linear image is a solid ellipsoid, by the standard image-of-Euclidean-ball formula. For active dimension one, a slab is a compact interval and a halfspace a halfline; the only nonzero quotient dimension is then one, and the result is again an interval or halfline. Full zero-dimensional quotient means the original image is the entire target, excluded.

### 3.1 Elliptic paraboloid

Write the active solid as
\[
K_0=\{(u,t):t\ge |u|^2\}.
\]
If the image of the vertical basis vector \(e_t\) is zero, the image is the whole target: the projection of \(K_0\) onto its horizontal coordinates is all horizontal space and the linear map is surjective. Otherwise in target coordinates whose last basis vector is \(Ae_t\), write
\(A(u,t)=(Bu,t+b\cdot u)\),
where \(B\) maps onto the other target coordinates (surjectivity of \(A\)). For each fixed horizontal target vector \(w\), the image's vertical fiber is exactly
\[
\{s:s\ge m(w)\},\qquad m(w)=\min_{Bu=w} (|u|^2+b\cdot u).
\tag{4}
\]
The minimum is attained by positive quadratic coercivity on the affine fiber and every greater height can be obtained by increasing \(t\). Complete the square:
\[
m(w)=\min_{Bu=w}|u+b/2|^2-|b|^2/4
=(w+Bb/2)^{\mathsf T}(BB^{\mathsf T})^{-1}(w+Bb/2)-|b|^2/4
\]
if the horizontal target dimension is positive. The minimum-norm solution formula follows by the orthogonal splitting into \(\ker B\) and its complement, where \(B\) is invertible. Since \(B\) is onto, \(BB^{\mathsf T}\) is positive definite. Thus (4) is an elliptic paraboloid solid up to affine change of target coordinates; if the horizontal target dimension is zero it is a halfline. Both are closed and convex quadrics.

### 3.2 Elliptic cone

Now write the active cone as the standard Euclidean self-dual Lorentz cone
\[
\mathcal C=\{(u,t):t\ge |u|\}.
\]
Its positive conic dual is itself; this follows directly from Cauchy–Schwarz and testing its null rays. The positive dual of the image cone \(A\mathcal C\), whether or not that image is closed, is
\[
(A\mathcal C)^*=\{y:A^{\mathsf T}y\in\mathcal C\}.
\tag{5}
\]
The transpose \(A^{\mathsf T}\) is injective into its range \(E\). Classify \(E\cap\mathcal C\). If \(E\) contains a timelike future vector, the Lorentz quadratic form \(t^2-|u|^2\) restricted to \(E\) has signature \((1,\dim E-1)\), by splitting off this timelike direction and its negative definite Lorentz-orthogonal complement. Its future cone is an elliptic cone in \(E\) (a halfline in dimension one). If \(E\) does not meet the interior, any nonzero intersection consists of future null vectors; two non-proportional such vectors have timelike sum, so in this case the intersection is either one ray or \(\{0\}\). Thus (5) is, up to an invertible linear coordinate change, an elliptic cone, a nonzero ray, or the zero cone. By the bipolar theorem the closure of \(A\mathcal C\) is respectively an elliptic cone, a halfspace, or the whole target. In the first case use self-duality of the elliptic cone up to inverse-transpose linear equivalence. If the actual image is closed and proper, it equals its closure and is one of the quadric solids claimed. This reasoning intentionally does not assert closedness of arbitrary cone projections.

### 3.3 Solid two-sheet hyperboloid branch

Finally let
\[
\mathcal H=\{(u,t):t\ge \sqrt{1+|u|^2}\}.
\]
Its ordinary support function, extended to \(+\infty\), is
\[
h_{\mathcal H}(a,s)=
\begin{cases}
-\sqrt{s^2-|a|^2},& s\le-|a|,\\
+\infty,&s>-|a|.
\end{cases}
\tag{6}
\]
At \(s=0,a=0\) the first formula gives zero. For \(s<-|a|\), the support maximization reduces to maximizing \(|a|r+s\sqrt{1+r^2}\) over \(r\ge0\); differentiation or Cauchy–Schwarz gives the displayed maximum. At negative null directions \(s=-|a|<0\) the same expression tends up to zero as \(r\to\infty\), giving supremum zero. Outside the negative Lorentz cone the support is infinite, either by letting \(t\to\infty\) for \(s>0\), or by an unbounded horizontal ray with positive leading coefficient when \(s\le0\) and \(|a|>|s|\).

For the linear image the support is \(h_{\mathcal H}(A^{\mathsf T}y)\), where \(A^{\mathsf T}\) is injective. The effective finite domain is its inverse image of the negative Lorentz cone. The same subspace-intersection trichotomy as in Section 3.2 applies.

If \(E=\operatorname{ran}A^{\mathsf T}\) meets the interior of the negative Lorentz cone, the quadratic \(q(A^{\mathsf T}y)\), \(q(a,s)=s^2-|a|^2\), is nondegenerate of Lorentz signature on the target dual, and the finite domain is its negative Lorentz component with boundary. Formula (6) is exactly the support function of an invertible linear image of the standard solid hyperboloid sheet of that target dimension: choose target dual coordinates putting the quadratic and the chosen component into canonical form, and use the transpose transformation for the primal linear image. The one-dimensional version of (6) is the support of a translated halfline, which is also a quadric solid.

If the intersection is a single nonzero ray but has no timelike vector, formula (6) is zero on that ray and infinite off it, which is exactly the support of a halfspace through zero. If the intersection is \(\{0\}\), the support has finite value zero only at zero, and the corresponding closure is the whole target. This uses the standard fact that a closed convex set is determined by its extended support function, and that a convex set and its closure have identical support functions. Thus whenever the image itself is proper and closed, it is one of the required quadric solids. This completes all canonical cases and proves the converse linear-image assertion.

## 4. Exact projection property and credits

A translated convex cone, not necessarily a quadric, has property \(\mathcal P_2\): every proper actually closed two-dimensional orthogonal image is a translated full-dimensional proper closed planar cone, hence a wedge or halfplane, which is a solid convex quadric in the plane under the source definition. Every solid convex quadric has \(\mathcal P_r\) in every possible projection order by Section 3. The converse for \(r=2\) is the parent Problem 7.1 theorem, and for \(r\ge3\) its cone alternative is rigidly reduced to a convex quadric by Section 2. These prove both equivalences.

The exact prior inputs are the canonical classification and proper-section lemma in Soltan 2019 and 2012, the classical Busemann theorem on central ellipsoidal sections (also used in the source), and elementary Lorentz cone duality. The significant projection-to-cone-or-quadric theorem is the parent rank-free conic argument, not repeated as a new result here. The additional higher-order sharpening removes the unnecessary arbitrary-cone alternative and the explicit converse establishes the full classification for the proper-closed-projection convention, independently of the known possible failure of closedness.

## 5. The strictly literal convention excluding whole-target closed projections

The source defines a convex solid to be distinct from the entire ambient space. Thus if one reads its phrase "every closed orthogonal projection ... is a solid convex quadric" with no implicit proper-projection qualification, a closed projection equal to the entire target is also forbidden. To avoid conflating this stricter convention with the preceding parent theorem, we give its separate exact classification.

**Corollary.** Let the stricter property require that every actually closed \(r\)-dimensional orthogonal projection is a proper solid convex quadric, including a requirement that none of them be the entire \(r\)-plane. Then, for every \(2\le r\le n-1\), the exact class consists of the ellipsoidal cylinders
\[
K=E_0+L,
\]
up to translation and invertible affine coordinate changes, where \(L\) is a lineality space of dimension strictly less than \(r\), and \(E_0\) is a full-dimensional solid ellipsoid in a complementary subspace (a genuine bounded ellipsoid when \(L=\{0\}\)). In particular this corollary is about the stricter literal property, not the weaker proper-closed property \(\mathcal P_r\) used above.

**Proof.** The strict property implies \(\mathcal P_r\), so by the theorem \(K\) is a convex quadric or (for \(r=2\)) a translated convex cone. We exclude every other candidate by exhibiting one entire-target projection; such an image is certainly actually closed.

If \(\operatorname{rec}K\) has nonempty interior, choose a nonzero \(v\in\operatorname{int}\operatorname{rec}K\) and an \(r\)-plane \(P\subset v^\perp\), possible because \(r\le n-1\). Then \(K|P=P\): for any \(z\in P\) and fixed \(k_0\in K\), the recession-interior property gives \(v+(z-k_0)/t\in\operatorname{rec}K\) for all sufficiently large \(t>0\). Multiplication by \(t\) and addition to \(k_0\) show \(z+tv\in K\); its projection is \(z\). This excludes every full-dimensional convex cone, translated or not, every elliptic cone cylinder, and every solid hyperboloid sheet cylinder, all of which have a full-dimensional recession cone. Halfspaces are included in this exclusion; a slab has lineality of dimension \(n-1\), so projecting onto an \(r\)-plane in that lineality space also gives the whole target.

For an elliptic paraboloid cylinder, in its canonical active coordinates there is one vertical basis direction and all horizontal coordinates (including lineality coordinates) range freely; every choice of them is admitted by taking the vertical coordinate sufficiently large. In the original Euclidean coordinates after any invertible affine change, the vertical active direction is replaced by its nonzero linear image \(v\), and the same statement means that the quotient by the line \(\mathbb R v\) is the whole quotient space. In particular projection onto any \(r\)-plane in \(v^\perp\) is the whole plane. This excludes all paraboloid cylinders without assuming their affine canonical axes are orthogonal in the original coordinates.

The only remaining canonical type is a cylinder with bounded ellipsoidal base, \(K=E_0+L\) (plus any original translation). Its image on any \(P\) is the sum of the compact linear image of \(E_0\) and the subspace \(L|P\); it is closed, since the sum of a compact set and a closed subspace is closed in finite dimensions. If \(\dim L\ge r\), choose \(P\subset L\) with \(\dim P=r\), giving entire target. If \(\dim L<r\), then \(L|P\) has dimension less than \(r\), so the quotient target by \(L|P\) is nonzero-dimensional and its projected ellipsoid is compact and full-dimensional. It cannot cover that quotient, hence the image is proper, and by Section 3 it is a solid convex quadric. This proves the strict-property classification and its converse. \(\square\)

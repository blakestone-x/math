# Exact cross-covariogram classification for direct products of Minkowski-indecomposable polytopes

Blake Stone — January 1, 2027

## Abstract

We classify every convex pair with the same cross covariogram as a pair of full-dimensional polytopes that are affine direct sums of relative Minkowski-indecomposable factors and intervals. The full list is finite up to a common translation: take the centered factors of the first polytope and the reflected centered factors of the second, reassign the resulting signed factors to two groups whose linear directions each form a direct sum of the ambient space, and retain precisely those assignments preserving the product of the two Euclidean product Jacobians. Unlike ordinary covariograms, the admissible cross assignments can mix factors from the two original bodies. The proof combines the complex hyperplane skeleton (including its multiplicities), which identifies whole interval factors, with the frequency-field irreducibility theorem for all Minkowski-indecomposable polytopes in any relative dimension. This gives a complete cross determination/classification for an extensive reducible class, among arbitrary convex-body pairs, rather than promising unconstrained uniqueness when factor reassignment is possible.

## 1. Source and exact classification

For full-dimensional compact convex bodies \(P,Q\subset\mathbb R^d\), \(d\ge2\), write
\[
 g_{P,Q}(x)=|P\cap(Q+x)|,\qquad
 F_K(z)=\int_K e^{\langle z,y\rangle}\,dy .
\]
The cross covariogram problem is Bianchi [1, Problem 3.28], allowing the natural associates (common translation and simultaneous reflection and swap) and asking about other pairs with equal cross covariograms. In the special case of the ordinary covariogram, Bianchi [1, Theorem 3.13] already proves that equality respects direct-sum decompositions into directly indecomposable factors in complementary spaces. If their intrinsic ordinary covariograms determine them, each can be reflected independently, up to translation. We use and credit this prior classification for ordinary covariograms; the present result provides instead the exact cross-factor assignment law including the cross-specific affine Jacobian condition. Bianchi also resolves the planar polygon cross-covariogram problem up to two exceptional families [1, Example 3.29 and Theorem 3.30] and those results remain prior in their scope.

Our two input theorems are the companion geometric hyperplane-skeleton classification [2] and the frequency-field irreducibility theorem [3]. The first says that every full-dimensional convex body has a maximal affine direct decomposition into interval factors and a prism-free residual, and its complete complex affine hyperplane zeros are exactly the nonzero periodic imaginary hyperplanes associated with those intervals. The second says that for every relative full-dimensional Minkowski-indecomposable convex polytope of dimension at least two, its formal vertex exponential polynomial is irreducible over the rational-function frequency field in every finitely generated vertex exponent lattice. Minkowski indecomposable means all Minkowski summands are points or homothetic copies, not just absence of a direct product.

Let \(c(K)\) stand for the centroid, in the intrinsic affine measure of a lower-dimensional body when needed. Suppose \(P,Q\) have direct decompositions
\[
 \begin{aligned}
 P&=p+\sum_{i=1}^r A_i,\qquad p=c(P),\\
 Q&=q+\sum_{j=1}^s B_j,\qquad q=c(Q),
 \end{aligned}
 \tag{1}
\]
where the factors are centered (\(c(A_i)=c(B_j)=0\)) convex polytopes, each with positive relative dimension, and
\[
 \mathbb R^d=\bigoplus_{i=1}^r V_i
           =\bigoplus_{j=1}^s W_j,\qquad
 V_i=\operatorname{span}(A_i),\quad W_j=\operatorname{span}(B_j).
\tag{2}
\]
Each factor of dimension at least two is assumed Minkowski indecomposable in its own direction space; dimension-one factors are unrestricted nondegenerate intervals. Components of dimension zero can be absorbed into the centering translations and are omitted. The direction spaces are not assumed orthogonal.

Collect the labeled centered polytopes in one signed list:
\[
 (C_1,\ldots,C_{r+s})=(A_1,\ldots,A_r,-B_1,\ldots,-B_s),
 \qquad U_\ell=\operatorname{span}(C_\ell).
\tag{3}
\]
For any finite list of subspaces \((E_1,\ldots,E_m)\) forming a direct sum equal to \(\mathbb R^d\), define the positive Euclidean product Jacobian
\[
 J(E_1,\ldots,E_m)
 =\left|\det[\mathcal B_1\ \cdots\ \mathcal B_m]\right|,
\tag{4}
\]
where \(\mathcal B_i\) is any orthonormal basis matrix of \(E_i\). This determinant is independent of these basis choices and ordering, and is the Jacobian of the addition map from the product equipped with its intrinsic Euclidean measures. For a single full-dimensional space it is \(1\). Write
\[
 J_P=J(V_1,\ldots,V_r),\qquad J_Q=J(W_1,\ldots,W_s).
\]

**Theorem (exact cross-factor assignment).** Under (1)–(3), let \(R,S\subset\mathbb R^d\) be arbitrary full-dimensional compact convex bodies. Then \(g_{R,S}=g_{P,Q}\) if and only if there is a partition \(I\sqcup I^c=\{1,\ldots,r+s\}\) of the labeled factors such that
\[
 \bigoplus_{\ell\in I}U_\ell
  =\bigoplus_{\ell\in I^c}U_\ell=\mathbb R^d,
 \tag{5}
\]
\[
 J((U_\ell)_{\ell\in I})\,J((U_\ell)_{\ell\in I^c})
 =J_PJ_Q,
 \tag{6}
\]
and for a common \(a\in\mathbb R^d\),
\[
 R=p+a+\sum_{\ell\in I}C_\ell,\qquad
 S=q+a-\sum_{\ell\in I^c}C_\ell.
 \tag{7}
\]
All sums appearing in (1), (2), and (5) are direct in their direction spaces. The geometric sums in (7) therefore represent genuine affine products. Repetitions and coincidences of possible classifications are allowed; the labels permit different instances of an equal factor. In particular the list is finite up to the common translation.

The original assignment \(I=\{1,\ldots,r\}\) and its complement satisfy (5)–(6) and give the two usual cross associates (possibly adjusting the common translation in describing the reflected swap). Other assignments can occur and are completely described by (5)–(7). The theorem is a classification, not a claim that the usual associates are the only ones for every reducible pair.

As one consequence, if one of \(P,Q\) is itself full-dimensional Minkowski indecomposable and the other has a decomposition of the form (1), then only the two usual associates occur. Indeed, the indivisible full-dimensional factor fills all the directions of whichever group contains it, so that group contains no other positive-dimensional factor.

## 2. Preliminary transform and polytope facts

For arbitrary full-dimensional convex bodies \(K,L\), applying Fubini to \(g_{K,L}\) gives the entire transform identity
\[
 \int_{\mathbb R^d}g_{K,L}(x)e^{\langle z,x\rangle}\,dx
 =F_K(z)F_L(-z).
\tag{8}
\]
Also its closed support is \(K-L\): it vanishes outside this difference, is strictly positive on \(\operatorname{int}K-\operatorname{int}L\), and the latter set is dense in \(K-L\). Thus if the target cross covariogram is that of polytopes \(P,Q\), any full-dimensional convex competitors \(R,S\) are automatically polytopes. Indeed \(R-S=P-Q\) is a polytope; a convex summand of a polytope is a polytope, since its convex support function and the complementary summand's support function sum to a function linear on each cone of a finite normal fan and must individually be linear on each such cone.

For a centered relative body \(D\) with nonempty relative interior in a linear space \(E\), write
\[
 F_D^{E}(z)=\int_D e^{\langle z,y\rangle}\,d\lambda_E(y)
\tag{9}
\]
for its intrinsic transform evaluated at ambient frequencies, where \(\lambda_E\) is the intrinsic Euclidean Lebesgue measure. For a centered singleton \(D=\{0\}\), the intrinsic measure is the unit point mass and the transform equals \(1\). We omit the superscript when the dimension is evident. A direct addition of factors equipped with these intrinsic measures gives
\[
 \begin{aligned}
 F_P(z)&=J_P e^{\langle z,p\rangle}
                \prod_{i=1}^r F_{A_i}(z),\\
 F_Q(-z)&=J_Q e^{-\langle z,q\rangle}
                \prod_{j=1}^s F_{-B_j}(z).
 \end{aligned}
\tag{10}
\]
The change of variables is a real linear isomorphism with constant positive Jacobian (4). It also proves that a direct sum of centered relative factors is centered: its normalized uniform distribution is the image of the product of their normalized intrinsic uniform distributions, so their centroids add.

For a nondegenerate centered segment \(D=[-L e/2,L e/2]\) in its line (\(e\) a real unit vector, \(L>0\)),
\[
 F_D(z)=\frac{2\sinh(L\langle z,e\rangle/2)}{\langle z,e\rangle},
\tag{11}
\]
with the removable value \(L\) when the denominator is zero. Its zeros are exactly the full complex hyperplanes \(\langle z,e\rangle=2\pi i m/L\), \(m\in\mathbb Z\setminus\{0\}\). Each is simple in its normal coordinate. Centering removes a nonvanishing exponential translation factor.

## 3. Identifying and assigning the whole interval factors

The complex hyperplane-skeleton theorem of [2] says that the interval factors of any convex body (in its own affine space) correspond exactly to its complete affine complex hyperplane zeros. In particular a relative body of dimension at least two, Minkowski indecomposable in that dimension, admits no such zeros: a nonzero interval factor would be a forbidden lower-dimensional Minkowski summand. The residual after stripping all prism directions has none either, within its relative dimension.

We need this assertion also for each relative transform \(F_D^E(z)\) viewed on the full ambient \(\mathbb C^d\). Translation of an affine body introduces only a nonzero exponential; we have already centered. Its ambient transform is the intrinsic transform on \(E\otimes\mathbb C\) composed with the complex-linear orthogonal projection to that space. The image of any ambient complex affine hyperplane under this surjective map has affine dimension at least \(\dim E-1\). If its image has full dimension and the transform vanishes on the entire original hyperplane, the intrinsic transform is identically zero, impossible since \(F_D(0)>0\). If the image has codimension one, it is itself an intrinsic affine hyperplane, forbidden by the skeleton theorem for a prism-free relative body. If \(E=\{0\}\) the transform is the constant one. Thus no higher-dimensional Minkowski-indecomposable factor, nor any prism-free relative residual, introduces an additional ambient complete hyperplane zero.

We now use the **multiplicity along a complete hyperplane** in the entire product \(F_P(z)F_Q(-z)\), not merely its zero set without multiplicities. This information is available from (8) when the entire cross covariogram is given. An affine complex hyperplane \(H\) lies in the zero set of a finite product of nonzero entire functions only if one factor vanishes identically on \(H\): the restricted holomorphic functions on the connected affine hyperplane form an integral domain. At a generic point of a complete zero hyperplane for the product, the multiplicity is the sum of the orders of exactly those interval factors whose zero family contains that hyperplane. Indeed any other interval factor is not identically zero on \(H\); its zero subset on \(H\) is proper. Similarly the noninterval factors are not identically zero there by the preceding paragraph. A finite collection of these proper holomorphic zero subsets cannot cover an open subset of \(H\) (or \(H\) itself), again by the identity theorem. At a point outside all of them, the interval factors having \(H\) as a zero each have a simple transverse zero by (11); every other factor is nonzero. This determines the generic hyperplane order exactly. This argument applies to all complete hyperplanes; no assumption on nongeneric intersections is needed.

It follows from (10) that the complete hyperplane zero data of the target product, with these orders, consist exactly of the interval factors among the multiset (3). Distinct unoriented real directions \(e\) give distinct parallel families: the two possible signs of a unit representative \(e\) produce the same family. Fix one such unoriented direction and choose a sign. For each associated factor length \(L\), consider the positive imaginary intercept sequence
\[
 \{2\pi m/L:m=1,2,\ldots\}.
\tag{12}
\]
The positive intercepts with their generic multiplicities identify the multiset of lengths uniquely. To see this for any finite number of lengths, the smallest positive intercept \(t_0\) is the smallest fundamental positive period, and its multiplicity is precisely the number of copies of that fundamental period (no larger fundamental period can have a smaller positive multiple). Subtract its full arithmetic family with that multiplicity, then repeat with the smallest remaining intercept if any. This process uniquely removes the finite family, including all overlaps between commensurate periods. In our input P and Q exhaust at most two lengths for each unoriented direction, because each body's prism directions in a direct sum are linearly independent. No need to assume that the two lengths differ or that their ratio is irrational.

Now take arbitrary convex competitors \(R,S\) with the same cross covariogram. We established they are polytopes. Apply the hyperplane-skeleton theorem of [2] to each: it gives a direct decomposition into its entire collection of interval factors and a prism-free residual. Center the residual and center the interval factors, accounting for the total centroid by the direct-product integration of §2. Write
\[
 \begin{aligned}
 R&=r_0+R_0+\sum_{a=1}^{k_R}D_a,\\
 -S&=-s_0+T_0+\sum_{b=1}^{k_S}E_b ,
 \end{aligned}
\tag{13}
\]
where \(r_0=c(R),\,s_0=c(S)\), all displayed relative factors including \(R_0,T_0\) are centered, the direction spaces in each sum form a direct decomposition of the ambient space, and \(R_0,T_0\) are prism-free within their relative dimensions (possibly zero). Reflection of a centered interval leaves it unchanged.

The generic multiplicity discussion applies to the product obtained from (13) just as to (10). Equality (8) of the two products now shows their complete hyperplane orders agree. Hence, for each direction, the greedy reconstruction (12) gives exactly the same whole lengths with their multiplicities. The centered intervals in (13) are precisely a reassignment, between \(R\) and \(-S\), of the entire labeled interval factors in (3). Their orientations and lengths match in the ambient fixed coordinates. In particular a single interval length cannot be split into smaller intervals or manufactured from an irreducible factor of higher dimension.

The use of multiplicities here is essential: an inclusion of bare frequency lattices would allow length multiplication, but the exact entire-product equality persists with each generic order. For the resulting interval factors, the products of their centered transforms are literally identical by (11), not merely associated.

## 4. Relative irreducibility over the common ambient frequency field and lattice

Let \(\Gamma\subset\mathbb R^d\) be any finitely generated additive subgroup containing the vertices of all centered factors being studied, including the residuals \(R_0,T_0\). We can enlarge it further by the centroid differences so that the exponential translations in all products correspond to Laurent monomials. Write \(k=\mathbb C(z_1,\ldots,z_d)\) for the ambient frequency field. For any relative polytope in a linear subspace, the vertex exponential formula in its intrinsic dimension defines a formal polynomial in \(k[\Gamma]\):
\[
 H_D=\sum_{v\in\operatorname{vert}(D)}
 c_{D,v}^{\mathrm{int}}(\operatorname{proj}_E z)\,\chi^v,
\tag{14}
\]
where the cone coefficients are nonzero rational functions of the intrinsic frequency. In dimension zero take \(H_D=1\) for the centered point. As in [3], distinct exponentials of distinct physical vertices are linearly independent over the rational-function field of the full ambient frequency, so evaluation is injective on \(k[\Gamma]\). The elementary verification is to clear denominators, choose a generic real line \(z=tu\) with all finitely many exponent values distinct and with some nonzero polynomial coefficient not identically zero along the line, then isolate the largest exponent by \(t\to+\infty\). Hence equality of these entire exponential products after clearing denominators is equality of the corresponding formal Laurent polynomials. The ring is a unique factorization domain.

**Lemma (irreducibility under ambient extension).** If \(D\) is a centered full relative-dimensional Minkowski-indecomposable polytope in a linear space \(E\subset\mathbb R^d\) of dimension \(e\ge2\), then \(H_D\) in (14) is irreducible in \(k[\Gamma]\), for every \(\Gamma\) as above containing the vertices.

**Proof.** Put \(\Gamma_E=\Gamma\cap E\). It is a finitely generated free abelian subgroup of \(\Gamma\), and is pure: if \(m\gamma\in\Gamma_E\) for a nonzero integer \(m\), the real linear-space condition gives \(\gamma\in E\), hence \(\gamma\in\Gamma_E\). Thus the finitely generated abelian quotient \(\Gamma/\Gamma_E\) is torsion-free and free abelian. Lifting a basis of this quotient splits \(\Gamma=\Gamma_E\oplus\Lambda\). The group ring over \(\Gamma_E\) therefore extends to the one over \(\Gamma\) just by adjoining further invertible Laurent variables.

Choose orthonormal coordinates adapted to \(E\), so the intrinsic frequency field \(k_E=\mathbb C(z_1,\ldots,z_e)\) embeds in \(k=\mathbb C(z_1,\ldots,z_d)\) by a real invertible linear coordinate change and the extension is purely transcendental. By [3, Theorem 7], \(H_D\) is irreducible in the Laurent polynomial ring \(k_E[\Gamma_E]\). This ring is a UFD, so the corresponding principal ideal is prime. It remains prime and proper after adjoining independent polynomial variables and inverting the nonzero polynomials in those extra frequency variables over \(k_E\): the quotient is a domain, and each such polynomial remains nonzero in it, as the coefficient field embeds and the adjoined variables remain independent. This gives the field extension to \(k[\Gamma_E]\). Adjoining further Laurent variables for \(\Lambda\) still preserves the proper prime ideal (the quotient is a Laurent polynomial ring over a nonzero domain). Thus the same nonunit \(H_D\) remains irreducible in \(k[\Gamma]\). This proves the lemma without any unwarranted assumption that the full real linearization of the exponent lattice embeds injectively into the physical space. \(\square\)

This lemma is a standard algebraic extension step using the new intrinsic irreducibility theorem [3]. It differs from asserting irreducibility over an arbitrary algebraic extension of the frequency field, which is not needed here.

## 5. Reassigning every noninterval factor and forcing direct sums

Return to the cross-product identity of (8), inserting the relative decompositions (10) and (13). Let \(J'_R,J'_S\) be the constant positive Euclidean product Jacobians for the maximal-prism decompositions (13). The total centered interval product is the same on both sides by §3. It can be canceled on a nonempty open set where it does not vanish (it is nonzero at zero), and the resulting equality then holds everywhere by analytic continuation. We obtain
\[
 J_PJ_Q e^{\langle z,p-q\rangle}
       \prod_{\substack{\ell=1\\\dim U_\ell\ge2}}^{r+s}F_{C_\ell}(z)
 = J'_R J'_S e^{\langle z,r_0-s_0\rangle}
       F_{R_0}(z)F_{T_0}(z).
\tag{15}
\]
After passing to the common formal Laurent polynomial ring of §4, the scalar constants and the exponential translations are Laurent units. Every \(H_{C_\ell}\) in the product on the left is irreducible by the lemma of §4. Consequently unique factorization gives a partition \(I_{\mathrm{high}}\sqcup I_{\mathrm{high}}^c\) of these higher-dimensional labeled factors with
\[
 H_{R_0}\sim \prod_{\ell\in I_{\mathrm{high}}}H_{C_\ell},
 \qquad
 H_{T_0}\sim \prod_{\ell\in I_{\mathrm{high}}^c}H_{C_\ell},
\tag{16}
\]
where association means multiplication by a nonzero scalar rational function and a single Laurent monomial. Repeated associate factors cause no problem: allocate their multiplicities to the corresponding labeled factors. Empty products mean a unit.

The Newton hull of a product is the Minkowski sum of the Newton hulls of its factors. Upon applying the physical linear projection of the exponent lattice, the hull of the support of each \(H_D\) is exactly \(D\), because every vertex coefficient is nonzero. It follows from (16) that, up to translation in the ambient coordinates,
\[
 R_0\ \text{is }\sum_{\ell\in I_{\mathrm{high}}}C_\ell,\qquad
 T_0\ \text{is }\sum_{\ell\in I_{\mathrm{high}}^c}C_\ell.
\tag{17}
\]
These conclusions use the entire physical convex hull of each polynomial, not a conjectural interpretation of its individual factor coefficients as a convolution density. At this point the sums in (17) have not yet been assumed direct, and no directness assertion is used to derive them. A unit corresponds to the singleton Newton hull, so the statement includes dimension zero.

Combine (17) with the interval reassignments of §3. This specifies one labeled partition \(I\sqcup I^c=\{1,\ldots,r+s\}\), collecting both types of factors, such that \(R\) and \(-S\) are translates of the physical Minkowski sums
\[
 M_I=\sum_{\ell\in I}C_\ell,\qquad
 M_{I^c}=\sum_{\ell\in I^c}C_\ell.
\tag{18}
\]
Both sums are full dimensional by the competitor hypothesis. The affine direction of such a sum is the sum of the factor direction spaces since each relative factor has nonempty relative interior. Therefore
\[
 d=\dim \sum_{\ell\in I} U_\ell
      \le\sum_{\ell\in I}\dim U_\ell,\qquad
 d=\dim \sum_{\ell\in I^c} U_\ell
      \le\sum_{\ell\in I^c}\dim U_\ell.
\tag{19}
\]
The combined sum on the right is exactly \(2d\) by the original direct decompositions (2). Both inequalities in (19) must be equalities. Thus each group spans the ambient space **as a direct sum**, exactly (5). This is the key dimension constraint; it prevents a noninterval factor reassignment producing a non-direct Minkowski sum as a competitor despite the initial formal algebra only determining Newton hulls.

Each \(M_I,M_{I^c}\) in (18) is now centered by the product integration of §2. The translation vectors locating the actual \(R,-S\) are consequently exactly \(r_0\) and \(-s_0\), respectively. No additional noncentral translation can be hidden in (17), and we have
\[
 R=r_0+M_I,\qquad S=s_0-M_{I^c}.
\tag{20}
\]

## 6. Jacobian condition and sufficiency

For the direct sums (20), their entire product transform is now
\[
 F_R(z)F_S(-z)
 =J_IJ_{I^c} e^{\langle z,r_0-s_0\rangle}
       \prod_{\ell=1}^{r+s}F_{C_\ell}(z),
\tag{21}
\]
where \(J_I=J((U_\ell)_{\ell\in I})\) and similarly for \(I^c\). The target entire product (10) is
\[
 F_P(z)F_Q(-z)
 =J_PJ_Q e^{\langle z,p-q\rangle}
       \prod_{\ell=1}^{r+s}F_{C_\ell}(z).
\tag{22}
\]
The common product is nonzero at \(z=0\) since all relative factors have positive intrinsic volumes. Comparing (21)–(22) first at zero gives \(J_IJ_{I^c}=J_PJ_Q\). Cancelling the product near zero and comparing their linear derivatives gives \(r_0-s_0=p-q\), equivalently \(r_0=p+a,\ s_0=q+a\). These are exactly (6)–(7).

Conversely, suppose a partition satisfies (5)–(6), and construct \(R,S\) by (7). Their sums are direct, centered before their indicated translations, and full dimensional. Direct-product integration yields (21); conditions (6)–(7) make it equal to (22). By (8) and uniqueness of the Fourier transform of compactly supported integrable functions, \(g_{R,S}=g_{P,Q}\) almost everywhere, hence everywhere by continuity of covariograms (translation continuity of \(L^1\) for the indicator functions). This proves sufficiency and completes the classification.

The Jacobian condition cannot simply be omitted in an oblique decomposition: intrinsic factor volumes are fixed, but changing assignments may alter the volumes of the two ambient products because the angles between summand spaces change. Equation (6) is their exact product compatibility, while the individual ambient volumes need not be unchanged. No extra compatibility conditions are hidden in the theorem, because transform equality directly verifies sufficiency.

For a direct falsification check against the known exceptional planar parallelogram pairs, Bianchi [1, Example 3.29] uses centered segments in the directions \(e_1,(e_1+e_2)/\sqrt2,e_2,(e_1-e_2)/\sqrt2\), where \(e_1,e_2\) are orthogonal unit vectors. The reassignment of the fourth direction to the first body and the second to the second body leaves both two-factor Jacobians equal to \(1/\sqrt2\), hence their product \(1/2\), whatever the positive segment lengths. This is exactly a nontrivial permissible assignment of (5)–(6), agreeing with the first family of prior examples. In his other family the paired bodies share one segment direction and swap two unequal lengths in that direction, keeping both direction lists unchanged; (6) is again automatic. Thus the classification reproduces, rather than contradicts, the known two exceptional planar families. Their full planar completeness remains prior [1, Theorem 3.30].

## 7. Scope and credited antecedents

The new classification combines two proved inputs: the exact hyperplane-skeleton theorem [2], which in this cross setting is used with multiplicities to assign whole intervals, and the intrinsic irreducibility theorem [3], which handles every higher-dimensional relative Minkowski-indecomposable polytope. The finite direct-sum reassignment with the exact two-Jacobian compatibility condition is the additional cross result. Bianchi's ordinary direct-sum covariogram theorem [1, Theorem 3.13] remains an explicit antecedent. In particular we do not claim to be the first to classify ordinary covariograms of directly decomposable products. The cross theorem includes direct products of intervals, triangular factors in dimension two, simplicial factors of dimension at least three, and the whole relative Minkowski-indecomposable class (including the recent examples with no triangular two-face), in arbitrary affine transverse directions. It does not extend without further work to directly indecomposable factors that are Minkowski decomposable and whose frequency-polynomial factorization is not established.

[1] G. Bianchi, *The covariogram problem*, author's survey https://people.dimai.unifi.it/bianchi/lavori/covariogram_survey14.pdf , §3.2 Theorem 3.13 (ordinary direct decomposition), §3.6 Problem 3.28 and the planar polygon cross theorem and exceptions.

[2] B. Stone, *Complete planar Fourier-zero inclusion and the hyperplane skeleton of arbitrary convex bodies*, January 1, 2027, Theorem 2; companion on complete hyperplane zeros and canonical affine interval factors. Immutable source https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Geometry/Kobayashi-ComplexFourierZeroSet-AllConvexPolytopes-RittNewtonSquarefreeness-MinkowskiDivisibility-20270101/CompletePlanarDivisibility-HyperplaneSkeleton-PrismRigidity/paper.md .

[3] B. Stone, *Covariogram and cross-covariogram uniqueness for every Minkowski-indecomposable polytope*, January 1, 2027, Theorem 7 (intrinsic lattice-extension irreducibility). Immutable source https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Geometry/Bianchi-MinkowskiIndecomposablePolytopes-AllDimensionalCovariogramCrossUniqueness-FrequencyFieldIrreducibility-20270101/paper.md . Its proof is not asserted anew here.

The planar classification and ordinary decomposition remain explicitly credited; the present classification concerns the cross covariogram for the stated higher-dimensional factor class.

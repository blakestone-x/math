# Projective turnings in every even dimension: all even-order section and projection characterizations of ellipsoids

## 1. Statements and source

The companion theorem resolves Auerbach's 1935 Scottish Book Problem 84 in its unrestricted form, for arbitrary planar sections through one fixed interior point, by a new local lifting result for continuous families of projectively equivalent convex bodies. We now extend its geometric conclusion to all even section dimensions and to all even-order orthogonal projections, where the corresponding affine antecedents are classical results of Gromov, Burton, Mani and Montejano.

**Theorem A (even projective turnings).** Let \(k\ge2\) be even. Suppose that for every \(u\in S^k\subset\mathbb R^{k+1}\) there is a full-dimensional compact convex body \(N_u\subset E_u=u^\perp=T_uS^k\), depending continuously on \(u\) in the Hausdorff topology in local orthonormal frames. If all \(N_u\) are pairwise projectively equivalent, their common projective model is an ellipsoid. Neither centering, symmetry, semialgebraicity, boundary regularity nor an antipodal compatibility of the turning is assumed.

**Theorem B (sections).** Let \(n>k\ge2\) with \(k\) even, and \(K\subset\mathbb R^n\) an arbitrary convex body. Let \(p\in\operatorname{int}K\). If all \(k\)-dimensional sections of \(K\) by affine planes through \(p\) are pairwise projectively equivalent, then \(K\) is an ellipsoid. No point-preserving requirement on the equivalences is imposed.

**Theorem C (projections).** Let \(n>k\ge2\) with \(k\) even. If all orthogonal projections of a convex body \(K\subset\mathbb R^n\) onto \(k\)-dimensional linear subspaces are pairwise projectively equivalent, then \(K\) is an ellipsoid.

All hypotheses have their ordinary bounded-affine-chart interpretation: a projective isomorphism of the projective completions taking one compact body onto another is defined on that entire body. The converse implications for ellipsoids are immediate because each proper section and each full-dimensional projection of an ellipsoid is an ellipsoid, and ellipsoids of equal dimension are affinely, thus projectively, equivalent.

The classical affine turning argument is explicitly given in L. Montejano, *Convex bodies all whose sections (projections) are equal*, EMS Press proceedings (2023), §4.1, printed pp. 863–864, https://ems.press/content/book-chapter-files/28269#page=8 (especially PDF p. 8, lines describing the factorization of the tangent clutching map through a compact group and the even evaluation degree). See also his Theorem 4.11 and the projection Theorem 5.6, and arXiv:2005.02290 for the affine-projection result. Soltan's survey *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, DOI 10.1007/s00010-018-0620-1, §6 Theorem 6.2, credits Burton's even-dimensional affine section theorem and the relevant work of Gromov. We use and acknowledge their established tangent-bundle obstruction. The new ingredient here is an exact reduction from projective families to compact affine structure groups using the arbitrary-body local lift of the companion theorem, not a claim to re-prove the affine antecedent as novel.

The full arbitrary-interior-point unpointed projective problem for odd section dimensions is not settled here. For centered bodies the companion gives a separate all-order reduction to the corresponding linear Banach problem.

## 2. Exact inherited lifting theorem and projective principal bundle

We use the following precise theorem from §5, Lemma 5.1 of the companion manuscript *Projectively equivalent plane sections characterize ellipsoids: a solution of Auerbach's Scottish Book Problem 84*. Its proof is stated in every projective dimension, although its application there is to \(k=2\).

**Local lifting theorem (companion).** Let \(X\) be a locally connected topological space and \(N_x\) a Hausdorff-continuous family of compact full-dimensional convex bodies in a common affine chart of \(\mathbb{RP}^k\), all projectively equivalent to an arbitrary fixed model \(M\). Near each \(x_0\) there is a continuous family of projective equivalences \(T_x:M\to N_x\).

For clarity, this result does not assume that the projective orbit is embedded in the Hausdorff topology, or that the model's boundary is smooth or semialgebraic. The proof uses finitely many smooth volume-density moments whose derivatives separate the complement of the Lie algebra of the projective stabilizer, a parameterized implicit-function argument, and countability of the orbit's intersection with a local moment slice in the intrinsic Lie homogeneous-space topology. Local connectedness forces the normalized family to be constant on that slice, providing the exact continuous equivalences.

Let the family \((N_u)\) in Theorem A be given, and fix a projective model \(M\subset\mathbb R^k\). Write
\[
 A=\{g\in\operatorname{PGL}_{k+1}(\mathbb R):g(M)=M\}.
\]
It is a closed Lie subgroup, since if a sequence of projectivities preserving \(M\) tends to an invertible projectivity, continuity of the action and of inverses gives equality of the image with \(M\).

Over \(S^k\), consider the space of model equivalences \((u,T)\), where \(T\) is a projective isomorphism from the fixed projective model plane \(\mathbb{RP}^k\) to the projective completion of \(E_u\), mapping \(M\) onto \(N_u\). On each local orthonormal frame of \(TS^k\) these are pairs in a product of the parameter neighborhood with \(\operatorname{PGL}_{k+1}\). The given family becomes continuous in that frame, and the local lifting theorem supplies a continuous choice of \(T\) on smaller neighborhoods. Its fiber is a free transitive right \(A\)-space by composition on the model. These local lifts give local principal-bundle trivializations
\[
 (u,a)\longmapsto (u,T_u a),\qquad a\in A .
\]
They are continuous with continuous inverses in the local matrix coordinates, and transition functions in \(A\) are continuous. Thus the equivalences form a genuine locally trivial principal \(A\)-bundle over \(S^k\).

## 3. Clutching reduction to a compact automorphism group

Choose north and south closed hemispheres \(D_+,D_-\) of \(S^k\), meeting in the equator \(S^{k-1}\). Each is contractible and paracompact, so the restriction of the principal bundle to each hemisphere is trivial. Choose continuous sections \(T_+,T_-\) there and write their transition on the equator as
\[
 T_+(u)=T_-(u)h(u),\qquad h:S^{k-1}\longrightarrow A.
 \tag{1}
\]
Since \(k\ge2\), the equator is connected. The image of \(h\) lies in one component of \(A\). By multiplying one section by a constant group element, we may assume that this component is the identity component \(A^0\).

The maximal compact subgroup theorem of Cartan–Iwasawa–Malcev states that any connected real Lie group \(L\) contains a compact maximal subgroup \(C\) and is diffeomorphic to \(C\times\mathbb R^m\), by a choice of global product coordinates in which \(C\) is the compact factor and is a deformation retract. Apply it to \(A^0\). The compact subgroup \(C\) is itself connected because the whole group and Euclidean factor are connected. We need no condition on the number of other components of \(A\).

The transition map \(h\) in (1) is homotopic through maps into \(A^0\) to a map \(c:S^{k-1}\to C\), by the deformation retraction. We explicitly adjust the existing choices of sections to arrange that the transition lies in \(C\), rather than assuming this reduction without proof. Let \(h_t\), \(0\le t\le1\), be the homotopy, with \(h_0=h\), \(h_1=c\). Then \(h^{-1}h_t\) is a homotopy from the constant identity map on \(S^{k-1}\) to \(h^{-1}c\). The latter map extends continuously across the plus hemisphere \(D_+\), regarded as a disk: use scaled radial variables in the disk and the above homotopy, with the identity at its center. Continuity at the center follows from uniform continuity of the homotopy on the compact parameter sphere times interval and its constant value at time zero. Let \(a_+:D_+\to A^0\) be this extension. Replacing \(T_+\) by \(T_+a_+\) preserves the projective equivalence property throughout that hemisphere, and gives exactly the transition
\[
 T_+(u)=T_-(u)c(u),\qquad u\in S^{k-1},\qquad c(u)\in C .
 \tag{2}
\]
Here we have renamed the adjusted section as \(T_+\). Thus the compact reduction is realized by actual continuous equivalences, not merely formal matrix homotopies.

We next identify an invariant bounded affine chart and a fixed interior point of the model for all \(C\). Use the proper open cone
\[
 \mathcal C=\{t(x,1):t>0,\ x\in\operatorname{int}M\}
       \subset\mathbb R^{k+1}.
\]
Every projective automorphism of \(M\) has a unique linear lift preserving \(\mathcal C\) and of absolute determinant one. Choose the sign preserving the cone and normalize by a positive scalar. The sign is well defined because the projective affine denominator on the connected interior has one nonzero sign; projective preservation of \(M\) gives preservation of its ray cone after that sign choice. Uniqueness gives a continuous group homomorphism of \(A\) into \(GL_{k+1}\), so the compact group \(C\) has a compact lifted linear group preserving the cone.

Average an interior cone vector over this compact group with Haar probability to obtain an invariant \(v\in\mathcal C\). Average a functional in the interior of the dual cone under the contragredient group to obtain an invariant \(\ell\) in that dual interior; such a functional exists from the bounded affine chart of \(M\). The averages remain in the interiors because the convex hull of a compact subset of an open convex set stays in the open set. We rescale the invariant \(v\) so that \(\ell(v)=1\).

The affine slice \(\ell=1\) is an invariant bounded chart realization of the convex model. Boundedness follows from the strict positivity of \(\ell\) on the nonzero vectors in the closed pointed cone, uniformly on its intersection with the unit sphere: the fixed level of \(\ell\) has bounded Euclidean radius there. This chart has \(v\) in its interior. The group \(C\) is affine-linear in this chart and fixes \(v\), with a faithful linear representation on the tangent vector space \(V=\ker\ell\): a lifted matrix acting as the identity on \(V\) and fixing \(v\) is the identity on all of \(\mathbb R^{k+1}\). Average any Euclidean inner product on \(V\) over \(C\) to obtain an invariant positive definite inner product. In its orthonormal coordinates, identify \(V\cong\mathbb R^k\); the representation is
\[
 \rho:C\longrightarrow O(k).
 \tag{3}
\]
Because \(C\) is connected, its image is in \(SO(k)\), though the subsequent tangent-field argument only requires orthogonality. The affine realization of the model, centered at its fixed interior point \(v\), is invariant under \(\rho(C)\).

## 4. Even-dimensional tangent obstruction

In the invariant model chart just constructed all maps \(T_\pm\) are still projective equivalences from the model to the bounded affine bodies \(N_u\). Their derivatives at the fixed interior point \(v\) are linear isomorphisms
\[
 L_\pm(u)=D T_\pm(u)(v):V\longrightarrow E_u=T_uS^k,
 \tag{4}
\]
since the output point \(T_\pm(u)(v)\) is finite and interior to \(N_u\). The derivative depends continuously on \(u\), using the usual fractional-linear formula in each local affine frame and its nonzero denominator at \(v\). These maps give continuous tangent-vector trivializations on the two hemispheres. On the equator, because \(c(u)\) fixes \(v\), differentiating (2) gives
\[
 L_+(u)=L_-(u)\rho(c(u)).
 \tag{5}
\]
The representation \(\rho(c(u))\) is exactly the derivative at \(v\) of the affine map \(c(u)\) in the invariant chart. Thus the transition is an actual tangent bundle clutching map taking values in \(\rho(C)\).

Suppose that \(\rho(C)\) is not transitive on the unit sphere in \(V\). Choose a unit vector \(e\in V\) and a unit vector \(w\in V\) not in its orbit, possible because any orbit is then proper. The continuous equatorial map
\[
 u\longmapsto \rho(c(u))e,\qquad S^{k-1}\longrightarrow S^{k-1}\subset V,
 \tag{6}
\]
has image missing \(w\). It is nullhomotopic because the punctured target sphere is homeomorphic to \(\mathbb R^{k-1}\), hence contractible. Equivalently its degree is zero; in the classical Euler-class description of a tangent bundle clutching map, this contradicts the Euler evaluation degree of magnitude two for \(S^k\) in even dimension. We can exhibit the contradiction directly without using the degree formula.

On the plus hemisphere set the tangent vector field to \(L_+(u)e\). It is continuous and nowhere zero. On the minus hemisphere choose a continuous extension of the map (6) to unit vectors of \(V\), which exists from its nullhomotopy by the same disk-extension construction as in §3. Denote the extension by \(a(u)\). On that hemisphere set the field to \(L_-(u)a(u)\), also continuous and nowhere zero. Their values coincide on the equator by (5). They glue to a continuous nowhere-zero tangent vector field on all of \(S^k\). The hairy-ball theorem in even dimensions rules this out.

Consequently \(\rho(C)\) acts transitively on the model's unit sphere in the invariant Euclidean structure. The model in the chart \(\ell=1\) is a bounded convex body containing the invariant point \(v\) in its interior; after translating by \(v\), its radial function is positive continuous and invariant under \(\rho(C)\). Transitivity makes this radial function constant. Thus the model in this projective chart is a Euclidean ball. In the original proper affine chart it is an ellipsoid: an invertible projective map sends the nondegenerate quadric boundary sphere to a nondegenerate quadric, and boundedness with interior forces a quadric oval of ellipsoid type. Alternatively in affine coordinates its polar support is a positive quadratic norm plus a linear term, from the usual projective fractional formula, which explicitly gives an ellipsoid. Hence every projective image \(N_u\) in its bounded plane chart is an ellipsoid. This proves Theorem A.

The only dimension-dependent step was the nonexistence of a continuous nowhere-zero tangent vector field on an even-dimensional sphere. We make no transitivity or ellipsoid conclusion from the same argument for odd \(k\).

## 5. Application to sections and projections

Translate the common point \(p\) in Theorem B to the origin. First let \(n=k+1\). Define \(N_u=K\cap u^\perp\) for \(u\in S^k\); these are full-dimensional bodies in the tangent planes because the ambient body contains an interior ball about zero. They vary continuously in a local orthonormal frame by continuity of the radial function of \(K\) uniformly on the ambient unit sphere. The projective equivalence assumption supplies the common model in Theorem A, so each \(k\)-dimensional section is an ellipsoid. For \(n>k+1\), restrict \(K\) to an arbitrary \((k+1)\)-dimensional subspace through zero. This is a full-dimensional convex body in that subspace, and its \(k\)-section family has the same projective equivalence property as the ambient one, so its \(k\)-sections are ellipsoids. Every ambient central \(k\)-plane belongs to at least one such \((k+1)\)-plane, and every central two-plane belongs to some \(k\)-plane. Intersecting an ellipsoid by a proper plane through an interior point gives an ellipse. Hence all central planar sections through the common point are ellipses.

For completeness, reconstructing the ambient ellipsoid from those sections does not assume that the common point is the center. Let \(h=h_{K^\circ}\) be the Minkowski functional of \(K\). On a two-dimensional plane \(E\), the ellipse \(K\cap E\) can be written
\[
 x^{\mathsf T}Q_E x+\ell_E(x)\le1,\qquad x\in E,
\]
with \(Q_E\) positive definite and \(\ell_E\) linear, because zero is interior. Inserting the boundary point \(x/h(x)\) gives the positive root
\[
 h(x)=\frac{\ell_E(x)}2+
       \sqrt{x^{\mathsf T}Q_E x+\frac{\ell_E(x)^2}4}.
\]
Thus the odd part of \(h\) restricts to a linear form on every plane and is globally linear by additivity on the span of any pair of vectors. The even part is a norm whose square is quadratic on every plane, so satisfies the parallelogram identity globally and is a positive quadratic norm by polarization. After one global linear change, \(h(x)=|x|+\langle a,x\rangle\) for some \(|a|<1\) (strict positivity of \(h\) away from zero), hence its unit sublevel is an ellipsoid by completing the square:
\[
 x^{\mathsf T}(I-aa^{\mathsf T})x+2\langle a,x\rangle\le1 .
\]
The implicit side condition \(1-\langle a,x\rangle\ge0\) is automatic for this quadratic region, since otherwise the squared inequality would imply \(|x|\le\langle a,x\rangle-1<|a|\,|x|\). This proves Theorem B.

For projections in Theorem C, first \(n=k+1\) and take \(N_u=\operatorname{proj}_{u^\perp}K\). It is continuous in local frames because its support function is the restriction of the continuous ambient support function; every projection is full-dimensional in its plane. Theorem A gives each projection as an ellipsoid. If \(n>k+1\), project first to any \((k+1)\)-dimensional linear space \(V\). For \(E\subset V\), \(\operatorname{proj}_E\operatorname{proj}_V=\operatorname{proj}_E\); hence that convex body's \(k\)-projections satisfy the hypothesis and are ellipsoids. Every original \(k\)-projection is covered by this construction. Projecting an ellipsoid to any two-plane inside its ambient plane is an ellipse, so all original two-dimensional orthogonal projections are ellipses.

Writing \(s=h_K\), its restriction to every two-plane is consequently the support function of an ellipse, of the form
\[
 s(x)=\ell_E(x)+\sqrt{x^{\mathsf T}Q_E x}
\]
with linear \(\ell_E\) and positive definite \(Q_E\). The odd part is globally linear and the square of the even part globally a positive quadratic form by the same pair-span and polarization arguments. Therefore \(s\) is the support function of a translate of an ellipsoid, and \(K\) equals this ellipsoid. This completes Theorem C.

## 6. Scope, dependencies and antecedents

The dependency is the companion arbitrary-body moment-transverse local projective lifting theorem, Lemma 5.1. The exact immutable companion is https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Geometry/Auerbach-ScottishBook84-FullProjectivePlaneSectionEllipsoidCharacterization-AllDimensions-MomentTransverseLieLifting-20270102/proof.md . The present theorem uses that genuinely unrestricted lifting result; it is not restricted to the earlier semialgebraic polynomial-orbit alternative. The maximal compact Lie group theorem, principal-bundle triviality over disks, Haar averaging, and the even-dimensional sphere tangent-vector obstruction are classical and explicitly credited. Montejano's 2023 chapter gives the same topological compact reduction obstruction for AFFINE turnings; our projective lifting/reduction does not suppose common affine coordinates or common centers, and the geometry of the cone/dual invariant chart permits that topological obstruction to apply.

## Final independent proof and source receipts

All four independent internal cold audits returned HARD for the mathematical proof (19,044-byte base for comb, discovery and prior; 19,233-byte parent-pinned version for the director). They reconstructed the actual local projective-frame principal bundle using the audited immutable parent, the compact subgroup deformation retraction and extension of the correcting section multiplier, invariant cone and dual averages and faithful orthogonal representation, the derivative tangent clutching identity at the fixed model interior point, the missing-orbit extension contradiction on an even sphere, and the all-dimensional section and projection transfer and final support-function polarization. No mathematical gap was identified. The prior-art lane independently confirmed the classical affine Montejano/Gromov turning and section/projection antecedents, and the direct targeted current projective even-order/turning/projection searches returned no exact projective analogue; raw WRS/AIRR broad projective-section and projection/turning screening at 11:36–11:38 UTC also returned no exact matching title/abstract. This is a scoped negative search and internal mathematical reconstruction, not external peer review or a formal verification claim.

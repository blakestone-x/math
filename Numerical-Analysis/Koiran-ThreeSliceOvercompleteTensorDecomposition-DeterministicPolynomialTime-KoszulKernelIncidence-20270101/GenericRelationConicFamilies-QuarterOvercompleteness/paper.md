# Quarter-overcomplete three-slice tensor decomposition via generic relation-conic families

Blake Stone — January 1, 2027

## Abstract

We improve the deterministic exact polynomial-time three-slice tensor decomposition range from the preceding \(r\le6n/5\) theorem to \(r\le\lfloor(5n-1)/4\rfloor\) for generic \(n\times n\times3\) tensors with \(r>n\). More generally the method works on rectangular \(m\times n\times3\) tensors whose two overcompleteness deficits \(r-m,r-n\) are nonnegative and their maximum is at most \((r-1)/5\). It uses the same Koszul-kernel incidence and bounded-variable exact elimination, but replaces the finite reduced witness by a generic incidence argument for conics through a variable projective point, coupled with independent relation spaces of the two large factors. At the boundary of the range, each side's finitely many possible spurious directions are removed by intersecting the two observable sets. The proof gives essential uniqueness over \(\mathbb C\) and an exact polynomial-time real recovery algorithm, with no approximation or conditioning assertion.

## 1. Statement and dependencies

Let \(A=\mathbb F^m\), \(B=\mathbb F^n\), \(C=\mathbb F^3\), and
\[
          T=\sum_{i=1}^r a_i\otimes b_i\otimes c_i.
\]
Let \(s_A=r-m\) and \(s_B=r-n\). Assume \(s_A,s_B\ge0\) and
\[
       r\ge 5\max(s_A,s_B)+1.                                  \tag{1}
\]
As usual all factors are generically chosen, meaning that they avoid a proper algebraic exceptional subset of their ordered parameter space, over the complex numbers and hence over the reals.

**Theorem 1.** Under (1), generic \(T\) has complex tensor rank \(r\) and its minimal decomposition is essentially unique over \(\mathbb C\). Given its three real slices, a deterministic exact algorithm recovers the rank and the \(r\) simple tensors using polynomially many arithmetic operations, comparisons, and eigenvalue computations on polynomial-size matrices. It is uniform for all admitted dimensions and ranks. For \(m=n\), (1) reads \(5n-4r\ge1\), giving the stated improved quarter-overcomplete range.

We use the earlier manuscript [P], *Three-slice overcomplete tensor decomposition in deterministic polynomial time via a Koszul kernel incidence*, in particular its observed incidence construction (Section 2) and its exact polynomial algorithm for finite real rank-drop directions (Section 5). Both are recalled as needed. The subsequent argument is mathematically distinct from its special direct-sum reduced-scheme witness and gives the stronger range, not merely the same result by another proof. The source remains Koiran's SODA 2025 arXiv:2404.07801 §1.2(ii), which asks for an efficient algorithm with three slices even at \(r=1.01n\). The previous manuscript already answers that literal example; the present companion improves the range and gives a rectangular version.

## 2. Relation frames and rank of the flattening

We work first over \(\mathbb C\) for the generic argument. Treat the factor vectors as columns of full-row-rank matrices \(A_0\in\mathbb C^{m\times r}\), \(B_0\in\mathbb C^{n\times r}\). Their linear relation subspaces are \(\ker A_0,\ker B_0\subset\mathbb C^r\); let \(S_A,S_B\) be frames for these spaces, meaning full-column-rank \(r\times s_A\), \(r\times s_B\) matrices with these column spans. A rank-zero frame is allowed for \(s=0\).

We use independently generic frames and distinct projective \(c_i\). This is equivalent to the intended generic parameter statement. Precisely, the full-rank frames form an open affine variety projecting onto the corresponding Grassmannian by column span. This frame-bundle projection is surjective and open (it is locally a product with \(\operatorname{GL}_s\)). Any frame-basis-invariant nonempty Zariski-open set in frame and \(c_i\) parameters therefore descends to a nonempty Zariski-open set in relation-subspace and \(c_i\) parameters. The map from full-row-rank \(A_0,B_0\) to their kernels is a surjective morphism onto the product of Grassmannians, as seen on the usual nonvanishing minor charts. Pullback supplies the desired nonempty open set. For \(s=0\) the Grassmannian is a point. Homogeneous nonzero representatives of the \(c_i\) are arbitrary, and all conditions below are invariant under their rescaling as well.

The flattening of [P] is
\[
 {\cal K}_T:B^*\otimes C\to A\otimes\bigwedge^2 C,\quad
    f\mapsto \sum_i a_i\otimes(c_i\wedge f(b_i)).
\]
Its rank is at most \(2r\), and equals \(2r\) generically in our range. Here are explicit witnesses for this latter fact even when \(m\ne n\). On each side separately, if its deficit \(s>0\) and dimension \(d=r-s\), choose a partition of \(d\) into \(s\) blocks of sizes at least two, possible since (1) implies \(d\ge2s\). In each block choose a basis and its negative sum as the block's \(d_\alpha+1\) vectors. The only block relation is the sum relation. Choose all \(c_i\) with any three linearly independent; use the same \(c_i\) for both sides, regardless of their separate partitions of the labels. If a side has zero deficit, simply choose a basis of \(r\) independent columns.

As in [P, Section 3.1], the map \((v_i)\mapsto\sum_i a_i\otimes v_i\) from \(\bigoplus_i(c_i\wedge C)\) is injective: a relation would require a common \(v_i\) within each nontrivial relation block, hence a covector annihilating all \(c_i\) in it, which is zero; basis columns independently require zero. The map \(f\mapsto(c_i\wedge f(b_i))_i\) onto the same direct sum is surjective: choose individual lifts and adjust their scalar \(c_i\) components to make each block sum zero. There is no consistency condition for independent basis columns. The swapped flattening is full rank by exactly the same argument with the two sides interchanged. The witnesses show that the full rank condition holds on a nonempty open set. The parameter space is irreducible, so this condition can be intersected with all the later nonempty open conditions proved independently.

On this full-rank locus the observed kernel is
\[
 U_B=\{f:B\to C:\ f(b_i)\in\langle c_i\rangle\ \text{for all }i\}.
\]
For a basis \(f_1,\ldots,f_k\) of it define \(Q_B(c)b=(c\wedge f_j(b))_{j=1}^k\), and define \(U_A,Q_A\) analogously. In each case the \([c]\) for which \(Q_B(c)\) lacks full column rank are the projective rank-drop directions. The desired directions \([c_i]\) are always present.

## 3. The general conic obstruction

Fix one side, say \(B\), with relation frame \(S\) of size \(r\times s\). Put \(b=\sum_i x_i b_i\), possible because the columns span \(B\), with \(x\) defined modulo \(\operatorname{im} S\). Every \(f\in U_B\) is described by \(f(b_i)=h_i c_i\) with consistency
\[
       \sum_i S_{i\alpha}h_i c_i=0,\qquad 1\le\alpha\le s.       \tag{2}
\]
Conversely these conditions exactly say the assigned values extend to a linear map on \(B\), since they annihilate every relation.

For fixed \([c]\), let \(\pi_c:C\to C/\langle c\rangle\) be the quotient. The rank-drop condition for a specified \(b\) is
\[
 \sum_i x_i h_i\pi_c(c_i)=0\quad\text{for all }h\text{ satisfying (2)}.
\]
By linear factorization through the image of the map (2), this is equivalent to existence of maps \(L_\alpha:C\to C/\langle c\rangle\) satisfying
\[
         x_i\pi_c(c_i)=\sum_\alpha S_{i\alpha} L_\alpha(c_i)
                   \quad(1\le i\le r).                        \tag{3}
\]
Indeed any map on the image can be extended linearly to the entire direct sum \(C^s\), so the equivalence does not assume surjectivity of (2). When \(s=0\), the right side is zero.

Lift each \(L_\alpha\) to a linear endomorphism \(\widetilde L_\alpha\) of \(C\). Its conic
\[
        q_\alpha(z)=\det(c,z,\widetilde L_\alpha z)
\]
is independent of the lift once a representative \(c\ne0\) and a volume form are chosen. It is a homogeneous quadratic vanishing at \(c\). Taking determinants in (3) gives
\[
                  \sum_\alpha S_{i\alpha} q_\alpha(c_i)=0
                      \quad(1\le i\le r).                     \tag{4}
\]
Call \([c]\) *bad for \(S\)* if a nonzero tuple of conics \((q_1,\ldots,q_s)\), all vanishing at \(c\), satisfies (4). This definition concerns all conics through \(c\), not just those produced by some maps, so it is sufficient to exclude this larger obstruction. For \(s=0\) there are no bad directions.

If \([c]\) is not bad, (3) implies every \(q_\alpha=0\). By the elementary two-row coefficient calculation in [P, Section 3.2], then \(L_\alpha=\lambda_\alpha\pi_c\). Explicitly, with \(c=e_3\) and quotient coordinates \(X,Y\), the determinant polynomial of rows \((a,b,d)\), \((e,f,g)\) is
\(eX^2+(f-a)XY-bY^2+gXZ-dYZ\); it vanishes identically exactly when the rows are a scalar multiple of the quotient. This works over the complexes. Thus (3) implies \(x_i=(S\lambda)_i\) for every \(i\) with \([c_i]\ne[c]\). Since \(S\lambda\) itself is a relation vector, we conclude:
- If \([c]\notin\{[c_i]\}\) and is not bad, then \(b=0\), so \(Q_B(c)\) has full column rank.
- If \([c]=[c_i]\) and is not bad, then all such \(b\) lie in \(\langle b_i\rangle\), and this line is in the kernel by construction. The line is therefore the exact kernel.

These conclusions hold independently on both sides.

## 4. Generic finiteness of bad conic directions

The parameter base for one frame is the full-rank locus in \(\mathbb C^{r\times s}\) times \((\mathbb P^2)^r\); it has dimension \(rs+2r\). We may also impose projective distinctness of the points \(c_i\). For \(s>0\) and fixed \([c]\), the space \(V_c\) of homogeneous conics in three variables vanishing at \([c]\) has dimension five, since point evaluation on the six-dimensional homogeneous quadratic space has rank one. The \(V_c\) are the fibers of a vector bundle over \(\mathbb P^2\), the kernel of evaluation onto \(\mathcal O(2)\). The possible nonzero tuples up to overall scalar form the projective bundle \(\mathbb P(V^{\oplus s})\) of dimension
\(2+(5s-1)=5s+1\).

For a fixed nonzero tuple in this bundle, each equation (4) is a nonzero polynomial in the corresponding single frame row \(S_i\in\mathbb C^s\) and projective point \(c_i\). It is genuinely nonzero because at least one \(q_\alpha\) is a nonzero homogeneous polynomial and one can choose \(S_i\) to select it. The row parameter space is irreducible of dimension \(s+2\), so the zero locus has dimension at most \(s+1\). The different rows are independent in the unrestricted product, and restricting afterward to full-rank frames and distinct points cannot increase its dimension. Hence the total incidence defined by (4) has dimension at most
\[
              5s+1+r(s+1)
        =(rs+2r)+(5s+1-r).                                  \tag{5}
\]
These equations are closed in the product over the parameter base with the projective bundle: homogeneous representatives lead to well-defined zero equations. Projection to the parameter base is proper because the projective bundle is projective over \(\mathbb P^2\). If \(r\ge5s+2\), (5) is smaller than the base dimension, and the image is a proper closed subset. Thus generically there are no bad directions at all.

If \(r=5s+1\), (5) is at most the base dimension. Any irreducible component that dominates the base has generic fiber dimension at most zero; the other components project into proper closed subsets. By fiber-dimension upper semicontinuity, on a nonempty open subset the fibers are finite or empty. A zero-dimensional projective scheme has finitely many points. Its image in the variable \(c\)-plane is also finite. In particular each one-sided rank-drop direction set is finite generically, even at this boundary. We need one further argument to ensure that the two sides have no common bad direction and none at the true \([c_i]\).

## 5. Eliminate the finite common bad directions

Restrict the \(c_i\) to the nonempty open set where no conic contains any six (independent quadratic evaluations), and any five's unique conic is irreducible. In the only cases with \(s>0\), there are at least six such points. The existence of this open set can be seen explicitly using distinct positive rational \(c_i=(1,t_i,t_i^3)\) as in [P]: Descartes' rule for the six exponents \(0,1,2,3,4,6\) gives six independent quadratic evaluations. A line through any three would give a nonzero polynomial in exponents \(0,1,3\) with three positive roots, impossible by the same rule. Thus no three are collinear, including over the complexes (a complex relation on real columns implies a real one). Five points with no three collinear cannot lie on a reducible conic over \(\mathbb C\), since a union of two lines can contain at most four of them. Five evaluation functionals are independent since they extend to six. This proves the asserted generic conditions and a real witness.

For these fixed \(c_i\), suppose \(r\ge5s+1\). We claim that for *any fixed* \([c]\), there exists a frame \(S\) for which \([c]\) is not bad. If \(s=0\) this is automatic, so take positive \(s\). Select \(5s+1\) indices (including \(i\) if \(c=c_i\)). Partition \(5s\) into \(s\) groups of five and hold the remaining index as a spare. We seek a partition in which the unique conic through each group's five points does not contain \(c\).

If \(c=c_i\), hold \(i\) as the spare. Every group's conic avoids \(c_i\) by the six-point condition. Otherwise start with any partition. Whenever a group's conic contains \(c\), replace one member of that group by the spare, making the removed member the new spare. The new five-point conic is distinct from the old one: if equal, a conic would contain the six distinct points in their union, contrary to quadratic independence. Both conics are irreducible, so Bézout's theorem bounds their total intersections, counted with multiplicity, by four. They already share the four unchanged points. Hence they cannot both contain the additional point \(c\), which is not any \(c_i\). The updated group is good; all other groups are unchanged. Iterate over the bad groups to obtain the partition, in finitely many swaps.

Set \(S_i=e_\alpha^{\mathsf T}\) for indices in group \(\alpha\), and zero for the spare and all unused indices. This is a full-rank frame. If (4) holds, then \(q_\alpha\) vanishes at the five points of its group and at \(c\), which are six distinct points with no conic through them by the construction of the group. Thus \(q_\alpha=0\). The frame is as claimed. For a fixed \(c\), the set of frames for which (4) has no nonzero tuple is the full-column-rank locus of a matrix with \(5s\) columns, hence nonempty and Zariski-open. This claim does not assume that a single frame works simultaneously for all \(c\).

It follows first that each side can generically avoid badness at every one of the finitely many true \(c_i\), by intersecting their nonempty frame-open conditions. This also holds jointly as a nonempty open condition in frames and \(c_i\), since the incidence for testing \(c=c_i\) is closed (equivalently a rank condition).

Now choose \(c_i\) in the above open set so that the generic finiteness from Section 4 can be realized for at least one frame on side \(B\). Such \(c_i\) exist: the nonempty product-open set of good frame and point parameters projects to a nonempty open set of point parameters, by openness of the product projection, and intersects the irreducible point space's open conditions above. For these fixed \(c_i\), choose such a frame \(S_B\) also avoiding badness at every \(c_i\). If \(s_B=0\), its bad set is empty automatically. Its bad set is finite. For each direction in that set, the frame claim just proved supplies a nonempty open condition on the independently chosen \(S_A\) avoiding it. Intersect these finitely many conditions and those avoiding the true \(c_i\); also impose generic finiteness for \(S_A\) by having chosen \(c_i\) in the projection of that side's good open set as well. The finite intersections of opens in the irreducible frame space remain nonempty. For \(s_A=0\) all such conditions are automatic. We have exhibited a pair of frames with finite individual bad sets, no common bad direction, and no badness at a true direction.

These are generic joint properties. Finiteness and exclusion at true directions were shown open in the underlying parameter spaces. The incidence in two projective conic tuple bundles over the *same* point \(c\), with equations (4) on both frames, projects properly onto the joint parameter space. Thus the property of having no common bad direction is open, and the exhibited frames prove it nonempty. If either deficit is zero it holds automatically. Every condition is invariant under frame basis changes (\(S\) changes by invertible right factor, tuple by the inverse factor), so Section 2 transfers them to the original factor parameters. Finally intersect with the flattening full-rank locus, also nonempty open. The whole construction is algebraic over the reals, and the real factor parameter affine space is Zariski dense in its complexification, so this nonempty open condition holds generically for real factors too.

## 6. Recovery, uniqueness and complexity

By Sections 3–5, on the generic locus each of the rank-drop direction sets of \(Q_A,Q_B\) is finite. Each contains all true directions \([c_i]\); an extra direction would have to be bad for that side. Since there is no common bad direction, their intersection is exactly the true direction set. At every such direction, both one-dimensional kernels recover the factor lines, because no true direction is bad. We require no assertion about the number or scheme multiplicity of the one-sided spurious directions.

The deterministic exact extraction in [P, Section 5] works without any changes to its polynomial complexity on these rectangular matrices: each has \(d=m\) or \(n\) columns and \(O(r+m+n)\) rows of linear polynomials in the three coordinates of \(c\). In each affine chart take the real Gram determinant \(\det(Q^{\mathsf T}Q)\) of degree at most \(2d\). The finite real zero set is precisely the chart's rank-drop directions. Its square-free part, a coprime directional derivative chosen by at most degree-plus-one integer candidates, and their univariate resultant give all candidate \(x\)-coordinates. Companion-matrix eigenvalues in the resultant and specialized polynomial give the real coordinates; filter by rank and remove duplicates. All steps use polynomially many exact operations in fixed two variables and eigenvalues of polynomial-size matrices, as proved in [P]. Intersect the two finite lists in projective coordinates and recover lines by Gaussian elimination. Solve for the final tensor weights by a linear system.

As in [P], rank \(2r\) certifies complex tensor rank \(r\). Any competing rank-\(r\) decomposition has full flattening output rank, so each of its factor directions lies in both observed direction sets. Therefore it uses only true directions and the unique corresponding factor lines. Repetition of a triple would contradict minimal tensor rank, and scalar weights are unique because a nontrivial linear relation among the simple tensors would also allow reducing their number. This proves Theorem 1.

## Scope

[P] Blake Stone, *Three-slice overcomplete tensor decomposition in deterministic polynomial time via a Koszul kernel incidence*, January 1, 2027 (immutable dependency: https://github.com/blakestone-x/math/blob/6539618e7c2f88108441e203fce924892fafc1e6/Numerical-Analysis/Koiran-ThreeSliceOvercompleteTensorDecomposition-DeterministicPolynomialTime-KoszulKernelIncidence-20270101/paper.md). Its standalone finite witness and scheme argument remain valid, and achieve \(r\le6n/5\) in the square setting.

[K] P. Koiran, *An efficient uniqueness theorem for overcomplete tensor decomposition*, SODA 2025, DOI 10.1137/1.9781611978322.60; actual arXiv:2404.07801 §1.2(ii), https://arxiv.org/pdf/2404.07801 . Explicitly asks for three slices even at \(r=1.01n\), which the preceding paper answers. The present extension's new content is the stronger square and rectangular rank ranges via generic relation-conic incidence, including removing finite bad direction sets by the two sides.

The preceding paper explicitly credits Kothari–Moitra–Wein arXiv:2411.14344's higher-dimensional Koszul–Young method, classical Strassen rank detection, and the algebraic CPD algorithm of Domanov–De Lathauwer arXiv:1501.07251v2, which has large combinatorial matrix sizes in the fixed-fraction overcomplete regime; none of those general techniques are claimed new. The present construction also uses classical projective dimension, properness and Bézout facts. It does not characterize the maximal generically identifiable three-slice rank, and does not assert that this range is a barrier for other algorithms.

Current exact related-source and registry searches from [P] located no three-slice fixed-fraction polynomial algorithm; the extension uses the same explicitly compared sources.
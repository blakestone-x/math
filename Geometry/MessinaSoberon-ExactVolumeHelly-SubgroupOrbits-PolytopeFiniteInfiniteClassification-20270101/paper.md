# Exact volumetric Helly numbers for rotated polytopes: finite versus infinite orthogonal subgroups

## Abstract

Messina and Soberón asked which subgroups of the orthogonal group permit an exact volumetric Helly theorem for copies of a given convex body under that subgroup, translation and dilation. We give the complete answer for every full-dimensional polytope: the Helly number is finite if and only if the subgroup itself is finite. This holds for arbitrary subgroups, including nonclosed and discrete dense ones. The proof removes the common fixed subspace of the identity component of the compact group closure, projects onto the complementary moving subspace, and uses the finiteness of the projected polytope's enclosing-sphere contact set. Uniform rotational avoidance then constructs finite families of compact convex bodies with arbitrarily large exact Helly obstruction. The same argument gives a quantitative lower bound for general convex bodies in terms of the Haar mass of the projected contact set on each moving orbit.

## 1. Source problem and precise theorem

Let \(K\subset\mathbb R^d\) be a full-dimensional compact convex body, let \(G\leq O(d)\) be any subgroup, and define
\[
 \mathcal W_G(K)
   =\{a+\alpha AK:a\in\mathbb R^d,\ \alpha\in\mathbb R,\ A\in G\}.
 \tag{1}
\]
This is the subgroup witness family in the actual primary source J. A. Messina and P. Soberón, *Isometric and affine copies of a set in volumetric Helly results*, Comput. Geom. 103 (2022), article 101855, https://doi.org/10.1016/j.comgeo.2021.101855; arXiv:2010.04135v1, https://arxiv.org/pdf/2010.04135, Definition 1 and Problem 5.0.3, printed page 9. The question asks for which convex \(K\), given \(G\), the family (1) has a finite exact Helly theorem for volume. The case \(G=O(d)\) is covered for polytopes by their Theorem 1.0.1, and the finite-group positive statement is already noted in their Section 5 using their Lemma 4.0.1. The full nonball question is also restated by M. Naszódi, *Quantitative Helly-type problems*, Anal. Math. 51 (2025), 1421–1428, https://doi.org/10.1007/s10476-025-00127-z, Question 5.1. We do not claim to resolve that unrestricted nonball problem.

Write \(h_G(K)\in\mathbb N\cup\{\infty\}\) for the Helly number of the witness sets of volume at least one in (1), as in Messina–Soberón Definition 1. Precisely, finiteness means that there is a positive integer \(h\) with the following property: whenever \(\mathcal F\) is a finite family of convex sets in \(\mathbb R^d\) and the intersection of each subfamily of cardinality at most \(h\) contains a witness in (1) of volume at least one, the intersection of the whole family contains such a witness.

We may normalize \(\operatorname{vol}_dK=1\), since positive rescaling of the reference body does not change (1). Then a witness of volume at least one has \(|\alpha|\geq1\). The use of both signs of \(\alpha\) is included explicitly; one can equivalently enlarge the group to \(G^\pm=G\cup(-G)\) and take only positive dilation. Further, existence of a witness with scale \(|\alpha|\geq1\) inside a convex container is equivalent to existence of one with scale exactly \(1\) after this enlargement: shrink the larger copy homothetically about any one of its own points, using convexity of the copy. This reduces the witness test to translations of the oriented volume-one shapes \(AK\).

**Theorem A.** For every full-dimensional convex polytope \(K\subset\mathbb R^d\) and every subgroup \(G\leq O(d)\),
\[
 h_G(K)<\infty\quad\Longleftrightarrow\quad |G|<\infty. \tag{2}
\]
The assertion includes arbitrary nonclosed subgroups. In the finite case one has the source's finite-union bound
\[
 h_G(K)\leq(d+1)|G^\pm|\leq2(d+1)|G|. \tag{3}
\]
In the infinite case, for every positive integer \(m\), a counterexample family can be chosen to consist of finitely many compact convex bodies with nonempty interiors.

We prove as well an orbit-contact criterion for general convex bodies, which supplies (2). We introduce its notation in the next section.

## 2. The moving subspace of a compact orthogonal group

Assume \(G\) is infinite, write \(L=\overline G\) for its closure in \(O(d)\), and let \(H=L^\circ\) be the connected identity component. The standard closed subgroup theorem for matrix Lie groups implies that \(L\) is a compact Lie group. Thus \(H\) is a closed normal subgroup which is also open in \(L\), and \(L/H\) is finite. In more detail, a Lie group is locally connected, so its connected components are open, and compactness implies that the discrete quotient by its open identity component is finite. If \(H\) were trivial then \(L\) would be a compact discrete group, hence finite, contrary to infinitude of \(G\). Thus \(H\) is nontrivial.

Let
\[
 V=\operatorname{Fix}(H)=\{x\in\mathbb R^d:h x=x\ \forall h\in H\},
 \qquad W=V^\perp . \tag{4}
\]
The subspaces \(V,W\) are invariant not just under \(H\) but under \(L\). Indeed for \(A\in L\), \(v\in V\) and \(h\in H\), normality gives \(A^{-1}hA\in H\), hence \(hAv=A(A^{-1}hA)v=Av\), proving \(Av\in V\). Orthogonality gives the invariance of \(W\). In particular both are invariant under \(G^\pm\) as well (the sign operator preserves every linear subspace). Notice that \(W\ne\{0\}\), since \(H\) is not the trivial group, and \(W\cap\operatorname{Fix}(H)=\{0\}\). Every nonzero vector of \(W\) therefore has an infinite \(H\)-orbit: its orbit is a connected compact set, because \(H\) is connected, and if the orbit were finite it would be a singleton, making the vector fixed.

The dense subgroup
\[
 G_0=G\cap H \tag{5}
\]
is dense in \(H\). To see this, every nonempty relatively open subset of \(H\) is open in \(L\) since \(H\) is open, so meets \(G\), and the intersection necessarily lies in \(G_0\). This fact allows us to choose actual orientations from the original subgroup throughout the argument, even if it is not closed or itself connected.

Let \(P=\pi_W K\), the orthogonal projection onto \(W\); as \(K\) has interior, \(P\) is a full-dimensional compact convex body in \(W\). Let \(\overline B_W(c,r)\) be its smallest enclosing Euclidean ball, with \(r>0\). Existence follows from compactness and continuity of the maximum distance as a function of the center, which tends to infinity as the center's norm tends to infinity; uniqueness follows from the parallelogram identity. Put
\[
 P_0=P-c,\qquad C=P_0\cap rS_W,
 \tag{6}
\]
where \(S_W\) is the unit sphere of \(W\). Thus \(C\) is the contact set on the smallest enclosing sphere and is compact. The support function \(h_{P_0}(u)=\max_{x\in P_0}\langle u,x\rangle\) satisfies \(h_{P_0}(u)\leq r\) for all \(u\in S_W\).

Let \(\mu_H\) be normalized Haar probability measure on the compact group \(H\). Define
\[
 b(K,G)=\sup_{u\in S_W}
 \mu_H\bigl(\{A\in H:rA^{-1}u\in C\}\bigr).
 \tag{7}
\]
All sets in the measurement are closed and hence measurable. The quantity \(b\in[0,1]\) is the largest orbitwise Haar fraction of alignments with the projected enclosing-sphere contact set, under the connected part of the group closure after removing its fixed directions.

**Theorem B.** For an arbitrary full-dimensional compact convex body \(K\) and an infinite subgroup \(G\) as above, for every positive integer \(m\) satisfying \(m b(K,G)<1\) we have \(h_G(K)>m\). In particular,
\[
 b(K,G)=0\ \Longrightarrow\ h_G(K)=\infty,\qquad
 b(K,G)>0\ \Longrightarrow\ h_G(K)\geq\lceil 1/b(K,G)\rceil .
 \tag{8}
\]
The counterexample family can again consist of compact convex bodies.

The moving-subspace reduction is indispensable for arbitrary subgroups. In the full ambient space a nonzero fixed vector may have an \(H\)-orbit of one point, so even a finite contact set may have orbitwise mass one in some directions. Removing \(V\) guarantees that every relevant sphere orbit is infinite. The invariance under the whole group, not merely under \(H\), will ensure the impossibility statement for every allowed orientation.

## 3. Uniform simultaneous avoidance of contacts

We first prove the key uniform statement under the hypothesis \(m b<1\). For any fixed unit direction \(u\in S_W\) and \(A\in H\),
\[
 h_{A P_0}(u)=r
 \quad\Longleftrightarrow\quad r A^{-1}u\in C. \tag{9}
\]
Indeed the left side is the equality case of maximizing a unit linear functional over a subset of the closed radius-\(r\) ball. If equality is attained, its maximizing point must be exactly \(ru\) by equality in Cauchy–Schwarz; undoing the orthogonal rotation gives the right side. The converse is immediate.

Fix any \(m\)-tuple of unit directions \(U=(u_1,\ldots,u_m)\in(S_W)^m\), allowing repetitions. By (7), (9) and the union bound, the set of \(A\in H\) with at least one equality \(h_{A P_0}(u_i)=r\) has measure at most \(mb<1\). There is therefore an \(A\) with strict inequality at every one of the directions. This remains true simultaneously with a margin depending only on \(m,K,G\), rather than on the tuple. Define
\[
 \delta(U)=\max_{A\in H}\min_{1\leq i\leq m}
                  \bigl(r-h_{A P_0}(u_i)\bigr)>0. \tag{10}
\]
The maximum exists by compactness of \(H\). The support function of compact \(P_0\) is continuous and uniformly Lipschitz on bounded sets, with Lipschitz constant at most \(r\). Consequently the quantity inside the maximum is continuous uniformly over the compact group, and \(\delta\) is continuous on \((S_W)^m\). For example \(|\delta(U)-\delta(U')|\leq r\max_i\|u_i-u'_i\|\) follows directly from the Lipschitz support bound, uniformly in \(A\). By compactness of the direction tuple space,
\[
 \delta_*=\min_{U\in(S_W)^m}\delta(U)>0 . \tag{11}
\]
The strict positive minimum uses positivity at every tuple, not a claim of a uniform Haar margin without compactness.

By density (5), a maximizing orientation in (10) can be approximated by an element of \(G_0\), preserving at least half the margin in (11). Thus for any tuple of at most \(m\) directions (pad it with repetitions if necessary) there is an actual orientation \(A\in G_0\) such that
\[
 h_{A P_0}(u_i)\leq r-\eta \quad\text{for every direction in the tuple},\qquad
 \eta=\min(\delta_*/2,r/2)>0. \tag{12}
\]
The cap at \(r/2\) is only to simplify choosing a common scale. Choose a number \(s>1\) so close to one that
\[
 s(r-\eta)<r,
 \tag{13}
\]
for example \(s=1+\eta/(2r)\). It follows that one and the same scale enlargement works for every collection of at most \(m\) tangent directions:
\[
 h_{s A P_0}(u_i)<r. \tag{14}
\]

## 4. Finite compact convex counterexample families

Continue with \(m\) and \(s\) as above. The radius-\(r\) ball in \(W\) is the intersection of the closed supporting halfspaces
\[
 J_u=\{w\in W:\langle u,w\rangle\leq r\},\qquad u\in S_W .
\]
We only need finitely many such halfspaces to make a sufficiently good outer approximation. Choose \(s'\) with \(1<s'<s\). Since \(S_W\) is compact, choose a finite angular net \(U_*=\{u_j\}\subset S_W\) such that for every \(v\in S_W\), some \(u_j\) satisfies \(\langle u_j,v\rangle>1/s'\). Then
\[
 Q_*=\bigcap_{u\in U_*}J_u
       \subseteq \overline B_W(0,s' r), \tag{15}
\]
because for nonzero \(w\in Q_*\) choose \(v=w/\|w\|\) and the corresponding net direction, yielding \(\|w\|/s'<\langle u_j,w\rangle\leq r\).

Lift these constraints to the ambient space:
\[
 \widetilde J_u=\{x\in\mathbb R^d:\langle u,\pi_W x\rangle\leq r\}
 \quad(u\in U_*).
 \tag{16}
\]
Intersect each with a common sufficiently large closed ball \(D\) centered at zero, defining \(F_u=D\cap\widetilde J_u\). Choose the radius of \(D\) greater than \(s\sup_{x\in K}\|x-c\|\) and greater than \(r\); all these compact convex sets have nonempty interior, as they contain a sufficiently small ball about zero. The point \(c\in W\) is regarded as a vector of \(\mathbb R^d\), so translations by \(c\) are legitimate.

For every subfamily of at most \(m\) sets \(F_{u_i}\), take \(A\in G_0\) supplied by (12). The projection of the copy \(sA(K-c)\) is exactly \(sAP_0\), since \(A\) preserves \(W,V\) and therefore commutes with \(\pi_W\). By (14) this copy is inside every \(\widetilde J_{u_i}\). It is inside \(D\) by its prescribed radius, uniformly in \(A\). It follows that every such small subfamily contains an allowed witness of volume \(s^d\operatorname{vol} K\).

On the other hand the intersection of the whole family does not contain any witness from (1) of volume at least \(s^d\operatorname{vol} K\). For if \(a+\alpha A K\subseteq \bigcap_{u\in U_*}F_u\) with \(A\in G\), \(|\alpha|\geq s\), invariance under the entire group gives
\[
 \pi_W(a+\alpha A K)=\pi_Wa+\alpha A P
      \subseteq Q_*\subseteq\overline B_W(0,s'r). \tag{17}
\]
The projected copy has smallest enclosing radius \(|\alpha|r\), because enclosing radius is translation invariant and scales by the absolute dilation factor under orthogonal maps. Thus (17) would imply \(|\alpha|r\leq s'r<sr\), impossible. This excludes all translations, all signs of dilation, and all \(G\)-orientations, not merely the approximating orientations from \(G_0\). The global obstruction rests on the invariance of \(W\) under the full subgroup.

Normalize \(\operatorname{vol}_dK=1\) as at the start and scale the finite container family by \(1/s\). Every subfamily of size at most \(m\) then contains a volume-one witness, while the global intersection contains none of volume at least one. This proves \(h_G(K)>m\). If \(b=0\) it holds for every positive integer \(m\); if \(0<b\leq1\), every positive integer strictly less than \(1/b\) is ruled out, giving (8), also trivially when \(b=1\). Thus Theorem B holds. \(\square\)

This finite outer approximation avoids any need to extract a finite counterexample using compactness of a pose-parameter space for a nonclosed subgroup. Only the compact closure is used for the uniform avoidance margin, and the actual subgroup is used for all exhibited local witnesses.

## 5. Application to all full-dimensional polytopes

Suppose \(K\) is a full-dimensional convex polytope and \(G\) is infinite. The projected body \(P=\pi_W K\) is a full-dimensional convex polytope in \(W\); this follows because projecting the convex hull of finitely many points is the convex hull of their finitely many projected points, and the projection of an open ball contains an open ball in \(W\).

Its contact set \(C\) in (6) is finite. Indeed if a point of \(P_0\) on the enclosing sphere were a nontrivial convex combination of two distinct points of \(P_0\), then strict convexity of the enclosing ball would put it strictly inside the ball. Thus every sphere contact is an extreme point of \(P_0\), and there are finitely many extreme points of a polytope.

For any fixed \(u\in S_W\) the orbit of \(ru\) under \(H\) is infinite, by (4). The pushforward of Haar probability under \(A\mapsto rA^{-1}u\) is invariant on this orbit and has no atoms: by invariance and transitivity, the mass of any singleton would be the same as that of every other singleton in the orbit, and an infinite set cannot have a positive common singleton mass under a probability measure. More explicitly the inverse map preserves Haar measure on a compact group, and left/right translations show the required equality of singleton masses. Since the contact set \(C\) is finite, it therefore has pushforward mass zero for every \(u\). Hence \(b(K,G)=0\) in (7), and Theorem B gives \(h_G(K)=\infty\). This proves the difficult direction of (2), with finite compact counterexample families.

For completeness the converse is the finite-group statement in the source. If \(G^\pm\) is finite, normalize \(\operatorname{vol} K=1\) and fix an orientation \(A\in G^\pm\). For each convex container \(F\), the set of feasible translation centers
\[
 S_{F,A}=\{a:a+AK\subseteq F\}=\bigcap_{x\in AK}(F-x)
\]
is convex, including if empty. If the entire family \(\mathcal F\) contains no volume-one witness with this orientation in its intersection, then \(\bigcap_{F\in\mathcal F}S_{F,A}=\varnothing\). By classical Helly's theorem there is a subfamily of cardinality at most \(d+1\) that already excludes this orientation. If the entire intersection contains no witness of any orientation then choose one such subfamily for each of the finitely many elements of \(G^\pm\); their union contains at most \((d+1)|G^\pm|\) container sets and excludes every orientation. The contrapositive gives (3), using the earlier reduction from scales at least one to scale one. This proves Theorem A. \(\square\)

Note that for a full-dimensional polytope there is no separate exceptional case of infinite \(G\) acting with finite orbit on all orientations of \(K\): an orthogonal symmetry group of a full-dimensional polytope is finite, since it permutes its finite vertex set and a symmetry fixing all vertices is the identity. The same remains true if one identifies orientations up to translation by centering at the centroid first. Thus the finite/infinite subgroup classification is natural for this class.

## 6. Further scope and attribution

Theorem B includes an orbitwise version of the enclosure-contact mechanism in the primary source. For the full orthogonal group in dimension at least two, the moving space is the entire space and the connected special orthogonal group is transitive on the sphere, so the condition \(b=0\) recovers the zero-contact-measure case of their theorem. Their broader half-sphere condition also uses translations, and is not asserted to follow from ours. Our proof addresses groups with arbitrary orbit geometry and possible fixed directions, where the full-sphere contact measure is not the relevant invariant. The quantitative bound (8) may be finite for nonpolytopal bodies; it does not characterize all such bodies.

For general \(K\), a finite orbit of oriented shapes up to translation certainly suffices for a finite exact volume Helly number by the same finite-union argument used at the end of Section 5. The opposite statement for general bodies, or the classification of all bodies for the full orthogonal group, is not proved here. In particular the cap-truncated ball examples in Messina–Soberón Problem 3.0.4 and the complete ellipsoid characterization for general affine copies lie outside the present theorem. There is also no assertion that the upper estimate (3) is the exact numerical value for every finite group.

The classical ingredients used in the proof are the closed-subgroup theorem for matrix Lie groups, normalized Haar probability on compact groups, compactness of direction spheres, and classical Helly's theorem. The earlier full-orthogonal-group polytope result and finite-group positive result are explicitly credited above. The distinct contribution is the complete arbitrary-subgroup finite/infinite classification for polytopes, including nonclosed groups, through the normal identity component and invariant moving projection, plus the orbitwise quantitative criterion for general convex bodies.

## Additional own-source attribution

The distinct cap-truncated-ball problem in the same source was answered in the earlier Stone repository paper, *Every nontrivially truncated Euclidean ball has infinite exact volumetric Helly number*, 31 December 2026, immutable snapshot https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Geometry/MessinaSoberon-TruncatedBalls-NoExactVolumetricHelly-AllDimensions-20261231/paper.md (content blob 89ce6892f5b85d510bcae2f68b58d1e219327b6e). Its actual statement and proof were inspected: it treats the full orthogonal group and cap-truncated balls (Problem 3.0.4), using local support-branch peaks and compact orientation localization, not the arbitrary-subgroup polytope classification of Problem 5.0.3 above. The sentence in Section 6 that cap-truncated examples lie outside this theorem is a scope distinction, not a claim that the earlier cap problem remains globally open.

## Independent audit and source scope (1 January 2027)

The exact mathematical body (18,915 UTF-8 bytes before the attribution update) was independently reconstructed by the root and by the prior-art and discovery reviewers, including compact-group orbit structure, the contact-mass criterion, uniform tuple avoidance, finite tangent-net construction, signed scales, and the finite-group Helly argument. All passed. The source arXiv:2010.04135v1, printed page 9, Problem 5.0.3, and the distinct earlier truncated-ball manuscript cited above were read directly. Current targeted literature searching, the WRS 14,045-entry and AIRR 5,212-entry full-record screens, and the earlier own-repository screen found no matching arbitrary-subgroup polytope classification; finite-group sufficiency and the full orthogonal-group case are known and credited. The contribution is confined to Theorems A–B as stated; no unrestricted characterization for all convex bodies is asserted.

# The exact equality cases of the dual lattice-volume inequality: unimodular simplices and root-lattice rigidity

## Abstract

The lower bound in Conjecture I of Álvarez Paiva, Balacheff and Tzanev on the polar volume of a convex body with one interior lattice point follows from the Makai difference-body inequality, recently derived by Lian and Xue from the reported all-dimensional symmetric Mahler theorem. We determine the precise equality class conditional on that established implication. The unavoidable body must be the unimodular image of the centered simplex \(\operatorname{conv}(e_1,\dots,e_n,-\mathbf1)\), with no arbitrary translation. Its polar is therefore a unimodular image of the centered expanded simplex \( \mathbf1-(n+1)\Delta_n\). The literal boundary-lattice-points clause in the original conjecture is not correct for the *polar* body, already in the source's own planar example; we give the corrected exact classification. The key new step is a direct rigidity proof for all translative tilings by the range polytope, an affine image of the Voronoi cell of the root lattice A_n. Each ridge has a 120-degree dihedral angle, which precludes facet subdivision even in a non-face-to-face translative tiling. We also classify the lattice equality arrangements in the corresponding first-covering-minimum inequality.

## 1. Prior scope and statements

J. C. Álvarez Paiva, F. Balacheff and K. Tzanev, *Isosystolic inequalities for optical hypersurfaces*, Advances in Mathematics 301 (2016), 934–972, DOI 10.1016/j.aim.2016.07.003 (arXiv:1308.5522), Conjecture I, pp. 1–2 of the preprint, asks for the lower bound on the polar volume of a body whose interior contains only the lattice origin. Its equivalent formulation is an unavoidable body, namely a compact convex K in real n-space meeting every integer hyperplane \(m\cdot x=1\), \(m\in\mathbb Z^n\setminus\{0\}\). Their Theorem I proves the planar case and explicitly identifies the unavoidable equality triangle as \(\operatorname{conv}(e_1,e_2,-\mathbf1)\) up to unimodular linear equivalence. Their Theorem II gave an earlier all-dimensional exponential-factor lower bound.

The exact lower bound in every dimension is already established as a consequence of the symmetric Mahler theorem by Yanlu Lian and Fei Xue, *A note on consequences of Mahler's inequalities*, arXiv:2610.34396v1 (2026), https://arxiv.org/html/2610.34396v1, Corollary 3.2 and the immediately following paragraph (actual lines 174–192). We explicitly credit that prior result, not claim its inequality as new. Its source Theorem 1.1 derives, from the reported symmetric Mahler theorem in dimension n+1, the sharp Makai inequality
\[
|K|\,|(K-K)^\circ|\ge\frac{n+1}{n!},
\quad\text{equality if and only if }K\text{ is a simplex}.
\tag{M}
\]
The equality condition in Theorem 1.1 is only the simplex shape, with unrestricted affine equivalence. Corollaries 3.1, 3.2 and 4.1 of Lian–Xue record sharp constants and standard simplex witnesses but do not identify the arithmetic placement of every equality simplex. Our proofs below take (M), including its equality assertion, as the exact prior input, and are conditional to the same extent as that reported symmetric Mahler theorem. The remaining tiling and arithmetic assertions are proved directly and unconditionally. No claim of an independent Mahler proof is made.

Write \(\Delta_n=\operatorname{conv}(0,e_1,\dots,e_n)\), \(\mathbf1=(1,\dots,1)\), and \(S_n=\operatorname{conv}(e_1,\dots,e_n,-\mathbf1)\).

**Theorem A (correct equality class).** Assume (M) in dimension n. If P is a convex body with \(0\in\operatorname{int}P\) and \(\operatorname{int}P\cap\mathbb Z^n=\{0\}\), then equality in the known bound
\[
|P^\circ|\ge\frac{n+1}{n!}
\]
holds if and only if there is a unimodular matrix \(U\in GL(n,\mathbb Z)\) such that
\[
P^\circ=U S_n,\qquad P=U^{-T}\bigl(\mathbf1-(n+1)\Delta_n\bigr).
\tag{1}
\]
Equivalently, the only minimum-volume unavoidable bodies are \(US_n\), with no additional translation.

**Theorem B (lattice-width equality).** For a general full-rank lattice \(\Lambda=B\mathbb Z^n\), put
\[
w_\Lambda(K)=\min_{m\in\Lambda^*\setminus\{0\}}
\big(h_K(m)+h_K(-m)\big).
\]
Under (M), equality in the sharp prior first-covering-minimum inequality
\[
|K|w_\Lambda(K)^{-n}\ge\frac{n+1}{2^n n!}\det\Lambda
\]
holds exactly for
\[
K=b+\frac{w_\Lambda(K)}2\,B U S_n,
\qquad b\in\mathbb R^n,\ U\in GL(n,\mathbb Z).
\tag{2}
\]
Thus arbitrary translations are possible in the lattice-width formulation but not in the specified unavoidable-body formulation.

## 2. Elementary reduction to a translative lattice tiling

First handle Theorem A with the standard lattice. For P as in its statement and K=P°, the only interior lattice point property is equivalent to
\[
h_K(m)\ge1\quad(m\in\mathbb Z^n\setminus\{0\}).
\tag{3}
\]
This follows immediately from \(P=\{m:h_K(m)\le1\}\) as a set of real points and the strict inequality characterizing P's interior. Because K contains0 internally, (3) is also exactly the unavoidable-hyperplane condition: continuity along each ray in K shows that \(m\cdot x=1\) is attained iff its maximum is at least one. Conversely the unavoidable condition forces origin interior (Álvarez Paiva–Balacheff–Tzanev Lemma 3.7); our main theorem is stated directly for the polar of the given lattice-free P.

Let \(D=K-K\) and \(Q=D^\circ\). Applying (3) to ±m gives \(h_D(m)\ge2\), or
\[
\operatorname{int}(2Q)\cap\mathbb Z^n=\{0\}.
\tag{4}
\]
Since Q is symmetric, (4) means that Q has disjoint interiors from all its nontrivial lattice translates: an overlap of two interiors would yield a nonzero lattice difference in \(\operatorname{int}(Q-Q)=\operatorname{int}(2Q)\). Therefore \(|Q|\le1\). Combining this with (M) yields the known bound \(|K|\ge(n+1)/n!\).

Assume equality. The chain
\[
\frac{n+1}{n!}\le |K|\,|Q|\le |K|=\frac{n+1}{n!}
\]
is tight at both steps; hence K is a simplex, and \(|Q|=1\). The lattice translates of Q then tile space, not just almost pack it. Indeed their indicator sum on a fundamental parallelepiped of the lattice is at most one almost everywhere by interior disjointness, and its integral equals one, because |Q| equals the lattice determinant. Thus it equals one almost everywhere. The union is closed, by local finiteness of the translates of a compact body with lattice centers, and any nonempty open complement would have positive volume. This proves exact covering and interior-disjointness without assuming a face-to-face tiling.

Write
\[
K=c+A\Delta_n,\qquad A\in GL(n,\mathbb R).
\tag{5}
\]
Then \(|\det A|=n+1\), and
\[
Q=A^{-T}Q_0,\qquad
Q_0=(\Delta_n-\Delta_n)^\circ
=\{y\in\mathbb R^n:\max(0,y_1,\dots,y_n)-\min(0,y_1,\dots,y_n)\le1\}.
\tag{6}
\]
It follows that \(Q_0+\Gamma\) is a translative lattice tiling, for \(\Gamma=A^T\mathbb Z^n\) of determinant n+1. To identify Γ completely, we prove below that the shape \(Q_0\) cannot admit a non-face-to-face translative tiling.

## 3. Root polytope tiling rigidity

Work first in the standard Euclidean n-dimensional hyperplane
\[
H=\{x\in\mathbb R^{n+1}:x_0+x_1+\cdots+x_n=0\}.
\]
Let \(e_0,\dots,e_n\) denote the ambient standard vectors and
\[
Q_H=\{x\in H:x_i-x_j\le1\quad(0\le i,j\le n)\}.
\tag{7}
\]
The linear isomorphism \(\varphi:H\to\mathbb R^n\), \(\varphi(x)_i=x_i-x_0\) for 1≤i≤n, sends \(Q_H\) to \(Q_0\). This identifies Q_H as the usual range-polytope model of the Voronoi cell of A_n, but we need no lattice Voronoi uniqueness theorem.

**Lemma.** If a lattice \(\Gamma_H\subset H\) tiles H by translations of \(Q_H\), with disjoint interiors, then \(\Gamma_H\) contains every root \(e_i-e_j\). Consequently any lattice tiling of \(Q_0\) of determinant n+1 has translation lattice
\[
L=\{m\in\mathbb Z^n:\ \textstyle\sum_{i=1}^n m_i\equiv0\pmod{n+1}\}.
\tag{8}
\]

For n=1 the conclusion is immediate from tiling by a fixed interval. Let n≥2. The facet corresponding to ordered pair i≠j is
\[
F_{ij}=\{x\in Q_H:x_i-x_j=1\}.
\]
It is a genuine (n−1)-dimensional parallelepiped: the free coordinates \(t_k=x_k-x_j\in[0,1]\), \(k\notin\{i,j\}\), determine x uniquely via the sum-zero equation. Its center has every t_k=1/2, hence is \((e_i-e_j)/2\). Its opposite facet is \(F_{ji}=-F_{ij}\).

Every relative facet of \(F_{ij}\) is a ridge of \(Q_H\) and fixes one t_k to 0 or1. At a point in the relative interior of such a ridge all the other t coordinates lie strictly between0 and1. Exactly two distinct facet inequalities of Q_H are then active: \(x_i-x_j=1\), and either \(x_i-x_k=1\) when \(t_k=0\), or \(x_k-x_j=1\) when \(t_k=1\). Their outward normals in H are roots sharing the same first or second index, with scalar product1 and both squared norms2. Thus the angle between the two outward normals is 60 degrees; the interior dihedral angle in the plane perpendicular to the ridge direction is 120 degrees. This property holds at every ridge of Q_H.

We now prove that a whole facet F of the copy at0 must be shared with exactly one opposite facet of a neighboring copy. Let A be the supporting hyperplane containing F, and call the side outside the base tile the positive side. Only finitely many tiles meet a fixed bounded neighborhood of F, because the translation set is a lattice. At every relative-interior point of F, the base tile locally fills the full negative halfspace. Any other tile containing that point cannot have local interior on the negative side, since interior overlap is forbidden.

For a generic point \(p\in\operatorname{relint}F\), no face of dimension at most n−2 of the finitely many other tiles contains p; the excluded finite family meets A in subsets of measure zero in A. The tiling property supplies a tile on the positive side that contains p: take a sequence of points tending to p from the positive side and pass to a fixed tile in the finite local family, using closedness. At such a generic p it is the relative interior of one of that tile's facets, not its interior (the latter would intersect the negative side). The tangent interior halfspace of that facet must be contained in the positive halfspace, thus is exactly the positive halfspace. Consequently the facet is coplanar with F and faces the base tile, so it is a translate of the opposite facet of Q_H. The finitely many translated opposite facets of neighbors therefore cover a dense subset of F, and being closed they cover all of F. Distinct such facets have disjoint relative interiors: any relative-interior overlap would imply overlap of the two neighboring tile interiors locally on the positive side.

Discard neighbor facets whose intersection with F has no relative interior in A; the remaining finite closed intersections still cover F, by density of the complement of the discarded lower-dimensional subsets. Suppose at least two remaining neighbors have positive-area intersections with F. Their intersections partition F up to lower-dimensional boundaries, with disjoint relative interiors. There is then an interface of codimension one in A strictly inside F, at which two distinct neighboring facets meet along relative interiors of their own ridges. Here are details that also cover a nonconforming subdivision. Choose points in the relative interiors of the two cell intersections lying strictly inside F. A generic line segment joining such points remains inside \(\operatorname{relint}F\), avoids all the codimension-at-least-two faces in A of the finitely many neighbor facets, and avoids intersections of distinct ridge hyperplanes in A. Indeed the exceptional sets lie in finitely many affine subspaces of codimension at least two; for an initial point outside them, the endpoints whose connecting segment intersects any of them belong to finitely many sets of measure zero, so the second point can be chosen generically in its open cell. The endpoints may also be taken off every ridge hyperplane. For n=2, A has dimension one and these codimension-two exclusions are empty. Along the segment, there is a first transition from the relative interior of one neighbor facet to a different one; at the transition p both closed facets contain p. Neither contains p in its relative interior in A, since their interiors would then overlap in a neighborhood on one side of the transition. Since p avoids their higher-codimension faces, it lies in the relative interiors of their respective ridges. Since p avoids intersections of distinct ridge hyperplanes in A, the two ridge direction hyperplanes in A coincide.

Consider the two-dimensional plane through p perpendicular (in H) to that common ridge direction. In this plane the base tile occupies a local sector of angle 180 degrees, because \(p\in\operatorname{relint}F\). Each of the two distinct neighboring tiles occupies a sector of angle 120 degrees, by the calculation for all ridges of Q_H above. At p every inactive constraint in each tile is strictly inactive, so points sufficiently near p inside the interior of one of these sectors satisfy all its tile inequalities strictly. Thus sector interiors are pairwise disjoint, since tile interiors are disjoint. Their total angle \(180+120+120=420\) exceeds 360 degrees, contradiction. This argument is exactly why one cannot replace this polytope by a general parallelohedron with right-angle belts: it uses the specific 120-degree geometry.

Thus a single opposite facet translate has full relative intersection with F, and closure gives containment of the entire F. Both are congruent facets of equal (n−1)-volume, so containment implies equality as closed full-dimensional convex subsets of their common affine hyperplane. The translation that sends \(F_{ji}\) to \(F_{ij}\) is uniquely determined by their centers and is \(e_i-e_j\). It is a member of the tile translation lattice. Repeating for all ordered pairs proves the first assertion of the lemma.

Finally \(\varphi(e_i-e_j)=e_i-e_j\) for i,j≥1, while \(\varphi(e_i-e_0)=e_i+\mathbf1\) for i≥1. These generate precisely L in (8): all have coordinate sum divisible by n+1, the differences generate the integer sum-zero lattice, and any one of the latter vectors has sum n+1. L has index n+1 in \(\mathbb Z^n\) by the surjective sum-modulo map, hence determinant n+1. A lattice containing L with the same determinant equals L. This proves the lemma.

In particular the argument applies directly to the lattice Γ from (6), by pulling its tiling back to H. No assumption of initial facet-to-facet behavior was made.

## 4. Determination of the center and exact unimodular class

From the lemma, \(A^T\mathbb Z^n=L\). Write the translation in (5) as \(c=Ab\) with b∈R^n. For every \(m\in\mathbb Z^n\setminus\{0\}\), put y=A^Tm∈L. Then
\[
h_K(m)=h_{\Delta_n}(y)+b\cdot y,
\qquad
h_K(-m)=h_{\Delta_n}(-y)-b\cdot y,
\tag{9}
\]
where \(h_{\Delta_n}(y)=\max(0,y_1,\dots,y_n)\). If the range of \((0,y_1,\dots,y_n)\) equals2, the sum of the two values in (9) is exactly2. Both must be at least1 by (3), hence both equal1.

For \(y=e_i-e_j\), i,j≥1, the two simplex support values are both1, so \(b_i=b_j\). Thus b is constant-coordinate (for n=1 this is automatic). For \(y=e_i+\mathbf1\), the positive simplex support is2 and the negative one is0, so \(b\cdot y=-1\). Since the coordinate sum of y is n+1,
\[
b=-\mathbf1/(n+1).
\tag{10}
\]
This is the precise centering forced by the unavoidable condition.

Put \(A_0=I+\mathbf1\mathbf1^T\), the symmetric integer matrix whose columns are \(e_i+\mathbf1\). They generate L, because their differences generate all \(e_i-e_j\), and their determinant is n+1 (eigenvalues n+1 once and1 n−1 times). Hence \(A_0^T\mathbb Z^n=A^T\mathbb Z^n=L\), so the two lattice bases differ by an integer unimodular right matrix: \(A^T=A_0^T V\) for \(V∈GL(n,\mathbb Z)\). Transposing yields \(A=V^T A_0\). By evaluating vertices,
\[
A_0\bigl(\Delta_n-\mathbf1/(n+1)\bigr)
=\operatorname{conv}(-\mathbf1,e_1,\dots,e_n)=S_n.
\]
Equations (5) and (10) give \(K=U S_n\) with \(U=V^T∈GL(n,\mathbb Z)\).

Conversely \(S_n\) has volume \((n+1)/n!\) by determinant of A_0. For nonzero integer m, its vertex pairings \(m_1,\dots,m_n,-\sum_i m_i\) are integers summing to zero, not all zero. Thus their maximum is at least1 and their minimum at most−1, proving (3). Unimodular maps preserve this property and volume. Taking polars gives (1), since
\[
S_n^\circ=\{x:x_i\le1\ (1\le i\le n),\ \sum_i x_i\ge-1\}
=\mathbf1-(n+1)\Delta_n.
\tag{11}
\]
This proves Theorem A.

## 5. Lattice width and the correction to the original boundary wording

For Theorem B first apply \(B^{-1}\) to reduce to the standard lattice; volume is divided by \(\det\Lambda\) and width is unchanged by the corresponding dual map. Then scale K by \(2/w_{\mathbb Z^n}(K)\), obtaining width2. The equality in Theorem B becomes \(|K|=(n+1)/n!\). The width condition alone is \(h_{K-K}(m)\ge2\) for every nonzero integer m, so exactly the same reduction §2 and root-lattice rigidity §3 apply to \(K=c+A\Delta_n\), without needing origin interior or (3). They again give \(A=U A_0\), for unimodular U. The translation c is now unrestricted; expressing \(A_0\Delta_n=S_n+\mathbf1\) gives \(K=US_n+b'\) with arbitrary b'. Conversely the width of \(S_n\) is exactly2: every nonzero lattice functional has both positive and negative integer vertex values, and the coordinate functionals attain width2. Volume and width scale exactly, so undoing the two normalizations proves (2). Using the standard duality \(\mu_1=1/w_\Lambda\) (Kannan–Lovász, also Lian–Xue Eq. (4.1)), this is equivalently the equality class in the first covering minimum or non-separable lattice-density bound. We do not claim any equality classification for products of unequal higher successive minima.

Finally the literal equality clause of Conjecture I in Álvarez Paiva–Balacheff–Tzanev says the lattice-free body P should be a simplex whose integer boundary points are precisely its vertices. This is inconsistent with its own planar equality example after taking the stated dual. For n=2, \(P=S_2^\circ\) has vertices \((1,1),(1,-2),(-2,1)\) and additional boundary integer point \((0,1)\), while its polar is the source's equality triangle of area 3/2 and P's only interior integer point is0. In every dimension the corrected polar extremizer (11) has exactly
\[
\binom{2n+1}{n}-1
\]
boundary integer points: substitute \(y_i=1-x_i\) to count the nonnegative integer vectors with \(\sum y_i\le n+1\), and remove the unique interior point \(x=0\). Indeed interior integer x must have all \(x_i<1\), hence \(x_i\le0\), and \(\sum x_i>-1\), hence \(\sum x_i\ge0\), forcing all zero. In contrast, the *unavoidable body's* lattice points are precisely its n+1 vertices and0. To see this for S_n, all coordinates of any lattice point lie in [−1,1]. If some coordinate is1, only the corresponding vertex e_i reaches that maximum; if some coordinate is −1, only the vertex −1 reaches that minimum; otherwise all coordinates vanish. This property transfers by U. The distinction explains the boundary wording mismatch without assigning an unsupported intended correction to the authors.

The exact lower bounds and Makai's affine-shape equality are fully credited to Lian–Xue and their symmetric Mahler antecedent. The new assertion is the arithmetic equality classification, including the center, the unconditional non-face-to-face root tiling rigidity used to obtain it, and the explicitly corrected polarity distinction. The theorem remains conditional on the reported Makai/Mahler input in dimensions where that input is not independently established. No external referee review or formal verification is asserted.

## Independent final audit and prior receipt — 2027-01-02 09:23 UTC

Four independent cold checks (root, combinatorics, prior, and discovery) reconstructed the exact 19,688-byte mathematical baseline: lattice packing-to-tiling equality, range-polytope facets and 120-degree sectors, generic interface argument, root lattice index, unimodular and centering arithmetic, polar lattice-point count and width consequence. All HARD. The actual APBT PDF p. 1 literal boundary clause and Lian–Xue arXiv:2610.34396v1 lines 46–57, Corollary 3.2 and Corollary 4.1 were independently checked. Fresh WRS 14,045/AIRR 5,368 on January 2 at 09:20 UTC broad title and abstract screening and targeted live searches found no exact arithmetic equality classification; Lian–Xue's antecedent lower bound is expressly credited. The theorem's global equality classification is conditional on the Makai inequality and its equality clause (as reported by Lian–Xue using the symmetric Mahler result); the explicit extremizer, polar count, and source-clause correction are unconditional. No first lower-bound claim.

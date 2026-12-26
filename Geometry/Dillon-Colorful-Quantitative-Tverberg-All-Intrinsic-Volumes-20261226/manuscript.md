# Colorful quantitative Tverberg for surface area and every intrinsic volume

A complete mathematical answer to the explicit surface-area Tverberg question of Travis Dillon, *Quantitative selection theorems*, arXiv:2508.16965v1 (23 Aug 2025), §5, p.18 of numbered pages (PDF index18; discusses a colorful Tverberg theorem for surface area with any number of colors). The theorem below addresses that question and extends uniformly to every intrinsic volume. The optimal color numbers and Dillon's other conjectures are not claimed. Independent internal mathematical audits passed on the expanded version. External review and priority remain provisional.

## 1. Statement

Let d≥2, 1≤k≤d, r≥1. Use the standard intrinsic volumes V_k on compact convex sets in Euclidean d-space, normalized so V_k equals k-dimensional Euclidean volume on k-dimensional convex bodies. In particular V_d is volume and S=2V_{d−1} on full-dimensional convex bodies is ordinary surface area. Intrinsic volumes are monotone under inclusion, translation invariant and homogeneous of degree k. 

Set m=d+k(k+1)/2+(d−k)k. There is a constant c(d,k)>0, independent of r, with the following property. Given m+1 families of nonempty compact convex sets in R^d, not necessarily full-dimensional, each consisting of at least 8r members and every body K satisfying V_k(K)≥1, there are r disjoint transversals T_1,...,T_r (one member of each family, no repeated labeled member of a family across transversals) for which

    V_k( ∩_{j=1}^r conv( ∪_{K in T_j} K ) ) ≥ c(d,k).

The common intersection contains a k-dimensional ellipsoid disk of k-volume at least c(d,k). For a variant whose common intersection necessarily has interior, assume each input body is full-dimensional and replace the number of colors by M=d(d+3)/2+1, retain 8r members of every color, and obtain a common full-dimensional ellipsoid E with V_k(E)≥c'(d,k)>0. Since k=d−1 gives V_{d−1}=S/2, both statements answer Dillon's surface-area question, with the full-dimensional version avoiding any convention for surface area of lower-dimensional common intersections. Scaling all K by 2^{1/(d−1)} handles the normalization S(K)≥1, and scales the resulting bound back. This covers either convention on degenerate inputs: the continuous extension S=2V_{d−1}, or the literal (d−1)-dimensional measure of the ambient boundary, which equals V_{d−1} for sets of affine dimension d−1 and vanishes below that dimension. In either convention V_{d−1}≥S/2 and S≥V_{d−1}; the rank-k conclusion suffices even for lower-dimensional inputs. In either version the bound depends only on dimension and parameter, not r or the input bodies.

For k=d this offers no novel volume Tverberg claim, since Sarkar–Xue–Soberón already prove the relevant ellipsoid theorem and Dillon applies it. For k=1 the theorem concerns mean width (not precisely diameter); the known diameter Tverberg theorem is also credited and is sharper as to colors. Main result is the previously asked surface-area case and its uniform intermediate-intrinsic-volume generalization.

## 2. Two established ingredients

Relative John ellipsoid theorem: if K has affine dimension s≥k (as necessarily follows from V_k(K)>0), apply the classical theorem within its affine hull to obtain an s-dimensional ellipsoid E and its center c with E⊂K⊂c+s(E−c)⊂c+d(E−c). In particular V_k(E)≥d^{-k} V_k(K) by monotonicity and homogeneity. A full-dimensional K has the usual full-dimensional John ellipsoid. 

Colored Tverberg theorem in dimension m (Bárány–Larman problem, Blagojević–Matschke–Ziegler, *Optimal bounds for the colored Tverberg problem*, JEMS 17 (2015), 739–754, DOI 10.4171/JEMS/516, arXiv:0910.4987): for m+1 sets of labeled points in R^m, each of size at least 4r−3, there are r vertex-disjoint rainbow subsets whose convex hulls have a common point. A rainbow subset uses at most one label of each color. Extend each to a full transversal by independently filling missing labels from its color; because every color has at least r labels, and at most one previously selected per transversal, this can be done disjointly. The common point remains. This theorem holds for arbitrary r, not only prime powers (the bound via Živaljević–Vrećica's 1992 prime estimate and Bertrand's postulate, reproduced in BMZ). Repeated coordinates among labels do not matter: use the affine-map version with labeled vertices, or perturb to distinct points then take a converging subsequence of the finitely many selected label patterns and their compact barycentric weight vectors. We will apply this only to finite inputs.

## 3. Common well-projected inscribed ellipsoids

Let E=c+A B_d be a John ellipsoid with semiaxes a_1≥...≥a_s>0, with a_{s+1}=...=a_d=0 padded if s<d, where B_d denotes the unit ball in R^d. Here A denotes an ambient positive semidefinite ellipsoid factor; at least k axes are positive. Its containing axis-parallel box in principal-axis coordinates is ∏[-a_i,a_i]. The intrinsic volume V_k of that box is 2^k times the sum of all k-fold products of the a_i. This follows from the orthotope Steiner formula, or from the face-angle formula (each k-face has angle fraction 2^{-(d−k)} and there are 2^{d−k} parallel k-faces of each orientation). For zero semiaxes the same identity follows by continuity of intrinsic volumes as positive semiaxes tend to zero. Therefore

    a_1...a_k ≥ V_k(E)/(2^k binom(d,k))
               ≥ d^{-k}/(2^k binom(d,k)) = b(d,k)>0.       (1)

Let H_E be the span of the first k principal axes; for ties choose any orthogonal basis. The disk D_E=E∩(c+H_E) has k-volume κ_k a_1...a_k, where κ_k is unit k-ball volume.

Choose a random Haar k-dimensional subspace W. For fixed k-plane H, write Δ(W,H) for the absolute determinant of the orthogonal projection π_W restricted to H, using any orthonormal coordinates in H and W. It is independent of coordinate choices and is positive almost surely. For k=d this is 1. For k<d, the Haar plane can be generated by an independent standard Gaussian d×k matrix G via orthonormalization; G has rank k almost surely, and for fixed H the k×k projection of G to H is a nonsingular Gaussian matrix almost surely. This proves Δ>0. Its law does not depend on H by rotational invariance. Thus for any fixed color count L=L(d,k) there exists a number δ∈(0,1] depending only on d,k,L with

    P(Δ(W,H)<δ) ≤ 1/(4L)                                  (2)

for every H (choose sufficiently small δ by continuity from above at the null event Δ=0).

In each color take exactly 8r bodies if more given, and choose a John ellipsoid inside each. By linearity of expectation and (2), the expected number with Δ(W,H_E)<δ in each color is ≤8r/(4L). Markov says that the probability that more than half the bodies of this color are bad is ≤1/(2L). A union bound over L colors gives probability at most 1/2 that some color has more than half bad. Hence there is one W for which at least 4r labels in every color are good, and we fix this W. For each good E, its projected k-disk π_W(D_E) has k-volume at least κ_k b δ. It is contained in the orthogonal projection π_W E, so that projection has k-volume at least κ_k b δ as well.

## 4. Rank-k graphical lift

Fix orthonormal coordinates W⊕W^⊥. For every good ellipsoid, the symmetric positive definite square root A of the projected ellipsoid's shape matrix gives the unique representation of the projection as π_W c+A B_k. Because π_W D_E is nondegenerate, one could use D_E instead of E throughout this step, obtaining a unique graph over its image. For uniformity with the full-dimensional variant below, construct the section over π_W E directly.

Write E=c+Σ^{1/2} B_d for a symmetric positive semidefinite shape matrix Σ and use its block entries

    Σ = [ Σ_11  Σ_12 ; Σ_21  Σ_22 ].

Define A=Σ_11^{1/2}, B=Σ_21 A^{-1}, C=(Σ_22−BB^t)^{1/2}. Principal block Σ_11 is SPD because the projection π_W E contains a nondegenerate k-disk. The Schur complement is PSD: for any y∈R^{d−k}, test the quadratic form of Σ on the vector (−Σ_11^{-1}Σ_12 y,y), obtaining y^t(Σ_22−Σ_21Σ_11^{-1}Σ_12)y≥0. Thus A is SPD and C is PSD, with the zero-dimensional C block omitted for k=d. The block lower-triangular map

    L_E = [ A 0 ; B C ]

satisfies L_E L_E^t=Σ. Therefore E=c+L_E B_d even when Σ is singular: the support function of L_E B_d in direction x equals ||L_E^t x||=(x^tΣx)^{1/2}, which equals the support function of Σ^{1/2} B_d. Equality of support functions of compact convex sets proves equality. In particular the graph disk

    G_E = { c+(A u, B u): ||u||≤1, u∈R^k }

is contained in E and projects onto π_W E. Its projected determinant satisfies

    det A ≥ b δ.                                           (3)

We encode just (c,A,B), using the k(k+1)/2 independent real entries of symmetric A and all (d−k)k entries of B. The linear parameter space is R^m with m as in theorem. Use L=m+1 colors in the construction of W above, retaining ≥4r labels per color. The colored Tverberg theorem gives r disjoint rainbow subsets with a common parameter vector (c_*,A_*,B_*). In each rainbow subset this vector is a convex combination of the corresponding original parameter vectors, with some barycentric weights depending on that subset. In particular A_* is a convex combination of SPD matrices, hence SPD, and logdet concavity gives

    log det A_* ≥ Σ λ_i log det A_i ≥ log(bδ).

For every fixed u∈B_k, the point c_*+(A_*u,B_*u) is, separately in each rainbow subset, a convex combination with exactly those barycentric weights of points c_i+(A_i u,B_i u)∈K_i. Thus the *same* disk G_* is contained in every convex hull of the corresponding bodies, and remains after filling missing colors to full transversals. No interchange of projection and intersection is used. It is a nondegenerate k-dimensional ellipsoid disk, with k-volume ≥ projected volume κ_k det A_* ≥κ_k b δ, since orthogonal projection is a contraction on k-dimensional Hausdorff measure. By monotonicity and normalization of V_k, the full common intersection has V_k≥κ_k b δ. This proves first statement with c(d,k)=κ_k bδ.

## 5. Full-dimensional lift

Assume now that every input K is full-dimensional, so all chosen John ellipsoids have SPD shape matrices; the Schur complement and its root C are then SPD. Repeat the common-plane selection using L=M=d(d+3)/2+1 colors. Encode the entire tuple (c,A,B,C), including the symmetric SPD Schur-complement root C. The dimension is

    d + k(k+1)/2 +(d−k)k +(d−k)(d−k+1)/2
      = d(d+3)/2 = M−1.

The Tverberg common vector now determines SPD A_*,C_* and a block triangular invertible L_*. For every u∈B_d, the corresponding point c_*+L_*u is a convex combination in each rainbow subset of c_i+L_i u∈E_i⊂K_i. Hence the full-dimensional ellipsoid c_*+L_*B_d is contained in all rainbow hulls. Its k-section at zero last coordinates is exactly the graph disk with lower determinant bound (3) preserved by logdet concavity as before, giving V_k(E_*)≥κ_k bδ' for the δ' chosen with M colors. This proves full-dimensional variant. No lower bound on d-volume is implied when k<d, and no aspect ratio assumptions are used.

## 6. Scope and prior

Dillon arXiv:2508.16965v1 §5, p.18, expressly identifies colorful Tverberg for surface area with any number of colors as an open opportunity, and credits Rolnick–Soberón's fractional Helly theorem for surface area. The source's own diameter proof uses a probabilistic selection of a common projection direction and a two-endpoint lift; this technique is credited. The present extension uses a common well-projected k-plane, an SPD graph-disk lift, and concavity of logdet in the projected block, allowing intrinsic volumes that are not concave in the whole ellipsoid parameter. The prior full ellipsoid parameterization and volume result are Sarkar–Xue–Soberón, *Quantitative combinatorial geometry for concave functions*, JCTA182 (2021), 105465, Theorem4.2.2, reproduced in Dillon Theorem10. The classical colorful Tverberg theorem and John theorem are essential prior results. No claim of originality for those tools. 

Conventional author/title and surface area/colorful Tverberg web searches on 26 Dec 2026 found Dillon's explicit question, the De Loera–La Haye–Rolnick–Soberón quantitative combinatorial geometry work, and Sarkar–Xue–Soberón's volume approach, among other prior quantitative geometry papers, but no exact surface-area result or all-intrinsic-volume version. Exact internal repo search for 2508.16965 returned empty. Priority is provisional and no comprehensive external search or human audit is claimed. This proof addresses a specific source question, not Dillon Conjecture1's optimal-number 2d volumetric conjecture or Conjecture2's (d+1)-color homogeneous selection theorem. No claim of best color count or numerical constant.
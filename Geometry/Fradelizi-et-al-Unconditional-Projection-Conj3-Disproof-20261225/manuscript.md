# A counterexample to the unconditional projection conjecture of Fradelizi–Manui–Meyer–Ndiaye

Internally reviewed candidate, December 25, 2026. Two independent mathematical cold audits passed: `Fradelizi-Unconditional-Projection-Conjecture3-Director-Independent-Cold-Audit-20261225.md` and `Fradelizi-Manui-Meyer-Ndiaye-Unconditional-Projection-Independent-Cold-Audit-Predual2-20261225.md`. The exact integer corner checker also passed. No human expert/peer review or Lean verification claimed. 

## 1. Statement and exact source

Matthieu Fradelizi, Auttawich Manui, Mark Meyer and Cheikh Saliou Ndiaye, *L_p-Rogers--Shephard type inequalities for L_p-zonoids and symmetric bodies*, arXiv:2607.03582v1 (3 July 2026), https://arxiv.org/abs/2607.03582, Conjecture 3, Eq. (6), p.3 of the PDF https://arxiv.org/pdf/2607.03582v1, proposes for every unconditional convex body K in R^m and every n-dimensional linear subspace E, m≥n≥1, that

    vol_n(P_E K) ≤ 2^n vol_n(P_E(K∩R^m_+)).

Here P_E is the orthogonal projection and R^m_+ is the closed nonnegative orthant. Unconditional means invariant under each independent coordinate sign change; permutation invariance is not required. The source proves the conjecture for m=n+1 (Proposition 3) and n=1 (Proposition 4); m=n follows by the equal orthant volumes. We give an explicit counterexample already for the first remaining dimension pair (m,n)=(4,2).

**Theorem.** There is an unconditional full-dimensional convex polytope K in R^4 and a two-dimensional E such that

    vol_2(P_E K) / vol_2(P_E(K∩R^4_+)) = 56/13 > 4.

Consequently Conjecture 3 is false for every n≥2 and m≥n+2, so its universal validity by dimension pair is precisely m=n, m=n+1, or n=1. Along (m,n)=(4r,2r), r≥1, the factor 2^n can be exceeded by at least (14/13)^r, exponentially in dimension. We do not claim the optimal replacement constant, nor a counterexample to the separate ℓ_q-ball or L_p-zonoid conjectures (Conjectures 1 and 2), or to Conjecture 4.

## 2. Explicit four-dimensional convex body and its positive orthant

With e_i the standard coordinate vectors, put

    B1 = [-3,3] e1,
    B2 = [-3,3] e2 + [-1,1] e3,
    B3 = [-3,3] e2 + [-1,1] e4,
    K = conv(B1 ∪ B2 ∪ B3).

Each box is compact, convex, and invariant under every independent coordinate sign change. Their convex hull shares these properties. It contains ±3e1, ±3e2, ±e3, ±e4, hence contains a full-dimensional cross-polytope with origin in its interior. Thus K is indeed an unconditional convex body.

Let B_i^+ = B_i∩R^4_+. We have

    K^+ := K∩R^4_+ = conv(B1^+ ∪ B2^+ ∪ B3^+).          (1)

The inclusion from right to left is immediate. For the converse let x∈K∩R^4_+, and write x=Σ λ_j y_j with λ_j nonnegative summing to one and every y_j belonging to one of the boxes. Let y=Σ λ_j |y_j|, using coordinatewise absolute values. Then y≥x≥0 coordinatewise. Define the diagonal coordinate contraction S by S_ii=x_i/y_i for y_i>0 and S_ii=0 for y_i=0; in the latter case x_i=0. Each S_ii∈[0,1], so S|y_j| belongs to the same positive box as |y_j|. Therefore x=Sy=Σ λ_j S|y_j| belongs to the right side of (1). This proves the equality, including all zero-coordinate cases. 

## 3. Exact rational projection-area calculation

Consider the full-rank linear map

    T:R^4→R^2,  T(x1,x2,x3,x4)=(x2−x3−x4, x1+x2−x4).

Take E=span((0,1,−1,−1),(1,1,0,−1)), i.e. E is the row space of T. Then ker T=E^⊥, hence T=(T|_E)P_E with T|_E an isomorphism. It multiplies both projected areas by the same factor |det(T|_E)|=√det(T T^T)=√5, since T T^T=[[3,2],[2,3]]. It therefore suffices to compute the two ordinary planar areas of T(K) and T(K^+).

For the positive boxes, the images are respectively:

* B1^+: the segment joining (0,0) and (0,3);
* B2^+: the quadrilateral with vertices (0,0), (3,3), (−1,0), (2,3);
* B3^+: the diagonal segment joining (−1,−1) and (3,3).

By (1) and linearity the image T(K^+) is the convex hull of their union. It is the quadrilateral whose counterclockwise vertices are

    P = [(-1,-1), (3,3), (0,3), (-1,0)].

Indeed all four listed vertices are among generating image points, consecutive turn cross products are positive, and the other generating points lie on its boundary: (0,0) on the first edge and (2,3) on the second. For the full boxes, the corresponding images are:

* B1: segment joining (0,−3) and (0,3);
* B2: parallelogram with vertices (4,3), (2,3), (−4,−3), (−2,−3);
* B3: diagonal segment joining (−4,−4) and (4,4).

The image T(K) is therefore the hexagon with counterclockwise vertices

    Q = [(-4,-4), (0,-3), (4,3), (4,4), (0,3), (-4,-3)].

Again consecutive turn cross products are positive; the two remaining generating points (2,3) and (−2,−3) are midpoints of pairs of listed vertices, so belong to the hexagon. These vertex certificates also follow directly from the finite corner enumeration in the accompanying exact integer checker.

The ordinary shoelace sums are, for P,

    0 + 9 + 3 + 1 = 13,

and, for Q,

    12 + 12 + 4 + 12 + 12 + 4 = 56.

Thus vol_2 T(K^+)=13/2 and vol_2 T(K)=28. Equivalently vol_2 P_E K^+=13/(2√5) and vol_2 P_E K=28/√5. Their ratio is 56/13, whereas the conjectured bound is 4=52/13. This is an exact strict rational-factor counterexample, with no numerical approximation or limiting argument. 

## 4. All dimension pairs and amplification by products

For m≥n+2 and n≥2 define K'=K×[-1,1]^{m−4} in R^m. This remains full-dimensional compact convex and unconditional. Set E'=E⊕R^{n−2}⊕{0}^{m−n−2}, in the corresponding orthogonal product decomposition. Then

   P_{E'} K'=(P_E K)×[-1,1]^{n−2},
   P_{E'}(K'∩R^m_+)=(P_E K^+)×[0,1]^{n−2}.

Hence the projection volume ratio is (56/13) 2^{n−2}>2^n. Together with the source's Propositions 3 and 4 and the trivial whole-space orthant equality, this characterizes precisely the dimension pairs in which Conjecture 3 is universally valid. In particular (4,2) is the smallest possible dimension pair of a counterexample. 

The r-fold orthogonal product K^{×r} in R^{4r}, projected to E^{⊕r}, has ratio (56/13)^r. Dividing by 2^{2r}=4^r gives (14/13)^r. This is only a lower bound for the possible worst projection ratios in those dimensions and does not identify the new sharp constant. 

## 5. Prior and scope

Source checked directly: arXiv:2607.03582v1, Conjecture 3, p.3, Eq(6) states precisely the unconditional-body projection inequality and is separate from the ℓ_q-ball Conjecture 2. The adjacent propositions prove n=1 and codimension one, and are credited. The arXiv abstract live record lists only v1 on July 3, 2026. No correction of the conjecture found there.

The exact direct WRS search of 12,447 papers/12,637 versions for source ID 2607.03582, author names, and unconditional projection Rogers Shephard terms returned no match. Indexed conventional searches for source ID plus Conjecture 3, unconditional projection, counterexample, and related exact terms returned the source or unrelated results. The internal math repository searches of exact source ID and distinctive title terms were empty. The LTS/Trough/Thsis/Formal Conjectures indexed records on this source address planar Corollary 29 and Conjecture 5 (the sharp planar L_p-sum inequality/equality case), not this general unconditional projection conjecture. Those formal results are unrelated to our disproof and are not claimed. A second independent worker's direct live Left to Solve source-ID search returned exactly two known planar Corollary 29 results and no Conjecture 3 listing; indexed EvidencePress/Hexagon/Project Diderot combined source-ID/projection searches found only related planar results or unrelated notes. These screens are not exhaustive; priority provisional.

The accompanying `Fradelizi-Unconditional-Projection-Exact-Checker-20261225.js` is exact integer verification of the explicit planar image corner hulls and twice-areas only; it does not replace the short geometric proof of orthant convex hull equality, orthogonal projection equivalence, and product extension. The candidate is purposefully limited to Conjecture 3, not the central original L_p-zonoid or ℓ_q projection conjectures.

**End candidate.**

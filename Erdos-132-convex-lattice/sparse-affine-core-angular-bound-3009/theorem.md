# Finite angular compatibility after deletion of a sparse rational affine core

Let P be a finite planar set of n ≥ 2 distinct points, Λ its set of positive squared distances, d = |Λ|, and m_λ the number of directed segments with squared length λ. Put N = n(n−1) and E = Σ_λ m_λ². Let f ≥ 0 be an integer and choose a rational linear subspace U_e ⊆ ℝ of dimension at most f for each directed segment e of P. Call an ordered pair (e,g) compatible if the squared lengths are equal and v_e·v_g/|v_e|² belongs to U_e, where v_e and v_g are the corresponding displacement vectors. Let T count all compatible pairs. Let u(j) be the maximum number of unordered unit edges on at most j planar points.

Set k = max(4,4f+2). Let S consist of all points occurring with nonzero coefficient in a rational affine dependence supported on at most k sites. Write s = |S| and P₀ = P∖S. Let b_λ count directed segments within P₀ of squared length λ, a_λ = m_λ−b_λ, N₀ = (n−s)(n−s−1), E₀ = Σ b_λ², and E_M = Σ a_λ². Let σ = max(s−1,0). Then

    T ≤ 2N₀ + √(2u(2f+1)N₀E₀) + E−E₀,                        (1)
    E−E₀ = Σ_λ (2m_λa_λ−a_λ²) ≤ 2√(EE_M),                     (2)
    E_M ≤ 2(n+√(2n s(s−1)))s(2n−s−1),                          (3)
    T ≤ 2(1+σ)N + √(2u(2f+σ+1)NE).                             (4)

If every ordered same-length pair is compatible, then the stronger simple conclusion

    (n−s)(n−s−1) ≤ 2d u(max(1,2f)+1)                            (5)

holds, and every individual outside length graph has an edge-preserving unit realization on at most max(1,2f)+1 sites after gluing components. In particular, this covers a common subspace per label but does not require it. When f=0 full compatibility is impossible for n ≥ 2 because the diagonal cosine is 1.

## Incidence transfer

Orient edges and identify x→y with the incidence vector e_y−e_x in Q^P. For a family of segments whose displacement vectors span rational dimension p, the displacement map on their incidence span has image dimension p. A basis of the incidence span may be chosen from the segments. Choose p members of that basis with independent displacements, and for each other basis member subtract a combination of those p members with the same displacement. The resulting vectors form a kernel basis: each has a unique nonzero coordinate belonging to one of the remaining incidence basis members, and subtraction kills all displacement. Each such vector is a nonzero rational affine dependence supported on at most 2(p+1) sites.

Consequently if 2(p+1) ≤ k, the incidence rank of this family is at most p+σ, since the displacement kernel is supported on S and has coefficient sum zero. If the segments are all within P₀ the kernel is zero and incidence rank is at most p. For any undirected support graph of incidence rank h, the number of vertices minus the number of nontrivial connected components is h, since a spanning forest gives a basis. If its edges all have common positive length, scale so edges have length one and glue the components at one selected vertex from each. Rotate each component around this common vertex to avoid collisions with already placed nonroot vertices; only finitely many angles are forbidden at each step. The h+1 or fewer resulting sites retain all distinct edges.

## Fixed-label codegrees

A fixed nonzero displacement has edges forming disjoint directed paths, so its number of placements equals incidence rank. Thus fixed-direction rows of a length matrix, counting both signs, number at most 2 on P₀ and at most 2(1+σ) on P (use p=1 above). For two nonparallel rows e,e′ of squared length λ the map w ↦ (v_e·w/λ, v_e′·w/λ) is a real-linear isomorphism and hence a rational-linear isomorphism. The displacements of their common responding columns lie in the inverse image of U_e × U_e′, a rational space of dimension at most 2f. The incidence transfer and gluing give at most 2u(2f+1) common directed columns within P₀, and at most 2u(2f+σ+1) on P. This counts placements; it does not assume displacements are distinct. It also does not assume symmetric compatibility.

For a length matrix of size m with t ones, column Cauchy–Schwarz gives t² ≤ mΣ_j(colsum_j)². Expanding the latter sum counts all ordered row-pair codegrees. Parallel row pairs contribute at most At, where A is the parallel-class size bound; the others contribute at most Cm², where C is the nonparallel codegree bound. Thus t ≤ Am + √(Cm³). Summing over lengths and applying Cauchy–Schwarz to Σm^(3/2) yields at most A N′ + √(C N′ E′) on the relevant set, with directed segment count N′ and ordinary energy E′. This gives (4) and bounds T₀, the compatible pairs with both segments outside S.

## Mixed contribution

The number of all ordered same-length pairs not wholly within P₀ is E−E₀, proving (1). Its expansion per label gives (2) by Cauchy–Schwarz. To show (3), for a fixed label λ draw circles of radius √λ centered at S; let c_y count circles containing y in P. Distinct centers give distinct circles and each pair intersects at most twice, so Σ_y binom(c_y,2) ≤ s(s−1). Since (c_y−1)_+² ≤ 2 binom(c_y,2), Cauchy–Schwarz gives Σ_y c_y ≤ n+√(2n s(s−1)). The number of mixed directed edges is at most twice this incidence count: every mixed unordered edge is incident to a core center. Now Σ_λ a_λ = N−N₀ = s(2n−s−1), and E_M ≤ max(a_λ) Σ_λ a_λ, as claimed.

## Full coverage

For any label attained in P₀, either all displacements there are parallel, and span rational dimension one, or take two nonparallel actual directed edges. Under full compatibility every outside edge of this label is a common response to these rows, so its displacement span has rational dimension at most 2f. In either case the incidence rank equals the displacement span dimension by the outside-set transfer. The common-label gluing gives a unit graph on at most max(1,2f)+1 sites with exactly b_λ/2 retained edges (there may be additional unit edges in the realization). Sum b_λ ≤ 2u(max(1,2f)+1) over the at most d labels to prove (5).

## Scope and source

Bounds (1)–(5) are finite in terms of actual s. For r = d−dim_Q span_Q Λ, the public sparse-core estimate gives s = 0 at r = 0 and s = O_k(r log(2+r)) otherwise. Its proof yields s ≤ C[k²r+kr log(2+kr)] for r≥1 with absolute C: the small case is ≤2k², the small-energy branch is ≤2+2(k−1)(2t+k), and the large branch is O(t log(2+t)) with t≤2kr+1. No uniformity in f follows merely by suppressing k from an O_k constant. If d=O(n), E≥N²/d implies from (3) that s=o(n^(3/4)) makes E−E₀=o(E). Statement (5) only needs s=o(n) to preserve the outside point scale, but still assumes full angular compatibility. No arbitrary angle coverage or conclusion about Erdős–Pach #132 is asserted.

- [Sparse rational affine core, batch 3007](https://github.com/blakestone-x/math/blob/a60e8005570f98086dfc2353c03a5225a47f7073/Planar-Distance-Sets/sparse-rational-affine-core-3007/theorem.md) (used for the relation between s and r).
- [Angular compatibility with a unit-graph witness, batch 2995](https://github.com/blakestone-x/math/blob/91bb40ffa9ef0db33d7dfde19f9495e1cad78724/Planar-Distance-Sets/angular-compatibility-unit-graph-witness-2995/theorem.md) (related q-based argument; the finite proof above is self-contained).

# Centered and centroid Banach–Mazur approximation of a simplex by the cube and cross-polytope: an absolute additive-four bound

Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews and director reconstruction passed. External priority remains provisional.

## 1. Primary source and the precise gap

Marek Lassak and Stanislaw J. Szarek, *Banach-Mazur distance and related methods of comparing convex bodies*, current arXiv:2611.21947v1 (16 November 2026), https://arxiv.org/abs/2611.21947 and https://arxiv.org/html/2611.21947v1. Theorem 17, lines 508–518, gives ordinary distance n between any n-simplex T and any centrally symmetric n-body M. Theorem 28 (lines 787–793, proof lines 1064–1065) gives both centered and centroid distances equal to n for the parallelotope or cross-polytope when n+1 is a Hadamard order. Problem 38, lines 1067–1069, explicitly asks for estimates in the other dimensions. The source's general centered upper estimate is 2n−1; the planar cube/triangle centroid value is 5/2 (Theorem 20). Definition 6 lines 559–565 requires coincident body centroids and homothety center. Theorem 19 and Corollary 4 give duality for centered and centroid simplex vs symmetric-body distances.

We answer Problem 38 with an absolute additive constant, and show the same leading n in both distances. The key elementary construction is an orthogonal-coordinate join of centered simplex certificates. The arithmetic input is old: Paley Hadamard constructions and Helfgott's three-primes theorem. No claim of new arithmetic or new Hadamard orders. No classification of equality or exact optimizer (Problems 25–26), or arbitrary other convex bodies (Problems 14,24). In fact the only-Hadamard equality characterization in Problem 25 already fails by Nevskii–Ukhalov, Five-dimensional Perfect Simplices, arXiv:1709.06068v3 https://arxiv.org/pdf/1709.06068v3, Theorem 2 and Sections 6,9: their exact ξ5=5 and ξ9=9 certificates have coincident centroids although 6 and 10 are not Hadamard orders, and polarity transfers to cross-polytopes. Their general ξ_n<n+1 (Eq12) uses homothety about the simplex centroid without requiring the cube's centroid to coincide; it does not supply a common-centroid approximation in arbitrary dimensions. These are prior, not new results. Lassak's 2011 theorem C⊂(n+2)S for maximum-volume inscribed simplex S and center its barycenter is distinct: the centroid of C need not be that of S, even when C is a cube. See https://doi.org/10.1007/s13366-011-0026-x.

Current live GitHub source-ID search found prior files for projective equivalence and stability but no Problem 38 or centered-join theorem. Conventional exact source/title/problem and centered simplex cube Hadamard join/Goldbach searches, indexed WRS and Diderot/Hexagon, did not locate this additive-constant geometric transfer. Direct live WRS/Diderot and author/source checks completed 28 December 2026. Nearby He WRS-P006627-v1 treats Problem 21 (symmetric cube versus cross-polytope), not Problem 38 (simplex versus these symmetric bodies); no exact overlap located. Novelty remains provisional. Other known near-Hadamard results are Alexeev–Jasper–Mixon arXiv:2511.14653v2, https://arxiv.org/html/2511.14653v2 Lemmas 3–5 and Theorem 2 (submatrix orthogonalization and flatness), Du–Jiang's improved gap exponent 3/23 quoted there, and Kolpakov Hexagon 2612.00445v3 Corollary 2 (December 10 current version), https://hexagonmath.org/pdf/2612.00445v3. Those may yield asymptotic estimates via near-flat matrices, but our stronger absolute additive constant needs none of them. All exact Hadamard equalities are already source Theorem 28.

## 2. The theorem

Let n≥1, m=n+1, and let M be any n-dimensional parallelotope or cross-polytope. Then
 n ≤ d_BM^ctr(T,M) ≤ d_BM^cen(T,M) ≤ n+4.
More precisely, for m divisible by 4 the upper bound is n+2; for m≡1 or 2 mod 4 it is n+3; for m≡3 mod 4 it is n+4. The displayed upper bounds can be taken strict whenever a nontrivial join is used. If m is a Hadamard order both distances equal n, as known. Thus both ratios to n converge to one, with absolute additive error. The theorem is unconditional, using the established Paley and Helfgott results. It is not an optimal additive constant or exact equality characterization.

We prove the upper bound directly for the unit cube Q_d=[−1,1]^d. For ease of the induction allow d=0 with Q_0 and T_0 the single point in the zero-dimensional vector space; the auxiliary certificate factor is taken to be 0, a convention not an assertion about a zero-dimensional BM distance.

## 3. An exact join inequality

Suppose centered full-dimensional simplices S_a⊂Q_a⊂λ_a S_a and S_b⊂Q_b⊂λ_b S_b. Put A=a+1, B=b+1, m=A+B, n=m−1 and assume A≥B. In R^a×R^b×R take the convex hull S of the A points (x_i,0,B/A) for vertices x_i of S_a and B points (0,y_j,−1) for vertices y_j of S_b. They lie in Q_n. They are affinely independent: their within-group differences span the first and second coordinate spaces respectively; a difference between groups has nonzero last coordinate. The centroid is zero since each sub-simplex centroid is zero and A(B/A)−B=0. This includes a=0 or b=0 exactly.

A barycentric coordinate of S_a is 1/A+g_i·x, with max_i||g_i||_1≤λ_a/A by Q_a⊂λ_a S_a. Similarly the S_b coordinate is 1/B+h_j·y, with max_j||h_j||_1≤λ_b/B. When the block dimension is zero this is the constant one with zero gradient, consistent with convention.

At (x,y,z) in the enlarged space, the total weight on the first group is u=A(z+1)/m, on the second 1−u=(B−Az)/m. Thus the actual barycentric coordinates of S are
 L_i(x,y,z) = (z+1)/m+g_i·x,
 R_j(x,y,z) = 1/m−Az/(Bm)+h_j·y.
One can verify by evaluating at every vertex or by summing; these are affine functions, give the appropriate one/zero values and sum to one. These formulas are globally valid, not only for nonnegative group masses.

For a centered n-simplex represented by barycentric 1/m+linear gradients, Q_n⊂λ S iff every gradient's l1 norm is at most λ/m. This is exact since minimum over the centered cube is negative l1 norm, and membership is all barycentric nonnegative. Our join therefore gives
 Q_n⊂λ S, with λ=max{ (m/A)λ_a+1, (m/B)λ_b+A/B }.
If input factors are their exact necessary inclusion factors, equality is exact for this realization. Write δ_a=λ_a−a, δ_b=λ_b−b. Then the displayed λ equals
 n+max{1−B/A+(m/A)δ_a, (m/B)δ_b}.                       (J)
In particular if the smaller block B is a Hadamard order with zero δ_b and δ_a≥0, the first term dominates. We use this recursively, with each new block no larger than the first.

For any descending sequence of Hadamard orders h_1≥h_2≥...≥h_k≥1, set M_j=Σ_{i≤j}h_i and m=M_k. Start with a zero-defect Hadamard simplex (or the point when h_1=1). Adjoin the blocks by (J). For k≥2 the resulting defect satisfies exactly
 δ_j/M_j = δ_{j−1}/M_{j−1}+(M_{j−1}−h_j)/(M_{j−1}M_j).
Equivalently the increment is 2/M_j−1/M_{j−1}. Summing with δ_1=0 gives the exact bound achieved by this construction:
 δ_k = 2−m/h_1 + m Σ_{j=2}^{k−1} 1/M_j,            (K)
with empty sum for k=2. The exact input Hadamard factors have λ=h_i−1; at each step the resulting gradient maximum equals the formula, so (K) is also the actual inclusion defect of the constructed realization. For k=1 use δ_1=0.

This implies, already from writing m as descending binary powers, a simple n+O(log n) bound. The following arithmetic grouping removes the logarithm completely.

## 4. Three Hadamard orders suffice for every large multiple of four

For every odd prime p, a Hadamard matrix of order 2(p+1) exists: if p≡1 mod4, the Paley type II construction; if p≡3 mod4, double (tensor with the order-two Hadamard) its Paley type I matrix of order p+1. This classical Paley result can be found directly, for example, van Lint–Wilson, *A Course in Combinatorics*, Chapter 18 Paley matrices, https://sites.math.rutgers.edu/~zeilberg/akherim/VanlintWilson.pdf physical p219; Seberry and Yamada, *Hadamard Matrices: Constructions Using Number Theory and Algebra*, Theorem 1.14. Orders 1,2,4,8,16 and 12 are also available (Sylvester powers and Paley p=11).

Let M=4 floor(m/4). If M≥20, N=M/2−3 is odd and at least 7. By Helfgott's *The ternary Goldbach conjecture is true*, arXiv:1312.7748 https://arxiv.org/abs/1312.7748 (also monograph arXiv:1501.05438), N=p_1+p_2+p_3 for primes. No prime-AP or strengthened odd-prime version is needed. Either all three are odd, giving M=Σ 2(p_i+1), a sum of three Hadamard orders each at least 8; or there are exactly two 2's by parity, giving M=12+2(p+1), a sum of two Hadamard orders each at least 8. There cannot be precisely one or three 2's, since N is odd and N≥7. Thus every such M decomposes into at most three Hadamard orders, and at least two in this explicit grouping. (If M itself is Hadamard we could of course take it alone.)

Sort these large orders h_1≥h_2≥...≥h_s, with s=2 or 3. Add residual r=m−M∈{0,1,2,3} as no block, a block 1, a block 2, or descending blocks 2,1 respectively. These are all Hadamard orders; there are j in {0,1,2} residual blocks. Use (K).

If s=2, prefix defect δ_s=1−h_2/h_1≤1. Each extra normalized increment is at most 1/M, so final δ≤(m/M)(1+j). Since M≥20 and r≤3, this is <2+j for all j≤2: the excess factor ≤3/20 times (1+j)≤.45<1. For r=0 the same bound is immediate.

If s=3, after the three large blocks, formula (K) for the final m gives
 δ=2−m h_2/(h_1(h_1+h_2)) + m Σ_{ℓ=3}^{k−1} 1/M_ℓ.
The last sum has exactly j terms (empty if j=0). For j=1, their excess above j is r/M≤2/M; for j=2, their excess is 3/M+1/(M+2)≤4/M. Meanwhile m h_2/[h_1(h_1+h_2)] ≥ h_2/M ≥8/M because m≥M≥h_1,h_1+h_2. Hence δ<2+j. This proves all residue bounds for M≥20.

For 4≤M≤16, the order M is Hadamard (4,8,12,16), so use one large block then the same residual blocks. Their number j is ≤2. If j=0 defect 0. If j=1 defect 1−r/M<1. If j=2, (K) on M,2,1 gives δ=2−m/M+m/(M+2)<2. These are stronger than the claimed bounds. For M=0 and m≥2, m=2 is Hadamard and m=3 splits as 2+1 with δ=1/2, agreeing with known exact centroid distance 5/2. Thus every dimension is included. No unproved Hadamard-order assertion is used.

## 5. Passing to the precise distances

For the cube our construction supplies centered S⊂Q_n⊂λ S. This is directly an admissible centroid BM certificate between any n-simplex T and the affine cube class: choose the invertible affine map taking S to T, apply it to the cube, and take the corresponding homothety centered at their common centroid. Conversely if starting from the symmetric body side, inverse scaling gives λ^-1 Q_n⊂S⊂Q_n (or Q_n⊂λ S⊂λ Q_n), same ratio. Thus both centered and centroid distances are at most λ.

Taking polars at the common origin yields λ^-1 S°⊂Q_n°⊂S°, or with rescaling the equivalent centered certificate; S° is again a simplex and Q_n° the standard cross-polytope. All these bodies retain centroid zero? The polar of arbitrary centered S need not centroid zero in general, but for a simplex it does: if its vertices are x_i with sum zero and its facet gradients are g_i, then S={x: g_i·x≥−1/m}; S° has vertices −m g_i and Σ_i g_i=0 from barycentric sum. Hence S° centroid zero. Q_n° is centrally symmetric. This verifies centroid, not merely centered, duality directly, consistent with source Corollary 4.

The ordinary distance n is a lower bound by source Theorem 17; alternatively Minkowski asymmetry of the simplex gives it directly. With an arbitrary common-centered symmetric body certificate S⊂M⊂λ S, symmetry implies −S/λ⊂S. A centered simplex has asymmetry n at its centroid, and the minimal asymmetry over centers is n. For completeness, for any inner center c of simplex and barycentric weights α_i(c)>0, if −(S−c)/λ⊂S−c, apply its i-th barycentric coordinate at c−(x_i−c)/λ: it is α_i(c)−(1−α_i(c))/λ≥0. Thus λ≥1/α_i(c)−1 for all i, and some α_i(c)≤1/m, so λ≥m−1. This also handles the unrestricted witness after positioning symmetry center at c. No claim that equalities of the restricted distances force Hadamard orders.

The elementary join together with Paley and Helfgott answers precisely the requested estimates of Problem 38, with the absolute additive gap less than four. The arithmetic grouping is also compatible with all existing Hadamard order advances; no use of proposed recent unreviewed gap theorems is necessary.
[Three-page standalone manuscript](Simplex-distance.pdf) · [LaTeX source](Simplex-distance.tex).

[Actual all-dimensional centroid simplex and polar certificate Lean formalization](Lean/README.md): 65 declarations, exact finite geometric construction and residue inequalities, with Paley Hadamard and Helfgott inputs stated as premises and justified by published theorems. No claim those arithmetic theorems are formalized here.

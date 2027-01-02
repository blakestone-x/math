# All three Hadamard-product spectral-norm comparisons fail already at strictly positive positive-semidefinite rank two

Blake Stone — January 2, 2027.

## Abstract

Zhang and Li's 2026 resolution of the Frobenius-norm Hadamard-product variational conjecture leaves an explicit question in §5 and the conclusion: do the three dimension-uniform comparisons remain valid under the sole restriction that the weight matrix G has rank two? We answer negatively for the spectral norm, simultaneously for all three comparisons, and even when G is real symmetric positive semidefinite of rank exactly two with strictly positive rational entries. Our construction combines an explicit rank-two Cauchy-like reciprocal with the discrete Hilbert transform, then dilates a norm-one compression to a real orthogonal matrix in dimension one less than twice its order. We then prove matching upper bounds for all entrywise nonnegative matrices of rank at most two: the three optimal comparison constants have exact dimension orders log n, log n, and (log n)², respectively, for all large n, even on the strictly positive PSD rank-two subclass. The upper proof converts Hall's obstruction at the permutation bottleneck into a reciprocal Schur multiplier estimate by a dyadic decomposition of weighted Ferrers masks. The corresponding rank-one operator-norm result is known, so the rank-one/rank-two boundary is exact. We do not claim the Frobenius-norm case fails, or that all individual Schatten norms other than Frobenius fail under this rank restriction.

## 1. The precise question

For a complex n×n matrix G, let `P(G)=min_{P permutation} ||P∘G||_op`, where ∘ denotes the entrywise product. Define

```
U(G)=min_{W unitary} ||W∘G||_op,
V(G)=inf_{W nonsingular} ||W^{-1}||_op ||W∘G||_op,
Z(G)=inf_{W nonsingular} ||W∘G||_op ||W^{-1}∘G^T||_op.
```

We use infima for the nonsingular optimizations, so no attainment issue can affect the comparison. If an author writes minima, any inequality asserted for all nonsingular witnesses would imply the same bound used here. The inequalities `P(G)≤c_0 U(G)`, `P(G)≤c_1 V(G)`, `P(G)^2≤c_2 Z(G)`, with constants independent of n and G, are exactly the spectral-norm forms of equations (1.3), (1.1), (1.2), respectively, of the actual Zhang–Li paper [ZL]. Their §5 expressly asks whether these comparisons hold for all G of rank two, without the additional structure of traditional additive/relative eigenvalue perturbation problems. Their conclusion repeats the rank-at-most-two question. The general unrestricted-weight problem is already resolved in terms of uniform equivalence to the Frobenius norm; we do not claim new priority for that general result.

**Theorem 1 (sharp rank obstruction).** For every m≥2 and n=2m−1 there is a real symmetric positive-semidefinite n×n rational matrix G_m of rank exactly two, all of whose entries are strictly positive, and a real orthogonal W_m such that, writing

`L_m=(3/5)(H_{m-1}−(m−1)/m)`, with `H_j=Σ_{d=1}^j 1/d`,

```
P(G_m)=1+4^{1−m}≥1,
||W_m∘G_m||_op ≤ π/L_m+2^{−3m},
||W_m^{-1}||_op=1,
||W_m^{-1}∘G_m^T||_op=||W_m∘G_m||_op.
```

In particular `P(G_m)/U(G_m)` and `P(G_m)/V(G_m)` grow at least as a positive constant times log n, and `P(G_m)^2/Z(G_m)` at least as a positive constant times (log n)² (a zero denominator is understood as an infinite ratio). More precisely, these are lower bounds on every dimension-dependent constant for the corresponding inequalities over the rank-two class. All three dimension-independent comparisons are therefore false, already with W restricted to real orthogonal matrices in the left-hand minimizations.

The G_m may instead be required to have integer entries, since multiplying G by one positive scalar preserves its rank, positivity and all three comparison ratios. The witnessing W may also be required to have rational entries while weakening the displayed upper bound by an arbitrarily small positive amount. These variants are proved below. No upper bound is claimed for unrestricted signed or complex rank-two weights. For nonnegative weights we prove a matching sharp order as follows.

**Theorem 2 (optimal comparison growth for all nonnegative rank two).** Let n≥1, and G be any entrywise nonnegative real n×n matrix of rank at most two. With `J_n=1+ceil(log_2 n)`, its spectral-norm variational quantities satisfy

```
P(G) ≤ 4 J_n U(G),
P(G) ≤ 4 J_n V(G),
P(G)^2 ≤ 16 J_n^2 Z(G).
```

These bounds hold for arbitrary complex unitary or nonsingular witnesses in the minimizations, not just real witnesses. Together with the construction (extended to even orders in §7), the optimal uniform-in-G constants in each dimension have respectively order Θ(log n), Θ(log n), Θ((log n)^2) as n→∞. The lower bounds already hold in the strictly positive real PSD rank-exactly-two subclass; the upper bounds hold on this and the entire nonnegative rank-at-most-two class.

## 2. Bounded discrete Hilbert transform

For i,j=1,...,m put

```
K_ij = 1/(i−j)  if i≠j,
K_ii = 0.
```

Then ||K||_op≤π uniformly in m. We recall the elementary Fourier proof to make the exact constant independent of approximation or numerical spectral evaluation. On 0<θ<2π consider the bounded periodic multiplier f(θ)=−i(π−θ), with arbitrary endpoint values at the seams. Its normalized Fourier integrals satisfy

```
(1/(2π)) ∫_0^{2π} f(θ)e^{i d θ} dθ = 1/d  (d≠0),
(1/(2π)) ∫_0^{2π} f(θ)dθ =0.
```

Indeed integration by parts for the integer d≠0 gives ∫θ e^{idθ}dθ=2π/(id), and the constant part integrates to zero. Thus K is a finite Toeplitz compression of multiplication by f on the Fourier orthonormal basis (using a consistent sign convention for the basis exponents). Multiplication by f has operator norm at most π, so its finite compression has norm at most π. Equivalently write the bilinear form as the Fourier integral and apply Cauchy–Schwarz and Parseval to the two finite trigonometric polynomials. This is the classical discrete Hilbert matrix bound, not a new claim about the Hilbert transform.

## 3. A rank-two reciprocal with logarithmic amplification

Define two m×m rational matrices

```
g_ij = 1+4^{j−i},
B^0_ij = K_ij/g_ij.
```

The matrix g has rank exactly two for m≥2: it is the sum of the all-one rank-one matrix and the outer product of the nonconstant vectors (4^{-i}) and (4^j); these vector pairs are linearly independent. Set v=(1,...,1)^T/√m. Pairing the opposite off-diagonal entries at each difference d=1,...,m−1 gives the exact real scalar

```
v^T B^0 v
 = Σ_{d=1}^{m−1} (1−d/m)/d [1/(1+4^{-d}) − 1/(1+4^d)]
 = Σ_{d=1}^{m−1} (1−d/m)/d · (4^d−1)/(4^d+1)
 ≥ (3/5) Σ_{d=1}^{m−1} (1−d/m)/d
 = L_m >0.
```

The inequality holds because the fraction (4^d−1)/(4^d+1) is increasing for d≥1 with value 3/5 at d=1. No symmetry of B^0 is required for the inequality |v^T B^0 v|≤||B^0||_op. Therefore, with t_m=||B^0||_op, we obtain

`t_m ≥ L_m >0`, and `g∘(B^0/t_m)=K/t_m`.

The reciprocal weight 1/g behaves like a lower-triangular cutoff, and the displayed formula is exactly the logarithmic amplification ordinarily associated with triangular Schur truncation. Here the inverse weights come from a single rank-two matrix, and the next steps turn this elementary multiplier effect into counterexamples to the variational comparisons.

## 4. Orthogonal dilation of the smallest necessary size

We need a real orthogonal matrix of order 2m−1 whose upper-left m×m block is a prescribed norm-one real contraction B. This is elementary, but using the usual order-2m dilation without compression would not prove the result: it would lose the strict Hall pigeonhole obstruction.

Let B=U diag(s_1,...,s_m)V^T be a real singular value decomposition, with s_1=1 and all other s_j∈[0,1]. On one coordinate of the m-dimensional first space put the scalar entry 1. For each j=2,...,m, pair the j-th coordinate of the first space with one of m−1 new coordinates and use the 2×2 orthogonal block

```
[ s_j          √(1−s_j²) ]
[ √(1−s_j²)     −s_j     ].
```

Each block squares to identity. Their direct sum with the scalar 1, reordered so all first-space coordinates precede the new coordinates, is a real orthogonal matrix T of order 2m−1 with first diagonal block diag(s_1,...,s_m). Multiplying on the left by diag(U,I_{m−1}) and on the right by diag(V^T,I_{m−1}) gives the desired real orthogonal completion.

Apply this argument to B=B^0/t_m. Let W_0 be the resulting orthogonal completion. By construction its upper-left block B has `B∘g=K/t_m`.

## 5. Symmetric positive-semidefinite weights and the permutation obstruction

Let R be the m×m reversal permutation matrix, so R_{ij}=1 if i+j=m+1. Reverse the first m rows of the completed orthogonal matrix, leaving its other rows fixed. Denote the resulting real orthogonal matrix by

`W=diag(R,I_{m−1})W_0`.

The top-left block is RB, and the row-reversed weight matrix Rg has entries

```
(Rg)_ij = 1+4^{i+j−m−1}=1+x_i x_j,
x_i=2^{2i−m−1}.
```

The x_i are positive rationals, strictly increasing. This is a positive-semidefinite rank-two Gram matrix of the vectors (1,x_i). Initially define G^0 to be its block diagonal extension by an (m−1)×(m−1) zero block with zero cross-block entries. Its nonzero principal block is precisely Rg. Hence

```
W∘G^0 = diag(RK/t_m,0),
||W∘G^0||_op = ||K||_op/t_m ≤ π/L_m.
```

Here row permutation commutes with entrywise multiplication when applied to both matrices: (RB)∘(Rg)=R(B∘g). No conjugation of G or matrix-multiplication invariance of entrywise products is presumed.

For any permutation matrix P of order n=2m−1, at least one of the first m rows must use one of the first m columns because only m−1 other columns exist. Thus P∘G^0 has an entry at least 1. The operator norm is at least the absolute value of every entry (test the corresponding coordinate). In fact a permutation can arrange that the sole selected entry of the principal block is (1,1), using the m−1 outside columns for all other inside rows and the remaining m−1 inside columns for all outside rows. Since every weighted permutation matrix has singular values equal to the absolute values of its n selected entries (multiply by a permutation transpose), its norm is their maximum. As x_i are increasing positive, the smallest entry in the principal block is 1+x_1²=1+4^{1−m}. Thus already (P(G^0)=1+4^{1−m}).

To ensure strict positivity of the full weight matrix, rather than only of the obstructing block, put ε=2^{-4m}/n and take G_m to be the Gram matrix of the following n rational two-dimensional real vectors:

```
u_i=(1,x_i)         (1≤i≤m),
u_i=(ε,ε)           (m<i≤n).
```

The first m vectors span R², so G_m is positive semidefinite of rank exactly two. Every entry is strictly positive. Its principal block is unchanged. Off that block a cross entry is ε(1+x_j)≤ε(1+2^{m−1})≤2^{-3m}/n, while an outside-outside entry is 2ε²≤2^{-3m}/n. Therefore every off-block entry is at most 2^{-3m}/n, in particular smaller than 1. The same permutation as above still achieves maximum selected weight 1+4^{1−m}, and the pigeonhole lower bound is unchanged. So the displayed exact value of P(G_m) holds.

Write E=G_m−G^0, having zero first principal block and small off-block entries. Since each entry of the orthogonal W has absolute value ≤1,

```
||W∘E||_op ≤ ||W∘E||_F
            ≤ n max_{i,j}|E_ij|
            ≤ 2^{-3m}.
```

The triangle inequality gives the precise upper bound in Theorem 1 with W_m=W. Since W is orthogonal, its inverse is W^T. The general entrywise identity `W^{-1}∘G_m^T=(W∘G_m)^T` then yields equality of the two spectral norms (indeed of all unitarily invariant norms). This proves every inequality asserted in Theorem 1.

## 6. Consequences and exact character of the witnesses

The harmonic sum satisfies H_{m−1}=log m+O(1), so L_m=(3/5)log m+O(1). Put b_m=π/L_m+2^{-3m}; then b_m→0 and b_m=O(1/log m). Our single real orthogonal witness gives

`U(G_m)≤b_m, V(G_m)≤b_m, Z(G_m)≤b_m²`.

All three permutation minima appearing in the question are respectively P(G_m), P(G_m), P(G_m)^2, each at least one. Consequently any comparison constants valid in this dimension and rank class must be at least (1/b_m,,1/b_m,,1/b_m^2), respectively. Their divergence proves the simultaneous negative answer for the spectral norm under the sole rank-two restriction, even with the much stronger strict positivity and Gram conditions.

More generally this also refutes all three comparisons for any one family of normalized unitarily invariant norms whose fundamental function f(m)=||I_m|| is o(log m). Indeed a matrix X of order n obeys ||X||≤||X||_op f(n) by the monotonicity of its symmetric gauge function. Every weighted permutation here has at least one singular value ≥1 and therefore normalized unitarily invariant norm ≥1. The very same witness gives a quantity tending to zero for both linear comparisons and its square for the product comparison, whenever f(2m−1)=o(log m). In particular fixed Ky Fan norms are included. This is only a sufficient class of counterexamples, not a classification of all unitarily invariant norms restricted to rank two.

The G_m has rational entries because all its Gram coordinates are rational. Multiplication by a common positive integer clears its finitely many denominators; the three ratios are homogeneous of degree zero under that scaling, including the product ratio where numerator and denominator each scale by the square of the scalar. Thus the construction supplies strictly positive integer Gram matrices in the sense of integer matrix entries, not a claim that their two-coordinate Gram factors after scaling have integer values (although choosing the scaling to be a square also makes the factors integral).

For readers preferring rational witnesses, real rational orthogonal matrices are dense in the real orthogonal group. To see this directly, any real orthogonal matrix is a finite product of Householder reflections, by the usual successive coordinate elimination: send its first column to the first standard basis vector by one reflection if necessary, restrict to the orthogonal complement, and repeat. A reflection with nonzero direction z has matrix I−2zz^T/(z^Tz), so approximating each nonzero direction by rational directions supplies rational orthogonal approximants. For any fixed m the map W↦||W∘G_m||_op is continuous. Therefore W may be replaced by a rational orthogonal witness with upper bound b_m+δ for any δ>0. Taking δ=2^{-3m} gives the same asymptotic counterexamples with exact rational matrices throughout. There is no complexity or uniform bit-length assertion for that optional approximation.

## 7. Exact logarithmic order in every dimension

For odd n the preceding construction supplies the required lower bound. For even n≥6, put h=n/2+1 and split h into two integers m_1,m_2 differing by at most one, both at least two. For each block use its normalized contraction B^0/t from §3. Their direct sum is an h×h real contraction with at least two singular values equal to one. Apply exactly the SVD construction of §4, reserving two scalar unit entries and pairing every other singular value with a new coordinate, to obtain an orthogonal matrix of order h+(h−2)=n. The first h×h block is block diagonal with the two prescribed contractions. Reverse the rows inside each of these two first-space blocks. On the high h vertices use the Gram vectors (1,x_i) from §5, resetting the local exponent formula x_i=2^{2i−m_j−1} within each block j. All entries of the h×h principal Gram matrix are at least one, including the cross-block entries; the latter do not enter W∘G^0 because W's first block is block diagonal across the two high groups.

There are only h−2 outside columns, so every permutation must select at least one high entry (indeed at least two). The norm of the high weighted W-block is the maximum of the two norms ||K_j||_op/t_{m_j}, at most π/min_j L_{m_j}. Give every outside vertex the small positive Gram vector (ε,ε), now with ε=2^{-4h}/n. The same Frobenius estimate for the off-block error gives at most 2^{-3h}, since x_i≤2^{h−1}. The resulting weight is again positive-semidefinite, rational, strictly positive and rank two. Because m_j is comparable to n, min_j L_{m_j} is comparable to log n. Thus lower bounds of the required orders hold for every sufficiently large even n as well. There is no need for an exact formula for its even-order permutation optimum.

## 8. Matching upper bounds via a weighted Ferrers reciprocal multiplier

We prove Theorem 2 entirely within finite-dimensional linear algebra. For a rectangular matrix H define its operator-norm Schur multiplier norm by

`||H||_{Sch}=sup_{X≠0} ||H∘X||_op/||X||_op`,

where X has the same rectangular size and may be complex. Row or column permutations preserve this norm, by simultaneous permutation of both factors. Transposition also preserves it, since the operator norm of a complex matrix equals that of its transpose.

### 8.1. A weighted Ferrers mask lemma

Let H on any rectangular size r×s (r,s≤n) have entries

`H_ij = a_i b_j 1_{j≤k_i}`,

with a_i,b_j≥0 and integers 0≤k_i≤s. Suppose every entry of H is at most M. Then

`||H||_{Sch} ≤ M J_n.`                                              (18)

Indeed pad the column count to the next power of two, N=2^{ceil(log_2 s)}, only for describing intervals (the added columns of any mask and input X are implicitly zero). Decompose each prefix [1,k_i] into disjoint aligned dyadic intervals, with at most one interval of each length 2^ell. This is the usual greedy binary decomposition of k_i and is exact also for an empty or full prefix. For any fixed length, all dyadic intervals of that length have disjoint column sets. Group rows according to which interval they chose at that length, omitting rows that chose none. Each row belongs to at most one such group; the row groups are disjoint.

The part of H of that fixed length is a disjoint collection of full rectangular blocks, with mutually disjoint row and column supports. On each block R×C it is the rank-one weight a_i b_j. For every input X, the corresponding output block is diag(a_R) X[R,C] diag(b_C), so its norm is at most

`(max_{i∈R} a_i)(max_{j∈C} b_j)||X[R,C]||_op ≤ M ||X||_op.`

The equality of the product of maxima with the maximal rectangle entry holds because the whole Cartesian rectangle is present and the weights are nonnegative. After permuting row groups and column intervals, the aggregate output at this length is a direct sum of these rectangular blocks, padded by zero subspaces; its operator norm is their maximum, at most M||X||_op. Summing over the at most J_n distinct lengths by the triangle inequality proves (18).

A suffix version is obtained by reversing the column order. In particular the same conclusion applies to weights a_i b_j multiplied by a mask 1_{x_i y_j≤u} or 1_{x_i y_j<u}, with x_i,y_j positive: sort the y_j in increasing order, where each row becomes a prefix, regardless of ties. The greater-than analogues use suffixes and are equally valid. This weighted lemma is a finite dyadic form of the classical triangular truncation estimate, not an assertion that unweighted triangular Schur truncation itself is new.

### 8.2. Reciprocal of every positive rank-two nonnegative matrix

Let G be rectangular, entrywise nonnegative, of rank at most two, and assume all its entries are at least one. Then there are nonnegative vectors p,r on the rows and q,s on the columns such that

`G_ij=p_i q_j+r_i s_j.`                                             (19)

For completeness, the column span of a nonnegative rank-two matrix intersects the closed nonnegative orthant in a pointed convex polyhedral cone of dimension two. It contains the columns of G, which span that plane, so is full-dimensional in that plane. A closed pointed full-dimensional cone in a two-dimensional real plane has exactly two boundary rays and is generated by them: intersect it with any affine line strictly positive on the nonzero cone, for instance the line defined by coordinate sum equal to one, to obtain a nondegenerate closed bounded interval with two endpoints. Choose the two endpoint vectors as generators; every column of G is a nonnegative combination. This proves (19). Rank one is simpler: all nonzero nonnegative columns are nonnegative multiples of one nonnegative column, and the second term can be zero. The rank-zero case cannot occur when all entries are at least one.

First suppose all factors in (19) are strictly positive. Put

`C_ij=1/(p_i q_j), x_i=r_i/p_i, y_j=s_j/q_j, t_ij=x_i y_j.`

The reciprocal matrix H has entries H_ij=1/G_ij=C_ij/(1+t_ij). Since G≥1 entrywise, C_ij≤1+t_ij. Split the reciprocal matrix into the two disjoint masks t≤1 and t>1. On the low part the exact layer identity is

```
H^lo = (1/2) C∘1_{t≤1}
        + ∫_0^1 C∘1_{t≤u} du/(1+u)^2.
```

For an individual entry with t≤1, integrating from t to one gives 1/(1+t)−1/2; for t>1 both terms vanish. Each matrix inside the integral is a weighted rank-one Ferrers mask, with entries bounded by 1+u, because its support has t≤u and C≤1+t. The boundary term at u=1 has entries bounded by two. Apply (18) and the triangle inequality for the finite-dimensional matrix integral:

```
||H^lo||_{Sch}
 ≤ J_n [ (1/2)·2 + ∫_0^1 (1+u)/(1+u)^2 du ]
 = (1+log 2) J_n.
```

This integral inequality is valid for the Schur norm because for every fixed rectangular X the multiplication H∘X commutes with entrywise integration, and the bound for each integrand is uniform; equivalently use finite-dimensional norm convexity.

For the high part interchange the two product terms in (19). Put C'=1/(r_i s_j)=C/t and t'=1/t. On t>1 we have t'<1 and C'≤1+t'. Now use the identical integral with boundary term (1/2) C'∘1_{t'<1} and integrands C'∘1_{t'≤u} for 0≤u<1. At the single endpoint u=1 the integral convention is immaterial. The strict boundary term excludes t'=1 to avoid double counting the original low part. The same weighted Ferrers argument gives ||H^hi||_{Sch}≤(1+log 2)J_n. Therefore

`|| (1/G_ij) ||_{Sch} ≤2(1+log 2)J_n <4J_n.`                    (20)

For possibly zero factors in (19), replace each factor coordinate by that coordinate plus ε>0, keeping its nonnegative product decomposition. The resulting G^(ε) has positive factors and entries ≥G≥1, so the same estimate is uniform in ε. As ε↓0, its reciprocal entries converge to the original reciprocal. For every fixed X the products converge in norm and (20) passes to the limit. Thus (20) holds without a positivity restriction on the factors. We use only nonnegative rank-at-most-two, not positive semidefiniteness or symmetry.

### 8.3. Hall obstruction and the three norms

Take any n×n G in Theorem 2 and let a=P(G). If a=0, each desired inequality is immediate from nonnegativity. Suppose a>0. A weighted permutation matrix has operator norm equal to its maximum selected entry in this nonnegative setting. The bipartite graph with edges (i,j) for which G_ij<a therefore has no perfect matching: such a matching would have maximum entry strictly smaller than a, contradicting the defining minimum over finitely many permutations. By Hall's marriage theorem there is a row subset S whose neighbor set N(S) has size less than |S|. Put T equal to the complement of N(S) in the column index set. Then

`|S|+|T|>n, and G[S,T] has every entry at least a.`                (21)

Both sets are nonempty. The scaled rectangular matrix G[S,T]/a has rank at most two, nonnegative entries at least one. Put H_ij=a/G_ij on this block. Formula (20) gives ||H||_{Sch}≤4J_n.

Fix any complex nonsingular W of order n. Let E_T be the coordinate subspace supported in T and E_S that supported in S. Their dimensions are |T| and |S|, and W E_T has dimension |T| by invertibility. Inequality (21) implies dim(W E_T ∩ E_S)>0. Choose a nonzero x∈E_T with y=Wx∈E_S. The compressed operators thus satisfy y_S=W[S,T]x_T and x_T=W^{-1}[T,S]y_S, with x,y nonzero. Taking norms yields

`||W[S,T]||_op · ||W^{-1}[T,S]||_op ≥1.`                        (22)

This uses an actual vector and is valid for arbitrary nonsingular W without a norm or sign constraint.

By definition of the reciprocal Schur mask, W[S,T]=(1/a) H∘(W∘G)[S,T]. Compression does not increase operator norm, so

`||W[S,T]||_op ≤ (4J_n/a)||W∘G||_op.`                           (23)

Likewise the inverse submatrix W^{-1}[T,S]=(1/a) H^T∘(W^{-1}∘G^T)[T,S]. The transpose Schur norm is unchanged, hence

`||W^{-1}[T,S]||_op ≤ (4J_n/a)||W^{-1}∘G^T||_op.`             (24)

Apply (23) and the immediate bound ||W^{-1}[T,S]||_op≤||W^{-1}||_op to (22). This gives a≤4J_n ||W∘G||_op ||W^{-1}||_op for every nonsingular W, and minimizing yields the bound for V. If W is unitary then ||W^{-1}||_op=1, giving the bound for U. Finally insert both (23) and (24) into (22) to obtain a²≤16J_n² ||W∘G||_op||W^{-1}∘G^T||_op, and take the infimum for Z. These three deductions establish Theorem 2, completing the matching dimension-order bounds by §§6–7.

The upper proof has a stronger intermediate constant 2(1+log 2)J_n in place of 4J_n in both linear inequalities and its square in the product inequality. This slightly sharper constant is valid by (20), but no optimal leading constant is asserted.

## 9. Scope and prior

[ZL] Lei-Hong Zhang and Ren-Cang Li, *On a Conjecture Related to Eigenvalue Perturbations*, arXiv:2609.25552v1, 22 September 2026, actual HTML body https://arxiv.org/html/2609.25552v1 . Section 1 defines Problems 1–3 and equations (1.1)–(1.3). Section 5, especially the paragraphs near lines 289–297 of the actual HTML, distinguishes the already known structured rank-two matrices of additive/relative perturbation theory and asks the exact question for rank(G)=2 without those restrictions. The conclusion asks again what happens at rank(G)≤2. We expressly credit their Theorem 1.1, which gives exact equality for the Frobenius norm for arbitrary G, and their unrestricted-weight comparison characterization combined with Romeo–Tilli. The present result concerns only the narrower remaining rank-two question in spectral norm (and the small class of norms in §6), not a new disproof of the already understood unrestricted-weight comparison.

[L] R.-C. Li, *Spectral variations and Hadamard products: some problems*, Linear Algebra Appl. 278 (1998), 317–326, original three variational problems as cited and defined in [ZL, §1].

[RT] M. Romeo and P. Tilli, *On some variational problems in the theory of unitarily invariant norms and Hadamard products*, Linear Algebra Appl. 326 (2001), 161–172, necessary norm-equivalence result and rank-one special cases as explicitly imported by [ZL, §2 and §5]. In particular they already establish the rank-one unitary versions and the rank-one nonsingular Problem 2 with optimal constant one. We do not claim those results as new.

[O] TruReturing/Omega, *Zhang–Li rank-one Hadamard product variational problem*, actual https://www.trureturing.org/research/zhang-li-2026-rank-one-hadamard-product-variational/ and formal blueprint https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Schatten/ZhangLiRankOneProblemThree.html . The latter states the exact rank-at-most-one, all-unitarily-invariant-norm nonsingular Problem 3 with constant one and supplies a Lean formalization. We credit this exact independent rank-one result explicitly rather than claiming a new rank-one solution.

Classical mathematical mechanisms used here are Fourier boundedness of the discrete Hilbert transform, logarithmic triangular Schur truncation, and finite orthogonal dilation of contractions by singular value decomposition. Our new application is realization of this logarithmic effect by the reciprocal of a **positive-semidefinite rank-two Gram matrix**, with exactly enough dilation room (2m−1 dimensions) to force every permutation to hit the large block. These features make the stronger rank-restricted counterexample possible.

No conclusion about classical structured perturbation matrices beyond the unrestricted rank-two class, fixed Schatten p with 1≤p<∞ other than the fixed Ky Fan example (which is not a Schatten p norm), or an optimal leading numerical constant is asserted. The sharp log-order upper result is explicitly confined to the nonnegative rank-at-most-two class, not arbitrary signed or complex G.

Own exact fresh full path scan via the complete recursive git tree at e959c5eba2f4885c2d358b7b4e8542a799e583b1: regex Romeo.?Tilli|Zhang.?Li.*(Eigenvalue|Perturbation)|Hadamard.*(Eigenvalue|Perturbation)|Li.?Tilli.*(RankOne|Hadamard) produced zero paths. Actual [ZL] §5 checked and external exact rank-one prior [O] expressly credited. Live full-record current gate at 06:07 UTC: WRS 14,045 and AIRR 5,353, no matching titles/abstracts under Zhang–Li, Romeo–Tilli, Hadamard eigenvalue perturbation and exact 2609.25552 aliases. Targeted current primary search gives the actual Zhang–Li remaining question and the exact Omega rank-one result, not a rank-two counterexample. **Independent cold receipts.** Comb and prior both independently reconstructed the complete negative 16,937-byte baseline (Fourier Hilbert bound, reciprocal pairing, norm-one orthogonal completion, row-reversed Gram, strict positivity, exact permutation and inverse norms). Both independently reconstructed the integrated 29,652-byte mathematical version, in particular the even-order two-unit-singular-value dilation and cross-block zero pattern, weighted dyadic Ferrers multiplier, nonnegative rank-two cone representation, reciprocal layer split and zero-factor limit, Hall rectangle and actual nonsingular inverse compression vector, and exact matching comparison orders. Both returned HARD, no gap. Prior's subsequent targeted current query of the sharp nonnegative rank-two reciprocal Schur upper found the classical triangular O(log n) bound and unrelated Hadamard-power positivity, but no exact sharp variational comparison result. No external peer review claimed.


Director independently reconstructed the complete theorem and exact class promises on January 2, 2027; canonical full-tree gate at bc91010f808102e8eadc9362443273d80d451c93 checked before release.

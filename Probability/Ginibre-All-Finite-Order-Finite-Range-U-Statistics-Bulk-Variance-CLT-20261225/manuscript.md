# Strict bulk variance for every nontrivial finite-order local U-statistic of the Ginibre process: complete cancellation classification and Gaussian limit

Reviewed mathematical manuscript, 25 December 2026. Two independent internal mathematical audits passed on exact original SHA-256 7e6493777d2d68b31b5a2d22dace35dcbc85a83811a72dfbe70883730f957827; only audit/provenance status updated in this release, mathematical proof unchanged. This generalizes the two-body Ginibre nondegeneracy theorem (exact preceding candidate SHA-256 4212915a3123c0ac81399efcf697c11fc511b87cbe506e7977388b5e2f8fc6d3) to every finite order and mixed orders. The initial companion (unit-radius explicit edge-count/length lower bound, SHA-256 c7b528e7fc5a29ffc5d7a27c894e2c5f8a9be6bbcadb4d07bd28f83e28d5bebc) disproves the illustrative surface-order assertion in Krishnapur–Yogeshwaran [1, §3.2 p.22, Eq. (3.10)] for those exact Ginibre local pair measures. The present result is a broader structural theorem, not an additional claim of priority for that same source correction: all nontrivial bounded measurable symmetric translation-invariant finite-range local U-statistics of every order at least two, and all finite sums of such scores, have strictly positive variance per unit area on standard Ginibre. The only cancellation to smaller order among finite sums is triviality of all higher-order kernels, leaving a constant times the original point-count statistic. As a consequence, the existing Błaszczyszyn–Yogeshwaran–Yukich [2] local-score CLT applies unconditionally to every nontrivial such statistic, including all finite-radius clique counts of order at least two.

The main mechanism is the top-order excitation contribution of a finite projection determinantal process, a finite Slater determinant identity established explicitly below; then a Vandermonde polynomial weighted Fock derivative obstruction, and a magnetic-translation Bessel bound. The finite Slater representation, its finite-order matrix element rule, local variance existence/conditional CLT theory, and Fourier uniqueness are established prior. We claim only the specific complete nondegeneracy classification on Ginibre, not first discovery of those tools. The proof does not apply automatically to arbitrary non-U-statistic stabilizing scores, non-Ginibre processes, unbounded or infinite-range kernels, or infinite sums of orders. No external mathematical acceptance or finalized priority is asserted; fresh independent audits required.

## 1. Model and statements

Let P be the stationary standard planar Ginibre point process of intensity 1/π relative to two-dimensional Lebesgue measure, with factorial correlation functions

    ρ_m(z_1,…,z_m)=π^(−m)det(k(z_a,z_b))_(a,b=1)^m,
    k(z,w)=exp(−(|z|²+|w|²)/2+overline(z)w).

The conjugate convention for k has identical real determinants. For an integer j≥1, call H_j:C^j→R a finite-range kernel if it is bounded, Borel, symmetric in its j arguments, translation-invariant under joint translation and there is R_j<∞ such that

    H_j(z_1,…,z_j)=0 if max_(2≤i≤j)|z_i−z_1|>R_j.

For j=1, H_1 is a constant. For j≥2 define its relative kernel
G_j(u_2,…,u_j)=H_j(0,u_2,…,u_j), which is bounded and compactly supported in C^(j−1) (zero outside a compact product of disks). The meaningful nontriviality condition for H_j, j≥2, is that G_j is not zero Lebesgue-a.e. This is necessary, because null modifications have no effect on factorial statistics.

For bounded Borel observation window V, define ordered-tuple statistics

    Y_j(V)=Σ_(x_1∈P∩V, x_2,…,x_j∈P; all distinct) H_j(x_1,…,x_j),
    Z_j(V)=Σ_(x_1,…,x_j∈P∩V; all distinct) H_j(x_1,…,x_j).

Here Y anchors the first point in V with other points anywhere; Z requires all points inside. Thus Z divided by j! counts unordered j-tuples with weight H_j, and the corresponding Y normalization is consistent. For j=1 both are H_1 times the point count. Fix a finite set of orders 1≤j≤K, missing orders being zero. Put Y(V)=Σ_jY_j(V), Z(V)=Σ_j Z_j(V).

**Theorem A (complete bulk variance classification).** For every bounded Borel W with area |W|>0, as L→∞

    Var Y(LW)/|LW| → v(H_1,…,H_K), 
    Var Z(LW)/|LW| → v(H_1,…,H_K),

and the same limit holds for any mixture selecting either convention for each order. The finite coefficient is independent of W and is strictly positive iff at least one of the relative kernels G_j, j≥2, is not zero a.e. If all are zero a.e., only the first-order count remains and the coefficient is zero. The bilinear form of limiting cross-covariances is independent of observation convention, and its nullspace is exactly the subspace of first-order counts and higher-order a.e.-zero kernels.

**Theorem B (application of established local-score CLT).** Let W_L be the centered square of side L. For all finite collections of such finite-order score sums, the jointly centered vector divided by L converges to centered Gaussian law, allowing zero variances, with covariance obtained by polarizing v from Theorem A. One may independently use anchored or inside-window convention in each component. The limiting matrix is positive definite iff the vectors of relative kernels of orders ≥2 are linearly independent modulo a.e. equality. This applies in particular to all geometric j-clique counts at any fixed positive finite radius, for every j≥2, and to signed finite linear combinations of local U-statistics of different orders. The Gaussian convergence is the existing [2, Theorem 1.14] after our theorem supplies its separate nondegenerate variance hypothesis. We make no CLT claim for general observation shapes besides squares.

## 2. Existence and convention-independence of the bulk covariance

We first prove a uniform integrability estimate for two disjoint tuples. Use the normalized coherent vectors ψ_z in ℓ²(N₀), with nth coefficient e^(−|z|²/2) z^n/√(n!), so ⟨ψ_a,ψ_b⟩=k(a,b). For tuples (0,u_2,…,u_j)=u and (0,v_2,…,v_l)=v of distinct points, choose orthonormal bases a_1,…,a_j and b_1,…,b_l of their coherent spans. Distinct coherent vectors are linearly independent, since the first j coordinates give an invertible Vandermonde evaluation matrix times nonzero factors; similarly for l. Let A,B be their original normalized Gram matrices. By the coherent-state displacement map U_t defined in the preceding explicit companion, U_tψ_z=exp((t overline(z)−overline(t)z)/2)ψ_(z+t), which preserves inner products. Thus the second tuple shifted by t has orthonormal basis U_tb_1,…,U_tb_l. Define C_(ab)(t)=⟨a_a,U_tb_b⟩. The Gaussian calculation from the companion (also recalled below) gives

    ∫_C ||C(t)||_F² dt=jlπ.                                 (1)

Orthonormalizing within the two tuple blocks and using the determinant Schur complement,

    ρ_(j+l)(u,t+v) = π^(−j−l) det A det B det(I_l−C*C).

The normalized four-or-more-vector Gram matrix is positive semidefinite, so the eigenvalues λ_i of C*C lie in [0,1]. Consequently

    0 ≤ 1−det(I_l−C*C) = 1−∏_i(1−λ_i) ≤ Σ_i λ_i = ||C||_F².

(The inequality follows inductively from 1−(1−a)(1−b)=a+b−ab≤a+b for a,b∈[0,1].) Since det A,det B≤1 by Hadamard's inequality, we obtain the crucial integrability bound, uniform over all relative configurations,

    ∫_C |ρ_(j+l)(u,t+v)−ρ_j(u)ρ_l(v)| dt
       ≤ π^(−j−l) det A det B · jlπ
       ≤ jl π^(1−j−l).                                      (2)

The null cases of coincident points within a tuple can be omitted from integration. The argument permits overlap across the two tuples at exceptional t by positive semidefiniteness, so the bound is valid without separation assumptions.

For completeness, (1) is the same elementary displacement orthogonality as in the unit-pair companion. For coherent states,

    ⟨ψ_a,U_tψ_b⟩ = k(a,b) exp(−|t|²/2+overline(a)t−b overline(t)),

so complex Gaussian integration gives

    ∫_C ⟨ψ_a,U_tψ_b⟩ overline(⟨ψ_c,U_tψ_d⟩)dt
         = π k(a,c) k(d,b).

Indeed expanding the exponent in t reduces to ∫ e^(−|t|²+At+B overline(t))dt=πe^(AB), obtained by a convergent exponential-series expansion and polar coordinates, as proved in the companion. Extend by finite linear combinations to obtain ∫ |⟨a,U_tb⟩|²dt=π||a||²||b||² for arbitrary vectors in finite coherent-state spans, then sum all jl unit-basis pairs. This proves (1). It is the classical displacement matrix coefficient identity, explicitly verified here.

### Covariance expansion

Fix orders j,l and either convention for each statistic, possibly with different bounded finite-range kernels. Expand their product using ordered tuples of distinct points. Each pattern of label identifications between the two tuples is a partial bijection between subsets of their labels; there are finitely many patterns and factorial moment formulas express each as an integral over the distinct labels with density ρ_m. Bounded V and finite range ensure that all contributing labels lie in bounded deterministic sets and local moments are finite, since 0≤ρ_m≤π^(−m). Thus no issue arises from the finite expansion or subtraction of expectations.

For the pattern with no shared labels, the product of expectations subtracts the factorized density, since collision diagonals have zero Lebesgue measure for that integral. Write first tuple as x+u and second as x+t+v, with relative positions u and v in their bounded supports, each anchor u_1=v_1=0. Translation invariance of the kernels and correlation densities gives the covariance density difference in (2). The window constraints become finitely many conditions x+b_i∈V: for the anchored version, only its first-point position is constrained; for the inside version, every point is constrained. Integration over x therefore gives the intersection area |∩_i (V−b_i)|, bounded by |V|. The other variables u,v occur in bounded supports and t is integrable by (2); the product of the absolute kernel weights is bounded, so there is globally integrable domination after division by |V|.

For any pattern with s≥1 shared labels, choose a common vertex p as reference. Every remaining point from either tuple lies within a fixed distance of p: since each relative kernel is supported in radius R from its first point, a shared point is within R of either anchor and the rest within at most 2R. Thus all relative-position variables range over fixed bounded sets. Correlation density bounded by π^(−m), kernel weights bounded, and integration over p again produces an intersection of finitely many translates of V. After division by |V| the expression is dominated by an integrable function in the bounded relative variables. All coordinate changes merely subtract a chosen reference point and leave Lebesgue Jacobians one.

For V=LW with W bounded of positive area, at every fixed choice of the finitely many displacements b_i,

    |∩_i (V−b_i)|/|V| → 1.

Indeed, divide by L and compare each translate W−b_i/L with W using L¹ translation continuity of 1_W, bounding the intersection deficit by the sum of finitely many symmetric differences. Consequently every term in the normalized covariance expansion converges by dominated convergence. The resulting finite integral depends only on the kernels and overlap pattern, not on W or on the observation convention. This proves existence of all normalized cross-covariances and the common finite variance limit of Theorem A, including signed kernels and finite sums. No positivity has yet been used.

A useful immediate extension of the domination is this localized bound: for two finite-order ordered-tuple statistics whose weights may depend measurably on the absolute positions, suppose the weights are uniformly bounded, vanish unless the first label lies in a bounded B, and vanish outside fixed relative ranges. Then their covariance in absolute value is at most C|B|, with C depending only on their orders, weight bounds and relative ranges. Indeed for the disjoint pattern integrate the first anchor x∈B, discard any second anchor constraint and use (2). For the shared-label patterns use the same first anchor as reference; all remaining labels lie within a fixed distance (at most a sum of the two ranges) because the tuples share a point. Integrate the first anchor over B and bounded relative coordinates. This argument does not require their weights to be translation-invariant, since their absolute values are bounded by the same fixed support bounds and the factorial density itself is stationary. It also applies when a statistic is written as a bounded weight over at least one vertex in B by relabeling into an ordered sum anchored there, splitting according to the number or positions of vertices in B to avoid overcounting. Finite sums preserve an O(|B|) variance bound.

## 3. Top-order Slater excitation lower bound

Let Hspace=L²(C) be complex Hilbert space with orthonormal weighted holomorphic Fock functions

    φ_n(z)=(π n!)^(−1/2)e^(−|z|²/2)z^n, n≥0.

Let P_F be the orthogonal projection onto their closed span, Q=I−P_F, and let P^(k)=P_F^(⊗k) and Q^(k)=Q^(⊗k) restricted to the k-particle antisymmetric space Λ^k Hspace. All wedges below are normalized: for k orthonormal vectors their k-coordinate determinant is divided by √(k!).

For a real bounded symmetric multiplier w_j(z_1,…,z_j) of bounded support in C^j, denote its multiplication operator on Λ^jHspace by M_(w_j), and the associated unordered tuple statistic on a point process by T_(w_j)=Σ_{S⊂P, |S|=j} w_j(S). The symmetric multiplier for Y_j(V) is

    w_j^Y=(j−1)! (Σ_(a=1)^j 1_V(z_a)) H_j(z_1,…,z_j),

and for Z_j(V) is

    w_j^Z=j! (∏_(a=1)^j 1_V(z_a)) H_j(z_1,…,z_j).

Both are symmetric, real, bounded and have bounded support for bounded V and finite-range H_j. By counting the orderings and anchors of an unordered tuple, these reproduce the stated Y_j and Z_j exactly.

For any fixed finite k≥2 and any such multipliers of orders j≤k, we claim the key inequality

    Var [Σ_(j≤k) T_(w_j)(P)] ≥ ||Q^(k) M_(w_k) P^(k)||_HS².  (3)

It is enough to prove this by finite rank, so no infinite-particle wedge is involved. Let P_N project onto φ_0,…,φ_(N−1) and consider the N-point projection DPP with joint ordered particle density |Ψ_N|², Ψ_N=φ_0∧⋯∧φ_(N−1). The factorial moment densities are determinants of the finite kernel (as follows also from integration of the finite determinant expansion). They converge pointwise to Ginibre densities as N→∞ and are uniformly bounded by π^(−m), Hadamard's inequality, with zero density for m>N. For fixed bounded-support multipliers, moments of their summed statistic to order two therefore converge by dominated convergence in the finite factorial expansion (at most 2k labels, all in bounded sets). In particular the finite-rank variances converge to the Ginibre variance on the left of (3).

Fix an orthonormal basis {q_a} of QHspace, orthogonal to every occupied φ_i. For each k-element subset I of {0,…,N−1} and k-element subset A of the q-basis labels, form the normalized target Slater determinant Ψ' replacing the occupied vectors with indices I by the corresponding k q-vectors. These targets are orthonormal as I,A vary and orthogonal to Ψ_N. Multiplication by the unordered k-body statistic has matrix element

    ⟨Ψ', (Σ_(S⊂[N], |S|=k) w_k(x_S)) Ψ_N⟩
      = ± ⟨q_A^∧, M_(w_k) φ_I^∧⟩.                        (4)

Indeed antisymmetry of both source and target, together with symmetric w_k, makes each coordinate-subset term equal to the one on the first k positions. Thus the sum multiplies that element by binom(N,k). Laplace expansion of each normalized Slater determinant into a k-coordinate pair wedge and an (N−k)-coordinate spectator wedge gives the coefficient sqrt(k!(N−k)!/N!)=binom(N,k)^(−1/2) and the appropriate signs. Orthogonality of the spectator wedges kills every term except the unique common set of all N−k occupied modes retained in Ψ': any q spectator is orthogonal to all original occupied vectors, and exactly N−k common original vectors exist. Thus the surviving term has the matrix element shown in (4); its two normalization coefficients cancel binom(N,k).

For a j-body summand with j<k, perform the same spectator expansion on the first j variables. There are N−j>N−k spectators, so no common spectator label set can occur. The same orthogonality gives matrix element zero. Therefore (4) is also the matrix element of the entire summed multiplier with top order k. Centering subtracts a scalar multiple of Ψ_N and does not change these coefficients. Bessel inequality for the variance (the squared norm of the centered multiplier applied to Ψ_N under its density) gives the finite lower bound

    Var_N[Σ_(j≤k) T_(w_j)]
      ≥ Σ_(I⊂{0,…,N−1}, |I|=k) Σ_(A, |A|=k)
                             |⟨q_A^∧, M_(w_k) φ_I^∧⟩|².

As N→∞ its right side increases to the squared Hilbert–Schmidt norm in (3) by the complete wedge bases. Applying the fixed-window variance convergence proves (3), including finiteness of the norm. The finite-order Slater matrix element rule itself is classical; this direct proof identifies precisely the higher-order contribution that all lower-order terms cannot cancel.

## 4. An algebraic-Fourier obstruction to vanishing of a k-fold excitation

Let Ψ_k=φ_0∧⋯∧φ_(k−1), a fixed unit vector in the k-particle Fock range. The Vandermonde determinant identity gives

    Ψ_k(z_1,…,z_k)
       = c_k exp(−Σ |z_a|²/2) Δ(z_1,…,z_k),
    Δ(z_1,…,z_k)=∏_(1≤a<b≤k)(z_b−z_a),

where c_k is a nonzero normalization constant. Let H_k have a relative kernel not zero a.e., of finite range as stated. Multiplying by H_k keeps Ψ_k antisymmetric by symmetry of H_k and square-integrable by boundedness. We prove

    a_(H_k) := ||Q^(k) (H_k Ψ_k)||₂ > 0.                     (5)

Suppose it is zero. In the full tensor space decompose F=H_k Ψ_k using (I−Q^(⊗k)):

    F = Σ_(j=1)^k (Q^(⊗(j−1)) ⊗ P_F ⊗ I^(⊗(k−j))) F.

Each summand is in the Fock projection range in at least its jth coordinate. Its inverse-Gaussian weighted version (multiply by exp(Σ |z_a|²/2)) has distributional derivative ∂_(overline(z_j)) equal to zero. To justify this rigorously, in that coordinate approximate by finite sums of monomial Fock functions tensored with square-integrable functions of the remaining coordinates, multiply by the inverse Gaussian on compact sets (local L² convergence), and pass to the distributional derivative; for the approximants their jth-coordinate weighted factors are holomorphic polynomials, and therefore have zero antiholomorphic derivative. This proves the assertion for each summand. All k partial derivatives commute in distributions, hence on summing we obtain

    (∏_(j=1)^k ∂_(overline(z_j))) [H_k(z)Δ(z)] = 0           (6)

as a distribution on C^k (the nonzero constant c_k is irrelevant).

Use relative coordinates u_j=z_j−z_1, j=2,…,k. Translation invariance of H_k and Δ implies that their product depends only on these relatives:

    G(u)=G_k(u_2,…,u_k) Δ(0,u_2,…,u_k).

The function G is integrable and compactly supported on C^(k−1), since G_k is bounded of finite range and Δ polynomial. Under the invertible linear coordinate change (z_1,…,z_k)↦(z_1,u_2,…,u_k), restricted to distributions independent of the first coordinate, the derivative ∂_(overline(z_1)) becomes −Σ_(j=2)^k ∂_(overline(u_j)), and ∂_(overline(z_j)) becomes ∂_(overline(u_j)) for j≥2. Thus (6) implies the equation on C^(k−1)

    (Σ_(j=2)^k ∂_(overline(u_j))) (∏_(j=2)^k ∂_(overline(u_j))) G = 0.

One may verify the reduction by testing the distribution after coordinate change with a product test of integral one in the free first-coordinate variable and arbitrary compact smooth test in the relatives.

Taking the Fourier transform of the compactly supported L¹ function G, the symbol, up to nonzero constants, is

    (Σ_(j=2)^k s_j) ∏_(j=2)^k s_j,

where s_j is the complex linear symbol of ∂_(overline(u_j)) in the two real frequencies associated with u_j. This symbol is nonzero whenever all individual frequency vectors are nonzero and their sum is nonzero. Its zero set is a finite union of proper real linear subspaces, so the nonzero set is dense. The equation forces the continuous Fourier transform of G to vanish on the nonzero set, hence everywhere by continuity. Fourier uniqueness for L¹ gives G=0 a.e. The Vandermonde factors in relative variables vanish only on the collision sets u_j=0 or u_j=u_l, each of measure zero in C^(k−1). Therefore G_k=0 a.e., a contradiction. This proves (5).

This is the decisive noncancellation argument: a nonzero finite-range translation-invariant multiplier cannot turn a Vandermonde Fock Slater state into a sum of components, each of which remains holomorphic in at least one coordinate after undoing Gaussian weights. The compact relative support makes a simple Fourier uniqueness argument sufficient even for merely Borel or signed kernels.

## 5. A positive density of transmitted excitation

Define single-particle magnetic translation (unitary on Hspace)

    (T_t f)(z)=exp(i Im(overline(t)z)) f(z−t).

In the weighted holomorphic representation it maps an entire F to exp(overline(t)z−|t|²/2) F(z−t), preserving the Fock space. Explicitly the range of P_F equals the weighted entire functions in L²: angular orthogonality at each radius and radial integration show that the squared norm of a weighted entire Taylor series Σ c_n z^n is π Σ n!|c_n|², yielding norm convergence of its monomial expansion. Thus the unitary maps the whole closed range onto itself (inverse T_(−t)), and commutes with P_F,Q. Its k-fold tensor restriction T_t^(k) commutes with P^(k),Q^(k) and preserves multiplication by jointly translation-invariant kernels.

Write Ψ_(k,t)=T_t^(k) Ψ_k. These are unit vectors in the k-particle Fock range. We have the exact overlap modulus

    |⟨Ψ_(k,s), Ψ_(k,t)⟩| = exp(−k|s−t|²/2).                 (7)

To verify this, T_s* T_t is T_(t−s) times a unit-modulus scalar by direct phase substitution. The overlap of two normalized wedges is the determinant of the k-by-k single-particle overlap matrix, as follows by expanding both determinants. For a displacement b=t−s the matrix is that of the transformation on holomorphic polynomials of degree less than k which first translates p(z)↦p(z−b), and then multiplies by exp(overline(b)z) and truncates its Taylor series modulo z^k, with overall scalar exp(−|b|²/2). This accurately represents the overlap matrix: the projection onto the first k weighted Fock monomials keeps precisely the first k Taylor coefficients of the transformed entire function. In the normalized monomial basis the polynomial translation is triangular with diagonal entries one, and the truncated multiplication is triangular (in opposite degree direction) with diagonal entries one. Their determinants are therefore one. The scalar multiplies k columns, proving the determinant exp(−k|b|²/2), up to the translation phase, whose modulus is one. This proves (7).

Use translations at lattice points t∈Z+iZ and put M_k=Σ_(t∈Z+iZ) exp(−k|t|²/2)<∞. As in the pair theorem, 2|c_t c_s|≤|c_t|²+|c_s|² and (7) give the synthesis estimate

    ||Σ_t c_t Ψ_(k,t)||² ≤ M_k Σ_t |c_t|²

for every finitely supported sequence. Taking adjoints gives the Bessel estimate Σ_t|⟨f,Ψ_(k,t)⟩|²≤M_k||f||². Hence for a Hilbert–Schmidt operator B on the k-particle space,

    Σ_t ||B Ψ_(k,t)||² ≤ M_k ||B||_HS²,                     (8)

by expanding in any orthonormal output basis and summing the Bessel estimate on B* of each basis vector.

Consider disk windows V=D_L(0). Suppose order k is the highest order with a nonzero relative kernel, k≥2 (higher zero-a.e. kernels give a.s. zero statistics, by the factorial moment identity applied to their absolute value in any bounded window). Choose any mixture of Y and Z conventions, so that the k-body multiplier w_k is either w_k^Y or w_k^Z from Section 3. For |t|≤L/2, conjugating by T_t^(k) translates this multiplier to w_k(z_1+t,…,z_k+t), with phases canceling. If max|z_a|≤L/2, every point lies in V after translation, and in either convention this translated weight equals k! H_k(z_1,…,z_k). Its difference from k!H_k is bounded in absolute value by k!||H_k||∞ everywhere, since indicators select between zero and k! (with intermediate values in the anchored formula). Thus, uniformly over these translations,

    ||Q^(k) M_(w_k) Ψ_(k,t)||₂
       ≥ k! a_(H_k) − k!||H_k||∞
                          ||Ψ_k 1{max_a |z_a|>L/2}||₂.

The last norm tends to zero by Ψ_k∈L². For all sufficiently large L, the right side is at least k! a_(H_k)/2, strictly positive by (5). Apply (8) to B=Q^(k)M_(w_k)P^(k), Hilbert–Schmidt by (3), and use the variance bound (3), valid even in the presence of all lower-order terms. We conclude

    Var[Σ_(j≤k) T_(w_j)(P)]
        ≥ M_k^(−1) (k! a_(H_k)/2)² · #{t∈Z+iZ: |t|≤L/2}.

The lattice count divided by πL² tends to 1/4, by unit-square comparison with disks of radii L/2±√2. Hence the finite covariance-limit coefficient of Section 2 satisfies

    v(H_1,…,H_k) ≥ (k! a_(H_k))²/(16 M_k)>0.                (9)

This simple explicit-in-principle lower constant is not intended to be sharp. Since Section 2 established independence of the coefficient from the observation shape and convention, positivity holds for every bounded positive-area W.

If every higher-order relative kernel is zero a.e., the statistic is a.s. just H_1 times the original point count. For Ginibre, the second factorial moment identity yields

    Var P(V)=|V|/π − π^(−2)∫ e^(−|u|²)|V∩(V−u)|du.

For V=LW, normalize by |V| and apply the same intersection limit and Gaussian integration ∫e^(−|u|²)du=π: the result tends to zero. This proves the other direction of Theorem A, including the exact nullspace statement by polarization of the covariance limits. The condition that kernels with vanishing relative-a.e. classes give zero follows directly by integrating their absolute weights with bounded ρ_j (in coordinates of a bounded anchor and relative variables), hence holds in every bounded V. No nonzero lower-order terms can cancel the highest-order excitation.

## 6. CLT as a consequence of established local-score theory

For inside-window observations, the finite sum of scores

    ξ(x,X)=Σ_(j≤K) Σ_(x_2,…,x_j∈X; x,x_2,…,x_j distinct)
                                      H_j(x,x_2,…,x_j)

satisfies the hypotheses of Błaszczyszyn–Yogeshwaran–Yukich [2, Theorem 1.14]. Its sum over x∈P∩W_L is exactly Z(W_L). Indeed single-order summands are of their A1 form (1.13) with bounded symmetric kernel j!H_j off the collision diagonals and zero on those diagonals. Their A2 class also accommodates the finite sum, as follows. The stabilization radius is deterministic at most the maximum of the finite ranges (restricting to any configurations or Palm versions does not change this). On a configuration of n points in a ball, the score magnitude is bounded by Σ_j||H_j||∞ n^(j−1), and hence by a constant to the n power for n≥1; if n=0 the score may be defined as zero. This is exactly their power growth condition (1.18) after enlarging the constant. The Ginibre process has Gaussian-decaying kernel modulus and fast correlation decay with the constants required for A2 by [2, §2.2], which explicitly lists it as an admissible example. The uniform p-moment condition (1.19) for all p follows from the deterministic-radius Palm estimate (2.16) discussed in that same section: bounded-range scores are controlled by an exponential (in fact a fixed polynomial here) of the local configuration size; reduced Palm versions of a determinantal process have domination of their local counts, and adding back at most floor(p) points only changes the bound deterministically. Fixed-radius Ginibre count moments of all orders, even exponential moments, are finite due to their factorial correlation bound. Thus the finite mixed score satisfies A2 and (1.19) under its full Palm/window quantifiers.

Writing n=L², the centered square of area n is [2]'s W_n. For a nontrivial higher-order score sum the variance condition (1.26) of that theorem holds with exponent ν=1 by Theorem A. Therefore [2, Theorem 1.14] gives the centered standardized CLT; since Var(Z)/L²→v>0, the normalized limit on scale L is N(0,v). For a sum trivial at higher orders the normalized centered original point count goes to zero in L² by the last argument of Section 5, i.e. the same Gaussian statement with zero variance.

The source uses integer n, which suffices for all real L→∞: compare the inside-statistic in the squares of area L² and floor(L²). Their difference is supported on tuples with at least one point in the thin shell of bounded area and relative ranges still bounded. Relabel each supported tuple with a first label in that shell, using bounded weight corrections according to the number of vertices there, as described in the localized estimate after Section 2. That estimate gives variance O(1) of the difference, so its centered version divided by L is negligible in L². For the anchored statistic Y_j(W_L)−Z_j(W_L), the anchor lies in W_L and at least one other tuple vertex is outside, which forces the anchor into the inner boundary strip of width R_j of the square. This strip has area O(L); all ranges and weights remain bounded. The same localized estimate gives O(L) variance for this difference and hence for the finite sum, so its centered version divided by L tends to zero in L². This transfers the Gaussian limit to anchored or any mixed observation convention.

For a finite collection of score sums, any real linear combination is again such a finite score sum (take the union of the finitely many orders, combining relative kernels order by order). If the combined higher-order kernels are all a.e.-zero, the scalar normalized centered combination tends to zero; otherwise it has the just-proved nondegenerate normal limit. Cramér–Wold yields joint Gaussian convergence with limiting covariance given by polarization of Theorem A. That covariance matrix is positive definite exactly when no nonzero coefficient vector makes all combined higher-order kernels vanish a.e. This is precisely the stated independence criterion. Theorem B follows.

As a concrete example, take H_j to be the indicator that all pairwise distances in the tuple are ≤r>0 (a j-clique in the radius-r geometric graph). It is symmetric translation-invariant, finite range, and its relative kernel is nonzero on the product of disks of radius r/2 (or any smaller fixed radius). Thus every order j≥2 has strictly positive variance per unit area and the Gaussian limit. This fills the separate variance-bound hypothesis in the established [2, Theorem 2.4] for clique counts on the standard Ginibre, and similarly [2, Theorem 2.5] for edge length with any r. No novelty claim for the general conditional CLT procedure itself is made.

## 7. Prior comparison and limitations

[1] M. Krishnapur and D. Yogeshwaran, Stationary random measures: Covariance asymptotics, variance bounds and central limit theorems, https://arxiv.org/pdf/2411.08848v2 , August 2026, §2.4 standard Ginibre normalization, §3.2 Eq. (3.9)–(3.10) p.22. The companion gives the direct quantitative unit-radius Ginibre edge-count and edge-length disproof. The present theorem extends nonvanishing to all finite-order finite-range local U-statistics on Ginibre, not a challenge to their main conditional covariance statement or a GEF result.

[2] B. Błaszczyszyn, D. Yogeshwaran, J. E. Yukich, Limit theory for geometric statistics of point processes having fast decay of correlations, https://arxiv.org/pdf/1606.03988 , Annals of Probability 2019. Direct Definitions 1.3 and 1.7 (A1/A2), 1.8 Eq. (1.19), §2.2 fast decreasing determinant kernels including Ginibre and uniform deterministic-radius Palm moment argument Eq. (2.16), Theorems 1.12–1.14, and Theorems 2.4–2.5 for clique counts and edge lengths. Those theorems give variance limits and CLTs subject to a separate positive-power variance lower bound (explicitly discussed in the following §1 remarks). General asymptotic normality machinery, variance existence, and geometric applications are prior; our distinct contribution is exact noncancellation of the leading variance for every nontrivial finite-order score on the particular Ginibre process.

[3] Classical projection-DPP Slater determinant representation, mean-square variance of a multiplication operator in the squared-wavefunction ensemble, finite-body Slater–Condon rules, Fock magnetic translations, and Fourier uniqueness are established prior. The finite-body matrix element (4), the derivative obstruction (5), and the lattice Bessel estimate are developed explicitly here with no external quantum model assumption. In particular the proof does not rely on an unproved statistical mechanical hypothesis.

Conventional indexed searches 25 December 2026 for Ginibre local U-statistics clique nondegeneracy, finite-body Slater excitation variance positivity, nonlinear geometric score covariance and finite-range Ginibre variance found the credited general local-score framework, which does not supply unconditional positive bulk variance for these kernels, and standard projection DPP/fermion representations. Separate prior WRS metadata screen communicated by director found no matching title or source record for Ginibre edge/variance/local covariance and KY source IDs; full-text catalog/literature priority is unconfirmed. Two separate independent internal proof audits passed; adjacent prior works discussed in the separate priority note. Where the source edge statistic includes self-count, its additional Ginibre count is o(volume) in variance, as independently verified in the unit-radius companion. Priority remains provisional; no external peer review or machine formalization.

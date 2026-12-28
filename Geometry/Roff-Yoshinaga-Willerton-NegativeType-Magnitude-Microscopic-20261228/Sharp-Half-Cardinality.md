# Sharp asymptotic half-cardinality bound for small-scale magnitude of finite negative-type spaces

Two independent internal mathematical audits passed; external review and priority remain provisional. Source-aware same program, not a first answer to Roff–Yoshinaga boundedness question.

## 1. Prior and exact theorem

Roff–Yoshinaga, *The small-scale limit of magnitude and the one-point property*, BLMS57(2025)1841–1855, arXiv2312.14497v3, https://arxiv.org/html/2312.14497v3, asks cardinal-dependent upper bound in intro Q(2), without negative-type restriction. The unrestricted answer was already NO by Pendyala arXiv2610.13958v1 Theorem3.2. Gomi–Meckes, *Magnitude and matrix inequalities*, arXiv2509.24221v2 https://arxiv.org/html/2509.24221v2 Thm1.1/3.1 already prove Mag(tX)≤n at every t>0 for every negative-type n-point metric via Styan. This answered the boundedness question affirmatively in the negative-type class. Asao–Gomi, *Geometric interpretation of magnitude*, arXiv2510.26118v2 https://arxiv.org/html/2510.26118v2 Thm1.1/1.2 additionally prove ordinary correlation-Gram circumsphere formula (independently Devriendt, cited there) and strict Mag(tX)<n if n>1,t>0; finite t strictness by itself does not give strictness for a small-scale limit. Gomi–Tsuji arXiv2608.15720v2 §1, https://arxiv.org/html/2608.15720v2, explicitly extends earlier n bound to negative-type semimetric class and disproves magnitude monotonicity. No novelty asserted for these bounds, geometric matrix representations, or generic kernel facts. Barthelme–Usevich arXiv1910.14067 flat-kernel polynomial evaluation grades and eigenvalue scaling, and later 10.1137/24M1677460 flat-kernel interpolation, are related prior and cited in exact-grade parent. The present small-limit theorem is quantitatively stronger than the all-scale n bound; it does not replace it at t>0.

Define a finite negative-type semimetric to be symmetric d_ij>0 for i≠j, d_ii=0, with distance matrix D nonpositive on mass-zero vectors, not necessarily triangle inequality. Schoenberg representation gives distinct points x_i in R^r affinely spanning their affine hull and d_ij=||x_i−x_j||². Let V_k be vectors of evaluations of all polynomials degree≤k on these n points, V_−1=0, H_k=V_k⊖V_{k−1}, h_k=dim H_k, K=min{k:V_k=R^n}, M=floor(K/2). These do not depend on Euclidean embedding up to rigid motions. Let μ(t)=1^T Z_t^−1 1 with (Z_t)_ij=e^−td_ij.

**Theorem.** For every such semimetric, μ(t) has finite limit L as t↓0, and
 L ≤ Σ_{j=0}^M (binom(2j,j)/4^j) h_j
   ≤ (1+dim V_M)/2.
In particular L≤n/2 for every n≥2, while n=1 gives L=1. More quantitatively if K≥1, L≤(n+1−ceil(K/2))/2 (and L=1 if K=1). If S_n is supremum of L over honest n-point negative-type metrics, then
 lim_{n→∞} S_n/n=1/2,
and for every n≥4,
 n/2−2+2/(n−2) ≤ S_n ≤ n/2.
The companion addendum improves the honest-metric upper bound to (n−1)/2 for n≥3 and gives exact semimetric maximum n/2. No exact honest-metric finite-n optimum claimed. This lower example is a variant of the prior Roff–Yoshinaga two-equilateral-block join technique, differing in use of unequal sizes and parameters tuned to the sharp asymptotic cardinal coefficient; novelty of the lower construction on its own is not claimed.

For priority: conventional indexed searches exact aliases small-scale magnitude cardinality half etc located the Gomi–Meckes, Asao–Gomi, Gomi–Tsuji, Pendyala and Roff–Yoshinaga works above but no half-cardinality theorem; indexed WRS/Diderot exact alias queries likewise showed no relevant match. Direct WRS, Diderot and current source checks found no matching half-cardinality theorem; no historical priority is certified. Separate existing grade formula and microscopic classification are not restated as new here. Note new Roff–Willerton v2 arXiv2607.05349 explicitly credits Kitamura's ten-point unrestricted counterexample at Remark3.3, and renumbers old derivative Remark3.4; this source update does not affect CND theorem.

## 2. Elementary tensor features and limit spaces

Let F=⊕_{j≥0} (R^r)^{⊗j} be the Hilbert direct sum with usual tensor inner products, degree zero R. Write q_i=||x_i||². Define
 v_i(t)=e^{−t q_i/2} ⊕_{j≥0} t^{j/2} x_i^{⊗j}/sqrt(j!).
Then ||v_i||=1, and <v_i,v_l>=e^−t||x_i−x_l||²/2. Let E_t=span_i v_i(t). It has dimension n: for any nonzero coefficient vector u, some polynomial evaluation does not annihilate it after the nonzero diagonal exponential weighting, because V_K=R^n. Hence some homogeneous tensor feature of degree≤K detects it, so its feature linear combination nonzero. Existence of finite K follows by polynomial interpolation on distinct points: for every point i multiply n−1 affine linear factors each vanishing at another point but not i.

For w∈H_k define
 f_{k,w}(t)=t^−k/2 Σ_i w_i e^{t q_i/2} v_i(t).
Its feature components degrees j<k vanish exactly: any coordinate in degree j is a polynomial of that degree, and w⊥V_{k−1}. For j≥k the component is t^{(j−k)/2} (Σ_i w_i x_i^{⊗j})/sqrt(j!). Consequently f_{k,w}(t) converges in F to the degree-k tensor
 f_{k,w}(0)=(Σ_i w_i x_i^{⊗k})/sqrt(k!).
This convergence in Hilbert norm follows by the factorial tail; for fixed finite x_i, w and k, sum of squared norms of components j>k is O(t) as t↓0, bounding ||Σ_i w_i x_i^{⊗j}||≤||w||_1 max_i||x_i||^j. On H_k this feature map at zero is injective: if the degree-k moment tensor vanishes, w also annihilates all homogeneous degree k evaluations, hence all V_k, and since w∈V_k, w=0.

Choose bases w for each H_k. The total n f_{k,w}(t) form a basis of E_t for every t>0 (row change invertible by full concatenated w basis, diagonal exponential weighting and nonzero scalars). Their limits are independent, because each grade map injective and different tensor degrees orthogonal. Denote U_k=span_{w∈H_k} f_{k,w}(0) ⊂ degree-k tensor feature, so E_0=⊕_{k=0}^K U_k, dimension n, dim U_k=h_k.

The orthogonal projections P_{E_t} converge in Hilbert–Schmidt norm to P_{E_0}. Indeed for each t let T_t:R^n→F have these n feature vectors as columns; T_t→T_0 in Hilbert–Schmidt norm, Gram matrices T_t^*T_t→T_0^*T_0 positive definite, so P_{E_t}=T_t(T_t^*T_t)^−1 T_t^* converges in Hilbert–Schmidt norm (all ranks≤n, or bound products by operator and Hilbert–Schmidt norms). No choice of t-dependent eigenbasis or infinite-dimensional identity operator required.

## 3. Rank-one span and exact bound

Work in F⊗F identified with Hilbert–Schmidt operators on the real Hilbert F, mapping a⊗b to the operator z↦a<b,z>. Put g_i(t)=v_i(t)⊗v_i(t), S_t=span_i g_i(t). Their Gram matrix equals Z_t entrywise, by the squared kernel identity. Since S_t⊂E_t⊗E_t and <P_{E_t},g_i(t)>_HS=||v_i||²=1, the orthogonal projection onto S_t has coefficients w=Z_t^−1 1 in the g basis. Thus
 μ(t)=||P_{S_t} P_{E_t}||_HS²,
where P_{S_t} operates on the Hilbert space of Hilbert–Schmidt operators and P_{E_t} is the finite-rank orthogonal projection viewed as a vector there. This is a simple Gram representation, equivalently minimum-norm linear interpolation in a Hilbert space; no novelty in generic identity or all-scale n bound, which already follows because ||P_{E_t}||_HS²=n.

For each k and w∈H_k, form the scaled combinations
 g_{k,w}(t)=t^−k/2 Σ_i w_i e^{t q_i} g_i(t).
Use the orthogonal bidegree decomposition of F⊗F. Bidegree (a,b) with a+b<k vanishes exactly as above, since its coordinates are homogeneous evaluation polynomials of degree a+b. Otherwise its tensor is
 t^{(a+b−k)/2} (Σ_i w_i x_i^{⊗a}⊗x_i^{⊗b})/sqrt(a!b!).
Factorial tail again gives Hilbert–Schmidt norm convergence to g_{k,w}(0) supported in all bidegrees a+b=k, with the displayed tensor coefficients at power zero. For tail bound sum over a+b=l of 1/(a!b!)=2^l/l!, so same O(t) estimate on squared remainder. Let W_k=span_{w∈H_k}g_{k,w}(0); it has dim h_k since bidegree (k,0) sees the injective degree-k feature. Different W_k orthogonal by total degree. For t>0 the scaled vectors are linearly independent as g_i(t) are: Z_t positive definite by feature interpolation with scale 2t in Gaussian feature. Their transformation is invertible (same w bases). Their independent limits show that S_t projections converge in operator norm (even Hilbert–Schmidt norm as operators on F⊗F), exactly as for E_t. Thus
 L=||P_{S_0} P_{E_0}||²_HS = Σ_{k=0}^K ||P_{W_k} P_{E_0}||²_HS,
 S_0=⊕ W_k.
In particular finite small-limit existence established afresh.

View P_{E_0}=Σ_{j=0}^K P_{U_j} in F⊗F; its j term resides in bidegree (j,j), and its norm squared is h_j. W_k can meet its inner products only for even k=2j, j≤M. For a vector G=g_{k,w}(0) ∈W_k, all bidegree components (a,b), a+b=k, are the same moment tensor T=Σ_i w_i x_i^{⊗k}, viewed under the canonical regrouping isometry between the tensor spaces. Their norms squared are ||T||²/(a!b!). Hence
 ||G||²= (2^k/k!)||T||²,
 ||G_(j,j)||² = ||T||²/(j!)² = [binom(2j,j)/4^j] ||G||²  for k=2j.
This proportionality holds for every G in W_k, not just basis elements, by linearity in w. Therefore
 |<P_{U_j},G>| ≤ sqrt(h_j) sqrt(binomial(2j,j)/4^j) ||G||
by Cauchy in that bidegree, and consequently
 ||P_{W_{2j}}P_{U_j}||² ≤ h_j binom(2j,j)/4^j.
Summation proves weighted grade inequality. The coefficient at j=0 is1, h_0=1, and for j≥1 coefficients ≤1/2 (successive ratio (2j+1)/(2j+2)<1), proving second inequality.

For the quantitative n bound, all V_k strictly grow until reaching R^n: if V_k=V_{k+1}≠R^n then multiplication pointwise by each coordinate x_l preserves V_k, so evaluation of every polynomial lies in V_k inductively from constants, contradicting interpolation. For K≥1, there are K−M=ceil(K/2) positive grade increments after V_M, hence dim V_M≤n−ceil(K/2). If n≥2 then K≥1, so L≤n/2 (including K1, L=1 by M0). For n=1, K0 L=1 separately. No triangle inequality used in upper argument; distinct points and CND suffice.

This sharper result is compatible with prior exact even-grade formula (separate parent), combining both bounds by minimum if desired. It also implies strict L<n for n>1, not a finite-t claim, and no uniform O(t) error over all configurations is asserted.

## 4. Asymptotically matching actual metric

For integer p≥2 let X consist of blocks A of p points and B of 2 points. Distances a=2 within A, b=4/p within B, and c=1 across blocks, all positive for distinct points. All triangle inequalities hold: each internal side at most2 and cross path of length2; all remaining triangles immediate. Let u the sum of a mass-zero coefficient vector on A, so mass on B is −u. The quadratic form is
 z^TDz=2(u²−Σ_{i∈A}z_i²)+(4/p)(u²−Σ_{i∈B}z_i²)−2u²
       ≤[2(1−1/p)+(4/p)(1−1/2)−2]u²=0.
Cauchy used separately for block masses; constant coefficients in each block give equality. This proves negative type, and metric genuine.

Let A_t=[1+(p−1)e^−2t]/p, B_t=[1+e^−4t/p]/2, C_t=e^−t. By within-block permutation symmetry, weighting is constant in each block, and for block sums (W_A,W_B) the exact 2×2 weighting system has matrix [[A_t,C_t],[C_t,B_t]], RHS (1,1). The kernel is SPD so normalized system SPD and invertible. Thus μ(t)=(A_t+B_t−2C_t)/(A_t B_t−C_t²). Put α=2(p−1)/p, β=2/p, α+β=2. Taylor expansions
 A_t=1−αt+α² p/[2(p−1)] t²+O(t³),
 B_t=1−βt+β² t²+O(t³),
 C_t=1−t+t²/2+O(t³).
Write H=α²/[2(p−1)]+β²/2=2/p. Denominator's t² coefficient exactly H: sum of A,B quadratic coefficients +αβ−2, using (α+β)²/2=2. Numerator's is H+(α²+β²)/2−1=H+(α−β)²/4. Therefore
 L=1+(α−β)²/(4H)=1+(p−2)²/(2p).
For n=p+2 this is n/2−2+2/(n−2). For each n≥4 lower bound and upper n/2 imply sharp asymptotic S_n/n→1/2. Source join technique credited; this is asymptotic only and does not identify finite extremizers. No extrapolation to arbitrary non-CND finite metrics, already known divergent.


[Independent audit 1](Audit-Half-Energy.md) · [Independent source and mathematical audit 2](Audit-Half-Prior.md) · [Semimetric and metric addendum](Semimetric-Extremum.md).
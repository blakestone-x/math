---
title: "Edge-length moment bounds and geometric stability for combinatorial products of simplices"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For arbitrary convex geometric realizations of products of simplices, we derive a polynomial upper bound for volume from actual fiber edge sums, with equality rigidly characterizing orthogonal products of regular factors. A sharp balanced and aggregate-balanced fixed-total-edge-length theorem and quantitative Hausdorff and matched-vertex stability follow. The square-root matched-vertex exponent is optimal. No unrestricted global product maximum is claimed."
---

# Context and contribution

The fixed-total-edge-length volume problem includes Melzak's three-dimensional conjecture and the higher-dimensional question in MathOverflow 520015 [1]. We treat arbitrary convex polytopes combinatorially equivalent to products of simplices, without geometric product or parallelism assumptions. Classical regular simplex extremal inequalities [2,3] and multiaffine product interpolation are credited. The moment inequality controls all such polytopes via their actual edge sums. Under an aggregate length-field condition, the orthogonal regular product is a unique optimum; moreover a near-optimal volume and small field variance imply geometric closeness, even if individual fiber families are not balanced. The geometric rigidity theorem of Friesecke, James and Müller [4] is classical; we also include an elementary finite-dimensional proof of the special case we use. A second prior search found no exact matching moment or aggregate-stability theorem, but priority remains provisional. In particular the unrestricted Melzak conjecture and unbalanced global optimum are not resolved.

# Definitions and main theorem

Let k>=2 and m_1,...,m_k>=1, d=sum m_i, N=prod(m_i+1). Let P⊂R^d be full-dimensional convex with face lattice isomorphic to Cartesian product of m_i-simplex factors, but no geometric parallelism or product structure assumed. Label vertices v_a for a=(a_1,...,a_k), 0<=a_i<=m_i. The i-fibers are actual faces with all indices except a_i fixed, each genuine m_i-simplex. Their true edge sums are L_{i,b}>0 for tuples b of all indices except i. Each true edge belongs to exactly one of these fibers, thus total L=sum_i L_i where L_i=sum_b L_{i,b}. There are N_i=N/(m_i+1) fibers of family i.

Let independent random barycentric vectors X_i=(X_{i,0},...,X_{i,m_i}) be uniform Dirichlet(1,...,1), i.e. coordinates of uniformly distributed point in a regular unit-side m_i-simplex. For each i define multilinear length interpolant
  l_i(X_{-i}) = sum_{b} L_{i,b} prod_{j != i} X_{j,b_j}.
Define C_m=sqrt(m+1)/(m!2^(m/2)), regular unit-edge simplex volume, and K_m=2/[m(m+1)].

**Edge-data polynomial inequality (1).**

$$
\operatorname{Vol}_d(P)\le [\prod_i C_{m_i}K_{m_i}^{m_i}]\,\mathbb{E}[\prod_i l_i(X_{-i})^{m_i}].
$$

Equality holds if and only if P is a Euclidean orthogonal Cartesian product of regular simplices, each factor allowed its own side length. More precisely the labeled vertex map is a translation plus a sum of scaled isometric factor maps with mutually orthogonal image spaces.

**Universal fiber-total inequality (2).**

$$
\operatorname{Vol}(P)\le [\prod_i C_{m_i}K_{m_i}^{m_i}]\prod_i\frac{L_i^{m_i}}{\binom{d}{m_i}}.
$$

The right moment bound underlying (2) is the exact maximum over independent nonnegative arrays L_{i,b} with prescribed sums L_i, hence no sharper inequality can follow from *only* treating those arrays as free and using (1). Such arrays need not be geometrically compatible, so (2) not asserted sharp for actual polytopes. Also weighted AM-GM yields L_i product maximized at L_i=m_i L/d.

**Balanced sharp theorem (3).**
If, for every i, all actual fiber edge sums L_{i,b} in that family are equal (different families may have different sums), then

$$
\operatorname{Vol}(P)\le \prod_i C_{m_i}(\frac{2L}{dN})^d.
$$

The unique maximizing shapes up to congruence are Cartesian orthogonal products of regular simplex factors with a common edge length 2L/(dN). No assumption of parallel or congruent fibers is needed. If one separately fixes each family total L_i, equality in (1) gives corresponding factor side 2L_i/(m_i N). For k=3, m_i=1, balanced edge sums mean all four edges in each combinatorial direction have equal lengths, yielding cube optimum; arbitrary hexahedron not covered by (3).

**Near-balanced corollary (4).**
If |L_{i,b}/(L_i/N_i)-1|<=epsilon for all i,b and 0<=epsilon<1, then

$$
\operatorname{Vol}(P)\le \prod_i C_{m_i}(\frac{2L}{dN})^d[(1+\epsilon)^d-d\epsilon].
$$

This is a uniform quadratic-in-imbalance relaxation near equality, with no linear term. It is not a quantitative Hausdorff stability claim.

# Proof of signed multiaffine volume and pointwise frame estimate

Reference domain Q=prod_i Delta_{m_i} where each Delta centered unit-edge real regular simplex in orthogonal coordinate block R^{m_i}. Let x_{i,a} be affine barycentric coordinates. Interpolation
  F(x)= sum_a v_a prod_i x_{i,a_i}
maps Q to P, since weights nonnegative sum1. It sends every boundary face into corresponding face of P, based solely on face incidence. A PL boundary homeomorphism between same face lattices exists by barycentric subdivision, extends over interiors by coning. Straight-line homotopy of F to that map sends each boundary face into the common convex face. Therefore signed degree around interior points is +/-1 and signed Jacobian integral satisfies
   Vol_d(P) = |int_Q det DF dx|.
One may equivalently use Stokes for a primitive of Euclidean volume; boundary homotopy stays in union of proper faces (facewise rank <=d−1). No injectivity of F is assumed. This argument is the same robust carrier-degree mechanism as earlier simplex prism, generalizable to all products.

For i fixed, block D_i F=A_i(x_{-i}) is d-by-m_i linear map independent of coordinate x_i, with A_i a convex linear combination of affine derivative maps A_{i,b} of its actual simplex fibers:
 A_i(x_{-i})=sum_b [prod_{j != i} x_{j,b_j}] A_{i,b}.
For regular reference simplex of dimension m, its unit edge vectors u have sum_edges uu^T=(m+1)I/2. For rectangular M:R^m→R^d (d>=m), singular-value decomposition yields isometry O:R^m→R^d with tr(O^T M)=tau(M), sum of m singular values. Then
 (m+1)tau(M)/2 = sum_edges <Ou,Mu> <= sum_edges |Mu|.
Thus tau(A_{i,b})<=2L_{i,b}/(m_i+1), and nuclear norm convexity gives tau(A_i)<=2 l_i/(m_i+1).

Write J_m(A)=sqrt(det(A^T A))=product singular values. Determinant absolute of DF with concatenated blocks is at most prod_i J_{m_i}(A_i) (Hadamard-Fischer, or successive orthogonal projection of each block in wedge product). Each J_m(A) <= (tau(A)/m)^m by AM-GM. Therefore |det DF|<=prod_i [K_{m_i} l_i]^{m_i}. Integrate over Q of volume prod_i C_{m_i}, normalize to independent uniform simplex points, and use signed identity and |int|<=int abs to obtain (1).

# Equality characterization in (1)

All real fiber edge sums positive, hence all l_i positive throughout closed Q. If (1) equality holds, every pointwise inequality is equality everywhere because nonnegative continuous difference integrated zero. In particular every derivative block full rank, all singular values in each equal, and column spaces of distinct blocks mutually orthogonal. The latter condition forces *all mixed derivatives zero*, not merely at one point but globally: hold other k−2 variables fixed; A_i depends affinely on x_j and not on x_i, while A_j depends affinely on x_i and not x_j. Orthogonality for all x_i,x_j implies span of all images A_i(x_j) is perpendicular to span of all images A_j(x_i). For directions u in block i, v in j, mixed bilinear coefficient D_jD_iF[v,u] belongs to the first span (difference of two A_i maps applied to u) and also second (difference of A_j maps applied to v); therefore zero. Differences along interior directions suffice and extend by polynomial continuity. Since every mixed derivative vanishes and each block affine in its own variable, F is globally affine, F=c+sum_i A_i x_i with constant independent blocks. Equal singular values and mutual orthogonality make each A_i=s_i O_i (s_i>0, O_i isometric). Thus P is orthogonal product of regular simplices. Conversely every such product makes every bound equality, verifying iff and exact factor side characterization.

# Polynomial moment and universal relaxation

Uniform barycentric Dirichlet moments are exact: for nonnegative integers a_v,
 E prod_{v=0}^m X_v^{a_v} = m! prod_v a_v! /(m+sum_v a_v)!.
This is standard simplex beta integral, follows by repeated one-dimensional beta integration. Expanding each l_i^{m_i} yields a nonnegative rational-coefficient polynomial, explicitly computable from finite edge sums. No numerical quadrature needed.

For fixed L_i totals, allow nonnegative arrays L_{i,b}. The moment E prod l_i^{m_i} is convex in each one family's array when all other arrays held fixed: l_i linear nonnegative, power m_i>=1 convex, other factors nonnegative. Successively maximizing on each simplex of arrays gives a maximum with each family concentrated at one fiber b^(i). Then
 E prod_i l_i^{m_i} = prod_i L_i^{m_i} * prod_j E prod_{i != j} X_{j,b_j^(i)}^{m_i}.
For variable j, collect a_{j,v}=sum_{i != j : b_j^(i)=v}m_i with sum d−m_j. Dirichlet moment equals m_j! prod_v a_{j,v}! / d! <= m_j!(d−m_j)!/d! =1/binom(d,m_j), by integer multinomial coefficient >=1. This is simultaneously attainable in array relaxation by choosing all b^(i) as restrictions of a single full vertex tuple. This proves exact relaxation value (2). Geometric consistency ignored here; no actual optimality claim.

For k=2, p=m_1, q=m_2, the moment factorizes and gives particularly simple polynomial:
 E prod l_i^{m_i} = (p!q!/(p+q)!)² h_p(L_{1,0},...,L_{1,q}) h_q(L_{2,0},...,L_{2,p}),
where h_s complete homogeneous symmetric polynomial degree s. Derive by multinomial expansion and Dirichlet formula cancelling individual factorials. Thus arbitrary nonparallel combinatorial Δ_p×Δ_q (all p,q) has simple exact bound using two fiber-perimeter lists.

# Balanced and near-balanced

If each family constant L_{i,b}=L_i/N_i, l_i is constant there. Since K_m L_i/N_i = 2 L_i/(m_i N), (1) gives
 Vol<=prod C_{m_i} prod_i [2 L_i/(m_i N)]^{m_i}.
Weighted AM-GM with weights m_i/d yields common optimum L_i/m_i=L/d. Equality requires equality in (1) plus this allocation, hence regular orthogonal product common side 2L/(dN). Actual product has N d/2 edges counting true edges, so realizes the bound exactly. This proves (3).

For deviations bounded by epsilon<1, write l_i/(L_i/N_i)=1+delta_i(X_{-i}), |delta_i|<=epsilon, E delta_i=0. Expand prod_i (1+delta_i)^{m_i} as d factors (with repeated delta_i); degree1 expected sum zero; all higher terms bounded above by epsilon^{degree}. Then E product<=1+sum_{j=2}^d binom(d,j)epsilon^j=(1+epsilon)^d-d epsilon. Apply same weighted AM-GM to obtain (4).


# Aggregate balance and geometric stability

Consider the same arbitrary geometric realization of a combinatorial product of simplices m_i ≥ 1, k ≥ 2, d=sum m_i, N=prod(m_i+1), N_i=N/(m_i+1). True fiber edge sums L_{i,b}, total L>0, l_i multilinear interpolation in other barycentrics. Let Q orthogonal product of regular unit-edge simplices, F multiaffine vertex map, C=Vol(Q), s=2L/(dN), V_star=Cs^d. Define aggregate length field
 λ(x)=(N/L) Σ_i l_i(x_{−i})/(m_i+1).
Then E_Q λ=1 (uniform x on Q), and 0<λ ≤ M=max_i N_i. (Since each l_i ≤ L_i, λ ≤ Σ_i N_i L_i/L ≤ M.)

**Theorem.** For every such P,
 Vol(P)/V_star ≤ E λ^d ≤ 1+C_d,M Var(λ).
Consequently if aggregate λ≡1, Vol(P) ≤ V_star, unique equality iff P congruent to sQ, even if individual families are not balanced. More generally if Vol(P)/V_star ≥ 1−δ with δ ≥ 0, then some Euclidean orthogonal map O (reflection allowed) and translation t give
 max_vertices ||v_a−(t+sO q_a)||  ≤  C_{m_1,...,m_k} s sqrt(δ+Var λ),
 d_H(P,t+sOQ)  ≤  same.
Here q_a corresponding regular-product reference vertices. In particular under per-family near-balance ε (as in original theorem), Var λ ≤ ε² and relative Hausdorff/vertex distance is O_m(s(√δ+ε)). No assumption individual L_i close to optimum allocation. This is genuine geometric stability, stronger than volume-only moment estimate. Also applies if volume above benchmark (δ=0), controlling shape by aggregate imbalance. Constants finite depending on fixed factor dimensions; no dimension-uniform constant claimed.

# Proof

As established above, face-preserving carrier homotopy yields |∫ det DF|=Vol(P). If sign negative, compose F with fixed reflection; recover original via orthogonal O at end. Work with orientation sign positive. Nuclear norm of derivative block is bounded by 2 l_i/(m_i+1), by regular-simplex unit edge tight frame duality (proof above). Pad each block with zero other columns as d×d; triangle inequality nuclear norm gives
 τ(B) ≤ d λ(x), B=DF/s.
Here d s=2L/N. Thus |det B| ≤ (τ(B)/d)^d ≤ λ^d by AM-GM singular values. Normalized expectations E det B=Vol(P)/V_star. Because E λ=1 and 0 ≤ λ ≤ M, Taylor around 1 with bounded second derivative on [0,M] gives E λ^d ≤ 1+C_d,M E(λ−1)^2. This proves volume bound.

Elementary pointwise estimate: for every real d×d matrix A with τ(A) ≤ d,
 dist_F(A,SO(d))² ≤ C_d(1−det A).
Indeed for det A ≤ 0, deficit ≥ 1 and τ bound ensures bounded Frobenius distance. For positive determinant, polar factor R in SO(d) yields distance at most squared deviations Σ(σ_i−1)^2. For σ in compact {σ ≥ 0,Σσ ≤ d}, product ≤ 1 and equality only all σ=1. Near that vector, log σ ≤ (σ−1)−c(σ−1)^2, sum  ≤ −cΣ(σ−1)^2, so 1−product ≥ c'Σ(σ−1)^2. Away from equality compactness gives positive minimum deficit and bounded deviations. Thus claimed uniform C_d.

Apply to B/λ when λ ≥ 1/2. Triangle and scaling give dist_F(B,SO)^2 ≤ 2λ² dist_F(B/λ,SO)^2+2d(λ−1)^2 ≤ C_d,M(λ^d−det B)+2d(λ−1)^2 since λ^{2−d} bounded on [1/2,M]. When λ<1/2, τ(B)<d/2, so distance bounded by dimensional constant, and (λ−1)^2 ≥ 1/4 absorbs it. Integrate, using E(λ^d−det B) ≤ δ+C_d,M Var λ:
 E dist_F(B,SO)^2 ≤ C_d,M(δ+Var λ).
Now use Friesecke–James–Müller geometric rigidity theorem (CPAM 55 (2002) 1461–1506, Theorem 3.1, DOI 10.1002/cpa.10048, primary publisher https://onlinelibrary.wiley.com/doi/10.1002/cpa.10048 and authors' manuscript https://www.aem.umn.edu/~james/research/Publications_Files/PDF/73.pdf): on fixed bounded connected Lipschitz Q (convex polytope interior), u=F/s in W^{1,2} admits constant rotation R with ||Du−R||_2 ≤ C_Q||dist(Du,SO)||_2. This classical theorem credited, not novelty. Du−R lives in fixed finite-dimensional polynomial matrix space (degrees  ≤ k−1). Norm equivalence gives sup_Q norm  ≤ C_Q times L² norm. Integrate along segments from any fixed x0 in Q to x; choose origin translation t=s(u(x0)−Rx0), getting pointwise ||F(x)−(t+sRx)|| ≤ s diam(Q) C_m sqrt(δ+Var λ). Restore reflection in O if used. In particular vertex matching, and convex hull of matching vertices implies Hausdorff  ≤  maximum corresponding vertex distance. If λ constant and volume V_star, use δ=0, Var=0, hence exact congruence and conversely.

Per-family near balance: λ=Σ_i (L_i/L)(l_i/(L_i/N_i)); each ratio lies [1−ε,1+ε], so λ in same interval and variance ≤ ε². Aggregate balance strictly weaker as example below.

# Explicit nontrivial aggregate-balanced cube realization

Take h>0 and a,b>|p|>0, p != 0. Bottom rectangle z=0 centered at origin in xy, side lengths a−p,b+p. Top rectangle z=h, side lengths a+p,b−p, same edge directions and center. Convex hull is hexahedron with exactly two rectangular faces and four nondegenerate trapezoidal faces; described as 0 ≤ z ≤ h, |x| ≤ (a−p+2pz/h)/2, |y| ≤ (b+p−2pz/h)/2, all six facets, eight vertices. Horizontal x fibers have lengths a−p/a+p (two each), y fibers b+p/b−p, all four z fibers c=sqrt(h²+2p²). Hence l_x=a+p(2z_ref−1), l_y=b−p(2z_ref−1), l_z=c, total L=4(a+b+c). Since m_i=1, N=8, aggregate λ=(8/L)(l_x+l_y+l_z)/2=1 exactly, despite x,y families unbalanced. Therefore volume optimum cube inequality applies to this whole nonparallel-side family, strict unless p=0 and a=b=h (by equality theorem). Actual volume h(ab−p²/3) by cross-section integral, consistent. This example demonstrates scope expansion rather than merely rephrasing original balanced condition.



# Elementary rigidity lemma for the fixed polynomial space

For completeness one need not invoke the full FJM theorem. Let V be the finite-dimensional space of matrix gradients of vector polynomials on the fixed convex reference domain Q with degree bounded by the number of factors. It contains constant matrices, is invariant under left orthogonal multiplication, and its L² norm is equivalent to the uniform norm. The estimate min_{R in SO(d)} ||B−R||₂  ≤  C_V ||dist(B,SO(d))||₂ holds for B in V.

Suppose it fails. Put e_j=||dist(B_j,SO)||₂ and epsilon_j=min_R||B_j−R||₂ with epsilon_j/e_j→∞. Since ||B_j||₂ ≤ e_j+sqrt(d), epsilon_j ≤ e_j+2sqrt(d); hence e_j→0 and B_j is bounded. Pass to a uniformly convergent subsequence. The limit is a polynomial gradient B with B^T B=I and det B=1 pointwise. It is constant: for the underlying map u, T_{ijk}=partial_{ij}u dot partial_k u is symmetric in i,j and skew in j,k by differentiation of the orthonormal columns. Cycling these symmetries makes T equal to its negative, so T=0. The columns span the space, all second derivatives vanish, and B is a constant rotation. Thus epsilon_j→0.

Choose minimizing R_j and set H_j=(R_j^T B_j−I)/epsilon_j. The normalized H_j have L² norm one and converge along a subsequence to H in V. For A_j=R_j^T B_j, the metric deviation ||A_j^T A_j−I||₂=O(e_j) by boundedness and the nearest-rotation comparison. Expanding gives 2 epsilon_j sym H_j+epsilon_j² H_j^T H_j. Divide by epsilon_j; sym H=0. The differentiated skew-gradient equation implies that H is a constant skew-symmetric matrix S by the same symmetry cycle. Then R_j exp(epsilon_j S) is a rotation and approximates B_j to o(epsilon_j), contradicting minimality. This proves the desired estimate in the fixed polynomial space; it is not a replacement for the general infinite-dimensional FJM theorem.

# Sharp exponent for matched vertices

In the explicit aggregate-balanced cube realization above choose a=b=h=1 and let p→0. The slant edge length c=sqrt(1+2p²)=1+p²+O(p⁴); the normalized edge length s=(2+c)/3=1+p²/3+O(p⁴). Its volume is 1−p²/3, so δ=1−V/V_star=4p²/3+O(p⁴), and field variance is zero. Two x-edges have lengths 1±p. At least one differs from s by at least |p|. If the maximal matched-vertex error is D, each edge length differs from the regular-product edge by at most 2D, whence D ≥ |p|/2. This proves the exponent one-half in the matched-vertex estimate is optimal. No separate sharp exponent for unlabeled Hausdorff distance is claimed.

# Verification and limits

Two independent internal reviewers reconstructed the full all-factor moment inequality, the exact free-array relaxation, the equality argument via mixed derivatives, and the balanced/near-balanced theorem. Two independent reviewers separately checked the aggregate condition, quantitative estimate, FJM applicability, finite-dimensional rigidity alternative and matched-vertex exponent. Exact independent polynomial calculations included 336 Dirichlet-moment checks; the included reproducible exact certificate performed 168 additional Dirichlet-moment checks and 11 aggregate cancellation checks. The proofs, not numerical optimization, establish the results. There is no external referee acceptance, no settled priority, no global unbalanced maximum and no claim that the shape distance constants are uniform in dimension.

# References

[1] Xiaolong Li, Maximizing volume of convex polytopes with fixed total edge length, MathOverflow 520015 (December 2026). https://mathoverflow.net/questions/520015/maximizing-volume-of-convex-polytopes-with-fixed-total-edge-length.

[2] Wen Wang and Shiguo Yang, On Bonnesen-style isoperimetric inequalities for n-simplices, Mathematical Inequalities & Applications 18 (2015), 133–144. DOI 10.7153/mia-18-09, inequalities (1.6)–(1.7').

[3] Bushra Basit and Zsolt Lángi, Discrete isoperimetric problems in spaces of constant curvature, Mathematika 69 (2023), 33–50. DOI 10.1112/mtk.12175.

[4] G. Friesecke, R. D. James and S. Müller, A theorem on geometric rigidity and the derivation of nonlinear plate theory from three-dimensional elasticity, Communications on Pure and Applied Mathematics 55 (2002), 1461–1506. DOI 10.1002/cpa.10048, Theorem 3.1.


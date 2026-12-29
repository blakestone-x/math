---
title: "Complete local stability classification of regular simplex products under total edge length"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We classify local volume optimality of every common-edge orthogonal product of regular simplices among arbitrary convex geometric realizations of its face lattice at fixed total genuine edge length. An explicit scalar criterion controls the full signed multiaffine Hessian; genuine product deformations realize every predicted instability, including quartic and cubic boundary cases. For combinatorial cubes, the exact local transition occurs between dimensions four and five. A separate exact frustum construction disproves global optimality for every product with an interval factor in dimensions four and higher."
---

# Context and contribution

The fixed-total-edge-length maximum-volume problem for convex polytopes includes the three-dimensional Melzak conjecture and its higher-dimensional extension [1]. Classical regular-simplex inequalities and affine parallelotope maximization, and the 3D parallelohedron result of Kadlicskó–Lángi–Lyu [2], must be distinguished from arbitrary nonparallel convex polytopes with the same combinatorics. Valfells [3] studies three-dimensional local Melzak perturbations; the need to enforce planarity is important. Our approach uses the signed multiaffine vertex functional for a necessary upper bound in the negative Hessian direction, and explicitly realizable affine-facet-preserving deformations in all positive and null cases. We classify all common-edge regular simplex products locally, not unrestricted global maxima. The earlier sharp simplex-prism and product moment/stability results supply the facet-carrier volume identity and distinct balanced optimum. We make no definitive priority claim.

# Theorem

Take k ≥ 2 regular unit-edge simplex factors Δ_{m_i}, integer m_i ≥ 1, in orthogonal subspaces V_i of dimensions m_i, total dimension d=sum_i m_i, N=prod(m_i+1), reference product Q, L0=dN/2. Consider convex combinatorial products of same simplex dimensions and fixed total true edge length, sufficiently close with corresponding vertex labels. Put q=min_i m_i, and choose index j with m_j=q. Define

$$
H_j=\sum_{i\neq j}\frac{m_i(m_i+1)}{m_i+1+(m_j+1)(m_j+2)}.
$$

Then Q is a strict local maximum modulo Euclidean similarities, with quadratic deficit/stability, iff H_j<1. If H_j>1, actual convex product-type realizations arbitrarily close have strictly larger fixed-edge-length volume via independently homothetic other factors. If H_j=1, either five intervals (5-cube) or three tetrahedral factors (dimensions 3,3,3), both actual locally unstable (cube quartic from prior, tetra-product cubic below). Thus exhaustive classification: 
- k=2, factor dimensions q ≤ m: strict local maximum iff m ≤ q+1, unstable iff m ≥ q+2.
- k ≥ 3, if smallest dimension q ≥ 4, always unstable. For q1,2,3 the explicit H criterion equivalent, equality cases above.
In addition, exact Hessian inertia of signed multiaffine vertex-functional in all dimensions is given below. Higher-order positive modes of signed Hessian need not satisfy true facet constraints; actual instability uses singleton modes with explicitly realizable deformations, not unconstrained inference.

# 1. Volume and edge Hessian

Centered regular unit-edge simplex Δ_m in V has vertices v_a with sum_a v_a=0, sum v_a v_aᵀ=I/2, unit edge frame sum_{a<b}(v_a−v_b)(v_a−v_b)ᵀ=(m+1)I/2. Uniform simplex coordinate covariance w_m I with w_m=1/[2(m+1)(m+2)] by barycentric moments; uniform vertex covariance W_m I with W_m=1/[2(m+1)], ratio W_m/w_m=m+2. All means zero.

Let F=Id+φ be multiaffine interpolation of labeled nearby vertices, φ(x) expansion in subsets S⊂[k] as tensors a_S applied multilinearly to (x_i)_{i in S}, constant for empty S. Fix orthonormal bases and identify tensor coefficient norms as Frobenius. Signed normalized volume V(F)=E_Q det DF, where divide actual integral by Vol(Q). This is the actual volume ratio by the facet-carrier degree argument: multiaffine interpolation maps each boundary face into its corresponding convex face (as a convex combination of corresponding vertices), and is homotopic there to a face-preserving PL homeomorphism from barycentric subdivision of the common face lattice. Such a boundary homeomorphism extends by coning from interior points. The signed Jacobian integral therefore equals signed volume, with sign positive near the identity. No injectivity assumption on the interpolation is needed. V positive and L edge sum smooth for arbitrary nearby labeled arrays, even nonplanar. For F_t=Id+tφ, A=Dφ, determinant expansion V′=E tr A, V″=E[(tr A)^2−tr A²].

For block derivative A_i:V_i→⊕V_j independent of x_i, edge perturbation A_i u along reference unit edge u at other factor vertices. For length, first derivative ⟨u,A_i u⟩, second ||A_i u||²−⟨u,A_i u⟩². Each fibre i number N_i=N/(m_i+1). Frame and centered multiaffine means give:
 dL′/L0=sum_i E_vertex tr(A_{ii})=E_Q tr A.
For a rectangular map M:V_i→total space with diagonal output block M_{ii}:V_i→V_i, define the nonnegative edge correction

$$
q_i(M)=\|M\|_F^2-\frac{2}{m_i+1}\sum_{u\in\mathcal{E}_i}(u^T M_{ii}u)^2,
$$

where E_i is the set of oriented unit edge vectors (one orientation per edge). Then dL″/L0=sum_i E_vertex q_i(A_i), because d/L0=2/N and N_i frame factor. With J=log V−d log(L/L0), J′=0 and
 J″=E[(tr A)^2−tr A²]−(E tr A)^2−sum_i E_vertex q_i(A_i)+(E tr A)^2/d.

For each proper subset T, each tuple α of orthonormal basis coordinates on factors in T, define matrix M_{T,α} with block column i not in T equal tensor a_{T∪{i}} contracted with basis tuple α in T (input free in V_i), block column i in T zero. Then A(x)=sum M_{T,α} x_{T,α}, products of coordinates across T. Distinct terms orthogonal under both product distributions by zero means and covariance scalar; weights w_T=prod_{j in T}w_{m_j}, W_T=prod W_{m_j}, R_T=W_T/w_T=prod(m_j+2). Separate affine T=empty. For nonempty T each tuple contribution is
 w_T[(tr M)^2−tr M²−R_T sum_i q_i(M_i)]
where M_i denotes block column. All identities exact, recurrence of same tensor across distinct T handled next.

# 2. Exact D/E block decomposition and nonlinear inertia

For each tensor a_S with |S| ≥ 2, split output factor V_i into D type if i in S and E type if i not in S. A D tensor appears once as diagonal block M_{ii} for T=S\{i}, and in |S|−1 off-diagonal derivative blocks of input j in S\{i}, output i in T′=S\{j}. In those off-diagonal blocks the opposite column i belongs to T′ and is zero. Hence no trace(M²) cross and no D/E cancellation; q for entirely off-output block simply Frobenius squared, so off-occurrence penalty is −W_{S\j}||a_{S,i}||². Reshaping tensors across input slots preserves norm. Relative to diagonal-occurrence weight w_T, sum these penalties by
 β_i(T)=sum_{j in T} W_{(T∪i)\j}/w_T = R_T sum_{j in T}(m_j+1)/(m_i+1) = B_T/(m_i+1),
 B_T=R_T sum_{j in T}(m_j+1).
Thus exact D quadratic block for fixed T,α, with B_i=M_{ii} endomorphism V_i for i not in T, is
 w_T[(sum tr B_i)^2 −sum tr(B_i²) −R_T sum q_i(B_i) −sum β_i(T)||B_i||²].
These blocks have disjoint D tensor coefficients: diagonal occurrence fixes S,out i and α across remaining factors.

Decompose B_i=c_i I+S_i+K_i with S_i symmetric traceless, K_i skew. q_i(B_i)=q_i(S_i)+||K_i||², because frame scalar cancels and mixed scalar-S terms zero via sum uᵀS_i u=0. Here q_i(S_i) ≥ 0 by per-edge Cauchy. tr(B_i²)=m_i c_i²+||S_i||²−||K_i||²; norm²=m_i c_i²+||S_i||²+||K_i||². Therefore S_i contributes negative definite −(1+β)||S_i||²−R_T q_i(S_i), and K_i negative −(R_T+β−1)||K_i||² since R_T ≥ 3. Scalars contribute
 w_T[(sum m_i c_i)^2−sum m_i(1+β_i)c_i²].
Change variables z_i=√[m_i(1+β_i)] c_i. Scalar form congruent to w_T[(v dot z)^2−||z||²] with squared norm

$$
H_T=\sum_{i\notin T}\frac{m_i(m_i+1)}{m_i+1+B_T}.
$$

 Hence one positive eigenmode iff H_T>1, one null iff equal1, all other scalar modes negative. Positive/null direction proportional c_i=1/(1+β_i). Each tensor tuple α has same inertia, multiplicity prod_{j in T}m_j.

E-only blocks: each nonzero off block has input i not in T, output j not in T,i != j. Trace zero, q_i subtracts Frobenius norm, tr M² pairs opposite blocks. For unordered pair (i,j), contribution −||M_{ij}+M_{ji}ᵀ||²−(R_T−1)(||M_{ij}||²+||M_{ji}||²), strictly negative for nonzero; weights w_T positive. Sum over all T and α strictly negative for any E coefficients, since each appears in a derivative. No cross with D: any D off row j in T, opposite column j zero; diagonal vs E trace separates. Thus exact nonlinear signed Hessian positive index sum_{empty != T proper:H_T>1}prod_{j in T}m_j; extra null index sum_{H_T=1}prod m_j; all other nonlinear negative.

Affine: Tempty weight1, general matrix M. Form (tr M)^2/d−tr M²−sum q_i(M_i). Off-block pairs −||Mij+Mjiᵀ||²; diagonal decomposition as above with β0,R1, each traceless symmetric strictly negative, skew zero, scalar form (summ_i c_i)^2/d−sum m_i c_i² ≤ 0 equality iff equal all c_i. Thus kernel precisely M=cI+global skew (translations separately zero). Exact signed inertia proven.

# 3. Strict local maximum and actual instability criterion

H_T strictly decreases when T enlarged by a factor while proper: B_T increases strictly (R factor>1 and sum grows), fewer positive summands. Hence all nonlinear blocks strictly negative iff all singleton H_{ {j} }<1. Affine only similarities null. For nearby actual F, remove translation, mean derivative B=E DF near I; polar B=R S SPD S proper orthogonal R, rotate outputs Rᵀ and scale d/tr S. Normalized F remains close and same J, mean derivative symmetric trace d, i.e. fixed linear slice constant translation0 and symmetric traceless affine perturbation. Hessian negative definite on slice, Taylor smooth gives J deficit ≥ c∑||a_S||². At fixed total edge length L0 normalized scale differs by quadratic O(||a||²) since L′=0 on slice, so local labeled vertex/Hausdorff distance modulo rigid motion  ≤ C sqrt(volume deficit). This is valid for all actual nearby products, no realizability assumptions needed in negative proof.

If singleton H_j>1, take nonzero affine g on Δ_{m_j} with vertex mean0, and scalar c_i=1/(1+β_i({j})) for i != j. Let F_j(x)=x_j, F_i(x)=(1+α c_i g(x_j))x_i for i != j, α sufficiently small. Its only nonlinear direction tensors exactly desired D scalar modes for T={j}, tuple coefficients from g, hence J″>0. Actual geometric realizability: each other simplex facet inequality ell_i(x_i) ≤ b becomes ell_i(y_i) ≤ b(1+α c_i g(y_j)), affine in output coordinates; chosen j factor inequalities unchanged. Positive scale yields homeomorphism between Q and intersection of these inequalities, carrying all named product facet intersections bijectively. Thus convex product face lattice, genuine edges, no extra facets. Normalize uniformly to L0; J improvement yields actual increased volume. No assumption that arbitrary higher-T signed positive directions realizable; whenever any positive T exists a singleton provides actual witness.

# 4. Equality singleton classification and actual instability

For singleton j, B=(m_j+1)(m_j+2), summands f_B(m)=m(m+1)/(m+1+B) strictly increasing in m>0, strictly decreasing in B. If m_j minimal q, its H_j is maximal: compared larger excluded index m_h, all common summands larger/equal, and additionally includes m_h instead of q, larger under smaller denominator. Thus only test minimal q.

k=2, remaining dimension m ≥ q: H<1 iff m²<q²+3q+3. This RHS strictly between (q+1)² and (q+2)², so strict local max iff m ≤ q+1, unstable iff m ≥ q+2, equality impossible.

k ≥ 3: at least two summands each f_B(q)=q/(q+3). If q ≥ 4, sum>1. If q1, B6, m ≥ 3 term>1; otherwise m1 term1/4,m2 term2/3. Equality 3n1+8n2=12 only n2=0,n1=4 among nonnegative integers (n2 ≤ 1), i.e. five intervals. If q2,B12, m ≥ 4 term>1; m3 term3/4 plus another m2 term2/5 >1, so equality only if all remaining2, then H=2(k−1)/5 cannot equal1. If q3,B20, each term ≥ 1/2, equality iff exactly two others both m3 (three tetrahedral factors). Thus equality only 5-cube or (3,3,3).

For the 5-cube, the homothetic frustum height optimization below gives actual quartic instability: normalized ratio 1+(21/5)p⁴+O(p⁶)>1. For three tetrahedral factors, choose j one, all c_i equal (β_i=5) so simply common homothety of other two factors by 1+αg(y) (constant multiplier absorbed α). Choose affine g vertex values (3,−1,−1,−1), mean0. Remaining product dimension m=6, vertices constant radius R. Horizontal edge length sum constant by average scale. Each edge along chosen tetra at fixed other vertices has length sqrt(1+α² R²(g_a−g_b)²), so L(α) even, no cubic. Volume ratio E(1+αg)^6. Since singleton H=1, normalized quadratic term zero as Hessian, first linear zero. Uniform Dirichlet tetra barycentrics give E g³=6 h_3(g)/(4 dot 5 dot 6)=2 sum_a g_a³/(4 dot 5 dot 6) when sum_a g_a=0 (Newton identity h3=p3/3). The sum is 24 ⇒ E g³=2/5. Cubic coefficient binom(6,3)*(2/5)=8, positive, unaffected by normalization (L even and volume first term zero). Thus normalized ratio 1+8α³+O(α⁴)>1 for small α>0. Actual convexity and same product face lattice via singleton affine inequalities proven above. Hence equality also locally unstable; classification complete.


# Frustum supplement: 1. Exact family and all d ≥ 4 global counterexamples with interval factor

Let Q0 be orthogonal product of regular centered unit side simplices, total dimension m=d−1, N0 vertices. Every vertex has same norm R, R²=sum_j m_j/[2(m_j+1)] (standard regular simplex circumradius), and Q0 has N0 m/2 edges. Set r=4R²=sum_j 2 m_j/(m_j+1)  ≤ m, equality iff all these factors are intervals (cube case).
For 0<p<1 and h>0, let P be convex hull of (1−p)Q0 at height0 and (1+p)Q0 at height h, centered and with corresponding vertices aligned. Scale interpolation a(z)=1−p+2pz/h>0. P={(a(z)u,z):u in Q0,0 ≤ z ≤ h}; this is convex because each inequality for Q0 gives affine inequality in (x,z). All corresponding facet intersections preserve product face lattice: positive scale gives a bijection with product carrying each individual facet and their intersections; inequalities nonredundant, no extra facets. Thus P genuinely combinatorial Q0×interval, with precisely true product edges.
Horizontal edges total N0 m (mean base scale1); vertical corresponding edges each length sqrt(h²+4p²R²)=t. Hence L=N0(m+t). Volume by cross-sections =Vol(Q0) h I_m(p), where
 I_m(p)=1/2 ∫_{−1}^1 (1+pu)^m du=sum_{j even} binom(m,j)p^j/(j+1).
Common-side regular product Q0×[0,1] has L0=N0(m+1)=N0 d, volume V0=Vol(Q0). Scale P uniformly to same L0: exact volume ratio

$$
\Phi_m(p,t)=\sqrt{t^2-rp^2}I_m(p)[\frac{d}{m+t}]^d,\quad t>\sqrt{r}p.
$$

This is decreasing in r at fixed p,t. Thus all global counterexamples for the cube worst r=m extend to every factor list containing interval in same total dimension.

For d=4 (m=3), choose p=19/20,t=5/2, r=3. h>0. Exact rational Φ²=3361236815872/3349357515625>1. For d=5 (m=4), same p,t,r=4 gives Φ²=186034206964353/110286793479200>1. For d ≥ 6, m ≥ 5, fix h=1 and let p→0. Then t=sqrt(1+rp²)=1+(r/2)p²+O(p⁴),
 Φ=1+[m(m−1)/6−r/2]p²+O(p⁴) ≥ 1+[m(m−4)/6]p²+O(p⁴), strictly >1 for sufficiently small p. This proves all d ≥ 4 global suboptimality and all d ≥ 6 local suboptimality. The exact rational comparisons have p<1, so no degenerate pyramid is used.

# Frustum supplement: 2. Dimension five local suboptimality

For fixed p, optimize t: derivative log Φ in t is t/(t²−rp²)−d/(m+t). Positive root solves m t²−m t−d r p²=0, unique maximum t=(1+sqrt(1+4dr p²/m))/2 (ratio zero at lower boundary and decays at infinity). In d5 cube m=r=4, put y=p² and t(y)=(1+sqrt(1+20y))/2. Exact
 Φ=sqrt(t²−4y)(1+2y+y²/5)(5/(4+t))^5.
Taylor t=1+5y−25y²+O(y³); h²=1+6y−25y²+O(y³); h=1+3y−17y²+O(y³); denominator factor inverse of (1+y−5y²+O(y³))^5. Thus Φ=1+(21/5)y²+O(y³)>1. The exact expansion is: 1+21y²/5−192y³/5+O(y⁴). h→1, p→0 and scale→1, so genuinely arbitrarily close combinatorial cubes with higher volume. If r<4, quadratic coefficient >0 already at h=1. Therefore every factor list with interval d ≥ 5 locally unstable. For d4 with r<2, local quadratic instability also follows; r ≤ 3, all global unstable. No claim d3 global.

# Frustum supplement: 3. General simplex-factor deformation and broad dimension criterion

Choose any factor regular centered unit simplex Δ_q, q ≥ 1, from product, and let other factors Q0 have total dimension m ≥ 1, N0 vertices, common norm R. Let g affine on Δ_q with vertex values g_a summing zero and not all zero. For small α real, a(y)=1+α g(y)>0, define P_α={(a(y)u,y):u in Q0,y in Δ_q}. Same affine inequality argument preserves all product facets and face lattice. Volume ratio before rescaling = E_{uniform y}a(y)^m =1+α² binom(m,2) E g²+O(α³). Dirichlet barycentrics give E g²=sum_a g_a²/[(q+1)(q+2)] using sum_a g_a=0.
Horizontal total edge length unchanged at N0 m(q+1)/2 since average a at vertices is1. Each edge along Δ_q at fixed u has length sqrt(1+α² R²(g_a−g_b)²), because simplex edge length1 and orthogonal coordinate blocks. Sum over N0 vertices and pairs a<b. Identity sum_{a<b}(g_a−g_b)²=(q+1)sumg_a². Thus
 L(α)=L0+α² N0 R²(q+1)sumg_a²/2+O(α⁴), L0=N0(q+1)(m+q)/2.
Normalized scale to fixed L0 gives exact second-order expansion
 (Vol(P_α)/Vol(P_0))(L0/L(α))^{m+q}
 =1+α² sumg_a² [m(m−1)/(2(q+1)(q+2))−R²]+O(α³).
Strict positive coefficient implies regular common-edge product not a local maximizer. This criterion allows any family with suitable dimension/radius ratio, not merely simplex prisms or cubes. E.g. k equal simplex factors of dim q, m=(k−1)q and R²=m/[2(q+1)], so criterion becomes (k−2)q>3. Every such list locally unstable. If coefficient  ≤ 0, this deformation alone does not prove local maximum; other directions may improve.



# Geometric local topology and scope

The classification may equivalently be read locally in Hausdorff distance among polytopes with the prescribed combinatorial product. For nearby polytopes with the same vertex count, a strict exposing functional for each reference vertex ensures a corresponding vertex near it; every nearby vertex lies near the reference polytope, and the disjoint neighborhoods already account for all vertices. To preserve edge correspondences, choose a functional strictly exposing each reference edge, perturb it by a vanishing amount to be orthogonal to the new endpoint difference, and use the strict finite gap to the remaining vertices. Thus each reference edge persists between its corresponding endpoints. Both combinatorial types have precisely Nd/2 edges, so these are all edges. Both combinatorial products are simple polytopes, so the graph isomorphism extends uniquely to a face-lattice isomorphism by the Blind–Mani theorem, with Kalai's proof [4]. Thus the corresponding vertex labels identify the required facets. Alternatively the labeled local statement alone suffices for each explicitly constructed family. The positive/null mode counts concern the signed labeled vertex functional; not every higher-order mode is asserted to realize a convex product.

# Verification and prior

Two independent internal proof audits reconstructed the complete product-Hessian classification, including the rectangular simplex edge-frame calculation, D/E tensor re-indexing, scalar inertia, true geometric realizability and both exceptional cases. One independently compared seven full exact rational Hessians and checked 10,631 factor lists with 1,037,698 exact subset comparisons. The other independently compared 468 exact integer tensor fields over 13 factor tuples. Further independent cold audits checked the cube/frustum components and exact quartic perturbation. The included exact standard-library Python certificate independently checks 3,393 factor lists and 175,150 comparisons, the dimension-four/five rational counterexamples, and both exceptional higher-order coefficients. Exact computations supplement the analytic proof, not replace it. The references establish the classical 3D parallelohedron result, ordinary affine case and local-perturbation context, but do not justify claiming the unrestricted global Melzak conjecture. The new theorem concerns the local classification within each combinatorial product class and explicit interval-product counterexamples. No external peer review or settled originality is claimed.

# References

[1] Xiaolong Li, Maximizing volume of convex polytopes with fixed total edge length, MathOverflow 520015 (December 2026). https://mathoverflow.net/questions/520015/maximizing-volume-of-convex-polytopes-with-fixed-total-edge-length.

[2] Kadlicskó, Lángi and Lyu, On the edge densities of normal, convex mosaics, arXiv:2312.08050v3, Theorem 3, regular cube among three-dimensional parallelohedra. https://arxiv.org/abs/2312.08050.

[3] Valfells, Minimizing edge-length polyhedrons, arXiv:2304.10017, local 3D Melzak perturbations and planarity issue, §3.2. https://arxiv.org/abs/2304.10017.


[4] G. Kalai, A Simple Way to Tell a Simple Polytope From its Graph (1988), proof of the Blind–Mani theorem. https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Kalai2.pdf.

# Besau–Gusakova–Thäle Open Problem 5.5: all nonnegative facet-moment orders for block-beta polytopes, exact phase switching and disappearance of logarithms

Internally audited theorem, 28 December 2026; two independent cold mathematical/source audits and director reconstruction passed. Primary Besau, Gusakova and Thäle, “Random polytopes in convex bodies: Bridging the gap between extremal containers”, arXiv2411.19163v1, https://arxiv.org/pdf/2411.19163 §5 pp33–35, especially Open Problem 5.5 p35: determine asymptotic expected T-functional as function of real a,b. Definitions T_{a,b}(P)=Σ over facets F of h(F)^a vol_{d−1}(F)^b, with h supporting-hyperplane distance to origin (standard convention, reference T1,1/d=volume if origin inside). Our result also works if h denotes literal distance to facet, since lower bounds in construction hold for distance to supporting plane and upper by bounded container. This resolves all a≥0,b≥0 and β_i>−1, not negative a or negative b. Additionally a≤−1 produces infinite expectation under supporting-hyperplane-distance convention for any fixed b (proof below). No claim full real-parameter question.

Exact prior: the public repository already includes Dec26 BGT Conjectures5.1,5.2,5.4 and weighted curved-product unification, including all face orders and cap-witness packing. These were located by live source-ID search prior to work. The present proof explicitly refines that known unweighted packing mechanism; new result the facet-size moment phase transition, not b=0 or standard surface area b=1. Single-block beta T-functional exact integral already Kabluchko, Temesvari, Thäle, arXiv1707.02253 Theorem 2.11 (bounded beta; Theorem 2.13 concerns beta-prime), https://arxiv.org/abs/1707.02253, and sphere/general density Hoehner–Li–Roysdon–Thäle 2023/24 DOI10.1002/mana.202200495. No new single-block exponent claim. Current direct indexed source-ID + T-functional, exact block-beta moment search, WRS/Diderot/Hexagon/LTS queries found source and those classical prior results, no matching multiblock formula. Independent source/prior checks passed; current WRS/Diderot/Hexagon/LTS indexed exact source checks found no matching multiblock formula. External priority remains provisional.

## 1. Statement and phase diagram

Let m≥1,d_i≥1, d=Σd_i≥2 fixed, K=∏ B_2^{d_i}. Let μ be product probability measure with block density proportional to (1−||x_i||²)^β_i, each β_i>−1. P_N convex hull of N independent μ points, N≥d+1. Define
   u_i=(d_i+1)/2, p_i=(d_i−1)/2=u_i−1,
   A_i=β_i+u_i>0, r_i=p_i/A_i=(d_i−1)/(d_i+1+2β_i),
   r_+=max r_i, r_−=min r_i, q=# {i:r_i=r_+}.
Here 0≤r_i<1. For every fixed a≥0 and b≥0, as N→∞,
   E T_{a,b}(P_N) ≍
      N^{r_+}(log N)^{q−1},   b=0;
      N^{(1−b)r_+},           0<b<1;
      1,                     b=1;
      N^{(1−b)r_−},           b>1.                         (1)
Constants may depend on all fixed parameters. In particular the logarithmic multiplicity of maximally adjusted blocks vanishes for every fixed b>0, even tied r_i. At b=1, surface-area-like moment constant order, and for b>1 dominance reverses to the block with smallest adjusted dimension ratio. If a one-dimensional factor exists r_−=0 so the b>1 moment stays of constant order. No exact leading coefficient or uniformity as b→0,1 or β→−1.

Proof is by geometric cap witnesses, but weighted facet volume requires tracking each radial depth separately. Write for a depth tuple δ=(δ_i),
   T(δ)=∏δ_i^{A_i},     S(δ)=∏δ_i^{u_i}/min_i δ_i,
   C(δ)=∏δ_i^{−p_i}.
Fix sufficiently small δ0>0, and a fixed large base B>1, using tuples δ_i=δ0 B^{−j_i}, j_i nonnegative integers. B may be enlarged by absolute fixed constants after local lower patch size chosen.

## 2. Elementary geometry and probability

For each block choose a unit direction v_i (in dimension1, one of ±1). The cap {x_i∈B_i:1−v_i·x_i≤t} has μ_i mass ≍min(t,1)^{A_i} uniformly t>0, by integrating the transverse beta density, which gives projected density proportional to (1−s²)^{β_i+(d_i−1)/2}. Exponent is >−1. For t≤1 integrate distance 1−s, factor 2−t bounded; t≥1 saturation. This is the source's block cap comparison, not new.

Let x_i=(1−δ_i)v_i, and L_i scale by δ_i in radial direction v_i and √δ_i in the perpendicular directions. Write L=⊕L_i. For all z with ||z||≤ε fixed sufficiently small, y=x+Lz lies inside K and each block radial boundary deficit 1−||y_i|| is comparable to δ_i, uniformly δ_i≤δ0. Indeed in orthogonal local coordinates,
   1−||y_i||² = 2δ_i(1−z_rad)−δ_i²(1−z_rad)²−δ_i||z_tan||²,
bounded above/below by positive constants times δ_i. Thus any fixed small positive-volume patch in this z-ball has μ mass ≍det L ⋅∏δ_i^{β_i}=T(δ), because det L=∏δ_i^{u_i}. This holds for negative β_i too. In addition, any product of directional caps {D_{v_i}≤C δ_i} has mass ≤C' T(δ), and lies in x+L B_d(C'') (constant radius): radial coordinate (y_i·v_i−(1−δ_i))/δ_i bounded, tangential norm²≤2D_{v_i}≤C δ_i. This is the key clipped-box mass estimate; no pointwise density bound at boundary needed. Finally the maximal (d−1)-Jacobian of L is S(δ), product of all singular values except smallest. For a unit normal w to a (d−1)-plane the exact Jacobian is det L ||L^{-T}w||, by exterior product or orthogonal basis determinant.

## 3. Upper bound from deterministic witnesses at every depth tuple

A facet has supporting outward cap with normal block vectors w_i v_i, w_i≥0, Σ w_i²=1, and cap height h>0 measured inward from K's supporting hyperplane. Sample points lie in interior a.s., so height positive. Set δ_i^*=min(h/(4m w_i),δ0), interpreting zero w as capped. Then Σw_i δ_i^*≤h/4. Choose grid depths δ_i≤δ_i^*<B δ_i. Choose deterministic angular nets for each tuple, on each unit sphere, spacing covering radius η√δ_i with η sufficiently small and cardinality O(δ_i^{−p_i}) (standard elementary sphere packing; in dimension1 use both signs exactly). Choose directions v_i' in nets within η√δ_i of the actual v_i; if w_i=0 arbitrary.

Define witness E=x'+L' B_d(ε) for x_i'=(1−δ_i)v_i', L' as in §2. This patch lies strictly inside true outward cap. In fact for y_i=x_i'+L_i'z_i with ||z||≤ε,
   1−v_i·y_i
     =1−(1−δ_i+δ_i z_rad)⟨v_i,v_i'⟩−√δ_i⟨v_i,z_tan⟩
     ≤ δ_i[1+ε+Cη²+Cηε]≤2δ_i,
using 1−⟨v_i,v_i'⟩=||v_i−v_i'||²/2≤η²δ_i/2 and ||projection of v_i orthogonal v_i'||≤η√δ_i. Thus summed weighted deficit≤h/2<h. Patch E has mass ≥cT(δ).

Conversely cap is contained in fixed enlarged F=∏{D_{v_i'}≤L_0 δ_i} for L_0 sufficiently large. If δ_i^* uncapped and w_i>0, any point in cap has D_{v_i}≤h/w_i=4mδ_i^*≤4mBδ_i. Then ||y_i−v_i||²≤2D_{v_i}=O(δ_i); using ||v_i−v_i'||≤η√δ_i,
   D_{v_i'}=D_{v_i}+(v_i−v_i')·y_i
           =D_{v_i}+(v_i−v_i')·v_i+(v_i−v_i')·(y_i−v_i)
           ≤Cδ_i.
If capped (including w_i=0), δ_i=δ0 (top grid value) and choosing L_0≥2/δ0 handles whole block. Hence μ(F)≤C T(δ), F⊂x'+L' B_d(C1), and every facet vertex lies in F. A simplex with d vertices there has area ≤C S(δ), by the maximal (d−1)-Jacobian. Since a,b≥0 and h(Facet) bounded by container diameter, facet weight ≤C S(δ)^b.

For each δtuple there are ≤C C(δ) deterministic direction choices. Every true facet's d sample indices are among one F and all remaining N−d avoid its corresponding strict cap witness E. Overcount by summing over all choices and all d-index sets; general position a.s. follows from absolute continuity. Independent sample indices give probability at most μ(F)^d(1−μ(E))^(N−d)≤C T(δ)^d exp(−c N T(δ)) for N≥2d. E,F need not be disjoint; the index sets are disjoint. Nonnegative countable sum legitimate by Tonelli. Thus
   E T_{a,b}(P_N) ≲ Σ_{j∈N_0^m} C(δ) S(δ)^b (N T(δ))^d e^{−c N T(δ)}.        (2)
This refines earlier unweighted cap witnesses, no dependence on which cap realizes a facet, no measurability problem from choices. Canonical depth discretization all scales accounted.

## 4. Matching lower bound via local random facet events

For every depth tuple δ, select in each unit sphere a maximal separated net with separation L_1√δ_i, giving ≥c δ_i^−p_i distinct directions when δ0 small (dimension1 use both signs). L_1 fixed sufficiently large depending on patch geometry; can ensure L_1√δ0 small in dimensions≥2. Form product centers x=(1−δ_i)v_i as above and L. Around each center, use scaled orthogonal coordinates z. Let w0 be unit vector whose block components are v_i/√m in radial scaled coordinates. Fix d affinely independent vertices of a small (d−1)-simplex whose affine hyperplane is w0·z=0 and all vertices have ||z||≤ε/2. Choose d small disjoint full-dimensional Euclidean balls around those vertices contained in ||z||≤ε. The radii may be chosen uniformly over all choices of physical directions, by rotation in each block. For arbitrary one point in each ball, the d points remain affinely independent, their scaled simplex area bounded below by c>0, and their unique affine hyperplane has unit normal w close to w0 and intercept t close to0; choose sign w·w0>0. This follows from continuity of simplex minors and normalized normal at a fixed nondegenerate simplex. In particular each radial component a_i=w_i·v_i≥1/(2√m)>0 and each tangent part b_i bounded by small constant.

Physical plane normal before normalization is ν_i=a_i v_i/δ_i+b_i/√δ_i, since plane equation ν·(y−x)=t. Define outward cap by ν·(y−x)≥t. The unnormalized support deficit of this plane is
   Σ_i (||ν_i||−ν_i·x_i)−t
   =Σ_i [a_i + (a_i/δ_i)(√(1+δ_i||b_i||²/a_i²)−1)]−t ≤C.
Every block support deficit ||ν_i||−ν_i·y_i nonnegative. Thus for y in this cap, 1−(ν_i/||ν_i||)·y_i ≤ C/||ν_i|| ≤ C δ_i. The block normal ν_i/||ν_i|| differs from v_i by O(√δ_i), by radial component≥c. The same angular comparison as §3 implies cap contained in a fixed enlarged product F=∏{D_{v_i}≤C' δ_i}. Enlarge constant to include all d patches. This F is deterministic for the center even though its random sample plane varies. μ(F)≤C T(δ). Physical simplex area equals scaled area times det L ||L^{-T}w||≥c S(δ), since w has strictly positive radial coefficient in the smallest-δ block. Distance plane to origin equals |ν·x+t|/||ν|| ≥c, since ν·x=Σ a_i(1−δ_i)/δ_i≥c/min δ_i while ||ν||≤C/min δ_i and |t| bounded. Fix δ0 sufficiently small. Hence facet weight ≥c S(δ)^b for all a,b≥0.

Each physical patch has mass ≥c T(δ) by §2. Consider event exactly one sample point in each of d patches and all other N−d outside F. By independence probability equals (N)_d ∏patch masses ⋅(1−μ(F))^(N−d). Whenever T(δ) sufficiently small, ≤1/(2C), this is bounded below c (N T)^d exp(−C'NT); (N)_d≥c N^d for N≥2d and log(1−p)≥−2p for p≤1/2. On event the sample plane's outward cap contains none of the other samples; chosen points form facet (a.s. full dimension and general position). No other condition is required. All events can be summed for expectation if each resulting facet counted at most once. The d patches associated to each center lie within x+L B(ε). For different angular centers of the same tuple, these neighborhoods are disjoint: one block directions separated L_1√δ_i, center separation (1−δ_i)L_1√δ_i, perturbation each ≤ε√δ_i. Across different depth tuples, at least one block radial boundary deficit differs by factor ≥B; all patch deficits comparable to specified δ_i by explicit §2, so choose B greater than ratio of those fixed comparability constants, ensuring disjoint patch unions. Thus one set of d sample vertices cannot witness two different events. No independence of different centers required. We obtain
   E T_{a,b}(P_N) ≳ Σ_{j:T(δ)≤c0} C(δ) S(δ)^b (N T(δ))^d e^{−C N T(δ)}.      (3)
In particular only tuples near T≈1/N will be needed. This lower bound controls actual positive-size facets, not just exposed vertices.

## 5. Evaluate the multidimensional geometric sum

With j_i≥0, up to fixed δ0 factors,
   T=B^{−∑ A_i j_i},
   C S^b=B^{∑(p_i−b u_i) j_i+b max j_i}.
Cover N_0^m by all m! order cones j_{π1}≥⋯≥j_{πm}≥0 (ties harmless). Set integer gaps z_k=j_{πk}−j_{π,k+1}≥0, j_{π,m+1}=0. For prefix S_k={π1,…,πk}, define a_k=Σ_{i∈S_k} A_i and b_k=Σ_{i∈S_k} (p_i−b u_i)+b. Then ∑ A_i j_i=Σ a_k z_k and weight exponent=Σ b_k z_k. Let
   θ=max_nonempty S [Σ_{i∈S}p_i−b(Σ_{i∈S}u_i−1)]/Σ_{i∈S}A_i,
   q_θ=max # maximizing prefixes in an order cone.
One has θ<1≤d because p_i<A_i and Σu_i≥1. For any cone write λ_k=θ a_k−b_k≥0. On slab ℓ≤Σ a_k z_k<ℓ+1, the weight B^{Σ b_k z_k}≤C B^{θ ℓ}B^{−Σ λ_k z_k}, whether θ positive or negative. Count zero-λ variables: if there are q'>0, fixing q'−1 of them gives at most constant possible last values to fit slab, and each selected variable O(1+ℓ); thus ≤C(1+ℓ)^{q'−1} possibilities uniformly after fixing positive-λ variables. Sum over latter using convergent geometric factors B^{−λ z}. If q'=0, the whole sum is uniformly bounded by product geometric sums. In all cases weighted count≤C B^{θℓ}(1+ℓ)^{q_θ−1}, q_θ≥1. Then (2) bounded by
 N^d Σ_{ℓ≥0} B^{−(d−θ)ℓ}(1+ℓ)^{q_θ−1} exp(−c' N B^{−ℓ})
   ≲ N^θ (log N)^{q_θ−1}.
For proof center at floor(log_B N): finer scales decay geometrically since d−θ>0 with at most polynomial factor, coarser scales have exponential exp(−c' B^t) beating any exponential in t. Fixed δ0 constants reabsorbed.

For lower choose one maximizing cone with q_θ zeros. Set all positive-λ gaps to zero; choose q_θ−1 zero gaps freely up to floor[(log_B N)/(2q_θ max a_k)], giving ≳(log N)^{q_θ−1} tuples. Choose remaining zero gap to make Σ a_k z_k lie between log_B N and log_B N+a_k, by taking ceiling of remaining positive amount divided by a_k. Their T≈1/N, satisfy (3) for large N, and weighted factor≈N^θ. This proves general LP formula with log multiplicity.

Finally simplify: singleton ratio θ({i})=(1−b)p_i/A_i=(1−b)r_i, and for |S|≥2,
 θ(S)= [Σ_{i∈S}A_i θ({i})]/Σ_{i∈S}A_i − b(|S|−1)/Σ_{i∈S}A_i.
If b>0, strictly below maximal singleton ratio. Hence all maximizing sets singletons and q_θ=1. For 0<b<1 maximum from largest r_i, for b>1 smallest r_i, at b=1 zero. At b=0, θ=r_+, maximizing sets are arbitrary nonempty subsets of tied maximizers, longest prefix chain q, recovering earlier face order. Equation (1) follows.

## 6. A simple divergent region for negative a (support-plane convention only)
When a≤−1 and b any real fixed, expectation infinite for every N≥d+1. Use d affinely independent reference points strictly inside K on a plane through origin (small regular simplex in a coordinate hyperplane). Nearby tuples form nondegenerate planes with facet area bounded away0 and above by constants. The signed plane offset H varies smoothly with these d points on a neighborhood; translating all d points by common t along fixed reference normal changes H by t times actual normal component ≥c, derivative nonzero. More explicitly use linear coordinate chart for tuples with translation parameter t along this diagonal direction and remaining d²−1 independent coordinates in the complement. For each near-reference complementary coordinate there is an interior t placing plane through zero, and derivative bounded above/below. Keep remaining N−d sample points in a small interior ball strictly on one side of all these planes; probability positive by positive density inside K. Chosen d points thus form facet and area comparable to nonzero constant, sample joint density bounded below on compact neighborhoods. Integral of |H|^a in t diverges near its zero for a≤−1. Hence ET=∞ despite rarity of such planes as N increases. This argument is only for h distance to supporting plane; if literal facet distance is intended, choose reference simplex containing zero strictly in relative interior, and near it projection of zero onto nearby plane remains inside simplex by barycentric continuity, so same equality of distances and divergence actually holds. No extension to −1<a<0 because near-boundary density singularities may matter, nor b<0. 

## 7. Scope
Full nonnegative (a,b) range incl all negative beta >−1 and all fixed block dimensions, exact order and phase transition. Not full Problem5.5 real parameter classification, not exact asymptotic coefficient, not variance/CLT. Prior b=0 and single-block formulas, classical sphere nets and cap packing fully credited. The upper proof refines previous project's unweighted geometric witness by depth vector; lower facet event uses new area lower bound and disjoint selected patch construction. No external acceptance or public edit.

## Complete signed-exponent extension in the original regime

- [All real exponents, exact moment finiteness and phase](Signed-Exponents.md): completes β≥0; negative β only sufficient and excluded regions.

- [Additional negative-beta necessary divergence when θ≥d](Negative-Beta-Divergence.md), two independent cold reviews passed. The signed finite-region gap remains open.

## Standalone manuscript

[Eight-page PDF](Block-Beta-Signed-Facet-Moments.pdf) · [LaTeX](Block-Beta-Signed-Facet-Moments.tex). Independently checked fidelity to the audited proofs and primary sources; full original β≥0 domain, positive powers for all β>−1, and explicit negative-β signed sufficient/divergent regions. No additional theorem count or external review claim.

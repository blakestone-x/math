# Exact exponent phase for uniqueness in the cone Lp Minkowski problem

Sources: Yang, Ye and Zhu, *On the Lp Brunn–Minkowski theory and the Lp Minkowski problem for C-coconvex sets*, arXiv:2204.00860, https://arxiv.org/pdf/2204.00860, Thm5.3/6.2 (uniqueness 0<p<1 and compactly supported data existence p≠0,n), §7 log uniqueness. Ai, Ye and Zhu, *The Lp Minkowski problem for C-close sets: existence and continuity*, arXiv:2609.23962v1, https://arxiv.org/pdf/2609.23962, Problem1.1 (printed p2–3) asks existence and uniqueness for all real p in C-close class; Thm3.1 establishes all finite nonzero measures for 0≤p≤1. Shi–Jin arXiv2612.11868v1, https://arxiv.org/pdf/2612.11868, Orlicz Minkowski Thm4.1 treats strictly increasing concave functions, including p∈(0,1) only. Crucial recent antecedent Zixuan He, *Finite-table characterisations for all real exponents in the cone Lp Minkowski problem*, WRS-P009481-v1 dated Dec14 2026, direct actual full paper https://worldresearchstate.com/research/papers/WRS-P009481/v/1/paper.pdf . Thm2, §4 proves uniqueness for every p≤1, and planar nonuniqueness for p≥2 (p=2 homotheties, p>2 two-facet reflection), and explicitly leaves 1<p<2 without exponent-wide classification. Its finite-table solvability and uniqueness criteria for all p are a distinct characterization conditional on test lists and do not give an exponent interval theorem. We credit these exact precedents prominently. Also Ai–Yang–Ye arXiv:2404.09804, https://arxiv.org/pdf/2404.09804, Theorem5.3 already proves p<q uniqueness and p=q homothety for C-polytopes with a common finite normal set in the dual curvature problem; Theorem5.4 proves p<q uniqueness for C² support functions and positive measures. Their q=n specializations already give these restricted cases of our phase (the factor 1/n in their dual measure is irrelevant to equality). Chen–Tu arXiv2403.00561 has additional smooth results credited in their Section5. Our advance is the unrestricted nonsmooth C-close class, not the first exponent result in smooth/discrete settings.

We prove the sharp universal exponent phase for uniqueness, in every n≥2:
- p<n: two C-close sets with identical nonzero S_{n−1,p} must coincide, without finite-total-mass or compact-support hypothesis on their common measure. This adds the full interval 1<p<n to the known p≤1 results.
- p=n: identical S_{n−1,n} holds if and only if the two sets are positive dilates. Thus uniqueness is exactly projective, and volume normalization restores ordinary uniqueness.
- p>n: for each dimension n≥2 there is a cone and even finite two-atom data with two distinct nonhomothetic C-close solutions; we give explicit parameters in the positive orthant in all dimensions. For n=2 this phenomenon was already shown by He, and his exact planar formula is credited. Our construction extends to every n>2 and supplies universal sharpness; no assertion of nonuniqueness for every cone or datum.
The proof of these results is a stronger radial-Gauss support n-th-moment inequality, and gives a unified signed-p comparison. No new general existence beyond compact support is claimed in this packet; companion extension in development.

## 1. Exact setup and elementary geometric identities

Let n≥2 and C⊂R^n be a closed convex pointed cone with nonempty interior. Its nonpositive polar is C°={u:u·x≤0 all x∈C}. Write Ω=int C°∩S^{n−1}, Λ=int C∩S^{n−1}. A C-close set K is a nonempty closed convex subset of C with 0<V_K:=vol_n(C\K)<∞. This is the actual convention of Ai–Ye–Zhu Problem1.1 and He §1; the original Yang–Ye–Zhu notation is coconvex A=C\K. Write the positive support depth a_K(u)=−h_K(u)=inf_{x∈K}(−u·x) for u∈Ω, and r_K(v)=inf{t>0:tv∈K} for v∈Λ. Let S_K be the surface area measure of K restricted to Ω; it pushes forward Hausdorff (n−1)-measure on boundary points with unique outer normal in Ω. It is finite on each compact subcap (though total mass can be infinite). Define S_{p,K}=a_K^{1−p} S_K, exactly the source with no extra normalization. Scaling K↦λK gives a and r multiplied by λ, V multiplied by λ^n, S_{p,K} multiplied by λ^{n−p}. We will show support depths and radials are positive.

Representation: for any x∈C\K, strict separation gives a unit u with h_K(u)<u·x. If u·w>0 for some w∈C, choose a fixed positive-radius ball contained in int C and translate it repeatedly by large multiples of w. All such balls remain in C and eventually have their u-evaluation larger than h_K(u), producing infinitely many disjoint balls in C\K. Contradiction. Thus u∈C°. Choose u_0∈int C°; perturb u to u+εu_0. Its support upper bound is still ≤h_K(u), since K⊂C and u_0 nonpositive on C; its value on x approaches u·x. Hence for small ε it still separates and lies in int C°. Normalize it. This proves
    K=C∩∩_{u∈Ω}{x:−u·x≥a_K(u)},                 (1)
in particular K+C⊂K. If 0∈K then every a_K(u)=0, yielding K=C and zero covolume, impossible. Since K is closed, b_K=dist(0,K)>0 and the distance is attained.

For unit u∈Ω put γ(u)=min_{w∈C∩S^{n−1}}(−u·w)>0. Evaluation at a nearest point shows
    b_K γ(u) ≤ a_K(u) ≤ b_K.
Consequently every closed supporting face with normal u in γ≥s>0 lies in ball of radius b_K/s; this gives local area finiteness by truncating K, whose ordinary surface area is finite. The area measure restricted to Ω excludes almost all points on ∂C: at a regular boundary point of K lying on ∂C, any supporting normal of C there also supports K; by uniqueness it is the outer normal of K. The supporting plane of C passes through zero, so this normal is on the polar rim, not in Ω. Nonregular boundary points are H^{n−1}-null, since K is full-dimensional (as K+C⊂K, contains a translate of int C).

On the closed polar rim, a_K is zero. Indeed choose a nonzero w∈C with u·w=0. If a_K(u)>0, a small interior ball near the origin lies entirely in {x∈C:−u·x<a_K(u)}; infinitely many disjoint translates along w remain in that slab inside C\K, contradiction. The depth is nonnegative on the closed polar, so zero. This agrees with He §4 and Schneider's C-asymptotic antecedents. No positive cone-volume mass is lost on the rim: for x∈∂K∩int C and its regular normal u (in C° by K+C⊂K), a_K(u)=−u·x>0 since x∈int C and u≠0. By the zero rim depth, u actually lies in Ω.

For v∈Λ, all sufficiently large tv∈K: fix y∈K, then tv−y∈C for t sufficiently large by interiority of v, and use K+C⊂K. The ray intersection is [r_K(v),∞)v, r_K(v)≥b_K>0. From (1) we get
    r_K(v)=sup_{u∈Ω} a_K(u)/(−u·v).              (2)
On each compact subdomain of Λ the denominators have a uniform positive bound for all u in the closed polar sphere (strict interiority and compactness), and a_K≤b_K. Thus r_K is locally Lipschitz on Λ by the supremum formula, and locally bounded. The polar-coordinate formula is
    V_K=(1/n)∫_Λ r_K(v)^n dσ(v).                (3)
The cone boundary outside its interior has n-dimensional Lebesgue measure zero, so no missing volume in (3).

Every ray v∈Λ meets ∂K exactly at r_K(v)v, because any larger point is in int K (adding (t−r_K)v∈int C to K). Conversely every boundary point in int C is such a first radial contact. The radial parametrization x_K(v)=r_K(v)v is locally bi-Lipschitz: direct from local radial Lipschitzness, inverse x↦x/|x| Lipschitz away from zero. It maps surface-null sets on compact patches to surface-null sets both ways. Therefore for a.e. v (σ on Λ) r_K is differentiable and x_K(v) is regular on ∂K, with a unique outer unit normal u_K(v)∈Ω. The differential of x_K along tangent a is r_K a+(D_a r_K)v. The standard radial graph area Jacobian, obtained by taking determinant of the tangential Gram matrix, is J_K=r_K^{n−1}√(1+|∇_S log r_K|²). Its unit normal toward the origin has v-component −1/√(1+|∇_S log r_K|²), by orthogonality to this differential; hence
    J_K(v)= r_K(v)^{n−1}/(−u_K(v)·v), 
    a_K(u_K(v))=−r_K(v)u_K(v)·v.
Applying the area formula on countably many compact Lipschitz patches (or a disjoint partition subordinate to them) gives the exact radial-Gauss cone measure identity, for all nonnegative Borel f on Ω:
    ∫_Ω f(u) a_K(u) dS_K(u)
         = ∫_Λ f(u_K(v)) r_K(v)^n dσ(v).          (4)
Both sides may be infinite for unbounded f; for f=1 they equal n V_K. The surface measure on ∂C contributes nothing to Ω as proved above. In particular ν_K=a_K S_K/(n V_K) is a probability measure on Ω. This is the standard cone-volume/radial Gauss identity specialized to the source's finite covolume class; the proof above handles unbounded non-smooth sets, not only compactly supported facet data.

## 2. Strong n-th moment inequality, signed-p sharp comparison

Let K,L be any two C-close sets in the same cone. Define R=V_L/V_K∈(0,∞), T(u)=a_L(u)/a_K(u)>0 on Ω. At almost every v∈Λ with regular K radial endpoint, (2) evaluated at u_K(v) gives
    r_L(v) ≥ a_L(u_K(v))/(−u_K(v)·v)
           = T(u_K(v)) r_K(v).
Raise to nth power, integrate using (3),(4):
    ∫_Ω T(u)^n dν_K(u) ≤ R.                    (5)
This is the central n-th-moment strengthening beyond the first-power coconvex Minkowski inequality. No derivatives of a Wulff functional or assumptions that arbitrary power mixtures are actual support functions are used.

For every 0<p<n, the concavity of s↦s^{p/n} on (0,∞) gives
    ∫ T^p dν_K ≤ [∫ T^n dν_K]^{p/n} ≤ R^{p/n}. (6)
For p<0 the same function is strictly convex and decreasing, so Jensen reverses the first inequality and monotonicity reverses the second:
    ∫ T^p dν_K ≥ [∫ T^n dν_K]^{p/n} ≥ R^{p/n}. (7)
If the integral is infinite this remains valid; no finiteness of total S_p is needed. At p=0, ln^+T integrable by (5), and the concavity of log gives
    ∫ log T dν_K ≤ (1/n) log∫ T^n dν_K ≤ (1/n)log R,        (8)
with −∞ allowed. Jensen inequalities with possibly unbounded integrands follow by the supporting tangent-line inequality at the finite positive mean of T^n, so the displayed extended versions are justified. At p=n, (5) itself is the endpoint.

Equality when p<n, p≠0, or in (8) (finite equality), forces both equality in (5) and T constant ν_K-a.e. (strict convexity/concavity of the relevant Jensen map). Let that value be λ. Equality of the integral of nonnegative radial gap in (5) implies r_L(v)=T(u_K(v))r_K(v) a.e. By (4), T(u_K(v))=λ a.e. with respect to r_K^n dσ, hence a.e. σ since r_K≥b_K>0. Thus r_L=λ r_K a.e. on Λ and by continuity everywhere. This gives L∩int C=λ K∩int C. Since both are closed and invariant under addition of C, every boundary point in C is approximable by interior cone points in the same set (add εv_0 for fixed v_0∈int C), so L=λK. Conversely homothety gives equality in every displayed inequality.

In source mixed covolume notation
    V_p(K,L)=(1/n)∫ a_L^p a_K^{1−p} dS_K = V_K∫T^p dν_K .
Thus (6) is V_p≤V_K^{1−p/n}V_L^{p/n}, extending the Yang–Ye–Zhu inequality beyond p=1; (7) is reversed negative-p inequality. Classical first mixed inequality and log inequality are credited. Shi–Jin Thm4.1 has more general Orlicz functions but assumes concavity in T; the present direct n-th bound applies whenever a test function ψ(T^n) has appropriate Jensen sign and monotonicity.

## 3. Exact p<n uniqueness, p=n projective uniqueness

Suppose S_{p,K}=S_{p,L}=μ as Borel measures on Ω. All these measures are locally finite but total μ may be infinite. By (4), for every real p,
    (1/n)∫_Ω a_K^p dμ = (1/n)∫ a_K dS_K = V_K,
and likewise for L, so the displayed integrals are finite independently of μ total mass. If p≠0,
    ∫ T^p dν_K = (1/(n V_K))∫ a_L^p dμ = R.    (9)

For 0<p<n, (6) gives R≤R^{p/n}, hence R≤1. Swap K,L to obtain R≥1, so R=1. Equality in (6) gives homothety, equal volume implies λ=1. For p<0, (7) instead yields R≥R^{p/n}, i.e. R≥1 (because 1−p/n>0), and swapping gives R≤1, again equality/homothety and λ=1. For p=0, μ total mass is nV_K=nV_L, and ν_K=ν_L=μ/(n V_K). Equation (8) for both orders gives ∫log T≤0 and ∫log(1/T)≤0 on that common probability measure. Their positive parts are finite from (5) for both orders; hence both are integrable (the negative part of either is the positive part of the other). Their sum is zero, therefore both equal zero; equality in (8) gives K=L as above. This proves uniqueness for every p<n without any restriction on μ total mass. The known p≤1 range is independently rederived but not claimed new; the new range is 1<p<n.

At p=n, equation (9) makes (5) an equality, but no strict Jensen step is available. Instead equality in the radial gap at a.e. v means
    r_L(v)= a_L(u_K(v))/(−u_K(v)·v).
Thus u_K(v) is also a supporting normal of L at r_L(v)v, since equality is attained in its defining support inequality. On the full-measure set where both radial functions are differentiable and the regular normals exist, this same normal is orthogonal to both radial-parametrization tangent spaces. For every tangent vector a at v, the orthogonality identity gives
    D_a log r_K(v) = −u_K(v)·a/(u_K(v)·v) = D_a log r_L(v).
Consequently the locally Lipschitz function log(r_L/r_K) on the connected spherical convex open set Λ has zero weak derivative in all tangent directions a.e. It is constant: in a smooth local chart a Lipschitz function with zero weak gradient is constant on connected balls (e.g. convolve on compact subballs); patch overlapping chart balls using connectedness. Therefore r_L=λ r_K on Λ and L=λK by the preceding interior/closure argument. Conversely homothety leaves S_{n,K} unchanged by scaling exponent n−p=0. The exact solution class is one homothety ray, so prescribing the covolume picks its unique representative. This is stronger than mere failure of ordinary uniqueness at the scale-invariant p=n noted in older work.

## 4. Nonhomothetic solutions above the dimension, in every n

Fix n≥2 and p>n. Take C=R_+^n, coordinates (x,y,z_1,...,z_{n−2}), s=Σ z_i (for n=2, s=0). For 0<ε<1/2 and t∈[1,1/ε), define the C-close polyhedron
    K_{ε,t}={x,y,z_i≥0: x+ε y+s≥t,    ε x+y+s≥1}.
Its complement in C is the union of two bounded relatively open simplices of positive volume, hence K is C-full. Its only facet normals in Ω are u_1=−(1,ε,1,...,1)/q and u_2=−(ε,1,1,...,1)/q with q=√(n−1+ε²). Both cuts define actual facets for 1≤t<1/ε: at y-axis point (0,t/ε,0,...), first equality holds while second strict; at x-axis point (1/ε,0,0,...) second equality holds while first strict. Small positive perturbations within each corresponding hyperplane retain strict inequality and yield relative-open facets. Their support depths are exactly t/q and 1/q.

Let L_1(ε,t), L_2(ε,t)>0 denote their (n−1)-dimensional areas. The entire first simplex facet (before imposing the second cut) is parameterized by y,z_i≥0, ε y+s≤t, x=t−ε y−s. Its area Jacobian is q, so full area = q t^{n−1}/[(n−1)! ε], also for n=2 (length). The removed subset cut out by the second inequality lies where ε x+y+s<1, hence y+s<1, so removed area is at most q/(n−1)! uniformly bounded as ε→0. Thus
    L_1(ε,t)= q t^{n−1}/[(n−1)! ε] − O_n(1).
For the second simplex facet, swap x,y and depths: uncut area = q/[(n−1)! ε]. Its removed portion lies where x+s<t, so for fixed t the removed area ≤ q t^{n−1}/(n−1)!. Hence
    L_2(ε,t)= q/[(n−1)! ε] − O_{n,t}(1).
At any fixed t>1, for ε small enough to keep both active, the ratio of their Lp masses is
    m_1/m_2 = [(t/q)^{1−p} L_1]/[(1/q)^{1−p} L_2]
            = t^{1−p} L_1/L_2 → t^{n−p}<1.
In particular choose ε sufficiently small that t=2<1/ε and m_1/m_2<1 there.

For this fixed ε, the areas are continuous functions of t on [1,1/ε]. Indeed the two facet parametrizations reduce to integrals of indicators of linear inequalities over bounded coordinate boxes varying with t; boundary equality sets have (n−1)-dimensional measure zero since coefficients of the cutoff inequalities in the free variables are not all zero (ε<1). Dominated convergence applies including endpoint. As t↗1/ε, the second facet shrinks to the single x-axis point (1/ε,0,...): under its equality εx+y+s=1 we have x+ε y+s ≤ (1/ε)(εx+y+s)=1/ε, equality only when y=s=0 since ε<1. Thus L_2→0. The first facet remains positive area at the endpoint because near its y-axis endpoint (0,1/ε²,0,...) the second constraint is strict; equivalently its uncut hyperplane is not contained in the excluded halfspace. Its mass tends to a positive finite value, hence m_1/m_2→∞. By continuity there exists t_*∈(2,1/ε) with m_1=m_2>0.

Reflect K_{ε,t_*} by swapping x,y. This exchanges the two positive-depth facets and their normals and therefore preserves the two-atom measure S_{p,K}. Coordinate cone facets have normals on the polar rim and contribute no mass to Ω. The reflected set has support depths (1/q,t_*/q) at (u_1,u_2), whereas the original has (t_*/q,1/q). Since t_*>1 these sets are distinct, and no positive scalar maps both depths to the swapped values (would require λ=t_* and λ=1/t_*). Thus two genuinely nonhomothetic solutions. For n=2 He WRS-P009481 §4 already gives the precise phenomenon by explicit ε as function of t_*,p; our area argument is a different construction in the plane and extends to all higher dimensions. At p=n, any dilation of the single-cut orthant K gives nonunique solutions but all such solutions are homothetic by §3. This completes the sharp exponent phase for the universally quantified uniqueness question, not a classification of all measures above dimension.

## 5. Prior and scope gate

Own GitHub exact searches for source IDs 2204.00860, 2609.23962, 2612.11868 all returned zero before investment. Raw WRS14,045 index returned WRS-P009481 exact source, downloaded actual full six-page PDF and checked its Theorem2, pp5–6, and the express 1<p<2 unresolved sentence. The exact higher-p prior search also found Shi–Jin2612.11868 and source Yang–Ye–Zhu and Ai–Ye–Zhu as cited above, not the n-th moment/injectivity phase. He is essential credit: p≤1 uniqueness and planar p≥2 nonuniqueness are already established, no first claims in these ranges. Historical direct Schneider 2018 Brunn–Minkowski theory for finite covolume, Khovanskii–Timorin coconvex volume, and radial Gauss cone-volume transformations acknowledged. No new general existence claim in this packet; finite-data 1<p<n extension can be separated if proved. Ai–Yang–Ye2404.09804 Thm5.3/5.4 exact dual polytope/smooth antecedents and Chen–Tu smooth antecedents are also credited. No claim every cone fails uniqueness above dimension or classification of all measures/branches. Current and historical exact scoped prior gate and independent mathematical audit pending. No upload or outreach.

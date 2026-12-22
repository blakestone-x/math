# Exact all-p ZWW for max source degree ≤m^{2/3}, via relative tree telescoping
Dec22. **Theorem (candidate; cold audit requested):** Every sufficiently large m-edge tree T with Δ(T)≤m^{2/3}, every graphon W and every p∈(0,1) satisfy exact ZWW gain Ψ≤Λ_m(p), equality iff optimal-degree regular. This substantially improves prior all-p Δ=o(√m/log³m). More general endpoint condition: along q→0, q>1/(2m), if Δℓ³/m + q²Δ³ℓ⁴/m²→0 (ℓ=log1/q), exact eventual result. q≥q0 uses separately audited full large-tree theorem 1751; q≤1/(2m) reconstructed 1757. Main new simplification: relative telescoping through rank-one edge replacements using uniformly bounded NORMALIZED rooted branch messages, no k-vertex absolute residual polymer counts and no lower bound on global t_s needed.

## 1. Uniform local normalized branch bound whenever Δδ=o(1)
For arbitrary tree/forest T, U=1−W, δ=∫U, D_s=1−s u, e_s=E D_s, X_s=1−sU. Define Q_s=D_s⊗D_s/e_s, R_s=X_s−Q_s; row zero, HS≤C s√δ (direct centered expression, e_s≥1/2 when δ small), symmetric. Consider any hybrid tree assigning each edge either X_s or Q_s, s∈[0,1]. For a rooted side subtree, raw conditional hom density F_v(x), positive mean μ_v, normalized f_v=F_v/μ_v. All f_v exist and 0≤f_v≤2 if Δδ≤1/4, by induction as follows. Leaf f=1. For actual child kernel, after dividing by child's mean the factor is X_s f_i ≤1 and expected deficit E[1−X_s f_i]=s E[u f_i]≤2sδ. For rank-one child kernel the factor is D_s(x) E[D_s f_i]/e_s; divide the positive scalar E[D_s f_i]/e_s (≥(1−2sδ)/e_s) to leave D_s≤1 expected deficit sδ. Root normalized f_v=G_v/E G_v, where G_v is product of these normalized-to-[0,1] factors. Since E G_v≥1−Σ expected deficits≥1−2s d_out δ≥1/2 and G_v≤1, induction complete. Constants independent tree size/hybrid/any small global density.

Let h_{v→w}=sqrt(Var f_v) on side of edge vw rooted at v (exclude edge). Write V_v(s)=Var(D_s^{deg_T(v)−1}) (zero at original leaves). Actual child factor X_s f_i=D_s+r_i, r_i=−s U(f_i−1); rank-one child factor exactly D_s after scalar removal above. Since all factors and D_s ∈[0,1], product telescoping gives
 ||G_v−D_s^{d_out}||2≤Σ_actual child ||r_i||2≤s√δ Σ_child h_{i→v},
using ||U||op≤||U||HS≤√δ. As E G_v≥1/2, centering and triangle yield
 h_{v→w}≤2√V_v(s)+2s√δ Σ_{i∼v, i≠w} h_{i→v}.
Unroll on unique subtree paths:
 h_{v→w}≤2 Σ_{x on v-side} (2s√δ)^{dist(v,x)}√V_x(s).
This estimate is uniform for every hybrid assignment, no asymptotic stability required.

## 2. Relative edge replacement telescope and spectral path sum
Replace one actual edge vw by Q_s, leave all other hybrid edges. Before and after densities equal μ_v μ_w times respectively a=∫X_s f_v f_w and b=∫Q_s f_v f_w, with same side messages. Both a,b≥1/2 eventually: a≥1−4sδ by f≤2; b=(E D_s f_v)(E D_s f_w)/e_s≥(1−2sδ)^2. Thus log-density difference ≤C|a−b|≤C s√δ h_{v→w} h_{w→v} by row zero centering and HS of R_s.
Telescope across all edges from X_s to Q_s, use uniform subtree bounds regardless evolving hybrid. Every pair x,y at source distance L≥1 contributes to exactly L cut-edge positions along unique path (up to harmless orientation factor). Therefore absolute log difference bounded by
 C Σ_{L≥1} L (C s√δ)^L Σ_{dist(x,y)=L} √V_x√V_y
 ≤ C Σ_{L≥1} L (C s√δ ||A_T||op)^L Σ_v V_v.
Here distance-L matrix entrywise ≤A_T^L for nonnegative path counting; tree adjacency norm ≤2√Δ by standard embedding into infinite Δ-regular tree/Cauchy orientation (can prove directly: orient toward any root, Σ_edges f_parent f_child ≤√(Σ_parent childcount f_parent²)√(Σ_child f_child²)≤√Δ||f||²). When δΔ→0, geometric sum yields
 |log(t(T,X_s)/P_s)|≤C s √(δΔ) Σ_v V_v(s), uniformly s∈[0,1].
Fully rank-one density P_s=e_s^{-(k−1)}∏_{nonleaf i} E D_s^{b_i}, since each leaf factor E D_s=e_s cancels denominator. No assumption on k, mδ, giant core structure.

## 3. Endpoint contradiction and Hellinger margin
Consider hypothetical violation/nonoptimal equality sequence m→∞, Δ≤m^{2/3}. Bounded-below q ruled out by audited 1751. Pass q→0; q≤1/(2m) handled by 1757 (or qΔ≤1/100). Let q>1/(2m), ℓ≤log(2m). As 1756 §1, near-counterexample gives δ≤C(ℓ/m+q²Δ²ℓ²/m²), and Σ_i−log Z_i(1)=O(ℓ) where Z_i(s)=E D_s^{b_i}. Thus
 Δδℓ²≤C[Δℓ³/m+q²Δ³ℓ⁴/m²]→0
under claimed cap (first term ≤m^−1/3 log³m, second ≤q²ℓ⁴→0). In particular η=√(δΔ)→0 and ηℓ→0.
Degree moments Z_i(s)≥(1−δ)^Δ=1−o(1) by Jensen. Let H_i(s)=E(√(D_s^{b_i}/Z_i(s))−1)^2. Since normalized powers bounded ≤2, Var(D_s^{b_i})≤C H_i(s). Also Var(D_s^{a_i}), a_i=b_i−1≥1, ≤C Var(D_s^{b_i}) uniformly: compare median-centered powers, median D_s^{b_i} bounded below because expectation→1, and y↦y^{a_i/b_i} with exponent∈[1/2,1] is Lipschitz relative to such a center on [0,1] (on y≥center/2 bounded derivative, below center/2 denominator difference bounded below). Thus V_i(s)≤C H_i(s). H_i(s) nonincreasing under adding constant by 1719 §4, so H_i(q)≤H_i(1). Moreover Σ V_i(1)≤Σ(1−Z_i(1))≤Σ−log Z_i(1)=O(ℓ).
By log telescope at s=1, |log(t1/P1)|≤Cηℓ=o(1). Thus P1∼t1≤q(ℓ+1) by scalar trial near-optimal loss. Original-density discrepancy ≤C qℓ η Σ V_i(1)=q o(ΣH_i(1)). At s=q, both P_q,t_q≤1 (moment factors Z≤e_s, P≤e_s), so absolute discrepancy ≤absolute log difference ≤C q η Σ V_i(q)=q o(Σ H_i(1)).
Now use global scalar Hellinger margin 1756 (or just bounded-normalized regime thereof):
 P_q−P1≤Λ_m−c q Σ H_i(1).
Hence Ψ≤Λ_m−(c−o(1))q Σ H_i(1), strict for irregular degrees (each H_i>0), contradiction. Regular nonoptimal scalar strict. This establishes cap Δ≤m^{2/3} exact all p conditional on independent audit of 1756 and current relative telescope. More generally same proof applies any sequence with δΔℓ²→0 from the displayed sufficient source cap. No claim arbitrary Δ above m^{2/3}.

Relative telescope may be useful at q≥q0 too: when δΔ→0 and ΣV bounded/near-opt, it gives exact all-source ordinary forests without cumbersome polymer estimates. Main remaining endpoint regime has Δ>m^{2/3} or δΔℓ² not small, so unusually high-degree hubs; orientation/finite cuts with Hellinger tilted giant blocks now natural. 
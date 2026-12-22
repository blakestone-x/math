# Aggregate degree-weight variance stability for ALL near-optimal large trees, no mean density bound
Dec22. Suppose any m-edge trees T_m, graphons W_m, q≥q0>0, near-optimal gain Ψ/Λ→1. Then uniformly s∈[q0,1],
 Σ_{v nonleaf} Var[(1−s d_U)^{deg_T(v)-1}]→0.
This extends mean-dense 1725 (cold PASS) to arbitrary hosts with possible mδ→∞. It uses actual compound-Poisson approximations and heavy-core decomposition of audited 1625; not a general implication from TV of count alone. This structural theorem enables exact sublinear core-degree family below. Independent audit requested.

## 1. Reductions and slow-heavy decomposition
Let k=#nonleaves, δ=E u, u=d_U. From count stability 1625 t1=P(M=0) bounded below c(q0); matching ν≥k/4 gives δ k≤C. If k bounded, near-optimal bounded-core proof 1656 yields scaled m u concentrated; each of finitely many degree powers concentrates, gives conclusion. If k→∞ but m/k bounded on subsequence, δm bounded and use audited 1725. Thus assume k→∞ and m/k→∞; δ→0.

Use growing-core heavy/light decomposition as in 1625 §§2, preserving original core degrees d_C. Fix slow threshold L=L_m→∞, heavy iff l_h>L max(1,d_C(h)), then delete all core edges touching heavy. Can impose L k=o(m). After deletion, disjoint heavy stars (total leaf count H_sum≥m−k−2Lk=m(1−o)) and residual forest R with at most n≤(1+2L)k edges and δn≤C(1+2L). Original l_i of every light/heavy center unchanged. Audited 1625 construction, for sufficiently slow L schedule, couples gains to surrogate independent Pois(Λ)+residual mixture CP, Λ=Σ_heavy l_h u(x_h), with normalized error o(1). Conditional positive-mark intensity μ=Λ+μ_R concentrated at λ*(q), multiple-mark intensity θ_R→0 in probability. Λ and residual μ_R independent and nonnegative, so each concentrates around a bounded deterministic center: conditioning on other summand implies concentration function→1 for any fixed tolerance; each tight as bounded by tight μ; median argument. In particular Λ tight and ∏_heavy E e^{-l_hu}=E e^{-Λ}≥c>0. All high/low degree-gap estimates for residual CP can be imposed along same L slow diagonal, detailed in §4.

## 2. Large missing rows have k-scale negligible second moment
For any fixed τ>0 let Aτ={u≥τ}, measure a. As δ→0, a→0. Symmetry: function w(y)=∫_{Aτ}U(x,y)dx has 0≤w≤a, E_y w≥τ a, and w(y)≤u(y). If a>0, therefore P(u(y)≥τ a/2)≥τ/2 (elementary average bound with cap a). For heavy independent labels let S=Σ l_h 1_{u≥τ a/2}. Then E S≥(τ/2) H_sum and 0≤S≤H_sum, so P(S≥(τ/4)H_sum)≥τ/4. On that event Λ≥(τ a/2)S≥τ² a H_sum/8. Since Λ tight and H_sum≥m(1−o), it follows m a bounded (constant depending τ). Thus k|Aτ|→0 since k/m→0. Consequently
 k E u²≤τ kδ+k P(u≥τ)≤Cτ+o(1),
and letting τ→0 proves k E u²→0. We can impose further slow schedule L² k E u²→0; no circular choice: this deduction used any sufficiently slow initial L with Lk=o(m), gives a property of the degree sequence (not dependent on subsequent L). Shrink/rechoose slow L to satisfy all constraints and CP approximations.

## 3. Heavy vertex degree variances
Λ concentration and independence imply ratio E e^{-2Λ}/(E e^{-Λ})²→1, all means bounded below. Factor ratio as ∏_heavy [1+Var(e^-l_hu)/(E e^-l_hu)²]; thus Σ_heavy Var(e^-l_hu)→0. Also Σ_heavy E(1−e^{-l_hu}) ≤−log E e^-Λ=O(1). For s≥q0, power x↦x^s uniformly Lipschitz relative to each E e^-l_hu≥c, so Var(e^{-s l_hu})≤C Var(e^-l_hu) uniformly. Approximate to binomial:
 for l≥L and u≤1/2,
 0≤e^{-s l u}−(1−su)^l≤C l u² e^{-q0 l u}≤(C/l)(1−e^{-l u});
 for u>1/2, exponential tail similarly ≤C/l·(1−e^{-lu}).
Thus summed expectation error ≤C/L→0. Since a_h=deg_T(h)−1=l_h+d_C(h)−1 lies between l_h and (1+1/L)l_h (k≥2, d_C≥1), function x↦x^(a_h/l_h) Lipschitz≤2 on [0,1]. Variance of D_s^{a_h}≤4 variance D_s^{l_h}. Therefore aggregate heavy variance o(1), uniformly s.

## 4. Residual original source-degree variances after heavy-edge deletion
We claim Σ_{light vertices nonleaf in R} Var[(1−s u)^(deg_R−1)]→0 uniformly s. If n bounded, δ→0 yields immediate. Otherwise apply exact same mean-dense CP degree-gap proof 1608/1725 to residual R for each fixed L, with δn≤C(1+2L); choose L sufficiently slowly that the following auxiliary quantities tend0 as m→∞:
- deterministic gap+high-neighbor source deletions incidence×δ=o(1);
- Hε, m_res D ε², m_res ε², D² m_res ε δ, and Dη nδ all o(1);
- high row mean-normalization error ε nδ, high ordinary power approximation error η nδ and Hδ all o(1).
These are exactly explicit estimates in 1608,1725 with n=m_res and bound C'=C(1+2L). For each fixed L they vanish as n→∞, and if n restricted bounded they vanish by δ→0 (use point mass residual zero, variance ≤nδ, no thresholds necessary). A deterministic diagonal L_m can impose all finitely many such estimates alongside the existing CP approximation, Lk=o(m), L²k E u²=o(1). This is rigorous: choose plateaus for L with sufficiently late m that fixed-L large/small residual branch error bounds are ≤1/L, and L rare enough to preserve constraints. Intensity concentration μ_R and multiple-mark θ_R→0 follow from combined surrogate near-optimality and independent decomposition §1, so all 1725 high-label arguments work verbatim (μ_R need only concentrate at some bounded center, not exactly λ*). High variance sum vanishes; low ordinary sum bounded Dη nδ=o1; low exceptional with ≥2 low neighbors deterministic θ0≤θ_R→0, same u-to-ordinary error bound n ε²=o1.

Only the special degree-two case in 1725's low labels needs attention since nδ may grow with L. Such low residual vertices with one high and one low neighbor are nonleaves of residual and hence ORIGINAL core vertices, number ≤k, not n. Thus for fixed τ>0 their portion u<τ contributes ≤k τδ≤Cτ, uniformly L. For u≥τ the independent high-label B_hτ argument in 1725 applies unchanged with constants depending τ only, θ_R→0 implies number r of these vertices ×|Eτ|→0; no fixed bound nδ needed. Let τ→0. This proves residual variance sum vanishes, including restoration of its own degree-gap deletions at cost δ×deleted incidences=o1.

## 5. Restore original degrees at light core vertices
Light exponent a_v=deg_T−1 and residual a'_v=max(deg_R−1,0) differ by at most r_v=#deleted heavy-neighbor edges. Then
 |D_s^{a_v}−D_s^{a'_v}|≤min(r_v u,1).
Variance triangle gives Var(D_s^{a_v})≤2Var(D_s^{a'_v})+2E min((r_vu)^2,1); include original light vertices that became leaves/isolates (a'_v=0). Need sum of second terms→0.

Deleted heavy-light adjacency graph is forest. Root each nontrivial component at a heavy vertex. Each light vertex has at most one parent-heavy and c_v heavy children; r_v=c_v+flag. Bound min((r_vu)^2,1)≤2 u² flag +2 min((c_vu)^2,1). First sums ≤2k E u²=o1 by §2. For u≤1/L, note each heavy child h has l_h≥L, so min(l_hu,1)≥L u. Therefore
 min((c_vu)^2,1)≤c_vu≤L^-1 Σ_{heavy children h} min(l_hu,1).
Each heavy child counted at most once over light vertices. Taking expectation sum ≤C/L because Σ_heavy E min(l_hu,1)≤C Σ E(1−e^-l_hu)≤C by product bound §3. On u>1/L, sum ≤k P(u>1/L)≤L² k E u²=o1 by slow choice. Thus light original degree variance sum→0. Combine §3,4 to conclude.

No stronger moment bound imposed on hosts; δ k bounded by stability matching. All probability approximations use relative gain theorem and actual CP intensity concentration, not just Poisson-law assertion. This is not itself exact value proof; use in next note.

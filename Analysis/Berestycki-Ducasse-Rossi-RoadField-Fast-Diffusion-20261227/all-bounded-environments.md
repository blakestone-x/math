# Exact large-road-diffusion limit for arbitrary bounded environments

Candidate companion, 2026-12-27. Independent review needed. This strengthens the asymptotically constant far-field theorem in paper.md (13381 B). All results are mathematical, not empirical ecological prediction.

## 1. Statement and exact source

H. Berestycki, R. Ducasse, L. Rossi, *Influence of a road on a population in an ecological niche facing climate change*, J. Math. Biol. 81 (2020), 1059–1097, DOI10.1007/s00285-020-01537-3, arXiv:1903.02221v2. Section3.2.2 after Prop3.4 conjectures λ_1(D)→min{λ_Robin,μ} as D→∞ with climate speed c=0; source earlier also asks about fast-road extinction. Author-hosted https://www.math.unipd.it/~lucar/docs/papers/BDR2.pdf p27 retains conjecture. Source Prop2.2 Eq2.17, Prop2.1 and earlier same authors arXiv1810.13180 generalized-principal-eigenvalue form/exhaustion fully credited. Current priority checks as in parent manuscript, no direct specialty catalog completeness or priority settled. The constant hostile far-field counterexample and corrected explicit root are previous companion; the following handles arbitrary bounded real m, with no limit at infinity, and provides an exact source stationary hostile niche extinction threshold.

Let H=R×(0,∞), trace γ at y=0. Fixed d,μ,ν>0, m∈L∞(H;R), D>0. The source's bottom weighted form at c=0 is
    N(φ,ψ)= μ||φ||²_R+ν||ψ||²_H,
    Q_D^m=μD||φ'||²+νd||∇ψ||²−ν∫mψ²+||μφ−νγψ||²,
on H¹(R)×H¹(H). Denote its bottom by λ_D, equal to the actual source λ_1(D) under source regularity by their Props2.1–2.2; no generalized-principal-eigenvalue assertion for arbitrary nonsmooth m beyond this form definition. Define scalar Robin bottom
    λ_R=inf_{ψ≠0}[d||∇ψ||²−∫ mψ²+ν||γψ||²]/||ψ||².
For each real λ<λ_R, let
    A_λ(v,w)=d⟨∇v,∇w⟩−∫(m+λ)vw+ν⟨γv,γw⟩.
This is a continuous coercive form on H¹(H). Let T_λ:L²(R)→L²(R) be the positive selfadjoint bounded boundary response defined by
    A_λ(v_f,w)=⟨f,γw⟩ for all w∈H¹(H),   T_λ f=γv_f.
Equivalently T_λ=γ(A_R−λ)^−1γ* in form-dual notation, not a bulk L² forcing assumption. Define
    M(λ)=lim_{L→∞} sup_{x∈R} (1/L) ⟨1_[x,x+L],T_λ1_[x,x+L]⟩.    (1)
The limit exists; M≥0 is continuous and nondecreasing for λ<λ_R.

**Theorem.** The exact limit of source form bottoms is
    λ_fast = lim_{D→∞} λ_D
           = sup{λ<λ_R : μ−λ−μν M(λ)>0}.                         (2)
The set is nonempty, and the expression equals λ_R if the strictly decreasing function F(λ)=μ−λ−μνM(λ) remains positive on (-∞,λ_R); otherwise it equals its unique interior zero. This is a genuine scalar characterization for every bounded m: M is computed using only the scalar Robin form and interval averages, with no residual D-limit. It is not claimed to be an elementary closed formula for arbitrary nonconvergent m.

Under the source's stationary niche assumption limsup_{|(x,y)|→∞}m(x,y)<0, choose any a0>0 with m≤−a0 outside a bounded set. Let λ_*(a0)>0 be the unique number given by a0−dk²=μdk/(ν+dk), k>0. Then
    min{λ_R,λ_*(a0)}≤λ_fast≤λ_R.                                  (3)
In particular λ_fast=λ_R if λ_R≤0, and λ_fast>0 iff λ_R>0. Under source regularity and nonlinear KPP assumptions, a finite road diffusivity above which extinction occurs exists **if and only if λ_R>0**. If λ_R=0, all finite D still have λ_D<0 (persistence), although λ_D→0. No assertion of threshold for moving climate, or actual measured ecological dynamics.

## 2. Boundary response coercivity and exponential locality

Since A_λ(v,v)≥(λ_R−λ)||v||², and the potential is bounded, the gradient term also satisfies d||∇v||²≤A_λ(v,v)+||m+λ||∞||v||². Thus A_λ≥c_λ||v||²_H¹ for c_λ>0. Trace γ:H¹(H)→L²(R) continuous, so Lax–Milgram defines v_f and T_λ. Symmetry and positivity follow from A_λ(v_f,v_g)=⟨f,T_λg⟩ and positivity of the form. This is positivity as a quadratic form; pointwise kernel positivity is not needed anywhere below.

For two finite intervals I,J on the road, there exist C,κ>0 depending on λ and fixed m,d,ν but not intervals such that
    ||1_J T_λ1_I||_{L²→L²}≤ C exp(−κ dist(I,J)).                  (4)
To prove it, take f supported in I and v=v_f. Let ϕ(x,y)=κ min(dist(x,I),K), bounded Lipschitz independent of y. Testing with e^{2ϕ}v is legitimate H¹, and direct expansion gives
    A_λ(e^ϕ v,e^ϕ v)=⟨f,γv⟩+d∫|∇ϕ|² e^{2ϕ}|v|².
The trace term on RHS may equivalently be ⟨f,γ(e^ϕv)⟩ because ϕ=0 on I. Pick κ small enough that dκ²≤c_λ/2. Apply trace bound to first term, absorb second by coercivity, yielding ||e^ϕv||H¹≤C||f||. Consequently ||1_Jγ v||≤C exp(−κ min(dist(I,J),K))||f||. Let K→∞. This supplies locality without assumptions on translating m or any explicit kernel. Constants fixed for each λ.

As a consequence, for disjoint finite intervals I before J, irrespective of length,
    |⟨1_I,T_λ1_J⟩|≤C' e^{−κ dist(I,J)}.                          (5)
Partition I into intervals of lengths ≤1 from its right endpoint, J similarly from its left endpoint. Distances between subintervals are at least dist(I,J)+i+j for the full unit blocks; terminal shorter pieces obey the same or an additive constant adjustment. Apply (4), ||indicator||≤1, sum the two geometric series. This gives (5), even for adjacent intervals.

## 3. Existence of the scalar average

Fix λ and abbreviate T. Let M_L=sup_x L^-1⟨1_I,T1_I⟩. It is between 0 and ||T||. Partition any interval of length A into n=floor(A/L) consecutive full L blocks and one remainder of length <L. For L≥1, (5) gives total absolute off-diagonal cross terms at most C n: block lag k≥1 contributes ≤ C exp(−κ(k−1)L); remainder treated identically. Full block diagonal terms ≤n L M_L; remainder ≤||T|| L. Consequently
    limsup_{A→∞} M_A ≤ M_L+C/L                                    (6)
with C independent of L≥1. Choose L→∞ along sequence attaining liminf M_L; (6) shows limsup≤liminf. Thus the limit M exists. No periodic or stationarity hypothesis or maximizer x is required.

For continuity and monotonicity in λ, the identity
    ⟨f,T_λf⟩ = sup_v [2⟨f,γv⟩−A_λ(v,v)]
shows nondecreasing order, since A_λ decreases with λ. In compact subintervals below λ_R, coercivity uniformly bounds the inverse from H¹ dual to H¹. Subtract the two variational equations to get ||T_{λ'}−T_λ||≤C|λ'−λ| there (the differing form is a bulk L² multiple). Each M_L is Lipschitz with the same operator norm bound, hence M(λ) continuous and nondecreasing. In particular F(λ)=μ−λ−μνM is continuous strictly decreasing and tends +∞ as λ→−∞, because M bounded above by its value at any fixed λ0 for all λ≤λ0.

## 4. Slow-road optimization equals the interval average

For any fixed λ below λ_R let
    S_D=sup_{||φ||₂=1, φ∈H¹(R)} [ μν⟨φ,Tφ⟩−D||φ'||² ].
Then
    lim_{D→∞}S_D=μν M.                                            (7)
For the lower, fix D. Take intervals I with lengths L→∞ and normalized quadratic values approaching M (choose near maximizers). Approximate 1_I by tapering linearly on endpoint strips of width 1 inside I; normalize to L² unit. Its difference from normalized indicator is O(L^-1/2), and derivative norm² O(1/L). Thus S_D≥μνM for every fixed D, by L→∞. This also proves S_D≥0; derivative penalized sup always bounded above by μν||T||.

For upper, take approximate maximizing unit φ_D as D→∞. The previous lower and bounded T give D||φ_D'||²≤C. For fixed L≥1, project onto piecewise constant interval averages P_Lφ_D on regular partition I_j=[jL,(j+1)L), j∈Z. Interval Poincaré yields ||φ_D−P_Lφ_D||₂≤C L||φ_D'||₂=o_D(1). Let c_j be its step values. Diagonal contributions to quadratic form ≤L M_L Σ c_j², and using (5) the absolute off-diagonal sum ≤ C Σ c_j² by 2|c_i c_j|≤c_i²+c_j² and geometric sum over lag. Thus
    ⟨P_Lφ_D,T P_Lφ_D⟩ ≤ (M_L+C/L)||P_Lφ_D||².
This bound first for finite sums, then L² approximation, valid even sign-changing c_j. Bounded T allows replacement of φ_D by step function up to o_D(1). Drop nonnegative derivative cost and use ||P_Lφ_D||≤1, giving limsup S_D≤μν(M_L+C/L). Let L→∞ to prove (7). This is not an assumption of positive localized kernel, ergodicity, or uniform spatial averaging.

## 5. Schur elimination and proof of exact limit

For λ<λ_R expand
    Q_D^m−λ N
     = μD||φ'||²+μ(μ−λ)||φ||²+ν A_λ(ψ,ψ)−2μν⟨φ,γψ⟩.
For fixed φ the minimum over ψ is attained at ψ=μ v_φ, with minimized value
    μ[D||φ'||²+(μ−λ)||φ||²−μν⟨φ,T_λφ⟩].
Consequently for any such λ,
    λ_D≥λ  iff  S_D(λ)≤ μ−λ.                                    (8)
Already λ_D≤λ_R by φ=0; it is nondecreasing D and lower bounded uniformly by −||m||∞ by the form. The limit exists. By (7) and (8), every λ<λ_R with F(λ)>0 is eventually below λ_D, while every λ<λ_R with F(λ)<0 lies above λ_D for all sufficiently large D (indeed lower S_D≥μνM suffices). At F(λ)=0, strict decrease of F and arbitrarily close inequalities settle the limiting value. This proves (2) whether F approaches positive, zero, or negative at λ_R. No need to define T_λ exactly at λ_R or assume a bound-state there.

When m≡−a, λ_R=a; the horizontal Fourier transform solves the half-line response multiplier
    T_λ(ξ)=[ν+d√(ξ²+(a−λ)/d)]^−1.
Indeed v̂(ξ,y)=ĥ(ξ)e^{-y√(ξ²+(a−λ)/d)} times that reciprocal, since Robin equation -d v_y+νv=f. A normalized long indicator interval has Fourier probability density concentrated at ξ=0 under dilation. Bounded continuous multiplier therefore gives M(λ)=1/[ν+√(d(a−λ))], independent of interval location. The unique root μ−λ=μν/[ν+√(d(a−λ))] is precisely the previous λ_*(a). This recovers homogeneous identity and is consistent with explicit asymptotically constant result, not a separate novelty claim.

## 6. True fast-road extinction threshold for the full hostile niche class

Assume m≤−a0 outside some compact, a0>0. Define m_- = min(m,−a0); then m−m_- is bounded compactly supported and λ_R(m_-)≥λ_R(m). For λ<min(λ_R(m),a0), the difference T_λ^m−T_λ^{m_-} is compact on L²(R). Here is a direct proof. Let R_m map boundary f to v_f∈H¹(H); bounded uniformly for fixed λ by coercivity. Subtract the variational equations:
    A_λ^m(v_f^m−v_f^-,w)=∫(m−m_-)v_f^- w.
Multiplication v_f^-→(m−m_-)v_f^- is compact from bounded H¹(H) to L²(H) by Rellich on a compact half-ball containing support, and maps continuously to H¹ dual. Invert A_λ^m and take trace to obtain compact boundary operator. A compact operator K makes no contribution to (1): every sequence of unit normalized indicators of lengths L→∞, arbitrary locations, tends weakly to 0 (on fixed compact test support bound by L^-1/2||f||_L¹, then density of compact test functions). Hence their quadratic K values tend uniformly to zero by subsequence contradiction. Thus M_m=M_{m_-} for these λ. Since m_-≤−a0, variational order from dual supremum proves T_{m_-}≤T_{-a0}, giving
    M_m(λ)≤1/[ν+√(d(a0−λ))].
For λ<min(λ_R,λ_*(a0)), the latter yields F_m(λ)>0 by the strict homogeneous root inequality. Equation (2) gives (3). It follows immediately λ_fast=λ_R when λ_R≤0 (upper λ_D≤λ_R), and λ_fast>0 when λ_R>0. If λ_R<0 persistence for all D follows by source Theorem1.4; if λ_R>0, eventually λ_D>0, hence extinction after a finite D threshold. Since λ_D nondecreasing, once extinct the same holds for larger D.

We must treat λ_R=0 to complete the threshold statement. Here the scalar Robin bottom is attained: take a normalized scalar minimizing sequence ψ_n with q_R/ν→0, bounded H¹. Let weak limit ψ, w_n residual. The compact positive coefficient (m+a0)_+ vanishes outside bounded set, and local Rellich yields ∫(m+a0)_+ |w_n|²→0. Split field and trace squares by weak convergence, giving
    0≥q_R^m(ψ)/ν + a0(1−||ψ||²),
since residual q_R/ν≥a0||w_n||²−∫(m+a0)_+ |w_n|² (discard derivative and Robin boundary positives). Both terms nonnegative as λ_R=0; hence ||ψ||²=1 and q_R(ψ)=0. Taking absolute value gives a nonnegative minimizer; Euler equation with Robin condition, source regularity and strong maximum principle give positive interior. Its trace cannot vanish everywhere: under source regularity elliptic boundary regularity and Hopf boundary lemma at a zero trace point of the positive solution force a strictly nonzero normal derivative, contradicting Robin zero. Thus choose smooth compact φ≥0 with ⟨φ,γψ⟩>0. Test pair (tφ,ψ) in Q_D^m. Here q_R(ψ)=0 and the change at t→0+ is
    μ t²[D||φ'||²+μ||φ||²]−2μν t⟨φ,γψ⟩<0
for sufficiently small positive t for every finite D. Therefore λ_D<0 for all finite D. Source Theorem1.4 implies persistence throughout, while limit from (3) is 0. This resolves finite-fast-road-extinction existence iff λ_R>0 under the full original stationary KPP assumptions. The condition can distinguish extinction even though the original numerical eigenvalue conjecture fails in positive regime. No moving climate result.

## 7. Review and novelty limits

This is a general deterministic scalar-resolvent characterization plus an exact source extinction threshold; not an elementary closed number for arbitrary measurable landscapes, not a new Robin variational theory or new Schur complement identity. Locality proof and interval-average limit are explicit and intended for independent verification. The original constant adverse counterexample and fixed far-field formula in the separate parent proof remain immutable. Under source regularity actual generalized eigenvalue and nonlinear persistence/extinction statements rely specifically on source propositions/theorem as stated. Under merely bounded measurable m the conclusions (1)–(2) concern variational bottoms. No public edits, empirical claim or priority guarantee.

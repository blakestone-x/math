# Exact second-order mean of stationary random-walk meeting times on Erdős–Rényi graphs

Candidate separate same-program companion to near-complete fluctuation manuscript. Direct source van Belle–Klimovsky arXiv2612.00436v1, 30 Nov 2026, https://arxiv.org/html/2612.00436v1, current sole version https://arxiv.org/abs/2612.00436. Remark5.7 Eq(5.25) explicitly gives heuristic expected resolvent bias Eδ·n μ²≈(1−p_n)². The paragraph after Eq6.3 says the mean expansion of δ is needed for explicit CLT centering but left unproved. We prove this heuristic and a sharp second-order mean with quantitative error. The source Theorem A exact-centered CLT is credited; same for Sherman–Morrison resolvent identities, degree linearization, and spectral Lemma3.4. No claim to new closed formula for low-degree path hitting or to new trajectory limit. Direct current repo/source/author prior screens and specialist Diderot gate same as exact18190B near-complete manuscript; additional searches for source "delta" bias expansion and explicit expected meeting center revealed no matching result. Priority provisional. No public edits.

## 1. Main theorem

Let G∼G(n,p), μ=np≫log n, q=1−p, with no restriction p bounded away from1. Let t be source conditional mean meeting time from independent π starts at discrete slot0, with t=0 for disconnected/bipartite graphs. Let δ be the nonnegative resolvent term defined below, extended zero on disconnected/bipartite cases. On good events it is the source δ; globally if K norm≥1 not possible on connected aperiodic reversible graph, and δ≤polynomial from source t and identities or can use exact source truncated convention on bad graph set (see §2). Then uniformly along every prescribed μ≫log n,
 Eδ = [q²+O(r_n)]/(n μ²),
 Et = n−1+n[p²+q²]/μ²+O(n r_n/μ²),               (A)
where r_n=√(log n/μ)→0. In particular n μ² Eδ−q²→0 even p→1, and if limsup p<1 then Eδ∼q²/(n μ²), exactly source heuristic. Centering second-order coefficient is strictly positive p²+q²≥1/2 and valid in sparse and dense limits. For original source fluctuation regime limsup p<1, if also μ³/(n log n)→∞, the deterministic explicit center n−1+n[p²+q²]/μ² may replace Et in their CLT because the error ratio to σ_n=√(2n)q/μ tends0. No claim these two terms suffice when μ³/(n log n) bounded, or when q→0 drives normal scale arbitrarily smaller; near-complete phase dealt separately.

## 2. Source representation and uniform good event

Write d_i degrees, S1=Σ d_i,S2=Σd_i², cπ=S2/S1², IPR=1/cπ and H=S1³/S2². Let P̂=D^−1/2 A D^−1/2, v=√π, φ=v⊗v, E projects off diagonal ordered pairs, u=Eφ, K=E(P̂⊗P̂−φφ^T)E, w=Ku. Source Eq5.7–5.13:
 δ=w^T(I−K)^−1 w,
 ρ=(cπ S1)^−1−cπ+δ/cπ,
 t=IPR−2+H+δ/cπ²+F, F=cπ^−1 ρ²/(1−ρ).          (1)
On connected nonbipartite graph, ||K||≤λ*=σ2(P̂)<1. Source Lemma5.6 gives ||w||²/(1+λ*)≤δ≤||w||²/(1−λ*). For actual δ on exceptional graph, polynomial bound follows also from spectral gap of connected nonbipartite categorical product: 1−λ* bounded below by inverse polynomial via reversible graph conductance of two-step walk, or simpler (source Eq5.12) δ=u^T(I−K)^−1u−(1−cπ+1/S1−cπ²); u^T(I−K)^−1u=t/(1+t)<1 from exact Sherman–Morrison. Thus 0≤δ≤2 on connected nonbipartite graph. Define zero otherwise. Source Lemma3.5 gives t≤n⁶ globally with convention; IPR,H polynomial. F defined as t−IPR+2−H−δ/cπ² globally (or zero if invalid), agrees (1) on good events, polynomial under conventions. All off-event contributions negligible below.

Choose large constant C for any desired fixed polynomial tail order, and good event max_i|d_i−μ|≤C√(μ log n), λ*≤C*/√μ. Chernoff gives degree tail super-small order n^-K for arbitrary fixed chosen C; source Lemma3.4 (actual hypothesis μ≫log n only, not limsup p<1) gives spectral event with tail O(n^-K). Choose K large, constants independent of n,p sequence. Then d_i=μ(1+O(r_n)), S1=nμ(1+O(r_n)), S2=nμ²(1+O(r_n)), cπ=(1/n)(1+O(r_n)), IPR=n(1+O(r_n)) on event. Source Lemma5.6 δ=O(1/(n μ²)) there. Since μ≤n, any fixed required polynomial error can be discarded by choosing sufficiently high K. All O constants below for fixed probability estimates depend only on chosen K, not p or sequence. 
 
## 3. Exact expected resolvent bias

Source Eq6.10–6.11 gives off-diagonal matrix of w:
 w_ij = [cπ d_i d_j−(A²)_ij]/[S1 sqrt(d_i d_j)], i≠j,
 w_ii=0.                                      (2)
This expression includes self-exclusion and is valid for simple graphs with no loops. Define centered edge indicators η_ij=A_ij−p for i≠j, h_i=d_i−(n−1)p, and D_ij=Σ_{z≠i,j} η_iz η_jz. Its variance is (n−2)p²q² because each z summand mean0 and independent over z (all edges distinct). Hence exact
 E Σ_(i≠j) D_ij²=n(n−1)(n−2)p²q²
                =n μ² q²(1+O(1/n)).           (3)
No independence between different pairs needed.

Expand common-neighbor count:
 (A²)_ij=(n−2)p²+p(h_i+h_j−2η_ij)+D_ij.
Also d_i d_j/n = ((n−1)p)²/n + ((n−1)p)/n (h_i+h_j)+h_i h_j/n. Therefore exact numerator decomposition
 cπ d_i d_j−(A²)_ij=−D_ij+R_ij,
 R_ij=p²/n−(p/n)(h_i+h_j)+2pη_ij+h_i h_j/n+(cπ−1/n)d_i d_j.  (4)
On good event the error satisfies
 E[1_good Σ_(i≠j) R_ij²]≤C μ².                 (5)
Indeed each h_i centered binomial degree with E h_i²≤μ, E h_i⁴≤3μ²+μ=O(μ²). Thus E(Σ h_i²)²≤n Σ E h_i⁴=O(n² μ²). The h_i h_j/n term summed squares ≤n^-2(Σh_i²)², expectation O(μ²). If d̄=S1/n, V=Σ(d_i−d̄)²≤Σh_i², then cπ−1/n=V/(n² d̄²). On good d_i≤C μ, d̄≥c μ, so final term squared sum ≤C V²/n², expectation O(μ²). Other terms: p²/n contributes O(p⁴), p(h_i+h_j)/n contributes O(p² μ), and 2pη_ij contributes O(n² p³q)=O(μ²), each bounded by Cμ². Sum squares inequality finite 5 terms proves (5). The omitted expectation of ΣD² on bad event negligible since each D bounded n, n² entries, event polynomial-controlled to arbitrary order.

By Cauchy–Schwarz, summed cross error of D and R in expectation O(sqrt(n μ²·μ²))=O(√n μ²), no q lower needed. Therefore
 E[1_good Σ (−D_ij+R_ij)²]=n μ²[q²+O(n^-1/2)].
Uniform denominator in (2) squared is S1² d_i d_j=n² μ⁴(1+O(r_n)), so
 E ||w||²=[q²+O(r_n+n^-1/2)]/(n μ²).
The bounded bad contribution can be ignored (||w||≤2 by definition K,u bounded; zero conventions). Since r_n≥sqrt(log n/n) and λ*=O(μ^-1/2) on good, source resolvent comparison δ=(1+O(μ^-1/2))||w||² uniformly (including w=0), hence first assertion (A). Also cπ^-2=n²(1+O(r_n)) uniformly good, giving
 E(δ/cπ²)=n[q²+O(r_n)]/μ².                     (6)
This settles source Remark5.7 explicitly, not just order.

## 4. Exact second-order IPR expectation

Put a=E S1=n(n−1)p=n(μ−p), β=1+(n−2)p=μ+1−2p, E S2=aβ. Let L=Σ_{edges}η_e and Z=Σ_{unordered adjacent edges e,f}η_eη_f. Exact centered degree identities (source Lemma4.3, or expansion of each degree squared with η_e²=pq+(1−2p)η_e):
 U=S1−a=2L,
 V=S2−aβ=(4β−2)L+2Z.
They satisfy Var L=binom(n,2)pq=(a q)/2, Var Z=n binom(n−1,2)p²q², Cov(L,Z)=0 by independence/centering. Consequently E U²=O(nμ), E V²=O(nμ³). Exact Taylor identity for f(s,t)=s²/t, valid whenever S2>0:
 IPR = a/β + (2/β) U − V/β² + [U−V/β]²/S2.               (7)
This follows by completing square; no asymptotic Taylor error retained. The linear term mean0. Set J=U−V/β=−2(1−1/β)L−2Z/β. Then
 E J²=4(1−1/β)² Var L+4 Var Z/β²
      =2 a q + O(n)                      (8)
because a=Θ(nμ), β∼μ, Var Z=O(nμ²). On good, S2=nμ²(1+O(r_n)), hence E[J²/S2;good]=(2 a q+O(n))/(nμ²)[1+O(r_n)]. More precisely multiplication by 1+O(r_n) is interpreted as additive error bounded by O(r_n) E J²; no division by q. Thus
 E IPR = a/β + 2 q/μ + O(r_n/μ+μ^-2).             (9)
Using a/n=μ−p changes second term by O(μ^-2). Off event all quantities polynomial, including IPR and linear term; exact remainder in (7) uniformly polynomial for S2≥1, zero-edge graph handled source convention, negligible. Formula (9) includes the order-1/μ correction which matters when μ comparable n and is missed by only O(1/μ) error bound.

## 5. Remaining two terms and final algebra

For H(s1,s2)=s1³/s2² use Taylor around (a,aβ). On box good and mean points with s1∼nμ,s2∼nμ², second derivatives bounds:
 ∂11 H=O(1/(n μ³)), ∂12 H=O(1/(n μ⁴)), ∂22 H=O(1/(n μ⁵)).
Using E U²=O(nμ), E V²=O(nμ³), Cauchy cross O(nμ²), remainder expectation O(μ^-2). Linear term mean0, bad polynomial tails negligible. Hence
 E H=a/β²+O(μ^-2).                            (10)

On good,
 ρ=S1/S2−cπ+δ/cπ =1/μ−1/n+O(r_n/μ+μ^-2)
                    =q/μ+O(r_n/μ+μ^-2).
The first two ratios from degree concentration, δ term from source bound. Thus ρ=O(1/μ), IPR=n(1+O(r_n)), and F=cπ^-1 ρ²/(1−ρ) satisfies pointwise on good
 F=n[q²+O(r_n+1/μ)]/μ².
As noted F globally polynomial (extend by difference from t), so
 E F=n[q²+O(r_n)]/μ².                        (11)

Substitute (6),(9)–(11) into (1):
 Et= a/β−2+a/β²+2q/μ + 2n q²/μ² + O(n r_n/μ²).
All other errors O(r_n/μ+μ^-2) absorbed since μ≤n and n r_n≥1. Exact a/β=n−n q/β, a/β²=n/β−n q/β², so sum a/β−2+a/β²=n−2+μ/β−n q/β². Here μ/β=1−(1−2p)/μ+O(μ^-2), β^-2=μ^-2(1+O(1/μ)). Thus
 Et=n−1+[−(1−2p)+2q]/μ + n(2q²−q)/μ²+O(n r_n/μ²)
   =n−1+1/μ+n(2q²−q)/μ²+O(n r_n/μ²)
   =n−1+n(p²+q²)/μ²+O(n r_n/μ²),
since p+2q²−q=p²+q² and 1/μ=n p/μ². This is full (A). The coefficient ranges from1/2 at p=1/2 to1 at endpoints. At p=1 the exact complete-graph time t_K expansion n−1+1/n+O(n^-2) is consistent; at p→0 the leading correction is n/μ².

For original p bounded away from1 CLT scale σ=√(2n)q/μ, deterministic centering error /σ=O(√(n log n)/μ^1.5)=o(1) under stated additional condition. This is an explicit center over a broad regime, not claiming exact mean to finer fluctuation scale for all μ≫log n. 

# Complete geometric criterion for sharp uniform short-time power-energy regularization in spherical Hellinger–Kantorovich flows
December 28, 2026, independently audited negative result now complemented by positive and matching sharpness. Source Vaios Laschos arXiv:2611.40057v1 https://arxiv.org/html/2611.40057v1 (latest checked), §9 item4 asks uniform energy O(t^{-α}) on unbounded convex domains without global Sobolev. Their addendum reports forthcoming weak-PDE identification, not this uniform bound. Direct source-ID WRS/LTS gate previously clear; refreshed topical comparison pending. Classical local volume noncollapse has prior convex geometry literature Leonardi–Ritoré–Vernadakis arXiv1606.03906 Example3.11/Prop3.13; do not claim that geometry new. Main contribution exact criterion for the source flow, obtained using its own Cor8.13, no PDE identification or global Sobolev assumption.

## Theorem (all source sums of powers)
Let Ω⊂R^d be closed convex with nonempty interior, bounded or unbounded. Let E(z)=Σ_{i=1}^n α_i z^{p_i}, α_i>0,p_i≥1, at least one p_i>1, p=max p_i, a=d(p−1)>0, β=a/(a+2). Write ℰ(μ)=∫Ω E(ρ) dx if μ=ρdx, and ∞ otherwise. Let S̄_t be Laschos's spherical Hellinger–Kantorovich (SHK) semigroup on all probabilities established by source Cor8.13. Define
v=inf_{x∈Ω}|Ω∩B_1(x)|,    F(t)=sup_{μ∈P(Ω)} ℰ(S̄_t μ).
Then the following are equivalent:
(i) v>0 (uniform local volume noncollapse).
(ii) F(t)=O(t^{−β}) as t↓0.
(iii) F(t)=o(1/t) as t↓0.
When they hold, **F(t)=Θ(t^{−β})** as t↓0, so exponent sharp. More generally on every such Ω, whether collapsing or not, F(t)≥c t^{−β} for all sufficiently small t, and if v=0 then liminf_{t↓0}tF(t)>0 (extended-real interpretation if F infinite). Thus the requested uniform PME scaling is precisely equivalent to noncollapse, not a global Sobolev inequality. Linear terms with p_i=1 are constant on probabilities and are included; zero-coefficient terms may be discarded before taking p. All constants depend only on fixed domain geometry and energy, never initial probability. No assertion of uniform O(1/t) on collapsing domains.

## 1. Primary-source inputs and transport estimates
Source Proposition2.5 Eq2.7 gives SHK(μ,ν)=arccos(1−HK²(μ,ν)/2), HK≤SHK for probabilities. Definition2.3 Eq2.2 gives HK² as minimum logarithmic entropy–transport (LET) over nonnegative γ with marginals σ_i μ_i:
∑_i∫Ψ(σ_i)dμ_i+∫ℓ(|x−y|)dγ, where Ψ(s)=s log s−s+1≥0, Ψ(0)=1; ℓ(r)=−2log cos r if r<π/2, ∞ otherwise. These hold for arbitrary finite nonnegative measures, including unbounded domains.

**Short transport upper bound:** If a classical probability coupling π of μ,ν is supported on |x−y|≤r<π/2, choose LET competitor γ=(cos r)π, whose marginal densities both constant cos r. Then
HK²≤2Ψ(cos r)+cos r ℓ(r)=2(1−cos r),
hence SHK≤r via Eq2.7. This avoids any moment condition or external homogeneous-coupling theorem.

**Far-target lower bound at all scales:** Suppose μ supported on x with dist(x,F)≥r for Borel F⊂Ω, 0<r<π/2. For every finite-cost LET plan, its transport contribution to F is at least ℓ(r)γ_1(F)=∫_F ℓ(r)σ_1 dν. All other LET terms nonnegative, so
HK²(μ,ν)≥∫_F inf_{s≥0}(Ψ(s)+ℓ(r)s)dν = [1−e^{−ℓ(r)}]ν(F)=sin²(r)ν(F).
The scalar inf attained at s=e^{−ℓ(r)} by convexity. For r≥π/2 finite cost forbids any transported mass into F, so σ_1=0 ν-a.e. on F and HK²≥ν(F) (also source Cor2.23 Eq2.39). In all cases SHK²≥HK². This elementary all-scale estimate works with arbitrary target, no PDE assumptions.

Source Cor8.13, lines2286–90, exactly under Ω and E hypotheses above: A=p2^{p+1}; for every μ∈P(Ω) and w with finite energy and SHK²(μ,w)<1/A,
ℰ(S̄_t μ)≤3ℰ(w)+SHK²(μ,w)/t for every t>0.  (Eq U)
It follows from source Thm8.12 and supplies finite L^p density at positive times. Source Thm8.7/Lem8.3, lines2039–50 and §8.4–8.5, gives finite-energy trajectory nonincreasing energy and metric action
∫_0^T |u̇|² dr ≤ℰ(u(0))−ℰ(u(T)).
Consequently SHK²(μ,S̄_t μ)≤t ℰ(μ) for finite-energy μ, by metric absolute continuity/Cauchy–Schwarz. We use conservative factor 2 throughout, which also follows directly from exact MM energy sum and source convergence. No energy derivative or PDE is used.

## 2. Sufficiency of noncollapse: optimize the actual source observer inequality
If v>0, convexity and x∈Ω imply x+r[(Ω∩B_1(x))−x]⊂Ω∩B_r(x), hence V_r(x)=|Ω∩B_r(x)|≥v r^d for 0<r≤1. All V_r(x)>0 (even without uniform bound, by nonempty interior and convexity). The function V_r(x) is Borel by integration of jointly Borel indicator 1_Ω(y)1_{|x−y|<r}; normalized averaging kernel
P_r(x,dy)=1_Ω(y)1_{|x−y|<r}dy/V_r(x)
is a Borel Markov kernel by Tonelli. For arbitrary probability μ put w_r(dy)=∫P_r(x,dy)dμ(x). It is probability with Borel density bounded above v^{-1}r^{-d}. Thus each component ∫ρ_r^{p_i}≤(v^{-1}r^{-d})^{p_i−1}∫ρ_r=(v^{-1}r^{-d})^{p_i−1}. For r≤1,
ℰ(w_r)≤C r^{−a}, C=Σ α_i v^{1−p_i}.
The classical coupling μ(dx)P_r(x,dy) is probability with required marginals and moves only distance <r, so by Section1 SHK(μ,w_r)≤r whenever r<π/2. For t small choose r=t^{1/(a+2)}≤1 and r²<1/A. Apply source Eq U (valid for all initial, including singular and no finite moment):
ℰ(S̄_t μ)≤3C r^{-a}+r²/t=(3C+1)t^{-β}.
Uniform over μ, giving (i)⇒(ii). Since β<1, (ii)⇒(iii). This strengthens source's local O(t^{-1}) by choosing the observer depending on t, with explicit cost/energy tradeoff. No global Sobolev, weak solution, or slope regularity needed.

## 3. Necessity: collapsing geometry makes uniform o(1/t) impossible
If v=0 choose x_j∈Ω with V_j=|Ω∩B_1(x_j)|>0→0 and V_j≤1. Let μ_j uniform on that region. Set C_0=Σα_i and α_* = sum of α_i with p_i=p >0. Then
α_* V_j^{1−p}≤e_j:=ℰ(μ_j)=Σ α_i V_j^{1−p_i}≤C_0 V_j^{1−p}.
In particular e_j→∞. Put t_j=1/(8e_j)→0. Action bound yields HK²(μ_j,u_j)≤SHK²≤2t_j e_j=1/4, where u_j=S̄_{t_j}μ_j.
With L=1+π/2, target F_j=Ω\B_L(x_j) lies at distance≥π/2 from μ_j support in B_1(x_j). Far-target lower bound gives u_j(F_j)≤1/4, hence u_j(B_L(x_j))≥3/4. Convex homothety of Ω∩B_L(x_j) about x_j by 1/L implies volume ≤L^d V_j. Hölder on this ball and the highest-power term now give
ℰ(u_j)≥α_* (3/4)^p |Ω∩B_L(x_j)|^{1−p}
≥α_* (3/4)^p L^{−a} V_j^{1−p}≥c e_j,
where c=(α_*/C_0)(3/4)^p L^{-a}>0. Thus t_j F(t_j)≥c/8, contradicting (iii). This establishes iff. In fact the lower estimate holds for every sufficiently small t: the continuous map x↦V_1(x)>0 (difference bounded by Lebesgue volume of the symmetric difference of translated unit balls) has connected image since Ω convex. Its infimum zero means this image contains (0,V_*] for any one attained V_*>0. The function e(V)=Σ α_i V^{1−p_i} is continuous strictly decreasing to infinity as V↓0 (at least one p_i>1). Therefore for every sufficiently small t choose x with V=V_1(x)≤1 and e(V)=1/(8t). The above proof applies with this x, giving tF(t)≥c/8 uniformly, hence the asserted liminf. No infinite-energy initial needed. The earlier collapsing single-power proof is strictly subsumed except its explicit geometry illustration.

## 4. Matching short-time lower scale, valid even without noncollapse
Fix an interior point x_* with B_{R_*}(x_*)⊂Ω. For r≤min(R_*/2,1) let μ_r be uniform on B_r(x_*), with volume ω_d r^d. Its energy e_r≤C_1 r^{-a}, C_1=Σ α_i ω_d^{1−p_i}. Given small t choose r=(K t)^{1/(a+2)}, K=max(1, 8π² C_1), so r≤min(R_*/2,1). Then action yields HK²(μ_r,u_t)≤2t e_r≤(2C_1/K)r²≤r²/(4π²), where u_t=S̄_t μ_r. Target F=Ω\B_{2r}(x_*) is at least r from μ_r support. Section1 all-scale lower estimate yields
u_t(F)≤HK²/sin²r≤[r²/(4π²)]/[(2r/π)^2]=1/16,
since r≤1<π/2 and sin r≥2r/π. Thus u_t(B_{2r})≥3/4 (even ≥15/16). Hölder and volume bound |Ω∩B_{2r}|≤ω_d (2r)^d give
ℰ(u_t)≥α_* (3/4)^p [ω_d (2r)^d]^{1−p}=c_1 r^{-a}=c_1 K^{-β} t^{-β}.
Therefore sup F(t)≥c_2t^{-β} for all sufficiently small t in every Ω, establishing Θ under noncollapse. No assertion this lower is attained by a single fixed initial datum, or sharp multiplicative constant.

## 5. Explicit collapsing convex example
Prior independent candidate [original negative theorem](Proof.md) contains smooth strictly convex Ω in d≥3:
Ω={(x,y,z): x∈R^{d−2}, |y|<1, z≥(1+|x|²)/(1−y²)}.
Boundary function half-sum of perspectives (1+|x|²)/(1±y), strictly convex smooth, epigraph closed because blowup at |y|=1; at x_R=(Re_1,0,R²+1), unit-window y-width O(R^{-1/2}), so volume→0. Thus source universal assertion on arbitrary unbounded convex domains is false; this theorem identifies precise replacement. Noncollapse applies even if a global homogeneous Sobolev inequality is absent (e.g. long convex strip/cylinder; no global Sobolev claim needed for proof). Leonardi–Ritoré–Vernadakis arXiv1606.03906 Example3.11 and Prop3.13 mandatory antecedents on convex geometry and uniform geometry. Scope applies to all source sums of powers and all d≥1 but collapsing example d≥3; no claim every d≤2 convex domain noncollapsing without separate proof.

## Priority and verification boundaries
The only source dependence for upper rate is Laschos Cor8.13 and simple local averaging; action and LET for lower/necessity. The original question explicitly remains in latest v1 §9 item4, and earlier direct WRS exact source ID and author/topic screens zero; fresh topical screen pending. This is a complete sharp geometric iff for requested uniform energy estimate, not solution to weak PDE identification, L∞ bound, pressure H¹ bound, or the other open problems in §9. No public edits, no external peer review, no formalization claimed. Prior lane independently audited the proof and suggested the continuous-volume strengthening above. Three independent mathematical audits passed. For p_i=1 terms, remove them (constant on probabilities) before applying source Cor8.13, then restore them; the bounds remain valid. Direct source and topical registry gate found no exact iff theorem; historical priority provisional.
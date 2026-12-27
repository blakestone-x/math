# Positive coexistence equilibrium for the original plankton PDE–ODE under a uniform prey-boundary invasion condition

Mathematical candidate, same source program, no public edits. Parent proof Perasso-Richard-Azzali-Venturino-Plankton-ReactionDiffusion-Section4-Exact-Extinction-Persistence-Eigenvalue-Threshold-Critical-Algebraic-Profile-AllFunctionalResponses-SteadyState-Review-20261228.md exact20418B establishes sharp prey threshold and predator-free equilibria. This companion proves an actual all-three-positive equilibrium under a sufficient predator invasion condition, not a necessary-and-sufficient predator threshold or universal coexistence. Actual g in source includes g≡0, so coexistence cannot hold unconditionally. Source Perasso–Richard–Azzali–Venturino arXiv:1902.00752v2 https://arxiv.org/pdf/1902.00752 Eq(1)–(3), Assumption1, §4 p19 leaves nontrivial steady states open. DOI10.1111/sapm.12345. Prior population invasion + fixed point index/degree approaches known broadly: e.g. DCDS-B DOI10.3934/dcdsb.2020359 two phytoplankton species recycling, Du–Hsu SIAM JMA40 (2008) distinct prey taxis, cited in parent; current related 2026 phytoplankton-zooplankton river models have different PDE predator and boundary conditions. No first claim generic invasion or degree method. Source-specific result handles original spatially uniform predator ODE and fixed Dirichlet nutrient boundary under source arbitrary bounded-on-balls Lipschitz nonlocal g≤L_g p. Current direct source/title/citation and live repo gates as in parent; prior provisional. No ecological empirical implication.

## Theorem

Retain original model and all parameters, definitions of n_p and principal invasion eigenvalue λ and positive eigenfunction φ (normalized L²) from parent. Assume λ>0. Define prey-only stationary set
 E_0={p∈C([0,H]): p>0, D p''+(a_p−mp)p=0, p'(0)=p'(H)=0},
 where n_p solves D n''=A(p,h)p f(n), n'(0)=0,n(H)=nH, 0≤n≤nH, and a_p=A(p,h) f(n_p). This E_0 is nonempty compact in C, with all profiles bounded above and uniformly separated from zero, also min_h p bounded away0, and it depends on prey/nutrient parameters but not predator mortality m, utilization k, or response g. Put
             m_* = (k/H) min_{p∈E_0} ∫_0^H g(p)(h) dh.
If m<m_* (and m>0 source), there is an equilibrium (n*,p*,z*) with n*,p*>0 everywhere and z*>0. This holds either source light attenuation law. In particular m_*>0 whenever g satisfies source Assumption1 and ∫g(p)>0 for each strictly positive continuous profile p, e.g. usual positive-for-p>0 local Holling/Ivlev responses, so all sufficiently small positive predator mortalities admit positive coexistence.

No claim that m≥m_* precludes coexistence: other prey-only equilibria may be differently invadable, and coexistence may appear via nonlinear effects. No claim of coexistence dynamics or predator persistence. For λ≤0 no positive coexistence by extinction theorem in parent.

## 1. Compact E_0 and explicit positivity

Parent Section7 constructs n_p uniquely by strictly convex mixed-boundary energy, map continuous C_+→C and 0≤n_p≤nH; λ>0 implies nH>0. All prey-only equilibria satisfy fixed point p=R_M[(M−mp+a_p)p], R_M=(−D∂²_N+M)^{-1}, for any M≥mp>0. This positive resolvent has bounded kernel on compact square, so ||p||∞≤C∫p. Integrated prey equation gives mp∫p=∫a_p p. Choose mixed smooth ψ∈[0,1], ψ'(0)=0,ψ(H)=0, ψ=1 outside bottom strip of width δ. Nutrient stationary test yields ∫ψ a_p p=D∫ψ''(n_p−nH)≤C_ψ. The remaining strip cost ≤Cδ||p||∞≤C'δ∫p; choose δ sufficiently small to absorb into left mp∫p. This gives uniform profile bound independent of predator parameters. Compactness follows from fixed-point smoothing (bounded RHS, uniform W^{2,∞}, compact C). A nonzero p≥0 stationary is strictly positive by linear elliptic ODE and Neumann boundary (zero plus zero derivative forces whole solution zero). If p_j→0 uniformly, n_p→nH and a_p→a0 uniformly. Testing stationary equation by φ shows 0=λ∫φp+∫φ(a_p−a0)p≥(λ/2)∫φp>0 for all small nonzero p, impossible. Hence closed positive stationary subset bounded away zero and compact. Nonempty by parent. Minimum of min_h p over this compact set positive since each strictly positive. Continuity g:L∞_+→L∞ implies integral continuous, attaining minimum. Thus pointwise positive local Holling g has strictly positive minimum invasion.

An optional explicit lower scale for E_0: nutrient deficit w=nH−n_p=R_Mix(a_p p), where R_Mix=(−D∂²_ND)^{-1} has bounded kernel in 1D. Hence ||w||∞≤C∫p. Since 0≤a_p≤a0 and f Lipschitz on positive domain, and self-shading deviation bounded by rν∫p, we have ||a0−a_p||∞≤C_A∫p with C_A>0 depending prey parameters. Weighted stationary equation then gives λ≤C_A∫p, so ∫p≥λ/C_A. Stationary p compared for time1 to e^{-mp} S_N(1)p (a_p≥0) gives min_h p≥c_N e^{-mp} λ/C_A. For local g(p)=G(p) continuous positive p>0 and known uniform p bound Pmax, this yields m_*≥ k min_{u∈[c_N e^{-mp} λ/C_A,Pmax]}G(u)>0, if one wants explicit sufficient parameter threshold. No circular dependence on m.

## 2. Positive perturbed fixed-point maps

Let φ positive Neumann principal eigenfunction as above, and choose B≥1, M0≥1 arbitrary fixed constants. For z≥0, set M(z)=mp+L_g z+M0. For ε∈(0,1] define compact map of C([0,H])×R:
  T_ε(p,z) = (
   R_{M(z_+)}[(M(z_+)−mp+a_{p_+})p_+−z_+g(p_+)+εφ],
   [(B+(k/H)∫g(p_+)) z_+ +ε]/(B+m)
              ).
Use positive parts only to define map outside cone, no change for genuine positive solution. RHS first component nonnegative by g(p)≤L_g p and M(z) choice, and φ>0; resolvent positive. Scalar component also positive. On each bounded product set, M(z) bounded above and bounded away zero, RHS uniformly L∞ even if g(p) spatially rough; resolvent on interval maps bounded sets to uniformly W^{2,∞} (and C compact). Continuity including variable M follows resolvent identity, g local L∞ Lipschitz, n_p continuity, and positive part Lipschitz; compactness of scalar component automatic. For each ε we apply Schaefer/Leray–Schauder to get fixed point, after proving parameter-uniform bound for all homotopy pairs (p,z)=t T_ε(p,z), t∈[0,1]. Every homotopy pair nonnegative by positivity, so omit plus below. They obey p∈W^{2,∞} with NN boundary and
 D p''+[t a_p−t mp−(1−t)M(z)]p−t z g(p)=−tε φ,           (1)
 [m+(1−t)B] z=t(k/H) z∫ g(p)+tε.                        (2)
Although M(z) can grow with z, the next bound is independent of it.

## 3. Uniform a priori bound and passage to positive coexistence

Since a_p≤r/χ and g≥0, rewrite (1) with any fixed B0>0 as
 (−D∂²_N+B0)p≤(B0+r/χ)p+εφ
a.e. Thus apply fixed positive resolvent R_{B0}; kernel bounded on compact interval, giving ||p||∞≤C(∫p+1) uniformly t,ε,z. This avoids using variable M(z) for an L1→L∞ estimate. Integrate (1) and combine with (2) multiplied by H/k:
 [(1−t)M(z)+t mp]P + [m+(1−t)B] H z/k
    = t∫ a_p p+tε(∫φ+H/k),  P=∫p.
Predation cancels exactly with same homotopy t in both equations. Left≥mp P+m H z/k. As in section1, nutrient stationary test by ψ gives ∫ψ a_p p≤C_ψ; remaining strip ≤Cδ||p||∞≤C'δ(P+1), constant independent homotopy and z. Choose δ small to absorb into mp P. Therefore P,z bounded uniformly (may depend on positive m,k), and p∞ uniformly by fixed-resolvent bound. Schaefer yields a perturbed fixed point for each ε∈(0,1]. 

Take ε_j↓0; compactness on uniform bounded set (including RHS perturbations tending zero) yields convergent subsequence p_j→p*,z_j→z*, n_{p_j}→n*, and limiting nonnegative equilibrium. At perturbed t=1, equation (2) gives
               [m−(k/H)∫g(p_j)] z_j=ε_j>0,
so z_j>0 and (k/H)∫g(p_j)<m. If p*=0 then limiting unperturbed predator equation (g(0)=0) forces z*=0 because m>0. But near (0,0), a_p→a0 and z small; testing (1) at t=1 against φ gives
 λ q_j+∫φ(a_{p_j}−a0)p_j−z_j∫φ g(p_j)
         =−ε_j ∫φ²=−ε_j,
 q_j=∫φ p_j≥0.
Left≥[λ−||a_{p_j}−a0||∞−z_j L_g] q_j≥(λ/2)q_j≥0 for all sufficiently large j, contradiction. Hence p* nontrivial. If z*=0, prey-only limiting p* is in E_0, strongly positive by elliptic comparison, and continuity of g plus perturbed scalar inequality gives (k/H)∫g(p*)≤m, contradicting strict invasion condition m<m_*. Therefore z*>0. Finally p* positive everywhere: its stationary equation linear bounded-multiplier D p''+(a_p−mp−z g(p)/p)p=0, define multiplier0 for ratio at zero; g≤L_g p ensures bounded. A nonnegative nonzero solution with NN is strictly positive by standard positive-resolvent/maximum principle, even for merely measurable multiplier (or integrate first-order system with Gronwall at a zero derivative). n*>0 from nH>0 nutrient ODE. All conditions and original source boundaries exact. This completes existence of actual tri-positive stationary state under explicit sufficient condition. No claim of uniqueness, global dynamics, or necessary condition.
# Planar unrestricted full-capacity insulation: unique mass threshold determined by the core's isoperimetric ratio

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [phase-prior-audit.md](phase-prior-audit.md), [phase-formal-audit.md](phase-formal-audit.md). Frozen pre-status SHA-256 1316098b0bb5a29accb1e53ec075779edf1d865cafc42c37949eac8d1cb0612d. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion, 26 December 2026. Same optimal insulation research program, not a separate named-problem count. Primary Cristoforoni–Villone, *Symmetry-breaking and local stability of a two-phase eigenvalue problem in optimal insulation*, arXiv:2607.07218v1, https://arxiv.org/pdf/2607.07218 Eq(1.1), variational quotient pp1–2; full outer-domain heat-capacity denominator, shell conductivity ε, fixed Robin coefficient β, or exterior Dirichlet. Their local outer-ball and fixed-profile thin-limit results (§5.2) are prior and not contradicted.

Dependency: the separately frozen and independently audited planar unrestricted-shell theorem, `Cristoforoni-Villone-Planar-Full-HeatCapacity-Unrestricted-Outer-Shells-Exact-Minimum-Core-Bubble-Phase-and-Strict-Ellipse-Transfer-Companion-20261226.md`, 13050 bytes SHA6713f788c895bf49feb1fc6e40f53d7f11692345d82984bbc4b5987fb44a91d8, proves that, for each fixed smooth convex planar core K and normalized insulation mass m>0, the optimized full heat-capacity eigenvalue converges to
```
Λ*(m,β;K) = min{ λ(m,β;K), C*/m },    C* = π λ_1^D(B_1).
```
Here λ is the optimized thin, core-normalized eigenvalue, B_1 is the unit disk and λ_1^D its ordinary first Dirichlet eigenvalue. We use that theorem without duplicating its normal-coating recovery or remote localized ball construction. This companion classifies exactly which branch is smaller as m varies; it does not classify outer-domain optimizers, finite ε transition, or eigenfunction localization of every near-minimizer. No hardware or settled priority claim.

## Theorem

Fix any bounded open smooth convex K⊂R², area A>0 and perimeter S>0, and β∈(0,∞], interpreting β=∞ as exterior Dirichlet. Put Q=S²/A and T=π λ_1^D(B_1). Then the function M(m)=m λ(m,β;K) on m>0 is continuous, strictly increasing and concave, with limits
```
M(0+) = 0,    M(+∞) = Q.
```
Consequently:

* If Q≤T, for every finite m>0 the optimized unrestricted full-capacity thin limit is strictly on the core branch, Λ*=λ<C*/m. This remains strict at Q=T for every finite m.
* If Q>T, there is exactly one m*=m*(K,β)∈(0,∞) solving M(m*)=T. For 0<m<m*, Λ*=λ<C*/m; for m>m*, Λ*=C*/m<λ; at m=m* the two limiting values agree. Both constructions achieve the limiting value there as infima, not necessarily an attained finite-thickness optimizer.
* In particular disks are always strictly in the core branch. Smooth elongated ellipses can be in the second case since Q is unbounded among smooth convex fixed-area planar cores. Thus the unrestricted full-capacity localization branch in dimension two is genuinely present for a class of smooth cores and fixed finite masses, not merely a formal minimum.

The numerical threshold T may equivalently be written π j_{0,1}², where j_{0,1} is the first positive zero of J_0. Its exact value need not be approximated in the proof.

## 1. Thin optimization and attainment in the relaxed measurable thickness class

Write b=1/β, with b=0 for β=∞. Let f=Tr u on ∂K, and for each u∈H¹(K) define
```
B_m(f) = inf_{h≥0, ∫∂K h=m} ∫∂K |f|²/(b+h).
λ(m,β;K) = inf_{||u||₂=1} [ ∫K|∇u|² + B_m(Tr u) ].
```
Thickness h is measurable L¹, zero allowed. For b=0 use 0/0=0 and positive numerator divided by zero as +∞. This is exactly the relaxed thin value in the dependent theorem. Approximation by smooth positive normalized thicknesses and smooth core trials is already part of that theorem; no regularity of optimal h asserted here.

When b=0, Cauchy–Schwarz yields B_m(f)=(∫|f|)²/m, attained by h=m|f|/∫|f| if ∫|f|>0, and any h otherwise. When b>0, if f=0 a.e. any h attains the value zero. Otherwise there is unique t>0 with ∫ (|f|/t−b)_+=m. Indeed this integral is continuous decreasing in t>0 by dominated convergence locally, tends to ∞ as t↓0 because f nonzero, and tends to zero as t↑∞ since ≤||f||₁/t; strictly decreases wherever its value is positive, since on { |f|> b t₂ } for t₂>t₁ with positive integral at t₂ the integrand strictly decreases. Put h*= (|f|/t−b)_+. Then h*∈L¹ is admissible. For almost every point, the convex function h↦ |f|²/(b+h)+t² h on h≥0 is minimized at h*, by its derivative or direct one-variable minimization. Integrating and subtracting the common t²m proves attainment. No assumption f continuous is needed.

For fixed b>0, for any f₁,f₂∈L²(∂K) and any feasible h,
```
|∫ |f₁|²/(b+h) − ∫ |f₂|²/(b+h)| ≤ b^-1 || |f₁|²−|f₂|² ||₁
 ≤ b^-1 (||f₁||₂+||f₂||₂)||f₁−f₂||₂.
```
Taking infima on both sides (first in one direction then reversed) proves continuity of B_m on L². For b=0 it follows from the exact L¹ formula and finite boundary measure.

The λ infimum is attained: a minimizing sequence normalized in core L² has bounded gradient, hence bounded H¹. Weak convergence in H¹ and strong convergence in L²(K) and L²(∂K) after a subsequence follow by Rellich and compact trace on fixed smooth K. Norm retained, gradient energy weakly lower semicontinuous, boundary functional continuous by the preceding argument. A minimizing u may be taken nonnegative by replacing with absolute value, without altering norm and boundary functional or increasing energy. Together with attainment of h for its trace we obtain a minimizing pair for every m.

Every minimizing u is nonconstant. If u=c≠0 normalized and constant (real u suffice), choose a nonnegative nonzero φ∈C_c^∞(K), replace by u_t=c+sgn(c)tφ for t>0 and normalize by its new L² norm. Before normalization the trace is unchanged; the added gradient energy is t²∫|∇φ|². Meanwhile ||u_t||₂²=1+2|c|t∫φ+t²||φ||₂², increasing linearly. The constant's original positive boundary energy, at least (S|c|)²/(m+bS) by Cauchy–Schwarz, is thereby strictly decreased after normalization for small t, more than the O(t²) gradient increase. Homogeneity of B_m handles normalization. Thus a constant cannot minimize, and any minimizing u has ||∇u||₂²>0 since K connected.

## 2. Monotonicity, concavity and strictness

Scale the thickness h=m g, where g≥0, ∫g=1. Then
```
M(m) = inf_{||u||₂=1, g≥0, ∫g=1}
 [ m∫|∇u|² + ∫ |Tr u|² m/(b+mg) ].                 (2)
```
When b=0 the boundary term is independent of m (∞ convention at zero g, admissible finite-energy pairs common to all m), so each pair's finite objective is affine in m with nonnegative slope. For b>0 and fixed finite g≥0, the scalar function m/(b+mg) is increasing and concave: first derivative b/(b+mg)²≥0, second −2bg/(b+mg)³≤0, including g=0. The integral against |Tr u|² and the added linear gradient term preserve concavity and monotonicity. The infimum of concave functions is concave: for any pair its objective at a convex combination of masses is at least the combination of its two objective values, each bounded below by the respective infimum. Since M is finite and nonnegative (constant admissible thickness/core trial suffices), finite concavity on (0,∞) entails continuity. Infimum of increasing functions is nondecreasing.

For strictness, take 0<m₁<m₂ and an attaining pair (u₂,h₂) at m₂, with g₂=h₂/m₂. Evaluate the same u₂,g₂ in (2) at both masses. Nondecreasing boundary term and positive gradient for u₂ imply
```
M(m₂) ≥ M(m₁)+(m₂−m₁)∫|∇u₂|² > M(m₁).
```
This uses only attained relaxed thickness, not positive smooth coating at either m. In the Dirichlet b=0 case the same pair has finite boundary term at m₁ if finite at m₂. No compactness of h itself needed for strict monotonicity.

## 3. Endpoint limits and the threshold

Taking a normalized Dirichlet test in core with trace zero shows λ≤λ_1^D(K), hence 0≤M(m)≤m λ_1^D(K)→0 as m↓0.

For any m, normalized constant u=A^-1/2 and h=m/S give
```
M(m) ≤ (S²/A) m/(m+bS) ≤ Q.
```
For the reverse large-mass limit take minimizing u_m≥0, normalized. Since M≤Q, ||∇u_m||₂²≤Q/m→0. Poincaré on fixed connected K gives ||u_m−average(u_m)||₂→0. Nonnegativity and core normalization imply average(u_m)→A^-1/2, hence u_m→A^-1/2 strongly H¹. By trace continuity ∫∂K |Tr u_m|→S/√A. Cauchy–Schwarz with reciprocal resistance for any h (including b=0 finite-energy convention by ignoring zero denominator where f=0) gives
```
B_m(f) ≥ (∫|f|)²/(m+bS).
```
Therefore liminf_{m→∞} M(m)≥lim (m/(m+bS))(∫|Tr u_m|)²=Q. This proves equality of endpoint limit. In particular M(m)<Q for all finite m by strict monotonicity.

Now compare the strictly increasing continuous M with constant T. If Q≤T, M(m)<T for every finite m. If Q>T, intermediate value gives exactly one crossing as claimed. The dependent planar unrestricted-shell theorem converts the comparison directly to the branch for Λ*, dividing by m. For a disk, Q=4π; domain monotonicity of ordinary Dirichlet eigenvalue under B_1⊂(-1,1)² gives λ_1^D(B_1)≥π²/2>4, hence Q<T without any Bessel approximation. For fixed-area ellipses semiaxes a and c/a, perimeter≥4a (length of each half boundary is at least distance 2a between the major-axis endpoints), so Q→∞ as a→∞. This proves existence of both classes in the specified smooth convex setting.

## Prior status and limitations

The thin functional and its optimized thickness formula are classical; the exact Dirichlet trace-L¹ formulation and finite Robin waterfilling are prior in the audited insulation program and Della Pietra–Oliva. The proof here is an elementary consequence of those and the new planar competing-limit theorem; no claim that monotonicity itself is first discovered. Direct CV source Eq1.1 and §5.2 checked in parent and prior audits; prior search on parent arbitrary connected shell asymptotics provisional. The new useful scope is the complete limiting branch decision for every fixed smooth convex planar core, fixed β>0 or Dirichlet, and every m>0. This does not calculate m* explicitly, assert finite ε transition, or prove outer shell minimizer attainment, uniqueness, exact geometry, or empirical thermal performance.
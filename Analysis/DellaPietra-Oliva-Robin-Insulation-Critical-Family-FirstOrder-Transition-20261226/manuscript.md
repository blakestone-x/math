# Optimal convective insulation of a ball: exact critical family and first-order transition

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [geometry-audit.md](geometry-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 1d89d2dc14593bbe51e4677fb075d4be748f6cea41a273c607d355396914047b. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

**Candidate rigorous theorem, internally unaudited at freeze; priority provisional.** This completes the endpoint omitted by Della Pietra–Oliva, *Some remarks on optimal insulation with Robin boundary conditions*, Calc. Var. 64, 151 (2025), DOI [10.1007/s00526-025-03009-2](https://doi.org/10.1007/s00526-025-03009-2), published 5 May 2025, direct [open PDF](https://d-nb.info/1374268240/34), §3 equations (7)–(12), §4 Theorem 4.1 pp.10–13. That theorem proves radial/nonradial minimizers on strict sides of an implicitly defined threshold, not the equality case; it does not explicitly call the endpoint an open problem, so present this as a sharp completion, not an asserted named conjecture solution. The new result is the entire optimal family at equality, exact slope discontinuity and convergence of every subcritical optimal configuration to a maximally asymmetric boundary profile. This is an exact variational model, not finite-thickness experimental validation.

## 1. Statement

Let B=B_R⊂R^d, d≥2, surface area S, let β>0, and let h≥0 on ∂B have integral m>0. The variational problem of the source is

λ(m,β)=inf_{u∈H¹(B), ||u||₂=1, h≥0, ∫h=m} [∫_B |∇u|² + ∫_∂B β u²/(1+βh)].

We describe all nonnegative normalized minimizers (the source convention); changing overall sign does not change the energy or insulation. Put μ=first nonzero Neumann eigenvalue on B and β_*=R μ/(d−1). Define total effective thickness M=m+S/β and critical M_*=S/β_*.

(i) If M>M_* then the unique nonnegative normalized optimal u is the positive radial principal Robin eigenfunction with constant coefficient S/M, and h=m/S. Its exact eigenvalue is λ_R(S/M)<μ.

(ii) If M<M_* then λ(m,β)>μ and every minimizing u and h is nonradial; h cannot be constant, since constant h has radial principal eigenfunction. The optimum is strictly less than λ_R(S/M), by a two-mode perturbation described below.

(iii) If M=M_* (possible with m>0 exactly when β>β_*) then λ=μ. Let r be the positive radial principal Robin eigenfunction at β_* normalized in L²(B), with trace U>0. Let v_e, for e∈S^{d−1}, be the first nonzero Neumann eigenfunction normalized in L²(B), with angular direction e, chosen so its boundary trace at Rω is V(e·ω), V>0 independent of e. Put q=(1−β_*/β)U/V>0. All nonnegative normalized minimizing pairs are exactly

u=a r+b v_e,  a²+b²=1, a>0, 0≤b≤qa,
h(Rω)=m/S+[b V/(β_* a U)] (e·ω).

For b=0 the choice of e is irrelevant. Equivalently, the optimal insulation profiles are exactly the closed d-dimensional affine ball h(Rω)=m/S+z·ω, |z|≤m/S. Every profile in this ball has the stated unique normalized nonnegative optimal u. In particular both radial and genuinely nonradial minimizers coexist at the transition. At maximal |z|=m/S, the thickness vanishes at just one antipodal boundary point.

(iv) Fix β>β_* and write m_c=M_*−S/β>0. At m=m_c the derivative of the optimum as a function of m has unequal finite one-sided values

λ'_−(m_c,β)=−β_*² U²/(1+q²),
λ'_+(m_c,β)=−β_*² U².

Thus λ has a strict downward slope jump and is not differentiable at m_c. For *every* sequence m_j↑m_c and choice of nonnegative normalized minimizing pairs (u_j,h_j), the H¹(B) distance of u_j to the critical family with b=q/√(1+q²) tends to zero, and the L²(∂B) distance of h_j to the family h=m_c/S+z·ω, |z|=m_c/S tends to zero. Full convergence modulo rotations follows since this family is one rotation orbit. In contrast, as m↓m_c from above, u converges in H¹ to r and h to the constant m_c/S. The natural anisotropy norm thus jumps: ||h_j−m_j/S||_{L²(∂B)}→m_c/√(d S) on the lower side, whereas it is identically zero above. There is no claim of uniqueness of the nonradial optimum away from criticality.

For β=β_* and every m>0 case (i) applies. For β<β_* the same is true. If m=0, h=0 is forced, the ordinary Robin principal eigenfunction is radial, including β=β_*; the subcritical nonradial claim requires m>0. No singular Robin coefficient at finite β.

## 2. Ball spectral facts and a direct comparison form

For α>0 write λ_R(α) for the first constant-coefficient Robin eigenvalue on B. The positive normalized ground state is radial by rotational invariance and simplicity. Its eigenvalue increases strictly and continuously from zero to the first Dirichlet eigenvalue λ_D, as α increases from zero to infinity (usual variational characterization, compact trace, positivity). The ordinary Neumann spectrum on a ball is classical separation of variables; μ is of angular degree 1, multiplicity d, and 0<μ<λ_D. For completeness, the separation radial Bessel formula is r_ℓ(ρ)=ρ^{-ν}J_{ν+ℓ}(kρ), ν=d/2−1. The first Neumann radial nonzero eigenvalue has kR equal to the first positive zero of J_{ν+1}, while the first angular degree 1 Neumann value is strictly smaller than the first zero of J_{ν} (using the argument below or the standard Bessel interlacing). Higher angular degree has strictly larger first Neumann eigenvalue because its radial Rayleigh quotient adds the strictly increasing centrifugal potential ℓ(ℓ+d−2)/ρ². The angular degree-one first radial factor is positive on 0<ρ≤R, by Sturm–Liouville positivity. Thus its trace amplitude V is nonzero and can be chosen positive.

The first degree-one Neumann critical k at μ=k² obeys

0 = (ρ^{-ν}J_{ν+1}(kρ))'|_{ρ=R}
= R^{-ν}[kJ_ν(kR)−(d−1)J_{ν+1}(kR)/R].

To see μ<λ_D without presupposing interlacing, use the first Dirichlet radial ground state r_D at k_D R=j_{ν,1}; its angular derivative radial magnitude equals k_Dρ^{-ν}J_{ν+1}(k_Dρ)>0 on (0,R], because r_D is strictly decreasing by the radial ODE. At ρ=R this magnitude has strictly negative derivative (radial ODE r_D(R)=0 and r_D'(R)<0); the logarithmic boundary derivative of the degree-one solution is positive as k↓0 and continuous up to k_D. Hence its first Neumann zero lies before k_D. The first nonzero radial Neumann k is larger than k_D by J_{ν+1}>0 up to k_D; this positivity follows on that whole interval from r_D'<0. This verifies the first Neumann mode description without additional zero-ordering claims.

At k=√μ the radial r(ρ)=Cρ^{-ν}J_ν(kρ)>0 on the closed ball since k<k_D. Its boundary logarithmic derivative is

−r'(R)/r(R)=k J_{ν+1}(kR)/J_ν(kR)=k²R/(d−1)=β_*.

Consequently λ_R(β_*)=μ, with exactly the source's implicit β_* characterized explicitly.

For any nonnegative u and admissible h, ordinary Cauchy–Schwarz yields

∫_∂B βu²/(1+βh) ≥ (∫_∂B u)²/(S/β+m) = (∫_∂B u)²/M.   (1)

Equality, if the boundary mean of u is positive, is exactly u/(1+βh) constant a.e. (When trace zero, both sides zero, but such a normalized function has Dirichlet energy ≥λ_D.)

Let ū denote the spherical average of u, taken at each radius, and w=u−ū. Rotational averaging is an orthogonal projection both in L² and in the Dirichlet form (rotation invariance); w has zero integral in B and on ∂B. The auxiliary rank-one boundary energy separates exactly into

∫|∇u|²+(∫_∂B u)²/M
= [∫|∇ū|²+(S/M)∫_∂B ū²] + ∫|∇w|²
≥ λ_R(S/M)||ū||² + μ||w||².   (2)

The boundary equality used that ū has constant trace. For signed u we may instead start with |u|, which preserves L² norm and energy; it suffices to analyze nonnegative minimizers as the source does.

If M>M_* then λ_R(S/M)<μ. Equality in the lower bound (2) forces w=0; the normalized radial eigenfunction with constant h achieves it. Equality in (1) forces h=m/S, so uniqueness holds. If M<M_*, (2) gives λ≥μ. An attained nonnegative minimizer cannot have equality, because λ_R(S/M)>μ and equality then forces ū=0, whence nonnegative u=0 a.e. Thus λ>μ. If such a minimizer were radial, the optimal h for its trace is constant by Cauchy–Schwarz; then u would be the radial principal eigenfunction with value λ_R(S/M). But for this r_M and a first angular Neumann v_e, sufficiently small ε>0 makes uε=(r_M+εv_e)/√(1+ε²) nonnegative and its boundary trace greater than its boundary mean times S/(S+βm). Therefore hε from equality in (1) is nonnegative and has the prescribed mass; equality is available. The resulting normalized energy is (λ_R(S/M)+ε²μ)/(1+ε²)<λ_R(S/M). This excludes every radial minimizer. Constant h would force its own principal eigenfunction to be radial, so h is nonconstant as well. This also gives a short alternative proof of the strict portions of the source theorem, without spherical rearrangement. We do not claim those strict portions as new.

## 3. Critical equality classification

At M=M_* both spectral lower bounds in (2) equal μ. The radial constant-thickness pair attains μ, so any nonnegative minimizing pair must realize equality in (1) and in both components of (2). Since ū is nonzero by positivity, ū=a r for a>0; w lies in the first nonzero Neumann eigenspace and is of form b v_e with b≥0 (rotation invariance and the degree-one angular representation). Orthogonality yields a²+b²=1. On the boundary,

u(Rω)=aU+bV(e·ω),    c=(∫u)/(S+βm)=aU/(1+βm/S)=aU β_*/β.

The necessary and sufficient nonnegativity of h=u/(βc)−1/β is exactly u≥c on the boundary, equivalently bV≤aU(1−β_*/β), since the linear angular mode attains both ±V and its trace is continuous. The resulting h formula in (iii) follows.

Conversely choose any allowed a,b,e and construct u,h by these formulas. The trace satisfies u≥c>0, and −Δu=μu. Since μ<λ_D, testing the weak equation with the negative part u_-∈H_0^1 forces u_-=0; hence u is nonnegative throughout B. The h integral is m, and both inequalities (1) and (2) are equalities. This constructs every listed minimizer. The map from amplitude b/a∈[0,q] to profile amplitude |z|=bV/(β_*aU) runs exactly from 0 to (1−β_*/β)/β_*=m/S, and for each z the angle and ratio b/a are fixed. This proves the complete sharp profile classification.

## 4. Envelope theorem, kink and limiting optimizer selection

Here β is fixed finite and m varies in a compact subinterval of (0,∞) containing m_c. For a nonnegative boundary trace f∈L² define G(m,f)=min_{h≥0, ∫h=m} ∫β f²/(1+βh). The water-filling scalar c=c(m,f) is the unique nonnegative solution

∫(f−c)_+=β m c.   (3)

This value is positive unless f=0 a.e. For c>0 the minimizing profile is h=(f/c−1)_+/β; if f=0 the minimum is zero and any h works. This formula is the source Proposition 3.1 (and prior Della Pietra et al. 2021), not a new claim. It also follows directly by introducing the mass multiplier β²c² and minimizing the scalar function β f²/(1+βh)+β²c² h pointwise. Consequently

G(m,f)=sup_{t≥0}{β∫[f²−(f−t)_+²]−β²m t²}.   (4)

The nonnegative maximizer is c: differentiating in t gives 2β[∫(f−t)_+−βmt], strictly decreasing, zero uniquely at c. This establishes (4) also for f=0. From (3), for two traces f,g≥0 at the same m, the strict monotonicity slope at least βm in c gives |c(m,f)−c(m,g)|≤||f−g||₁/(βm). This bound is valid for every m>0, with no large-mass assumption. The same argument at m,m' gives |c(m,f)−c(m',f)|≤|m−m'|c(m',f)/m. In particular c is jointly continuous at positive m for L¹ trace, and bounded by ||f||₁/(βm).

Using (4) at the maximizers c=c(m,f), c'=c(m',f) gives

−β²c²(m'−m) ≤ G(m',f)−G(m,f) ≤ −β²(c')²(m'−m) (m'>m).

Taking the limit, and using the analogous reversed inequalities for m'<m, proves ∂_m G(m,f)=−β² c(m,f)², jointly continuous in (m,f) for m>0 and f∈L¹∩L². G is jointly continuous under strong L² convergence: in (4) c is continuous and bounded on convergent sequences, and the integrals of f² and (f−c)_+² converge by L² norm continuity. Alternatively minimizing over h bounded weights β/(1+βh)≤β gives a direct trace continuity estimate.

For normalized nonnegative u define F_m(u)=∫|∇u|²+G(m,trace u). Minima attain by the usual compactness argument: constant competitor bounds λ uniformly on compact positive mass intervals, yielding H¹ bounded minimizing sequences; compact interior L² and boundary trace L², weak lower semicontinuity and G continuity yield a normalized nonnegative minimizer. This also proves continuity of λ, using a fixed minimizing competitor on one side and the compactness argument on the other. More specifically if m_j→m_0>0 and u_j are minimizers, then after subsequence u_j⇀u in H¹, u_j→u in L²(B) and their traces converge in L²(∂B); the limit is a minimizer at m_0. Moreover gradient norms converge because ∫|∇u_j|²=λ(m_j)−G(m_j,trace u_j)→λ(m_0)−G(m_0,trace u)=∫|∇u|². Weak plus norm convergence gives strong H¹. At criticality all limiting traces have c≥U β_*/[β√(1+q²)]>0, so the corresponding h_j converge strongly in L²(∂B) by the threshold formula and trace convergence. Trace positivity for each minimizer also follows from the strict radial competitor λ≤λ_R(S/M)<λ_D.

We explicitly prove the one-sided envelope formula to avoid differentiating arbitrary selections of minimizers. Write K for the minimizer set at m_c and d(u)=−β² c(m_c,trace u)^2. For ε>0, test λ(m_c+ε) with any u∈K to obtain limsup [λ(m_c+ε)−λ(m_c)]/ε≤min_K d. Conversely using a minimizing uε at m_c+ε gives the lower bound by [F_(m_c+ε)(uε)−F_(m_c)(uε)]/ε, since F_(m_c)(uε)≥λ(m_c). Along every convergent subsequence this difference quotient approaches d(u) for its critical limit u∈K, by the above two-scalar bounds and joint continuity. Hence liminf≥min_K d. The right derivative is the minimum. The left derivative, with denominator −ε, follows from exactly the reversed inequalities: testing critical minimizers gives liminf≥max_K d, and any subcritical minimizing sequence has limsup≤d(u)≤max_K d at its critical limit. Thus λ'_−=max_K d, and each such critical subsequential limit must realize the maximum. Likewise every supercritical limit realizes the minimum. All extrema exist by the explicit compact finite-dimensional family in §3.

On K, c=aUβ_*/β, so d(u)=−β_*²U² a². Since a²+b²=1, 0≤b/a≤q, the minimum derivative occurs at a=1 (unique radial state), and the maximum at a=1/√(1+q²), b=q/√(1+q²). This proves exactly (iv), including the strict kink. Compactness upgrades every sequence's subsequential characterization to convergence in distance to the selected compact orbit: if distance stayed bounded away from zero along a subsequence, a further strongly convergent subsequence would contradict membership of its limit. The limiting anisotropy formula uses ∫_(∂B)(e·ω)²=S/d. The same compactness and unique radial optimum give the right-side result. This jump concerns fixed β and m_c>0; as β↓β_*, q and m_c both decrease to zero, so no nonzero jump is claimed at the onset β=β_* itself.

## 5. Relation to minimum thickness and prior scope

The change of variables ℓ=β^{-1}+h turns this problem into an optimal insulation problem with imposed lower bound ℓ_min=β^{-1} and total mass M. Thus the critical total mass M_*=S(d−1)/(R μ) agrees with the previously known Dirichlet-limit threshold; its explicit formula must be credited, in particular Huang–Li–Li, *Stability analysis on two thermal insulation problems*, J. Math. Pures Appl. 168 (2022), direct [publisher](https://www.sciencedirect.com/science/article/pii/S0021782422001465) arXiv:2011.00291, Theorem 1.3, Eq. (1.9), gives the critical classical mass. Earlier Bucur–Buttazzo–Nitsch, arXiv:1601.02146, established classical symmetry breaking, and Bartels–Buttazzo–Keller arXiv:2410.16050 (2025 publication DOI10.1186/s13662-025-03955-3), Proposition 4.1, directly proves strict nonradiality below classical total mass threshold with any strict lower-bound fraction. Our strict-regime proof and explicit effective shift are independent direct explanations, not novelty claims. The distinct new conclusions are full equality optimizer set at finite positive β and positive m, slopes and one-sided selection. The classical no-lower-bound limit β=∞ is not included in the smooth multiplier argument here.

Priority screen on 2026-12-26: GitHub blakestone-x/math direct exact DOI query and Della Pietra insulation returned zero; direct source published PDF verified. Current web searches of exact title with critical mass/nonunique, optimal insulation with critical mass/discontinuity/first-order slope, Neumann minimizers, and targeted TrueTuring/aiXiv searches returned the above original and strict-regime work or unrelated results; no exact critical affine family plus value kink/optimizer selection located. The newer Antil–Kaltenbach–Kirk arXiv:2606.14991 concerns steady forced temperature heat-loss FEM, not the optimized eigenvalue kink. Its Lemma 4.3 uses (3); Lemma 6.7 states a trace-threshold error estimate under mβ>S; the stronger simple monotonic bound here does not require that extra assumption, but it is not separately counted. No claim of exhaustive priority, external acceptance or experimental performance.

The two Robin endpoints omitted by source Theorem 4.1 are fully resolved for the nonnegative normalized minimizer family. The actual distinct contribution beyond previous strict-regime thermal insulation classification is first-order transition behavior and the full finite-dimensional critical optimizer orbit.

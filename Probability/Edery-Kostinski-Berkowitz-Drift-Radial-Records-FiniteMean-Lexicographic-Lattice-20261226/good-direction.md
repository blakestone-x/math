# Nonzero drift: exact radial record and measurement-margin prefactors under minimal finite mean

**Post-audit status (December 26, 2026):** Two independent cold mathematical and source reviews passed: [probability-audit.md](probability-audit.md), [prior-audit.md](prior-audit.md). Frozen original SHA-256 4519296c98d73476b84b6cea8fe7f5fe4bcdd470b772ec5f6ef05b827f4c65ec. Candidate wording below describes pre-audit state; novelty remains provisional and no external peer review or first-priority claim is made. See [priority screen](priority-screen.md).

Candidate 26 December 2026, companion to centered multidimensional radial-record manuscript exact32527B SHAfc5563d365bde9556c0505927a44b3dd9d49256c98d5f2337a902f35f9994833. Source Edery–Kostinski–Berkowitz, GRL38 L16403 (2011) DOI10.1029/2011GL048558, https://pages.mtu.edu/~kostinsk/records_yaniv.pdf, §§14–19, gives numerical linear count under drift in d=1,2,3 and a heuristic that drift eventually fixes direction. Edery–Kostinski–Majumdar–Berkowitz arXiv1302.0627 Eq3 fixes measurement margin relative to previous actual maximum (not last retained record). Ordinary positive-drift one-sided ladder renewal theory and record rate, e.g. Majumdar–Schehr–Wergen arXiv1206.6972, are classical and credited. This result is radial rather than projected, all dimensions, arbitrary norms with suitable drift direction and only finite first moment. Conventional exact radial/drift/ladder searches returned prior numerical source and one-sided fluctuation theory, not this radial functional. Direct repo EKB source searches already in parent no hits; final independent priority review pending. No first claim for source linear scaling.

## 1. Statement

Let ξ_i iid in R^d, E||ξ||<∞, μ=Eξ≠0, S_n=Σ ξ_i. Fix norm ρ and e0=μ/ρ(μ). Assume either:
(A) ρ differentiable at e0, with unique supporting covector ℓ0 normalized ℓ0(e0)=1, and every k≥1 satisfies
 P(ℓ0(S_k)=0, S_k≠0)=0;
(B) ρ is polyhedral and e0 is in relative interior of a facet of its unit ball (including dimension1). 
Case(A) in particular includes any increment distribution with no mass on affine hyperplanes, any norm differentiable at drift direction. No full covariance hypothesis needed. Case(B) allows arbitrary lattice/atomic law and ties.

Define strict projected ladder L=inf{k≥1:ℓ0(S_k)>0}, H=ℓ0(S_L), m=EH. Then L finite mean, m=ρ(μ) EL∈(0,∞). Let N_n be number of strict records of ρ(S_j), j=1,...,n, excluding origin. Almost surely and in every positive finite Lp,

 N_n/n→1/EL
 = exp[−Σ_{k≥1} P(ℓ0(S_k)≤0)/k].                           (1)

The convergence is jointly uniform in time on every compact interval:
 N_floor(nt)/n→t/EL, S_floor(nt)/n→tμ.
No across-n independence issue because this is a single infinite iid walk.

For fixed margin δ>0 relative to the previous actual maximum, let N_n(δ) count times whose new radius exceeds that maximum by strictly more than δ. Then 
 N_n(δ)/n→P(H>δ)/EL                                      (2)
almost surely and in every finite Lp whenever P(H=δ)=0; under (B) this holds for every δ>0 even at atoms, since local scalar equality is exact. For a weak threshold ≥δ replace both sides with ≥, and the same scopes apply. For hyperplane-null increment laws, H atomless, so all positive δ and both conventions are covered, uniformly on compact time/margin rectangles including strict δ=0 by monotonicity and continuity of P(H>δ). Finite margin families joint; uniform nonatom case follows on common probability-one event. At δ=0 strict count is (1), NOT a positive-margin tail issue.

Actual weak (non-strict) zero-margin records, if counted separately, obey N_n^weak/n→1/E L^weak with L^weak=inf{k≥1:ℓ0(S_k)≥0}; the same assumptions (A) or (B). The weak-zero convention can count ties, hence generally differs from strict. In particular in case(A) with P(S_k=0)=0 for all k, scalar strict and weak ladder epochs are identical a.s., so radial weak and strict limiting rates coincide, even if finite-n radial ties occur.

This is scoped to good drift directions. In d≥2 the source's unit lattice steps with drift exactly along a coordinate axis are NOT typically in (A) for Euclidean norm: nonzero tangential projected ties exist, and extra radial records may have vanishing height. A separate lexicographic theorem addresses that actual source model. Do not silently apply (1) there.

## 2. Uniform mean exit time and finite-mean overshoot domination

For covectors ℓ near ℓ0, their drifts Eℓξ=ℓμ bounded below by c>0. Since ||ℓ|| bounded, choose B<∞ such that E min(ℓξ,B)≥c/2 uniformly (uniform tail of ξ). Let Y_i=min(ℓξ_i,B), truncated only above, and T^B first strict positive partial sum. For each n, stopped truncated sum at T^B∧n is ≤B pathwise: if exit has occurred, it crosses by jump≤B, if not it is nonpositive. Wald's elementary bounded-stop identity, E sum stopped=E Y E(T^B∧n), valid for integrable Y and bounded stopping via independent current jump and survival. Hence E(T^B∧n)≤2B/c; monotone convergence gives ET^B≤2B/c. Untruncated projected walk dominates truncated coordinatewise partial sums; thus L_ℓ≤T^B and sup_ℓ EL_ℓ<∞. Same bound for first weak nonnegative ladder exit.

At radius r and point re, support ℓ_e chosen arbitrarily if needed. For e sufficiently near e0 in (A), all support covectors tend to unique ℓ0 by compactness and closed support graph; in (B) they are actually ℓ0 for e close in facet cone. Thus neighborhood with Eℓ_eξ≥c. Radial exit T_{r,e}=inf{k≥1:ρ(re+S'_k)>r} satisfies T≤L_ℓ by support inequality. For weak exit also ≤L_ℓ. Uniform ET≤C in these neighborhoods. Overshoot H_{r,e}=ρ(re+S'_T)−r is nonnegative and ≤ρ(ξ_T)≤C'||ξ_T||, since previous radius≤r (strict exit) or <r (weak). Because T≥j is determined before increment j,
 P(H_{r,e}>u)≤Σ_{j≥1} P(T≥j)P(||ξ||>u/C')≤C P(||ξ||>u/C').        (3)
This yields uniform integrable tail, not requiring second moment. The same bounds hold for projected ladder height. Wald at integrable L follows by absolute integrability Σ E[|ℓξ_j|1{L≥j}]=EL E|ℓξ|<∞ and independent increments; m=EL ℓ0μ=ρ(μ) EL.

## 3. Local convergence

As r_i→∞, e_i→e0, convex subgradient sandwich yields for every fixed y:
 ρ(r_i e_i+y)−r_i→ℓ0(y).
Both endpoint support covectors of the increment tend to unique ℓ0 (case(A)); for case(B) points eventually in same facet cone, giving exact equality. In (A), on almost every fresh finite path, all nonzero partial sums have nonzero projection (countable k), so strict comparisons eventually agree; zero partial sums remain exactly equal. For weak exit, zero partial sums also stay exactly equal and count as weak successes in both laws. In (B) exact equality handles all ties. Since L (or L^weak) finite a.s., comparisons for its finitely many steps prove eventual equality of radial and projected stopping epochs in this coupling, and H_{r_i,e_i}→H a.s. (caseB actually H_{r_i,e_i}=H eventually). Uniform integrable tail (3) then gives E H_{r_i,e_i}→m. For positive δ, upper-tail marks converge whenever H has no atom at δ, by almost sure convergence and dominated convergence, and in (B) for all atoms by eventual exact equality. For hyperplane-null projected S_k, ladder height atomless (countable restrictions of nonatomic projections), also P(H>0)=1 for strict ladder.

## 4. Martingale strong law at finite mean

We record the necessary finite-mean replacement for the centered parent power-moment martingale SLLN. Suppose adapted nonnegative X_i satisfy deterministic conditional tail envelope P(X_i>u|past)≤G(u), with G nonincreasing and ∫_0∞G(u)du<∞. Then
 k^-1 Σ_{i≤k}(X_i−E[X_i|past])→0 a.s.                     (4)
Proof: truncate at i. By ∑ G(i)<∞ and Borel–Cantelli, X_i differs from X_i1{X_i≤i} only finitely often. The truncated centered martingale increments divided by i have summable squared expectations: upper bound ∑ i^-2 ∫_0^i 2u G(u)du is finite by Tonelli and ∑_{i≥max(1,ceil u)}i^-2≤C/max(1,u), giving C∫ G. Hence weighted martingale converges a.s.; Kronecker gives centered truncated averages→0. Conditional omitted mean ≤iG(i)+∫_i∞ G→0 since integrable nonincreasing G, so ordinary Cesàro gives same for untruncated conditional means. This proves (4), valid for uniformly dominated first moments. Can also apply to bounded indicator marks, and to predictable multiplication by indicators selecting only times inside the good drift neighborhood (other terms set to zero).

## 5. Actual radial record filtration and limits

SLLN S_n/n→μ a.s. implies radius ρ(S_n)/n→ρ(μ)>0 and direction S_n/ρ(S_n)→e0. The running radius A_n=max_{j≤n}ρ(S_j) has A_n/n→ρ(μ) (upper bound by finite prefix plus (ρμ+ε)n, lower current radius). Let τ_i enumerate successive strict radial record times, r_i their radii, e_i=S_{τ_i}/r_i (arbitrary e for zero radius). All τ_i finite and τ_i→∞, r_i→∞ because SLLN gives unbounded radius; e_i→e0. Strict overshoots H_i=r_i−r_{i−1} have conditional law from r_{i−1}e_{i−1} by strong Markov increments. For a finite prefix outside deterministic drift neighborhood set X_i=0, otherwise X_i=H_i. Precisely use predictable indicator of old e in neighborhood, and r>0 if needed. Then (3) deterministic tail envelope holds for X_i every i. Since e_i→e0, almost surely only finitely many exclusions. By (4) and local convergence §3 conditional mean average tends m; add back finite excluded terms to get r_k/k→m a.s. Evaluating at k=N_n (→∞), r_{N_n}=A_n and hence N_n/n→ρμ/m=1/EL. For weak record filtration use weak exits H_i≥0 including ties; unbounded radius and finite count each n give all epochs, and r_i→∞: any infinite number of weak records at bounded radii impossible as ρ(S_n)→∞ a.s. The same proof gives stated weak rate with m^weak=ρμ E L^weak>0.

For positive margin δ, exact count is sum over strict record epochs of indicator H_i>δ (or ≥δ). Martingale SLLN for bounded indicators and local tail probabilities give mark average→P(H>δ) (or ≥). Multiply by N_n/n limit to obtain (2). At weak δ=0 use separate weak-count proof above; do not represent all weak ties as marks on strict record list. Bounded N_n(δ)/n≤1 yields all finite Lp for endpoint quantities. Uniform on compact times follows standard deterministic monotone pointwise-to-uniform argument, or directly from a.s. sequence ratio and continuous linear limit; mixed count moments as bounded. In atomless case use countably many rational margins simultaneously and monotonicity in both t,δ to pass to uniform rectangles via continuous limiting pδ, extending all margins. No random-field Borel issue for almost-sure uniform supremum because rational grid upper bounds and the step monotonic field.

## 6. Exact series prefactor

Generalized Sparre Andersen for ordinary scalar weak nonpositive survival states
 Σ_{j≥0}P(L>j) z^j=exp[Σ_{k≥1}P(ℓ0 S_k≤0) z^k/k].
Since EL<∞ by §2, monotone convergence z↑1 identifies EL with finite exp series, proving (1). For weak ladder time L^weak use strict negative survival on left and P(ℓ0 S_k<0) on right. This is standard one-dimensional identity credited. The new point is equality of radial rate to projected ladder rate under precise assumptions, not discovery of ordinary one-sided drift result.

## Scope
Nonzero drift finite first moment, all norms at differentiable tie-good drift direction or polyhedral facet interior. Almost-sure count clocks and exact margin prefactors. Source's lattice tangential ties in Euclidean case require separate lexicographic companion, not covered here. No nonzero-drift CLT, individual-time rate, arbitrary nonsmooth drift or physical claims.

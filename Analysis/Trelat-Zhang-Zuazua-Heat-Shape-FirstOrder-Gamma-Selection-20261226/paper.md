# Exact first-order large-time selection in Dirichlet heat-domain design

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 4ecc4d5dde5cdf20230d903fc71eb7da1e7ee485c0e5a2da494024faa50a4334. Priority provisional; no peer review or complete Lean formalization claimed. This is a mathematical result about the stated heat PDE, not an experimental engineering finding. Priority remains provisional.

## 1. Exact source and distinction

E. Trélat, C. Zhang and E. Zuazua, Optimal shape design for 2D heat equations in large time, arXiv:1705.02764v1 (8 May 2017), https://arxiv.org/pdf/1705.02764, published Pure and Applied Functional Analysis 3(1) (2018), 255–269. Equations (1.1)–(1.4) define the local H^1 tracking cost in a fixed open observation region ω contained in the variable domain Ω, with homogeneous Dirichlet heat equation, fixed time-independent source f in L²(D), fixed initial y0 in L²(D), and fixed target z in H^1_0(D). The admissible class O^N_ω has at most N connected components in the closed complement within the fixed bounded planar design region D. Their Theorem 1.1 and Corollary 1.2 establish convergence of optimum values and stationary optimal limit shapes and an O(T^−1/2) bound in the arXiv version. The public published-paper author PDF at https://www.ljll.fr/trelat/fichiers/longtimeheat.pdf (indexed p.3) displays a slightly different bound C(T^−1/2+T^−1) and Corollary 1 with the same orders. Both are weaker at large time than the result below. Their §4, under Convergence rates, explicitly asks about rates for the optimal shapes; under Initial data fixed or not it proposes robust and random-data variants.

We prove exact first-order value asymptotics, a first-order Γ-development on the original complementary Hausdorff compact class, and a selection principle among all steady-state optimal designs. We also prove a sharp O(T^−1) stationary design regret, and quantitative shape distance conditional on an explicit elliptic growth modulus. We do NOT assert a universal algebraic Hausdorff convergence rate for the full class, nor that the source's unrestricted shape-distance question is fully resolved. The source's original convergence results, uniform Poincaré inequality, and Šverák compactness/resolvent continuity are credited, not new.

Direct primary source checked via actual PDF §1, Theorem 1.1, Cor.1.2, §2 Def2.2, Thm2.3, Prop2.4, Lemma2.5, §4. Exact arXiv identifier search on current blakestone-x/math returned no hits at author start. Targeted ordinary searches for source plus first-order shape selection, transient layer, Γ development, and exact coefficient found no matching result. Related prior: Allaire–Münch–Periago, Long time behavior of a two-phase optimal design for the heat equation, SIAM J Control Optim 48 (2010), 5333–5356, fixes domain and optimizes material coefficients, credited in source; Porretta–Zuazua, Long time versus steady state optimal control, SIAM J Control Optim 51 (2013), 4242–4273, controls forcing not domain. Lance–Trélat–Zuazua optimal shape design concerns actuator location in a fixed domain, distinct. Boulaaras (2026) fractional heat shape Γ-convergence DOI10.1007/s44198-026-00458-x is related leading-order prior, not checked for this exact first-order selection. Direct specialty archive access has been blocked in prior environment; no assertion of exhaustive or priority-settled novelty.

## 2. General framework and theorem

Let D be bounded open in R^d and ω⊂D fixed nonempty open. Let X be any compact metric family of open Ω with ω⊂Ω⊂D, such that their zero-extended Dirichlet inverses R_Ω=(-Δ_Ω)^−1 (implicitly restrict input to Ω) vary strongly from L²(D) to H^1_0(D) along convergent sequences. This is precisely Definition 2.2 and Theorem 2.3 of the source on X=O^N_ω in two dimensions, under its complementary Hausdorff topology. In arbitrary dimensions our abstract assumption is essential; we do not assert it for the unrestricted finite-hole class.

Write H=L²(D), W=H^1(ω) with norm squared integral of |v|²+|∇v|². Restriction from H^1_0(D) into W is bounded without assumptions on ω boundary. Let A_Ω be positive self-adjoint Dirichlet Laplacian on L²(Ω) defined by the closed Dirichlet energy form on H^1_0(Ω); all states are zero-extended. S_Ω(t) denotes e^{-tA_Ω} with restriction of input followed by zero extension, for t>0. Let p_Ω=R_Ω f, h_Ω=y0−p_Ω as ambient H vector. The exact solution in Ω is y_Ω(t)=p_Ω+S_Ω(t)h_Ω for t>0. Set
    J_s(Ω)=||p_Ω−z||_W²,
    J_T(Ω)= T^−1 ∫_0^T ||y_Ω(t)−z||_W² dt,
    L(Ω)=∫_0∞ [2⟨p_Ω−z,S_Ω(t)h_Ω⟩_W
                       +||S_Ω(t)h_Ω||_W²] dt.
Real functions used for simplicity; real part of cross inner product in complex case.

**Theorem.** L finite, uniformly bounded and lower semicontinuous on X. J_s continuous. There exist C,c>0 independent of Ω and T≥1 such that
    |T(J_T(Ω)−J_s(Ω))−L(Ω)| ≤ C e^{−cT}.             (A)
In particular differences are O(1/T) uniformly. Let m=min_X J_s, M={Ω:J_s(Ω)=m}, ℓ=min_M L. Then the first-order rescaled functionals
    F_T(Ω)=T(J_T(Ω)−m)
Γ-converge on X as T→∞ to F(Ω)=L(Ω) on M, +∞ otherwise.
Writing m_T=min J_T, we have
    m_T = m+ℓ/T+o(1/T).                              (B)
Every convergent sequence of minimizers Ω_T, or o(1/T)-near-minimizers, limits to a point of M_1={Ω∈M:L(Ω)=ℓ}, and moreover
    T(J_s(Ω_T)−m)→0,       L(Ω_T)→ℓ.                (C)
Distance to M_1 tends to zero in the actual compact topology. For any fixed stationary optimum Ω_s,
    T(J_T(Ω_s)−m_T)→L(Ω_s)−ℓ.                       (D)
Thus transient effects select a stationary optimum for which regret is o(1/T); for others the exact leading regret may be nonzero. If the leading steady optimum is unique all minimizers converge to it; more generally uniqueness of the secondary optimum suffices.

## 3. Domain-uniform estimates and actual Γ-continuity

Choose λ>0 such that A_Ω≥λI for all Ω. For example λ=λ1(D)>0 by zero extension, or use Faber–Krahn with volume of D. This does not require regularity of any Ω. In the following C may depend on λ, ||f||_H, ||y0||_H and ||z||_W, but not Ω. Energy estimate for p gives ||p||_H≤λ^−1||f|| and ||∇p||_2≤λ^−1/2||f||, hence uniform H and W bounds on p and h (h only H).

For t>0 the spectral theorem yields
    ||S_Ω(t)h||_H ≤ e^−λt ||h||_H,
    ||∇S_Ω(t)h||_2 ≤ sup_{a≥λ} √a e^−at ||h||_H
                     ≤ (et)^−1/2 e^−λt/2 ||h||_H.
The last bound maximizes √a e^−at/2 over a≥0, then bounds the remaining e^−at/2. Combined, W norm ≤C(1+t^−1/2)e^−λt/2 uniformly. This bound is integrable on (0,∞), which is enough for the linear cross term in L. It is not square integrable near zero; do not use it for that term. Instead exact spectral/energy integration gives
    ∫_0∞ ||S_Ω(t)h||_{H^1_0(D),full}² dt
        = 1/2 ||P_Ω h||_2² + 1/2⟨P_Ωh,A_Ω^−1P_Ωh⟩
        ≤ (1+λ^−1)||h||²/2,
where P_Ω is multiplication by 1_Ω and full norm is ∫(|v|²+|∇v|²), with zero extension. Thus quadratic local W integral is uniformly finite. For t≥1 the pointwise H^1 bound is C e^−λt/2, giving (A) with c=λ/2 by integrating the tail after T. This proves sharp-order uniform value estimate directly, independent of support convergence or smooth shape derivatives.

For Ω_n→Ω, denote R_n=R_{Ω_n} as bounded positive self-adjoint operators on H with zero on functions outside Ω_n. By assumption R_n f→Rf in H^1_0(D) for every f∈H, and their operator norms H→H^1_0(D) are uniformly bounded by energy above. In particular R_n→R strongly on H, all spectra included in [0,λ^−1]. For every continuous function g on that compact interval, g(R_n)→g(R) strongly on H by uniform polynomial approximation and boundedness. Fix t>0; define
    g_t(r)=exp(−t/r),   k_t(r)=r^−1exp(−t/r) for r>0,
    g_t(0)=k_t(0)=0.
Both continuous. S_n(t)=g_t(R_n)=R_n k_t(R_n), including exact zero on the ambient kernel. Since k_t(R_n)→k_t(R) strongly in H, factorization and uniform R_n:H→H^1_0(D) norm show S_n(t)g→S(t)g strongly in H^1_0(D) for every g∈H. Also p_n→p in H^1_0(D), and h_n=y0−p_n→h in H. Uniform S_n(t):H→H^1_0(D) bound for fixed t proves S_n(t) h_n→S(t) h strongly in H^1_0(D). Restricting to ω gives strong W convergence. This deliberately does NOT assume P_n y0→P_Ω y0 in H: source §2 explicitly cautions that complement-Hausdorff convergence need not imply convergence of volume.

Consequently J_s continuous. The signed cross part of L is continuous by dominated convergence, using the integrable t^−1/2 estimate. The nonnegative squared W integral is lower semicontinuous by Fatou at every t>0, sufficient without any near-zero uniform integrability claim. Same argument on [0,T] proves J_T lsc. Compactness yields minimum attainment of J_T, J_s, and L restricted to M. This independently gives the existence needed here (source Prop2.4 credited).

## 4. Exact first-order Γ-development and minimizer selection

Let T_n→∞, Ω_n→Ω. From (A),
    F_{T_n}(Ω_n)=T_n(J_s(Ω_n)−m)+L(Ω_n)+o(1)
uniformly. If Ω∉M, continuity of J_s makes first term tend to +∞, while L bounded. If Ω∈M, first term nonnegative and lsc L gives liminf≥L(Ω). For Ω∈M the constant recovery sequence Ω_n=Ω gives limit L(Ω) exactly. At Ω∉M the +∞ recovery condition is automatic. Thus Γ convergence. Compactness and constant recovery at any M_1 optimum yield min convergence (B) and all subsequential limits in M_1, also for o(1/T) near-minimizers. For completeness write
    T(J_s(Ω_T)−m)+L(Ω_T)=ℓ+o(1).
Along any subsequence let further subsubsequence converge to Ω∈M_1; lsc forces liminf L(Ω_T)≥ℓ, and nonnegative first term forces limsup L≤ℓ. Therefore both conclusions (C) along entire sequence. Distance to closed M_1 tends to zero by compactness. Equation (D) follows from (A) at fixed Ω_s and (B).

Quantitative distance to M conditional on growth: define g(r)=min{J_s(Ω)−m:dist(Ω,M)≥r} when set nonempty, +∞ otherwise. Compactness implies g(r)>0 for all r>0. For exact/near minimizer, g(dist(Ω_T,M))≤J_s(Ω_T)−m=o(1/T) (with g(0)=0). In particular if g(r)≥a r^β for sufficiently small positive r, then dist(Ω_T,M)=o(T^−1/β). Without a separately established modulus no exponent is asserted. No analogous quantitative distance to M_1 follows automatically.

## 5. Sharpness and exact regret example

Uniform order 1/T cannot be improved in general, even for optimized values in the source class. Take f=z=0 and nonzero y0 supported in ω. Every domain stationary optimum, m=0. The boundary-layer L(Ω)=∫_0∞||S_Ω(t)y0||_W² dt is nonnegative. It is strictly positive for each Ω: S_Ω(t)y0→y0 in L²(Ω) as t↓0, and restriction to ω preserves the nonzero limit. L is lsc on compact X, so its minimum ℓ>0. Hence m_T∼ℓ/T. This requires no singleton or regular family. If instead y0 is nonnegative smooth supported in a ball outside ω but in D, choose a source-admissible family containing Ω_0=ω and connected Ω_1 containing ω and that ball. Then L(Ω_0)=0, L(Ω_1)>0 by positivity improving of the Dirichlet heat semigroup on connected open sets (alternatively smooth rectangles suffice). Again J_s=0 for all shapes; Ω_0 achieves zero cost for all T, and Ω_1 has positive exact 1/T regret. Example can be realized by nested rectangles D⊃Ω_1⊃ω with closed complements connected, N=1, so genuinely in source geometry. If containment convention requires strict Ω⊃ω, use a slightly larger Ω_0 disjoint from support; same argument. This shows secondary selection is nontrivial, not a restatement of convergence to arbitrary stationary minimizers.

## 6. Optional source-proposed robust/random-data extensions (same theorem)

For the robust version of §4, let U⊂H be any nonempty bounded set of initial data, and define J_T^rob(Ω)=sup_{y0∈U}J_T(Ω;y0). Do not assert supremum attained in the unit ball, as weak compactness alone does not imply upper semicontinuity of the quadratic data dependence. All estimates above are uniform over bounded U. Define L^rob(Ω)=sup_{y0∈U}L(Ω;y0), bounded and lsc as supremum of lsc functions. Taking sup in (A) gives identical uniform exponential remainder, since J_s independent of y0. Robust J_T lsc by supremum and hence minimizer exists. The same Γ-development, exact coefficient min_{M}L^rob and secondary selection hold. This treats actual source min-max proposal with sup interpreted correctly.

For random initial data Y0 an H-valued random variable of finite second moment, put J_T^rand=E J_T(Ω;Y0), L^rand=E L(Ω;Y0). Constants C can be chosen as C0(1+||y0||²) for fixed f,z. Then expected version of (A) follows with the same c, L^rand lsc by Fatou applied after adding integrable bound C0(1+||Y0||²), and J_T^rand lsc similarly because nonnegative. All Γ conclusions hold with L^rand. This needs no choice of Ω-dependent eigenbasis or artificial randomization. Source asks how to handle variable-domain random data; our formula gives exact asymptotic selection, not general diagonalization or closed-form minimizers.

# Complete corrected deterministic large-time optimal observability value under (H1): three regimes of the lowest real part

Mathematical manuscript, 26 December 2026. Internal cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 832908be60d04a17f4c7af5fce7f38c8ab40ffe7d21a206f2fefb98723369d19.

26 December 2026. Companion to MPT counterexamples, coupled simple-ground saddle, and all-H1 no-gap theorem. Two independent cold mathematical audits passed. No first-priority claim, accepted erratum, external outreach, or physical prototype. Same source program.

## 1. Source and setting

Idriss Mazari-Fouquer, Yannick Privat, Emmanuel Trélat, *Large-time optimal observation domain for linear parabolic systems*, arXiv:2402.03980v1, Ann. Inst. H. Poincaré C 43 (2026),345–370, DOI10.4171/AIHPC/152, definitive https://ems.press/content/serial-article-files/52315. (H1), printed p.349, is a complete complex Hilbert eigenbasis with finite-multiplicity eigenvalues ordered by nondecreasing REAL parts tending to +∞. No positive-first-rate restriction. Their Eq.(8) uses orthonormal expansion and reverse-time final-state coefficients; γ_j(T) explicitly has separate zero and nonzero real-rate definitions. Eq.(9) asserts first-block observation matrix optimum as the normalized relaxed value throughout (H1), which the prior positive-rate simple Dirichlet counterexample disproves. We give a replacement value theorem in all signs, arbitrary ground real-part multiplicity and complex frequencies, without H2 or HL. No general shape convergence.

Let Ω bounded with positive finite Lebesgue measure V, H a closed subspace of L²(Ω;C^q), and A the normal diagonal generator with orthonormal basis φ_j and eigenvalues λ_j satisfying (H1). Write r_j=Re λ_j, r=min r_j, S(t)=e^{-tA}, and U_L={0≤a≤1, ∫a=LV}, 0<L<1. For scalar density a all forms use pointwise Hermitian norm and do not require multiplication by a to preserve H. Put
E_T(a,u)=∫₀ᵀ||a^1/2 S(t)u||²dt,
C_T(a)=inf_{u≠0} E_T(a,u)/||S(T)u||²,
D_T(a)=C_T(a)/γ_r(T), γ_r(T)=∫₀ᵀe^{2rt}dt.
Finite spectral sums suffice for the infimum by density and boundedness for fixed T, as do D(A) or H. Consequently in the reverse-time final-coefficient representation,
C_T(a)=inf_{b finite modal, ||b||=1} ∫₀ᵀ||a^1/2 e^{tA}b||²dt.               (R)
The common test space is independent of T; all b finite are genuine final states after rescaling. In particular C_T is nondecreasing for each a by (R), even when r<0. No inverse semigroup on general H is asserted.

Let P_0 project onto real-part ground group {j:r_j=r}, dimension finite. The next real rate r_2'>r exists (source infinite basis); let d=r_2'−r>0. For r=0 group P_0 further by exact eigenvalues iω, distinct real frequencies ω, and call these projections P_ω. For r<0 let P_- project onto {r_j<0}, a finite nonempty space, and κ=min_{r_j<0}(-r_j)>0.

Define the limiting functional according to r:
* **Positive:** r>0,
  V_+(a)=2r inf_{u∈H, ||P_0u||=1} ∫₀∞||a^1/2e^{-tA}u||²dt.
  This is a genuinely coupled infinite-horizon forward observation form constrained only in the real-part ground block. The infimum may equivalently use finite modal sums (or weighted energy completion, but attainment not claimed here).
* **Zero:** r=0,
  V_0(a)=min_ω min_{g∈ran P_ω, ||g||=1} ∫ a|g|².
  Only equal-frequency ground blocks persist in the time average; off-diagonal terms between distinct imaginary frequencies do not. This equals the source's entire ground matrix minimum only when there is one frequency, or accidental equality.
* **Negative:** r<0,
  V_-(a)=(-2r) min_{g∈ran P_-, ||g||=1} ∫₀∞||a^1/2e^{tA}g||²dt.
  The relevant reverse-stable space comprises ALL negative-real-part eigenmodes, not only the slowest forward ground. On this finite space e^{tA} is ordinary decaying matrix evolution, so the displayed integral is finite. Its matrix entries in the orthonormal eigenbasis are ∫a φ_j·overline{φ_k}/[-(λ_j+overline{λ_k})] (standard matrix orientation adapted to coefficient convention).

Call the appropriate functional V(a), and M=max_{a∈U_L}V(a). It is weak* USC and attains maximum. We prove:

**Theorem.** For all H1 generators as above,
lim_{T→∞} max_{a∈U_L} C_T(a)/γ_r(T)=M.                                 (1)
The same holds for binary supremum by the exact all-H1 no-gap theorem (separate candidate companion; can also use its small-mask approximation at every finite T). Every weak* cluster point of any asymptotically maximizing sequence (binary or relaxed, normalized deficit→0) belongs to argmax V. For fixed a≥c>0, D_T(a)→V(a) quantitatively. For arbitrary fixed a≥0 only the upper bound/limsup is asserted here; pointwise convergence may fail without observability (e.g. hidden unobserved modes). Optimized value error is
* O(e^{-min(r,d)T}) if r>0;
* O(T^-1/2) if r=0;
* O(T^-1/2) if r<0.
Constants can depend on L, relevant fixed spectral rates, and finitely many ground frequency differences. In the negative case with no eigenvalue of zero real part, an exponential optimized rate is also available as explained below. These rates are upper estimates, not universal sharpness claims. No general uniqueness, shape rate, or binary attainment.

## 2. Common upper bound and compactness

For r>0 define F_T(a)=2r e^{-2rT}C_T(a), so D_T=F_T/(1−e^{-2rT}). For fixed finite modal u with ||P_0u||=1,
e^{2rT}||S(T)u||²=1+Σ_{r_j>r}|u_j|²e^{-2(r_j−r)T}→1.
For any a_T→a weak*, its forward observation numerator → E∞(a,u), because ∫₀∞|S(t)u|²dt is L¹ and its omitted tail vanishes uniformly in a_T≤1. Thus limsup F_T(a_T)≤V_+(a). Also F_T(a)≤V_+(a) at each T by this class of trials, since denominator≥1 and E_T≤E∞. Infimum over finite modal u suffices for V_+: truncations containing the finite P_0 preserve constraint and converge in H, hence in integrated forward energy by r>0. Therefore V_+ weak* USC as infimum of continuous affine fixed-u tests.

For r=0, any fixed unit mode vector g in exact eigenspace P_ω has |S(t)g|=|g| and denominator squared 1, so D_T(a)=C_T(a)/T≤V_0(a) EXACTLY. This is a finite family of minimal Hermitian eigenvalues depending continuously on finitely many L¹ tests, so V_0 is weak* continuous.

For r<0, by (R) any finite unit g in P_- yields C_T(a)≤∫₀∞||a^1/2e^{tA}g||², hence (-2r)C_T(a)≤V_-(a) and D_T(a)≤V_-(a)/(1−e^{2rT}). V_- is weak* continuous by finite-dimensional matrix entries. In each case V(a)∈[0,1]: test a single unit eigenmode of real part r, where appropriate time integral normalizes to ∫a|φ|²≤1. All V are concave as infima of continuous affine functions.

The weak* compact U_L is metrizable since L¹ separable; every sequence has a cluster, and max V exists. For any T_n→∞ and nearly optimal a_n, take cluster subsequence. The upper bounds just proved give limsup max D_T≤M along it. Later lower estimates identify the limit and ensure every such cluster has V=M. We explicitly do not infer any strong convergence.

Uniform constant density a=L gives C_T(L)=Lγ_r(T) by orthogonality: for finite final b in (R) the quotient is LΣ|b_j|²γ_{r_j}(T) and γ is increasing in real rate. Thus V(L)=L separately in every regime. For a∞ maximizing V, mixture a_η=(1−η)a∞+ηL satisfies
a_η≥c=ηL, V(a_η)≥(1−η)M+ηL≥M−η.                                   (Mix)
This lets us pass quantitative fixed-positive-weight estimates to optimized values without unproved uniform observability for all weights.

## 3. Positive ground real part: coupled forward form

Assume r>0. For a≥c>0 pick arbitrarily accurate near-minimizing finite u for F_T with normalization e^{2rT}||S(T)u||²=1; ground trial gives E_T≤1/r after choosing small enough error. For T large with 1−e^{-2rT}≥1/2,
E_T≥c Σ|u_j|²(1−e^{-2r_jT})/(2r_j)≥(c/4)Σ|u_j|²/r_j,
so Σ|u_j|²/r_j≤4/(rc). Let m_T=sup_{x≥r+d} x e^{-2(x−r)T}; for T≥1/[2(r+d)] it equals (r+d)e^{-2dT}. Then
1−||P_0u||²=Σ_{r_j>r}|u_j|²e^{-2(r_j−r)T}≤4m_T/(rc).
Also, directly from the normalization,
E∞−E_T≤∫_T∞||S(t)u||²dt≤||S(T)u||²/(2r)=e^{-2rT}/(2r).
By homogeneity 2r E∞(a,u)≥V_+(a)||P_0u||², including when P_0u=0 by nonnegativity. Thus after near-minimization error vanishes,
0≤V_+(a)−F_T(a)≤4(r+d)e^{-2dT}/(rc)+e^{-2rT}.
This does not require one-dimensional P_0 or real eigenvalues; orthogonality and real parts suffice.

For mixture a_η, choose η=e^{-ωT}, ω=min(r,d), so Mix and the inequality imply 0≤M−max F_T≤C e^{-ωT}. Converting D_T=F_T/(1−e^{-2rT}) changes error only O(e^{-2rT}). This proves (1)/rate in the positive case throughout H1. If additional uniform observability all U_L holds, the sharper earlier companion argument also applies with arbitrary ||P_0u|| and complex eigenvalues, giving O(e^{-2ωT}) uniformly in a; not needed here.

## 4. Zero ground real part: frequency-block time average

Assume r=0. Take a≥c>0. Pick near-minimizing finite u for C_T with ||S(T)u||=1 and E_T≤T+1 from the ground trial. Write u=g+h, g=P_0u and h⊥ground. Then ||g||≤1 and the spectral gap of h real parts is d>0. Let
Y²=Σ_{h modes}|h_j|²/(2r_j)=∫₀∞||S(t)h||²dt.
Orthogonality, a≥c and T large enough that 1−e^{-2dT}≥1/2 give E_T(a,u)≥cY²/2, thus Y²≤2(T+1)/c. As a result
1−||g||² = Σ_{h}|h_j|²e^{-2r_jT}≤Y² sup_{x≥d}2x e^{-2xT}≤4d(T+1)e^{-2dT}/c
for T≥1/(2d).

Ground observation exactly expands as
E_T(a,g)=T Σ_ω∫a|g_ω|²
  + Σ_{ω≠ν}⟨a g_ω,g_ν⟩∫₀ᵀe^{-i(ω−ν)t}dt,
where g_ω=P_ωg. The second finite sum is bounded in absolute value by C_0||g||² with C_0 finite depending only on distinct frequency gaps: each time integral≤2/|ω−ν| and each product ≤||g_ω||||g_ν||. If only one frequency, choose C_0=0. Thus E_T(a,g)≥(T V_0(a)−C_0)||g||²≥T V_0(a)||g||²−C_0.

Control the full cross term, not just ground terms. Since ||S(t)g||=||g||≤1, a≤1 and r_j≥d on h,
∫₀ᵀ||S(t)h||dt ≤ (∫₀∞e^{-dt}dt)^{1/2}(∫₀∞e^{dt}||S(t)h||²dt)^{1/2}
≤√(2/d)Y,
because Σ|h_j|²/(2r_j−d)≤2Y². Moreover E_T(a,h)≥(c/2)Y². Expanding the square gives
E_T(a,u)≥T V_0(a)||g||²−C_0−2√(2/d)Y+(c/2)Y²
≥T V_0(a)||g||²−C_0−4/(cd).
The last step is completion of a quadratic square, valid regardless phase. Therefore, after dividing by T and near-minimization,
0≤V_0(a)−C_T(a)/T ≤ C_0/T +4/(cdT)+4d(T+1)e^{-2dT}/c.
This is explicit fixed-positive-weight convergence. For mixture with η=T^-1/2 and c=ηL, Mix gives M−max D_T≤C T^-1/2 for T sufficiently large, and the exact upper bound is M. This establishes (1) and the rate. In particular, the apparent source first-ground matrix of all r=0 modes ignores oscillatory averaging unless their imaginary frequencies agree.

An optional concrete normal illustration: on the unit torus or any domain one can choose distinct-frequency zero-real-part eigenvectors whose squared densities and cross products generate nontrivial Gram matrices under a; off-diagonal elements at different frequencies then disappear from normalized long-time observation. The formula above is the full theorem; no particular source PDE realization of distinct ground frequencies is required.

## 5. Negative ground real part: full negative reverse-stable space

Assume r<0. Define B_-(a)=V_-(a)/(-2r). For fixed a≥c>0, use (R), choose finite near-minimizing b with ||b||=1 and reverse energy I_T(a,b)≤U:=1/(-2r)+1, from the most negative eigenmode trial. Write g=P_-b and h=b−g; all h real rates are nonnegative. Set
Y²=∫₀ᵀ||e^{tA}h||²dt.
Orthogonality and positive density show Y²≤U/c. As every nonnegative real rate implies nondecreasing squared norm,
T||h||²≤Y², hence ||g||²≥1−U/(cT).

For g negative stable, ||e^{tA}g||≤e^{-κt}||g||, and the omitted integral beyond T is ≤||g||² e^{-2κT}/(2κ). Thus
I_T(a,g)≥B_-(a)||g||²−e^{-2κT}/(2κ).

To estimate the cross integral uniformly even with arbitrarily large positive rates in h, split at T/2. For 0≤t≤T/2, monotonicity of ||e^{tA}h||² implies (T−t)||e^{tA}h||²≤Y², hence ||e^{tA}h||≤√(2/T)Y. Early cross integral in absolute value is at most √(2/T)Y||g||/κ. Late cross integral on [T/2,T] is at most [∫_{T/2}∞ e^{-2κt}dt]^1/2 ||g|| Y = e^{-κT/2}Y||g||/√(2κ). It follows that with B(T)=2[√(2/T)/κ+e^{-κT/2}/√(2κ)], the full doubled cross absolute value≤B(T)Y (since ||g||≤1). Also I_T(a,h)≥cY². Completing the quadratic square,
I_T(a,b)≥B_-(a)||g||²−e^{-2κT}/(2κ)−B(T)Y+cY²
≥B_-(a)||g||²−e^{-2κT}/(2κ)−B(T)²/(4c).
Insert ||g||²≥1−U/(cT) and B_-(a)≤1/(-2r). After near-min error→0, this yields
0≤B_-(a)−C_T(a)≤U/[(-2r)cT]+e^{-2κT}/(2κ)+B(T)²/(4c).
In particular O(1/(cT)+e^{-2κT}) for large T, with constants independent of a except c. No assumption on positive rate spacing needed and zero-real-part h modes included. This proves fixed-positive-density convergence with correct whole-negative-subspace function.

Multiplying by (-2r) and using mixture η=T^-1/2 proves 0≤M−(-2r)max C_T≤C T^-1/2; converting D_T=(-2r)C_T/(1−e^{2rT}) changes only exponentially small error. Thus (1) holds also in the negative case.

If no r_j=0, nonnegative complement h instead has strictly positive least real rate d_+>0 (since rates diverge). Then Y²≥||h||²(e^{2d_+T}−1)/(2d_+) gives exponentially small norm loss O(c^-1 e^{-2d_+T}). For t≤T/2, use
∫_t^T||e^{sA}h||²ds≥||e^{tA}h||²(e^{2d_+(T−t)}−1)/(2d_+)
to bound the early cross by C Y e^{-d_+T/2}. The late stable cross bound unchanged e^{-κT/2}Y. Thus B(T)≤C e^{-min(κ,d_+)T/2} and loss B(T)²/(4c)≤C c^-1 e^{-min(κ,d_+)T}. Choose η=e^{-min(κ,d_+)T/2}; gives exponential optimized rate after source normalization (at least this exponent). This is optional sharper subcase, not asserted when zero modes present.

## 6. Binary approximation and weak* clusters, exact scope

The separate full-H1 universal-mask theorem establishes no-relaxation-gap for every finite T and every L, so binary optimized normalized values equal the relaxed ones in (1). It requires neither positive real rate nor real spectrum, and permits arbitrary measured observation geometry; binary attainment is not claimed. These value equalities are independent of H2 and HL. All three limiting functionals are USC; limsup tests along weak* subsequences in §2 plus established optimal value limit force each weak* cluster of binary or relaxed near-maximizers to be optimal for V. For positive and negative signs normalized source denominator introduces only exponential factors, not a different functional. No ground-state-shape conclusion is drawn.

Prior and scope: source H1 includes all three signs, as directly verified printed p.349 and γ definition p.350. This is a corrected deterministic coupled optimization, not randomized/diagonalized observation. Standard spectral representation, orthogonality, finite matrix time average, compactness and quadratic completion are credited. Targeted conventional exact ID/title/large-time correction queries yielded the primary paper and related randomized/control papers, no exact matching subsequent correction; priority provisional. The prior source-specific interval base counterexamples and full-H1 finite-time equality are separate already frozen same-program work. This companion addresses original value theorem throughout H1, not the source's unrestricted shape-rate question. No claim for nonnormal systems lacking orthonormal eigenbasis, no engineering validation, no external review or accepted erratum.

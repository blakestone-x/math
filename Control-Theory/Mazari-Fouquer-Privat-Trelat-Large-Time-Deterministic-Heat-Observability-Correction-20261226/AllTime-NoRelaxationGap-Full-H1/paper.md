# Complete no-relaxation-gap theorem under MPT (H1): universal small spectral observation masks, all fractional powers, and exact nonbinary torus optimum

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 0a9544bee115f1aba110f2dedd431619e0ead9ff4a669ef1d8451a72e302b2a0.

This subsumes the earlier restricted no-gap companion based on uniform measurable-set observability of all admissible weights. Here we require uniform observability only on sequences containing a fixed arbitrarily small mask, constructed abstractly. No first-priority claim, accepted erratum, external outreach, or hardware inference. Same MPT program.

## 1. Exact primary scope and result

Idriss Mazari-Fouquer, Yannick Privat, Emmanuel Trélat, *Large-time optimal observation domain for linear parabolic systems*, arXiv:2402.03980v1, Ann. Inst. H. Poincaré C Anal. Non Linéaire 43 (2026),345–370, DOI10.4171/AIHPC/152, definitive published PDF https://ems.press/content/serial-article-files/52315. Their Eq.(3) deterministic observation divides by the FINAL-time state norm, Eq.(4) defines the binary supremum δ_T over Eq.(5) exact-volume measurable subsets; Eq.(6)/(P_T) define relaxed δbar_T. Printed p.347 explicitly raises equality as unknown generally, and claims a strict-gap example for quarter-power diffusion on the torus, referencing Koenig [24]. Their exact (H1) printed p.349 says that H has a Hilbert basis of complex-valued eigenfunctions of A0 with eigenvalues of finite multiplicity whose real parts, in nondecreasing order, tend to +∞. Their Eq.(8) uses orthonormal norm identity. Their setting allows H a closed subspace of L²(Ω;C^q), such as the divergence-free Stokes subspace. We use precisely a complete orthonormal eigenbasis with these real parts, not just an algebraic eigenbasis or general nonnormal generators. No eigenfunction analyticity H2 or bathtub regularity HL is required below.

Let Ω be a bounded Lebesgue measurable subset of R^d of positive measure V, H a closed subspace of L²(Ω;C^q), and S(t)=exp(-tA) the diagonal semigroup in an orthonormal eigenbasis φ_j of H with complex eigenvalues λ_j, r_j=Reλ_j→+∞. They can be listed in nondecreasing real part; r*=inf r_j is finite. Fix 0<L<1 and U_L={0≤a≤1, ∫a=LV} and its binary subset V_L. Write
E_T(a,u)=∫₀ᵀ∫_Ω a(x)|S(t)u(x)|² dxdt,
C_T(a)=inf_{u∈H, u≠0} E_T(a,u)/||S(T)u||².
The infimum over H equals the source's infimum over D(A) by finite spectral truncations, continuity of the finite-time quadratic forms, and strictly positive denominator for nonzero u.

**Theorem 1.** For EVERY such generator and T>0, L∈(0,1),
sup_{a∈V_L}C_T(a)=max_{a∈U_L}C_T(a).                                (NG)
Every relaxed density a can be approximated weak* by exact-volume binary weights a_n for which C_T(a_n)→C_T(a). In fact one can use a sequence of binary weights independent of T which has this convergence for every T>0. Relaxed maximum exists, but binary supremum need not be attained. The equality applies throughout source H1, including normal systems with complex eigenvalues, arbitrary finite vector dimension, arbitrary real spectral growth toward +∞, zero/negative low real parts, arbitrary positive fractional powers and any geometry satisfying H1. It does not assert a general theorem outside H1.

**Theorem 2 (source's torus example).** For A=cI+(-Δ)^α on flat torus T^d, every α>0 and c≥0, every T>0 and 0<L<1, the exact relaxed and binary supremum values are both L γ_c(T), where γ_c(T)=(exp(2cT)−1)/(2c) if c>0 and T if c=0. The unique relaxed maximizer is a=L a.e. There is NO binary maximizer. In particular the source's printed quarter-power torus strict-gap example is false for Eq.(5)'s measurable sets: take α=1/4,c=0. The same example shows the source §4.3(i) bang-bang question has a negative answer for this torus family, even ordinary α=1. It does not assert negative bang-bang for Dirichlet interval or every domain. A genuine strict-gap example outside H1 is the nondiffusing A=cI on L²(Ω): an initial datum supported on the unobserved complement gives C_T=0 for every binary weight of fraction L, while constant relaxed density gives Lγ_c(T)>0. Thus the source's general distinction can exist, but its particular cited measurable torus example does not.

## 2. Universal masks of arbitrarily small volume

Fix 0<ε<L. First shift the generator by c0I, c0=max(0,−r*), so R_j=r_j+c0≥0. For the shifted semigroup the spectral cutoffs P_Λ onto {R_j≤Λ} have finite rank at every finite Λ, commute with the semigroup, and the high spectral part decays at speed at least Λ in operator norm. Imaginary phases do not affect these norm statements.

For j≥0 choose Λ_j=2^j and η_j=ε 2^{-j-1}. We construct a measurable set S_j of measure η_jV satisfying
∫_{S_j}|f(x)|² dx≥(η_j/2)||f||² for every f∈ran(P_{Λ_j}).            (M1)
Here is a direct elementary argument; no unique continuation or local geometric assumptions. On a grid of cell diameter→0 choose exactly fraction η_j of each cell's intersection with Ω (Lebesgue nonatomic). The corresponding sets' indicators converge weak* to constant η_j: continuous test functions have error bounded by V times their modulus of continuity at the cell diameter, and density in L¹ gives arbitrary L¹ tests. The eigenbasis products φ_k·overline{φ_l} of the finite-dimensional cutoff space lie in L¹, even for complex vector-valued modes. Thus the finite Gram matrices of these indicators converge entrywise to η_j I by orthonormality. At a sufficiently fine grid their operator norm difference is ≤η_j/2 (for dimension n_j>0 it suffices every entry error≤η_j/(2n_j)). Pick one such grid. If the cutoff is empty use any exact-measure set. This proves (M1). Each S_j constructed independently; no nesting needed.

Let S=∪_{j≥0}S_j. Then 0<|S|≤εV. For arbitrary Λ≥1 choose j=ceil(log₂Λ). Since ran(P_Λ)⊂ran(P_{Λ_j}), any weight a with 1_S≤a≤1 satisfies
||P_Λ f||²≤2η_j^-1 ∫ a |P_Λ f|²≤(8/ε)Λ ||a^1/2 P_Λ f||².             (M2)
For Λ≤1 use j=0. This uniform spectral inequality has POLYNOMIAL cutoff cost, independent of dimension and eigenvalue growth. In particular after enlarging constants it is bounded by C exp(C√Λ). The mask may be very finely structured and depends on the generator and ε, but its volume is arbitrarily small. No claim that a finite connected union suffices for general A. It can be enlarged by an arbitrarily small amount to a relatively open set when Ω is open, by regularity of Lebesgue measure; that is not needed here.

## 3. From mask to uniform observability

For the shifted semigroup S0(t)=e^{-c0t} S(t), let v(t)=S0(t)u, X(t)=||v(t)||² and O_a(t)=||a^1/2v(t)||². The norm is nonincreasing and the high-frequency tail is bounded by exp(-Λ(s−t))||v(t)||. Its oscillatory complex eigenphases do not change the orthogonal estimates. Let C≥1 be a constant such that the squared spectral inequality constant is at most C exp(C√Λ) in (M2). For s∈[t+δ/2,t+δ],
X(t+δ)≤X(s)≤2Ce^{C√Λ} O_a(s)+(2Ce^{C√Λ}+1)e^{-Λδ} X(t).
The first term follows by applying (M2) to P_Λv(s) and estimating its observed norm by twice full observation plus twice high-mode norm, using a≤1. Averaging in s over the last half interval yields the usual one-step spectral observability inequality
X(t+δ)≤(4C/δ)e^{C√Λ}∫_t^{t+δ}O_a(s)ds
          +(2Ce^{C√Λ}+1)e^{-Λδ} X(t).

For 0<δ≤1 set Λ=(D/δ)². Absorb log(4C/δ) and log(2C+1) into constants times δ^-1. We obtain
X(t+δ)≤e^{b_1/δ}∫_t^{t+δ}O_a(s)ds+e^{-b_2/δ}X(t),
with b_1=CD+c_1, b_2=D²−CD−c_2, and choose D large so b_2>b_1>0. Fix τ∈(0,1], t_j=2^-j τ, δ_j=t_j−t_{j+1}=2^{-j-1}τ. Iterate backward across [t_{j+1},t_j]. The coefficient of its observation integral is
exp(b_1/δ_j−b_2Σ_{i<j}1/δ_i)=exp((b_1−b_2)/δ_j+b_2/δ_0)≤exp(b_2/δ_0).
The remainder tends zero since X(t_{j+1})≤||u||² and ∑1/δ_i diverges. This proves ||S0(τ)u||²≤K0(τ) E^0_τ(a,u), with constant uniform over all 1_S≤a≤1, and τ>1 follows by contraction from τ=1. For the original generator,
||S(τ)u||²=e^{2c0τ}||S0(τ)u||²≤e^{2c0τ}K0(τ)∫₀^τ e^{-2c0t}||a^1/2S(t)u||²dt
≤K(τ) E_τ(a,u).
Thus we have the required uniform observability property over all weights containing mask S, with no lower bound on spectrum's growth rate other than R_j→∞. This is NOT uniform observability over all U_L; nor does the mask depend on T.

## 4. Continuity of C_T on the constrained mask class (normal spectrum, including nonpositive real parts)

Let U_{L,S}={a∈U_L:a=1 a.e. on S}, compact for weak* since the added equality is ∫_S a=|S|. Uniform observability in §3 holds on this class.

For fixed T>0, C_T is weak* USC: it is the infimum of continuous affine fixed-u tests. For LSC we give the needed time-continuity argument for the true unshifted generator (not simply assuming the positive selfadjoint case). Put b=max(0,−r*), so ||S(t)||≤exp(bt). A ground-real-part eigenmode trial gives C_s(a)≤G(s):=∫₀^s exp[2r*(s−t)]dt for any a≤1. This is finite and bounded for s in compact intervals, even when r*=0 or negative.

Fix T0>0, s∈[T0/2,T0], h=T0−s. Choose near-minimizer u with ||S(s)u||²=1 and E_s(a,u)≤G(T0)+1 (G increasing, choose error≤1). For t0=T0/4, uniform observability gives ||v||²≤K(t0)(G(T0)+1), v=S(t0)u. Write w=S(s)u; in eigenbasis, w_j=e^{-λ_j(s−t0)}v_j. Since s−t0≥T0/4,
Σ_{r_j>0} r_j |w_j|²≤K(t0)(G(T0)+1) sup_{r≥0} r exp(-rT0/2)=:D<∞.
Then ||S(h)w||²=Σ e^{-2r_jh}|w_j|²≥1−2Dh; terms r_j≤0 only increase, and positive terms use e^-x≥1−x. Extra observation over [s,T0]≤h exp(2bh) by norm bound and normalization. For small h, letting near-minimization error vanish gives
C_{T0}(a)≤(C_s(a)+h e^{2bh})/(1−2Dh).
The opposite bound C_s(a)≤e^{2bh} C_{T0}(a) follows for each trial from E_s≤E_T0 and ||S(T0)u||²≤e^{2bh}||S(s)u||², then take inf. Thus left continuity (indeed local one-sided Lipschitz) is uniform over a∈U_{L,S}. No assumption that C_T itself is monotone for negative rates.

Given a_n→a weak* in U_{L,S}, choose a subsequence realizing liminf C_T(a_n), near-minimizing u_n with ||S(T)u_n||²=1 and E_T(a_n,u_n)≤G(T)+1. At fixed 0<τ<T let v_n=S(τ)u_n; uniform obs bounds ||v_n||. Along a further subsequence v_n⇀v. For each t>0 S(t) is compact because its diagonal multiplier moduli exp(-r_jt)→0, hence S(t)v_n→S(t)v strongly. In particular ||S(T−τ)v||=1. For t∈(0,T−τ) the squares converge in spatial L¹ by Cauchy-Schwarz, and norms dominated uniformly by exp(bT)sup||v_n||; integrate by dominated convergence. Weak* testing against the limiting time-integrated L¹ spatial density then gives
liminf C_T(a_n)≥E_{T−τ}(a,v)≥C_{T−τ}(a).
This holds for every τ with no need of common subsequence across τ. Taking τ↓0 proves LSC by left continuity. Thus C_T weak* continuous on U_{L,S}. This proof works for H a closed proper subspace: weak subsequence and compact semigroup are within H and observation multiplication is quadratic form on H; no requirement that multiplication preserve H.

For clarity, C_T(a) is also continuous in T for fixed a in this constrained class: right USC follows from fixed-u quotient continuity for each u, right LSC by taking s=T in the same inequality C_s≤e^{2bh}C_{s+h}, and left continuity just proved. Thus joint continuity follows on each compact time interval bounded away from zero: the preceding estimates can be made uniform over all T in this interval by picking t0 less than one quarter the smallest time and using a common upper G. The weak* topology is metrizable on bounded L∞ because L¹ separable. We shall use only finitely many pointwise T approximations and this uniform local time control below.

## 5. Exact volume and removal of the mask perturbation

For arbitrary a∈U_L, set
r=(LV−|S|)/∫_{Ω\S}a,  b_S=1_S + r a 1_{Ω\S}.
Since ∫_{Ω\S}a=LV−∫_Sa≥LV−|S|>0, we have 0<r≤1 and r≥1−|S|/(LV). Thus b_S∈U_{L,S} and b_S≥r a pointwise. Monotonicity and positive homogeneity of the observation numerator give C_T(b_S)≥r C_T(a) for all T>0 simultaneously. Also ||b_S−a||₁=2∫_S(1−a)≤2|S|, using exact mass balance.

Approximate b_S weak* by binary weights within the constrained class: for each cell of a refining grid choose a measurable subset of Q∩(Ω\S) of measure ∫_{Q∩(Ω\S)} b_S, and unite these with S. The resulting indicator has exact volume LV, equals one on S, and weak* tends to b_S by cell mass cancellation outside S. Continuity from §4 gives C_T convergence for each T. Therefore
sup_binary C_T ≥ C_T(b_S) ≥ (1−ε/L) C_T(a),
where |S|≤εV. Let ε↓0 and take sup over a∈U_L; reverse inequality trivial. This proves (NG) for every T and entire H1. Relaxed maximum attained by USC and weak* compactness.

For simultaneous-in-T recovery of any a, choose ε_n↓0 and masks S_n with volume≤ε_nV. Then b_n=b_{S_n}→a in L¹, and the lower bound C_T(b_n)≥(1−ε_n/L)C_T(a), together with original USC on all U_L, gives C_T(b_n)→C_T(a) for each T>0. To build one simultaneous binary recovery sequence, proceed as follows.

Choose the n-th binary approximant uniformly over [1/n,n] with respect to C_t(b_n). This IS possible for fixed n because all approximants and b_n share S_n, and §4's local time-Lipschitz constants are uniform over their constrained class on [1/n,n] (constants may depend on n). Indeed choose a finite time grid with spacing small enough for this uniform constant, then use pointwise weak* continuity to meet tolerance 1/(2n) on that finite grid. Hence for every t∈[1/n,n], |C_t(binary_n)−C_t(b_n)|≤1/n. Also choose weak* distance<1/n on the same approximant. Then for each fixed T, for all sufficiently large n,
C_T(binary_n) ≥ (1−ε_n/L) C_T(a)−1/n,
and upper semicontinuity along binary_n→a supplies the reverse limsup. This proves simultaneous-in-T recovery without presupposing continuity of C_T(a) for arbitrary nonobservable a. The rational-time-only argument is not used.

## 6. Exact explicit torus witness, and nonattainment

For the source's torus A=(-Δ)^1/4, our abstract construction already proves no-gap. There is also a particularly simple explicit arbitrarily small OPEN DENSE mask, useful for testing the cited reference. On T^d=(R/2πZ)^d choose η_j=ε 2^{-j-1}, m_j=2^{j+1}, j≥0, and
S_j={x: m_j x_1 modulo 2π lies in the open centered interval of length 2πη_j}.
Each has measure fraction η_j, and union S is open, dense, measure≤εV. For any trigonometric polynomial f with frequencies |k_1|≤N, choose m_j>2N. The indicator of S_j has Fourier frequencies in x1 only at multiples of m_j; alternatively average its integrals over the m_j translations. Since |f|² in x1 has degree at most 2N, exact orthogonality gives
∫_{S_j}|f|²=η_j ||f||².
For every α>0 cutoff frequencies satisfy |k_1|≤Λ^{1/(2α)}; choose smallest suitable j giving polynomial cost in Λ. The dyadic proof of §3 still applies by increasing spectral constants to e^{C√Λ}. Thus dense open masks of arbitrarily small positive measure are observable at any positive time for every α>0. For any prescribed L choose ε<L and add measurable mass from complement to exact L; observability survives. This directly refutes the literal universal zero C_T for all measurable torus sets. It can also be understood entirely through the abstract finite-Gram construction above, which is more general.

For A=cI+(-Δ)^α, constant normalized mode φ0=V^-1/2 has eigenvalue c, and uniform density gives exactly C_T(L)=Lγ_c(T) by orthonormality and minimum of the increasing function γ_λ(T)=∫₀^T exp(2λs)ds over eigenvalues λ≥c. The constant initial mode gives upper Lγ_c(T) for every a∈U_L (mass exactly LV). Thus relaxed optimal value known, and Theorem 1 gives same binary supremum.

Suppose any a attains it. Then u=φ0 is a global minimizer of its quotient. For any nonconstant normalized real Fourier eigenfunction φ_k with eigenvalue c+ν_k, ν_k>0, consider u=φ0+hφ_k. Final-norm squared has zero first derivative at h=0 by orthogonality. The numerator first derivative is
2∫_Ω a φ0 φ_k · ∫₀^T exp[-(2c+ν_k)t]dt.
The temporal factor strictly positive. At a global minimum the derivative vanishes, hence every nonconstant Fourier coefficient of a is zero. Completeness (real sines/cosines) gives a=L a.e. Therefore the relaxed optimizer unique and not binary for 0<L<1, so NO binary maximizer, despite zero relaxation gap. Every binary near-maximizer sequence at fixed T has weak* only cluster L, hence converges weak* to L (upper semicontinuity suffices); it cannot converge strongly L¹ to L since ||1_ω−L||₁=2L(1−L)V. This distinguishes true shape microstructure from the source's first-mode bang-bang assertions. Torus constant eigenfunction does not satisfy nontrivial HL, so this is a direct answer to the separate §4.3(i) general question, not an HL counterexample to their large-time shape theorem (the interval counterexample elsewhere handles that).

## 7. Exact prior and scope

Koenig [24], *Lack of null-controllability for the fractional heat equation and related equations*, SIAM J Control Optim 58 (2020),3130–3160, arXiv:1804.10581v2 https://arxiv.org/pdf/1804.10581, states in §1.2 that nonobservability proof concerns complement with nonempty interior; Theorem 1.3 uses wording “strict open subset”; §4.2 actual torus proof (4.12) identifies ω=T\[-ε,ε] and needs its missing open interval. It is not a proof for arbitrary measurable sets, nor for dense open sets with positive-measure complement. We do not challenge its valid hole-containing case. Alphonse and Koenig *Null-controllability for weakly dissipative heat-like equations*, arXiv:2212.14586v2, https://arxiv.org/pdf/2212.14586, p.2 explicitly describes their earlier negative result as applying to NON-DENSE supports; Theorem 4 gives positive control in ℝ^n for sufficiently thick all-scale supports, including weak fractional diffusion (their Fourier exponent s, ours 2α). This prior dense-control result is fully credited. General spectral cutoff / Lebeau–Robbiano telescoping, finite-dimensional weak* approximation and control on measurable supports are established methods; no novelty claim for them. The target contributions are the abstract arbitrarily small mask made by finite Gram approximation (without geometric regularity), exact all-H1 binary/relaxed value equality and simultaneous recovery, direct correction of MPT's printed torus example, and exact torus nonbinary optimum.

Ordinary targeted searches of exact MPT title/ID and deterministic no-gap/full H1/weak* continuity terms retrieved the source itself, wave/Schrödinger randomized/asymptotic no-gap literature (Privat–Trélat–Zuazua JEMS2016 DOI10.4171/JEMS/608), and prior measurable observability. No matching all-H1 theorem in these searches; specialist archive completeness not asserted. The source H1 is explicitly an orthonormal Hilbert eigenbasis with real parts→∞; no unbounded imaginary part control necessary because phases drop from orthogonal time norm estimates. Nonnormal semigroups and operators with infinite multiplicity bounded real parts are outside theorem. No first-priority, accepted erratum, external peer review, finite-component realizability, or actual engineering claim.

# Exact equivalence of inverse-source Lipschitz stability and homogeneous observability for every time-only source multiplier

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: fd018b2dd4ec9773d612ee2d1882bc8b0f9913df269440b971302730f9d010f9. Priority remains provisional; no external peer review or complete Lean verification claimed. Primary K. Beauchard, P. Cannarsa, M. Yamamoto, *Inverse source problem and null controllability for multidimensional parabolic operators of Grushin type*, Inverse Problems 30 (2014) 025006, DOI10.1088/0266-5611/30/2/025006, arXiv1309.0950 https://arxiv.org/pdf/1309.0950 v1 physical p3 Definition1 explicitly uniform in arbitrary u0,f∈L² and observations ∂_t u on (T0,T1)×ω and G_γu(T1) all domain. Remark1 follows Theorem1 on that page: short-time γ=1 inverse Lipschitz open even on vertical strip; authors acknowledge homogeneous non-observability but state the counterexample does not apply due to source. The published author manuscript https://w3.ens-rennes.fr/math/people/karine.beauchard/InvPbGrushin.pdf repeats it and additionally discusses γ>1 open. Here we show an **exact two-way abstract equivalence** for every known scalar-time multiplier R(t,x)=r(t)∈C¹, r(T1)≠0, including those changing sign earlier. The source's constant R=1 is admissible, so the broad unrestricted short-time assertion has a negative answer, and stronger for ALL time-only r. Standard homogeneous Grushin sharp observability thresholds now transfer exactly to this inverse problem at every observation time including endpoints. For x-dependent R(t,x), no assertion. Source positive theorems remain correct.

Prior directly checked: original paper Theorem3 credits prior 2D homogeneous small-time nonobservability and γ<1 all-time. Beauchard–Miller–Morancey, JDE259 (2015) 5813–5845 DOI10.1016/j.jde.2015.07.007 proves exact symmetric two-strip minimum time and failure at equality; Duprez–Koenig, ESAIM COCV26 (2020)3 DOI10.1051/cocv/2019001, https://koenig.perso.math.cnrs.fr/papers/2020grushin.pdf Theorem3.1 and Cor3.5 give sharp strict threshold a²/2 for arbitrary one-sided vertical strip and more general geometric cases; their Section4 explicitly credits 2015 equality failure for symmetric strips, implying one-sided failure by restriction. Beauchard–Dardé–Ervedoza, AIF70 (2020)247–327 DOI10.5802/aif.3313, Theorem1.8 treats positive sharp threshold inverse-source **boundary** observation, with related but different measurement; no first claim for that or any homogeneous observability theorem. We explicitly derive elementary negative Grushin test independently as corroboration, not novelty. Direct indexed searches exact source, source Remark1, Grushin inverse source stability counterexample and later author papers found these prior and related results, no exact general scalar-time equivalence identified. Live repo exact1309.0950 zero pre-investment. Specialist exhaustive gate incomplete, priority provisional. Pure inverse PDE mathematics, no hardware or experimental claim.

## 1. Abstract theorem

Let H be Hilbert, A densely defined positive self-adjoint with A≥a0 I for a0>0 and compact resolvent, S(t)=e^{-tA}. Let B:H→Y bounded linear (e.g. restriction to observation region in L²). Fix T>0, 0≤s0<T, and real r∈C¹([0,T]), r(T)≠0. For u0,f∈H consider mild solution

    u_t+Au=r(t)f,   u(0)=u0.                         (1)

For t>0, u(t)∈D(A) and ∂_t u(t)∈H, as follows from spectral representation and integration by parts below. We permit observation integral +∞ for rough u0 at s0=0, in which case the inequality is automatic. Define inverse stability at observation interval (s0,T) by

    ||f||² ≤ C [ ∫_{s0}^T ||B u_t(t)||²dt + ||Au(T)||² ]    (IS)

uniform all f,u0∈H. Define homogeneous final observability of duration L=T−s0 by

    ||S(L)h||² ≤ C_obs ∫_0^L ||B S(t)h||²dt,  all h∈H.    (OBS)

**Theorem.** (IS) holds if and only if (OBS) holds, for every prescribed scalar r above and every L>0. No strictly shorter observed time required. If r(T)=0 the conclusion not claimed. This is exactly the source Definition1 when A=G_γ, B=restriction, R(t,x)=r(t), T=T1,s0=T0. Constant r=1 equivalence is immediate from time differentiation and an inverse construction; the substantive all-r theorem below contains arbitrary signed time multipliers and arbitrary rough initial/state data, preserving exact time threshold.

## 2. Exact time-Volterra representation of zero-terminal solutions

First, a general observation on any homogeneous solution w(t)=S(t)h, h∈H, and f=w(T). Define

    U(t)=−∫_t^T r(z) w(t+T−z) dz,   0≤t≤T.           (2)

This is H-valued continuous and zero at T. For t>0 homogeneous w smooth in H, so differentiating gives U_t+AU=r(t)f; integrated form from t>0 and continuity at0 gives mild solution with admissible U(0)∈H. In fact integrate by parts in z using ∂_z w(t+T−z)=A w(t+T−z), obtain

    U_t(t)=r(T) w(t)−∫_t^T r'(z)w(t+T−z) dz.         (3)

For t>0 direct derivation; by continuity RHS extends to0 so derivative bounded and U(0)∈D(A) also follows by closedness of A if desired, not necessary. Thus U admissible and AU(T)=0. Apply B, bounded linear, and substitute y=t+T−z in the integral. On any interval (s,T),

    B U_t = V_r (B w),
    (V_r g)(t)=r(T)g(t)−∫_t^T r'(t+T−y)g(y)dy.      (4)

For H- or Y-valued functions, this backward Volterra operator is boundedly invertible on L²(s,T), with bounds uniform in s∈[0,T). Indeed K_r g=∫_t^T r'(t+T−y)g(y)dy has norm ≤M(T−s), M=||r'||∞ by Young (extend time by zero in backward convolution). Successive kernels bounded by M^n(y−t)^{n−1}/(n−1)! for t<y (induct convolution); therefore ||K_r^n||≤(M(T−s))^n/n!. Hence inverse V_r^{-1}=r(T)^−1 ∑_{n≥0}(K_r/r(T))^n converges in norm, bound ≤|r(T)|^-1 exp(MT/|r(T)|). No smallness assumption, even r changing sign. The covariance between source and initial state is handled by this exact time transform, not a perturbative estimate.

## 3. Necessity of homogeneous observability

Assume (IS). For arbitrary homogeneous datum h at time s0, if s0=0 use (2) directly with w=S(t)h. If s0>0 one cannot always extend arbitrary h backward to time0, but first choose h∈range S(s0), dense in H (spectral finite sums belong to it), so w(t)=S(t)h0 for some h0 and w(s0)=h. Apply (IS) to U, with f=w(T), AU(T)=0, and (4): ||w(T)||²≤C||V_r||² ∫_{s0}^T||Bw(t)||²dt. This is (OBS) for h in dense range, extends all h by continuity of S and bounded B. Thus inverse Lipschitz cannot hold in any time of homogeneous non-observability. In particular source Remark1 short-time example absolutely does apply after this explicit reconstruction, not by merely reusing a homogeneous u with source zero.

## 4. Sufficiency: remove arbitrary terminal observation by a bounded particular solution

Suppose (OBS). Write eigenvalues λ_j≥a0, repeated with multiplicity, orthonormal eigenbasis. From mild solution, for t>0

 Au(t)=A S(t)u0+β_t(A)f,
 β_t(λ)=λ∫_0^t e^{-λ(t−z)}r(z) dz
       =r(t)−e^{-λt}r(0)−∫_0^t e^{-λ(t−z)}r'(z)dz. (5)

The integration by parts formula shows β_t uniformly bounded in λ; A S(t) bounded for t>0. Thus asserted regularity and u_t=r(t)f−Au(t). In particular β_T(λ)→r(T) as λ→∞, so there is a cutoff Λ with |β_T(λ)|≥|r(T)|/2 for λ>Λ. Finitely many low eigenvalues may have zero β_T because r can change sign. Define finite-rank bounded spectral function d(A) by d(λ)=0 for λ>Λ and d(λ)=(r(T)−β_T(λ))e^{λT}/λ for λ≤Λ. Then

    β̃(λ)=β_T(λ)+λe^{-λT}d(λ)

is bounded, has inverse bounded by constant depending r,T,A, equals r(T) on all low eigenvalues, equals β_T on high. This uses λ≥a0>0 and compact resolvent exactly. If r is positive throughout, low modification is unnecessary; sign-changing r fully covered here.

Given arbitrary actual solution u and terminal a=Au(T)∈H, define f_a=β̃(A)^−1 a and particular solution u_a of (1) with this source and initial d(A)f_a. Then Au_a(T)=a exactly by (5), ||f_a||≤C||a||. Its derivative satisfies

 (u_a)_t(t)=−A S(t)d(A) f_a + S(t)r(0)f_a+∫_0^t S(t−z)r'(z)f_a dz.

The finite-rank initial datum lies in D(A), so ||(u_a)_t||_{L²(0,T;H)}≤C||f_a||≤C'||a||, and observation same. The zero-terminal remainder u_*=u−u_a has source f_*=f−f_a and satisfies Au_*(T)=0 ⇒u_*(T)=0. It suffices to establish bound ||f_*||≤C ||B (u_*)_t||_{L²(s0,T)}. This reduction is exact and does not assume known u0 or bound it by terminal data.

## 5. Sufficiency: all zero-terminal remainders have the Volterra form

Write u_*,f_*,u_{*,0} as u,f,u0 in this paragraph. Equation (5) at T with zero terminal gives β_T(A)f=−A S(T)u0. For λ>Λ,

 f_j=−[λ e^{-λT}/β_T(λ)] (u0)_j.

Hence for any t>0, spectral w_j(t)=e^{λ_j(T−t)} f_j defines H-valued w(t); high coefficients −λ e^{-λt}/β_T times u0 are square summable, low subspace finite. For each ε>0 it is a genuine homogeneous smooth solution on [ε,∞), and w(T)=f. No assertion w(0)∈H, which may be false for rough u0. For t>0 the zero-terminal solution u is exactly (2) with this w, using uniqueness of scalar backwards terminal ODE on each eigencomponent; H-integral well-defined over [t,T] since w bounded there. Therefore (3) and (4) hold on all [ε,T], and if s0>0 on [s0,T] directly. With inverse Volterra norm uniform in ε,

    ||Bw||_{L²(max(s0,ε),T)} ≤ C ||Bu_t||_{L²(max(s0,ε),T)}. (6)

If RHS on (s0,T) infinite, IS trivial; otherwise by monotone convergence Bw∈L²(s0,T) and global bound holds. For s0>0 use (OBS) on real homogeneous w starting at s0. If s0=0 and w0 not H, apply exact same (OBS) of duration T to homogeneous datum w(ε), then ||w(T+ε)||² ≤ C_obs ∫_ε^{T+ε}||Bw||²dt. Here w(T+ε)=S(ε)f→f, and integral→∫_0^T||Bw||² since Bw integrable near0 by (6) and bounded continuous on [T,T+1]. This limit uses no observability at a shorter time, and avoids any unjustified truncation of B by spectral projection. Thus in both cases ||f||≤C ||Bw||_{L²(s0,T)}≤C' ||Bu_t||. Combine §4 and triangle inequality with ||f_a|| and ||B(u_a)_t|| bounds to obtain (IS). All constants independent unknown u0,f; exact endpoint equivalence proved.

## 6. Actual Grushin consequences and exact endpoint corroboration

Take Ω=(-1,1)×(0,π), A_γ=−∂_x²−|x|^{2γ}∂_y² with Dirichlet conditions, B restriction to vertical strip ω=(a,b)×(0,π), 0<a<b≤1. This is an admissible source rectangle, b(x)=1. Use Friedrichs form realization, Fourier sine modes sin(ny). A≥c>0 by x-direction Poincaré. Compact resolvent: each n-mode operator −d²/dx²+n²|x|^{2γ} has compact resolvent, smallest eigenvalue comparable to n^{2/(1+γ)} by dilation to R and positivity of anharmonic oscillator ground value (original source Proposition4), so eigenvalues across union accumulate only at infinity. Hence abstract theorem applies all γ>0.

Prior homogeneous result for γ<1: every nonempty observation open set has all positive-time observability, as in original source Theorem3. Thus all scalar-time inverse sources with r(T)≠0 stable every positive observation time (general open ω, not needing source additional smallness of r' from original Theorem2). For γ=1 on the specified vertical strip, Duprez–Koenig COCV2020 theorem3.1: if a vertical path x=a+δ lies inside strip, T−s0>(a+δ)²/2 sufficient. Let δ small, gives all durations L>a²/2. Their Section4 credits 2015 two symmetric strips failure at equality, hence one-sided strip also fails at L≤a²/2. For all γ>1, source earlier 2D nonobservability away from degenerate axis; below independent eigenfunction proof. Therefore exact inverse stable time phase for EVERY scalar r above:

   0<γ<1: all L>0; γ=1: exactly L>a²/2; γ>1: none L>0.

No new homogeneous threshold claim. To corroborate endpoint with self-contained direct eigenfunction estimate, let φ_n positive even normalized first eigenfunction of −d²/dx²+n²x² on (−1,1). By full oscillator λ_n≥n. Cutoff χ times full Gaussian e^{-nx²/2}, χ smooth equals1 on |x|≤1/2 and supported |x|<3/4, gives Rayleigh upper n+C√n e^{-n/4}, via identity energy minus n norm²=∫χ'^2e^{-nx²}, by integration by parts against oscillator exact eigenfunction. Write φ_n=e^{-nx²/2} v_n. Then (e^{-nx²}v_n')'=−(λ_n−n)e^{-nx²}v_n and v_n'(0)=0 by evenness, v_n>0 inside; so v_n'≤0 on (0,1), hence φ_n(x)≤φ_n(0)e^{-nx²/2}. Sobolev from Dirichlet boundary ∥φ_n∥∞²≤2∥φ_n∥₂∥φ_n'∥₂≤C√n. Therefore strip mass ∫_a^b φ_n² dx≤C√n∫_a^∞e^{-nx²}dx≤C n^{-1/2}e^{-na²}. Let normalized terminal homogeneous mode f_n=φ_n(x)√(2/π)sin(ny), w_n(t)=e^{λ_n(T−t)} f_n, finite initial norm (unbounded across n allowed). Observed energy on (s0,T) is ≤C n^{-3/2} exp(2 λ_n L−n a²)→0 for all L≤a²/2, since λ_n=n+o(1). Terminal norm=1. This is explicit boundary-time failure, and Volterra (2) converts to actual inverse source solution with f_n unknown, zero Au_n(T), and observed derivative norm→0. No false violation with fixed known initial u0.

For γ>1, ground eigenvalue λ_n≤C n^{2/(1+γ)} by compactly supported bump scaled n^{1/(1+γ)}; normalized positive φ has sup ≤C λ_n^{1/4}. On [a/2,1], n²x^{2γ}−λ_n≥c² n² for fixed small c>0 and large n. Comparison with φ_n(a/2)e^{-cn(x−a/2)} (supersolution of −d²+(potential−λ)) yields exponentially small strip mass (polynomial factor e^{−cna}) despite λ_n=o(n). Observed energy ∥Bf_n∥² times (e^{2λ_n L}−1)/(2λ_n)→0 for every finite L, terminal norm1. Hence inverse instability every L for all scalar r via same map.

## 7. What can be removed from terminal data?

Source published discussion asks about dropping or reducing terminal observation with unknown initial data. For time-independent R=1, choose any u0∈D(A) nonzero, set f=Au0. Then u(t)=u0 identically, so ∂_t measurement zero even globally. Without terminal observation, neither uniqueness nor any stability for f is possible. If observing only a proper terminal subset E whose complement contains a nonempty open set, choose smooth compactly supported u0 in that omitted region, so local differential A gives f=Au0 supported there. Then both ∂tu and terminal A u restricted E vanish, yet f nonzero. Thus broad reduction/removal question has immediate negative answer in this admissible subclass. We do not assert this obstruction for all nonconstant r or additional source/initial restrictions. If observation only u rather than its derivative, one could choose support disjoint from both regions, but source asks derivative and stronger statement above suffices.

Conclusion: exact abstract scalar-time equivalence is the distinct core, incorporating all strict/critical homogeneous time regimes wherever already known. Source broad Remark1 negative transfer and absence of terminal data in constant case follow; x-dependent R(t,x), known initial state restrictions, general non-strip critical geometry, sharper homogeneous controls and hardware not addressed. Two independent cold internal audits passed; no external acceptance or settled priority. Related prior García–Takahashi (2011), DOI 10.1515/jiip.2011.036, Corollary 1.6 and Eq. 2.7, uses forward Volterra methods with zero initial data and conditional logarithmic stability. The present scope is backward terminal cancellation and an exact unknown-initial-state Lipschitz equivalence.
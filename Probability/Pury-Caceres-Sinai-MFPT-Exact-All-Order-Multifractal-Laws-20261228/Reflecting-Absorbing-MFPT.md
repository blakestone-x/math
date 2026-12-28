# Exact all-order reflecting–absorbing mean-first-passage-time asymptotics in Sinai disorder

Two independent mathematical/source audits passed. Historical priority and external review remain provisional.

**Source notation correction:** The original title is *Multifractal spectra of mean first-passage-time distributions in disordered chains*. The symmetric binary Sinai example p=1/2±ε, q=1−p is the first model; the paper calls its separate globally biased p∈{1/2,3/2}, q=p−ε example weak disorder. The printed RA mean base β(ε)=(1+4ε)/(1−4ε) is inconsistent with the stated Sinai ratios: E[q/p]=cosh d=(1+4ε²)/(1−4ε²). AA uses cosh(d/2) per site. We use the stated model and exact moment normalization N=2^Ns, not an extrapolation of the fixed-size ε expansion. Older multifractal results and periodic Sinai positive diffusivity L^{1/3} saddle are prior; the RA one-sided and AA competing drawup constants/the exact full-order fixed-law scope distinguish the result.

 No claim of new generic Sinai dynamics, transport exponent, or device performance.

## 1. Source and prior

P. A. Pury and M. O. Cáceres, “Multifractal analysis of the first-passage time in random media,” Physical Review E 67, 061106 (2003), DOI 10.1103/PhysRevE.67.061106, author PDF https://arxiv.org/pdf/cond-mat/0305178. The pertinent model is the quenched mean first-passage time (MFPT), not the distribution of actual particle passage times. Equation (3) gives the reflecting–absorbing (RA) mean; Eq. (4) defines its disorder moments, and Section IV defines the normalized configuration partition function and its multifractal fit. The source uses an equal-probability symmetric binary Sinai example, forward rates 1/2±ε, backward rates 1/2∓ε, 0<ε<1/2. We obtain exact limiting moment exponents and the first subextensive negative-moment scale, including its constant, without numerical fitting.

Earlier MFPT work must be credited: Murthy–Rajasekar–Kehr, J. Phys. A 27 (1994) L107, DOI 10.1088/0305-4470/27/5/001; Murthy–Kehr–Giacometti, PRE 53 (1996) 444–449, DOI 10.1103/PhysRevE.53.444, whose abstract already advertises an analytical fractal dimension for Sinai MFPT moments, so no priority claim is made for the positive-moment exponent or multifractal formalism; Murthy–Giacometti–Kehr, Physica A 224 (1996) 232–238, DOI 10.1016/0378-4371(95)00323-1, finite-size multiscaling. Their full texts were not retrieved and direct novelty checking remains necessary. Source itself credits earlier first-moment work and Noskowicz–Goldhirsch typical-log behavior. Pury–Cáceres, J. Phys. A 36 (2003) 2695, arXiv:cond-mat/0302408, also obtains exact MFPT formulas. Classical iid local-score/drawup weak limits are treated by Daudin–Etienne–Vallois, SPA 107 (2003) 1–28, and Etienne–Vallois, MCAP 6 (2004) 255–275, DOI 10.1023/B:MCAP.0000026559.87023.ec; the latter author PDF https://marieetienne.github.io/MesPapiers/2004_Etienne%2BMCAP.pdf gives fixed-scale convergence results. Our target is the exponentially small drawup distribution and exact annealed negative-moment constant, not the classical ordinary weak limit. Classical invariance principles, Brownian killed/reflected spectral expansions and small-deviation block methods are used explicitly. Conventional literature search and repository source-ID search found no exact subextensive negative-moment result, but external registry and specialist prior review remain outstanding.

## 2. Theorem and exact normalization

Let sites 0,...,N−1 be transient, N absorbing, 0 reflecting to the left. A continuous-time nearest-neighbor chain has quenched right rate p_i and left rate q_i (q_0 suppressed by reflection). Assume iid rate pairs and deterministic 0<c≤p_i,q_i≤C<∞. Put X_i=log(q_i/p_i) for i≥1, S_0=0, S_i=Σ_{j=1}^i X_j. Let
D_n=max_{0≤k≤i≤n}(S_i−S_k), Φ(r)=log E exp(rX_1),
and T_N the quenched expected time from 0 to N.

For every sample,
 C^{-1} exp(D_{N−1}) ≤ T_N ≤ c^{-1} N(N+1)/2 exp(D_{N−1}).
For every fixed r>0 and arbitrary increment mean,
 log E T_N^r = (N−1) max(0,Φ(r))+O(log N).
If the Sinai centering E X_1=0 holds and σ²=Var(X_1)>0, then also for every fixed p>0,
 log E T_N^{-p} = −3(π²σ²p²/32)^{1/3} N^{1/3}+o(N^{1/3}).                 (A)
Consequently the order-N log moment rate is Φ(r) for r>0 and zero for r≤0. The two different scales emphasize why ordinary weak convergence cannot determine negative moments.

In addition, in the centered nondegenerate case the ordinary distributional limit is
 (log T_N)/√N ⇒ σ sup_{0≤t≤1}|B_t|,
with convergence of every fixed positive moment of the nonnegative part. The unscaled log is bounded below by log(N/C), so it is nonnegative for sufficiently large N. In particular E log T_N ~σ√(πN/2). This classical type of local-score limit is included only for context.

For the source's iid symmetric binary example X_i=±d, d=log((1+2ε)/(1−2ε)), σ²=d², Φ(r)=log cosh(rd). There are exactly K_N=2^N mutually equally probable labeled disorder configurations when the reflecting-site option is included (and using 2^{N−1} instead gives the same leading exponent). Let M_N(r)=E T_N^r, and normalized configuration weights w_ω=T_N(ω)/Σ_ω T_N(ω). Then
 Z_N(r)=Σ_ω w_ω^r=K_N^{1−r} M_N(r)/M_N(1)^r.
Define ξ(r)=lim log M_N(r)/log K_N and τ(r)=−lim log Z_N(r)/log K_N, as in the source. The exact asymptotic answers are
 ξ(r)=1_{r>0} log cosh(rd)/log2,
 τ(r)=r−1+r log cosh(d)/log2−1_{r>0} log cosh(rd)/log2.
They have continuous first derivatives but unequal second derivatives on the two sides of zero when d>0. In particular this spectrum is not exactly the analytic spectrum of a strictly positive binary multiplicative cascade (the source uses finite-size model fits, not a claimed exact identity). For negative r the next correction is
 log Z_N(r)=−N log2 τ(r)−3(π²d²r²/32)^{1/3}N^{1/3}+o(N^{1/3}).
There is no deduction here about anomalous versus normal dynamics in general; the disorder moment is an observable different from dynamical scaling.

## 3. Reduction to the random walk drawup

Let T_i be the quenched MFPT starting at i. The finite-state Dirichlet Poisson equations and boundary T_N=0 imply p_0(T_0−T_1)=1 and for i≥1,
 p_i(T_i−T_{i+1})=1+q_i(T_{i−1}−T_i).
Iterate the recursion for d_i=T_i−T_{i+1}, obtaining d_i=Σ_{k=0}^i p_k^{-1} exp(S_i−S_k). Summation gives the source Eq. (3),
 T_N=Σ_{0≤k≤i≤N−1} p_k^{-1} exp(S_i−S_k).
All summands positive. One achieves the maximum exponent and each exponent ≤D, giving the displayed comparison. Also diagonal terms give T_N≥N/C. Thus log T_N−D is bounded in absolute value by O(log N).

For r>0, exp(rD) is at least one and exp(rS_n). It is at most the sum over all interval exponents exp(r(S_i−S_k)). Independence and stationarity of increments give E exp(r(S_i−S_k))=exp((i−k)Φ(r)), so
 exp(n max(0,Φ(r))) ≤ E exp(rD_n) ≤ (n+1)(n+2)/2 exp(n max(0,Φ(r))).
The positive moment assertion follows directly. Strict convexity yields Φ(r)>0 for r≠0 when the increments are centered and nondegenerate.

For the typical limit, the reflected process is S_t−inf_{s≤t}S_s, and the sup functional is continuous in uniform metric. Donsker yields D_n/√n⇒σ sup|B_t| by Lévy's Brownian reflection identity. Uniform positive moments of D_n/√n follow from bounded centered increments, e.g. maximal Azuma–Hoeffding applied to ±S (D≤2 max|S|). The additive log comparison tends to zero on this scale. To obtain the mean constant, the exit time τ of standard B from (−1,1) has E e^{-sτ}=sech√(2s), by solving the ODE. Brownian scaling gives sup|B| in law τ^{-1/2}; its mean is Γ(1/2)^{-1}∫_0^∞s^{-1/2}sech√(2s)ds=√(2/π)∫_0^∞sech u du=√(π/2).

## 4. Uniform-scale reflected random walk small deviations

The following lemma does not require bounded increments. For any centered iid increments of finite nonzero variance σ² and any deterministic h_n→∞ with h_n/√n→0,
 lim (h_n²/n) log P(D_n≤h_n)=−c_0,     c_0=π²σ²/8.                    (B)

Proof. The Lindley chain Y_i=S_i−min_{0≤j≤i}S_j has Y_0=0 and Y_{i+1}=max(0,Y_i+X_{i+1}); D_n=max_{i≤n}Y_i. With a common increment sequence Y_i is nondecreasing as a function of the nonnegative starting state. This remains valid for real starts even when increments are lattice-supported.

Fix A>0 and ε∈(0,1), define k_h=⌊Ah²⌋. Let
 p_h=P_0(max_{i≤k_h}Y_i≤h),
 b_h=P_{εh}(max_{i≤k_h}Y_i≤h, Y_{k_h}≤εh).
For any initial y_h/h→z≥0, the scaled reflected chain on time h² converges by Donsker and the Lipschitz Skorokhod reflection map to reflected Brownian motion of variance σ² started at z. Explicitly the reflection map is f(t)−min(0, inf_{s≤t}f(s)), where f begins at z. For polygonally interpolated increments, the reflection map agrees at mesh endpoints with the recursion; the maximum likewise occurs at a mesh endpoint. The terminal floor causes no issue by limiting continuity. For z=0 and ε, respectively, the limiting boundary probabilities vanish: the endpoint has a density, and reaching 1 strictly before A without ever crossing it afterwards has probability zero by the Markov property and immediate Brownian oscillation; hitting exactly at A also has probability zero. Therefore p_h→p(A), b_h→b(A), where
 p(A)=P_0(max_{t≤A}R_t≤1),
 b(A)=P_ε(max_{t≤A}R_t≤1,R_A≤ε).
Both limits are strictly positive for fixed A. The reflected Brownian process R, stopped at 1, has heat generator σ²/2 times the second derivative on [0,1], with Neumann boundary at 0 and Dirichlet at 1. The eigenfunctions √2 cos((j+1/2)πx), j≥0, have eigenvalues λ_j=σ²π²(2j+1)²/8. Its killed kernel is their spectral sum with factors exp(−λ_j A); for A≥1 higher terms are bounded by a constant times exp(−λ_1A). Integrating respectively over [0,1] from start0 and [0,ε] from start ε shows p(A), b(A) are positive asymptotically constant multiples of exp(−c_0 A) (first eigenfunction positive throughout [0,1)). Positivity for smaller A also follows from the positive probability of staying within an interior interval and reaching the required terminal subinterval. Hence log p(A)/A and log b(A)/A tend to −c_0.

For the upper bound on n-step survival, each full block, conditional on past survival, begins at a nonnegative state. By monotone coupling its survival probability is at most p_h. For the lower bound, enforce in every block survival and terminal state≤εh. Both constraints are decreasing events in the starting state for a shared increment realization. Their conditional probability is at least b_h whenever the block begins with state≤εh. Initial state0 qualifies, and evolving ceil(n/k_h) full blocks is a sufficient event for survival to n. Consequently
 b_h^{ceil(n/k_h)} ≤ P(D_n≤h) ≤ p_h^{floor(n/k_h)}.
For h=h_n, k_h∼Ah_n² and n/h_n²→∞. Divide logs by n/h_n² and pass n→∞ at fixed A. This traps liminf and limsup between log b(A)/A and log p(A)/A. Then send A→∞ to prove (B). No exchange of a small-probability limit with weak convergence is used; weak convergence occurs only for fixed-duration blocks with positive limiting probabilities.

## 5. Exact negative moments

Fix p>0 and write a_n=n^{1/3}. Tonelli applied to exp(−pD)=∫_D^∞p exp(−ph)dh gives
 E exp(−pD_n)=∫_0^∞ p exp(−ph) P(D_n≤h)dh.
For any fixed z>0, (B) gives a_n^{-1}log P(D_n≤za_n)→−c_0/z². A lower bound on E exp(−pD_n) is exp(−pza_n)P(D_n≤za_n). Hence the liminf of its scaled log is at least −inf_{z>0}(pz+c_0/z²).

For completeness the matching upper requires no uniform unproved large-deviation approximation. Split the integral at δa_n and Ma_n, with 0<δ<M. The lower tail of the integral ≤P(D_n≤δa_n), the upper tail ≤exp(−pMa_n). Subdivide [δ,M] into a finite fixed mesh δ=z_0<...<z_J=M; on interval [z_i a_n,z_{i+1}a_n] the contribution is at most p a_n(z_{i+1}−z_i) exp(−p z_i a_n) P(D_n≤z_{i+1}a_n). Taking the limsup of scaled log of the finite sum bounds it by the maximum of −c_0/δ², −pM and the mesh values −p z_i−c_0/z_{i+1}². Let the mesh size go to zero and then δ small, M large. This gives the desired matching bound.

The unique minimizer satisfies z³=2c_0/p, and the minimum equals 3(c_0p²/4)^{1/3}. Thus
 log E exp(−pD_n)=−3(π²σ²p²/32)^{1/3} n^{1/3}+o(n^{1/3}).
For MFPT, raise the deterministic comparison to power −p (reversing inequalities), and take expectations and logs. The error O(log N) is negligible compared with N^{1/3}; replacing n=N−1 by N is harmless. This proves (A), including its exact prefactor in the logarithmic asymptotic. This is not a claim of the multiplicative prefactor of E T_N^{-p} itself.

## 6. Boundaries, source scope and release gates

Uniform ellipticity is used only for deterministic rate comparison, bounded ξ and the typical moment assertion. The small-deviation lemma itself requires centered iid finite variance; independence and centering are essential to this proof. The fixed-p asymptotic does not assert uniformity over moving moment orders. Homogeneous disorder σ=0 is excluded from (A): in that case ξ=0 a.s., T_N has deterministic order N² and negative moments have only logarithmic log decay. Positive moments use arbitrary drift; no negative-drift negative moment statement is claimed. Reflecting–absorbing geometry and fixed start at the reflecting edge are essential; absorbing–absorbing has a different functional and is not claimed here.

The source's exact normalized partition relation follows algebraically from equal configuration weights, so the denominator uses log(2^N), not log N. Source finite-size fit is not labeled a theorem disproved. The novel target is the exact negative-moment N^{1/3} coefficient and complete asymptotic spectrum with this correction, subject to direct full-text prior confirmation. Internal repository ID search returned no match at time of preparation. No Lean formalization or peer-reviewed acceptance is claimed. Independent mathematics and priority reviews required before root may release.

## Bibliographic editorial (no mathematical change)
The exact source title is “Multifractal spectra of mean first-passage-time distributions in disordered chains.” The source first defines M(q) in Eq. (1), then defines the finite empirical version in Eq. (4). Additional direct related prior for the N^{1/3} saddle mechanism: Dean–Gupta–Oshanin–Rosso–Schehr, J. Phys. A 47 (2014) 372001, DOI 10.1088/1751-8113/47/37/372001, arXiv:1406.2612, exact periodic fBM potential diffusion-coefficient moments with H=1/2 giving L^{1/3}; Dean–Iorio–Marinari–Oshanin, PRE 94 (2016) 032131, arXiv:1607.00058, periodic Brownian-bridge disorder. The relevant periodic barrier is a two-sided potential range, not the one-sided RA drawup. Credit this earlier mechanism and distinguish the present observable and confinement constant. The 1994 Murthy–Rajasekar–Kehr abstract explicitly describes a fitted finite-lattice ansatz. Their 1996 PRE author's ResearchGate PDF listing exposes its abstract but not the article text to our search; no absence claim is warranted.


[AA companion](Absorbing-Absorbing-MFPT.md) · [Geometry audit](Audit-Geometry.md) · [Prior audit](Audit-Prior.md).

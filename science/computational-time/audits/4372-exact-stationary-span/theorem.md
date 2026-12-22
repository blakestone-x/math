# Exact stationary mean width for the lattice twins

Dec22. This is a consequence of the new logarithmic mass moment theorem and new uniform moment control of the left edge. It resolves the stationary mean width constant for these models, not the effective width extracted from speed (which differs and is not settled beyond O(1)).

## Theorem

Use integer positions X, front F=max X, left edge m=min X, Wabs=sum 2^X, Wrel=2^{-F}Wabs, L=log₂N, l=log₂L, h=log₂(Wabs/(NL²)). In the stationary relative law of either critical twin i, let D_i be the terminal occupation constant in 4324, κ=π²/2 and γ Euler's constant. Then
 E_i[F−m] = L−1+γ/(ln2)+log₂(3 D_i/8)+o(1).
In particular the limiting difference of the stationary mean integer widths A minus B is log₂(D_A/D_B)>0. The physical-position width difference is ln(D_A/D_B). No speed separation inferred.

Proof relies on unconditional ordinary macroscopic sine convergence rate O(L^-1/2) from [the quantitative stationary smoothing theorem](../4367-unconditional-stationary-shape-rate/theorem.md), stationary logQ UI and strong Y tail proved in the adjacent notes, and exact stationary microscopic wave/cutoff law of 4349. We prove separately that |m−h| is UI.

## 1. Upper left-edge offset

Every offspring position ≥m−1, every family nonempty, and mean offspring count 5/4 in both models. The number discarded in each step has conditional mean N/4. Thus raw trim ratio Rtrim (discarded additive mass / current Wabs) satisfies
 E[Rtrim|cloud]≥(N/4)2^{m−1}/Wabs=2^{m−h}/(8L²).
Stationary E Rtrim=O(L^-2) by 4345 (indeed 4350 limit known). Hence E2^{m−h}≤C, implying exponential tail and UI for (m−h)_+.

## 2. Uniform high-probability left floor from any initial cloud

We first prove an arbitrary-start result, with no assumptions on raw mass or profile: for fixed sufficiently large b, deterministic integer T nearest bL² (parity arbitrary), there is C so that
 P(m_T<F_0−L−C l | initial cloud)≤O(L^-10).
Constants uniform in all initial clouds. Use rank domination throughout: virtual live population up to N can be assigned its independent families to top actual parent ranks in descending order. Every virtual child then corresponds to an actual child weakly farther right; actual top-N dominates sorted surviving virtual children. Stopping virtual count at N preserves this. This standard coupling uses predictable parent matching and fresh independent families, so actual law unchanged. It does not claim label retention.

Choose fixed integer M=30, B=20. Start virtual lineage at actual top F_0. In deterministic s_amp=ceil(C_amp l) generations produce at least n=ceil(L^M) virtual heirs except probability O(L^-12); all are at ≥F_0−s_amp. One construction is the two-phase amplification of 4318: first follow designated spine for C_1 l generations, each independent Bernoulli(q), q=P(J≥2)>0, branch yields a distinct persistent side line (nonempty families). Chernoff with C_1 large gives ≥c_0 l side lines with failure L^-13; then independent reproduction increases count from k to at least k+Bin(k,q), achieving factor (1+q/2) each step with failure ≤exp(-c_q k). Take c_0 large to make failure ≤L^-13 at each phase, grow to L^M in O(l) steps, union O(l L^-13)≤O(L^-12). Initial virtual full count ≤8^{s_amp}=poly(L)<N throughout, so rank embedding valid; after obtaining enough, retain exactly n and keep one representative per additional generation until deterministic s_amp. All positions still ≥F_0−s_amp. Reset the n at x=F_0−s_amp (preserves fixed parity and rank domination). Now use upper wall H=x+1 and lower wall
 a=floor(x−L+(M+B)l).
Width D=H−a=L−(M+B)l+O(1)∼L. For sufficiently large L the n roots all inside, x−a∼L. Virtual raw U=n2^x. Kill each descendant at or outside (a,H); total killed count exceeds N at any time with probability at most U/(N2^a)≤C L^-B, by nonnegative critical raw martingale of full virtual forest. Until this cap event rank embedding remains valid.

Reserve deterministic final s_grow=ceil(C_grow l) generations below. Run killed forest for t=T−s_amp−s_grow∼bL². Let z=a+1 or a+2 so parity of x+t matches z (both inside strip). Expected terminal count Z at z equals U2^-z p_t(x,z). Uniform parity-folded sine expansion gives p_t(x,z)≥c_b/L³: each endpoint distance 1 or 2 from opposite boundaries, first term ≥c_b/L³; relative higher eigenpair sum ≤C∑_{k≥2} k² exp[−(k²−1)κ t/D²] by |sin(kθ)|≤k sinθ and eigenvalue ratio via tan≥identity. Choose b sufficiently large (e.g. 100) to make relative remainder <1/2. Therefore E Z≥c N L^{-B−3} (constants absorb roundings and n).

For variance use ordered terminal pairs splitting at MRCA, as in 4318/4321. Any retained child at y<H with r remaining generations has conditional expected terminal count at z ≤2^{y-z}≤C2^{H-a}; other child in each ordered pair bounded by this, so expected pairs from a family ≤7C2^{H-a} times that family's conditional expected terminal count. Summing parents and t possible generations gives Var Z≤E Z+Ct2^{H-a}E Z: sum independent roots' variances; within each root E Z_i²≤E Z_i+Ct2^{H-a} E Z_i. Relative variance ≤C (1+t2^{H-a})/(E Z) ≤C[N^-1 L^{B+3}+L^{5−M}], since 2^{H-a}≤CN L^{-(M+B)} and t=O(L²). Chebyshev gives Z≥c N L^{-B−3} except probability O(L^-20) for M=30. On good cap and concentration, actual system has at least this many particles above z≥a.

In deterministic final s_grow=ceil(C_grow l) steps amplify these via rank coupling to N. Virtual process keeps up to N of their descendants: at count k before saturation next count ≥min(N,k+Bin(k,q)), so each step increases by factor ≥1+q/2 or saturates except exp(−c k); with k≥c N L^{-B−3}, failure exp(−c' N L^{-B−3}) times O(l) negligible. Choose C_grow sufficient to reach N, maintain one child per parent thereafter. All at ≥z−s_grow. Thus m_T≥a−s_grow≥F_0−L−C l. Combined failures L^-12+CL^-20+L^-20+negligible prove asserted O(L^-10) conditional bound.

From strong stationary Y=log₂Wrel tail (adjacent theorem) P(Y>C_5 ln L)=O(ln L L^-10), and Ville P(log₂R_T>C_6 l)≤L^-10 choosing C_6≥10, plus uniform floor above, stationarity gives
 P(h−m>C_7 l)=O(ln L L^-10).
Indeed h_T−m_T≤log₂Wabs(0)−L−2l+log₂R_T−(F_0−L−Cl)=Y_0+(C−2)l+log₂R_T.

To turn this strong tail into moment bound despite finite-N possible width O(N), here is a separate uniform high-probability takeover on O(L) time. Starting at top, use exactly the same two-phase amplification but length C'L instead of C l: first spine retains ≥cL persistent side lines except exp(−c' C'L), then growth by factor ≥1+q/2 until N with per-generation failure exp(−c_q cL). Choose constants so total failure O(N^-3) (N=2^L); grow to N in deterministic O(L), rank couple at each step truncating to N. Actual m≥F_initial−T', F≤F_initial+T' deterministically, so width≤2T'≤C_8 L outside uniform O(N^-3). Stationarity gives same bound. Also reachable relative chain has deterministic width≤2(N−1) by 4313 finite-state rank bound. Since h−F=log₂Wrel−L−2l≤−2l≤0, (h−m)_+≤width. Consequently
 E[(h−m)_+ 1_{h−m>C_7 l}]
 ≤ C_8 L P(h−m>C_7 l)+2N P(width>C_8 L)
 = O(ln L L^-9)+O(N^-2)=o(1).
Take C_8 large relative to all constants. This avoids relying on tightness for expectation.

## 3. Constant-scale lower floor on polynomially typical starts

For a stationary initial cloud, let h0=log₂(W/(NL²)), W absolute mass, and bulk positions x with x−h0∈[L/4,3L/4]. Unconditional bounded-Lipschitz sine rate gives bulk mass≥cW except P(B^c)=O(L^-1/2), by nonnegative Lipschitz test supported in this interval with positive sine integral. On B choose a subset of bulk initial seeds of raw mass U∈[ηW/2,ηW] for sufficiently small fixed η>0. Feasible because each bulk seed 2^x≤W N^-1/4/L², negligible fraction, and aggregate bulk weight≥cW. Set lower a=floor(h0)−C_0 (any fixed C_0≥1) and upper H=floor(h0+0.9L). Kill each seed at or outside these walls; width D∼0.9L and all chosen seeds distance c'L from both walls. Run for t=T−s0∼bL², where s0 fixed final filling time, same deterministic T as above.

Uniformly for any generation s≤t, expected total killed count ≤C U2^-a/L² ≤C'ηN. Here for terminal sites y with 1≤y−a≤L/10 the lower-halfline reflected kernel from initial x has sup_s p_s(x,y)≤C(y−a)/L²: reflection difference of two binomial masses telescoped over y−a parity-step differences, each ≤C s^-1 exp(−c L²/s) because x−a≥L/4−O(1), y−a≤L/10, and max over s gives CL^-2. At s=0 separated sites contribute zero. Sum weighted probabilities 2^{x-y} over y and seeds: weighted near-lower sum contributes C U2^-a/L² ∑_{d≥1}d2^-d; far sites y−a>L/10 use p≤1 and sum geometric to give CU2^-a2^-L/10 negligible compared to same. Choose η fixed small enough that max all-generation mean≤N/8. For terminal time t, parity killed spectral lower bound p_t(x,z)≥c_b/L² at z=a+1 or a+2 of correct parity, since initial seed bulk first sine ≥c and terminal sine ≥c/L. Thus mean terminal total count≥cη N.

For each deterministic generation s total count Y_s of entire killed forest, variance ≤C(1+s2^{H-a}) E Y_s by same MRCA argument (expected final descendants all sites y>a from a child at x' bounded by 2^{x'-a}≤2^{H-a} via many-to-one and sum of probabilities ≤1). Thus Var Y_s/N² ≤C( N^-1+L² 2^{-0.1L+O(1)} ), exponentially small in L. Union over O(L²) generations with Chebyshev proves all counts ≤N except exp(−cL), permitting true rank embedding. At terminal t concentration also gives Y_t≥c'ηN outside exp(−cL). Amplify to N in fixed s0 steps using same factor (1+q/2) and exponentially small failure, all particles ≥a−s0. Therefore on B, conditional probability m_T<h0−C_9≤exp(−cL) uniformly. This construction is the adapted-lower-wall form of earlier 4348, but it uses the new polynomial bulk failure rate and amplifies the positive fraction to all N.

On B and successful comparison, h_T−m_T≤log₂R_T+C_9. Thus by Ville and stationarity for all u≥0,
 P(h−m>u)≤2^{C_9-u}+O(L^-1/2)+exp(−cL)
(trivial cap at one). Integrate for u from K to C_7 l and include K P(h−m>K). The exponential term gives vanishing tail as K→∞; exceptional terms cost O(l L^-1/2), vanishing as N→∞. The stronger moment bound from section 2 above cutoff C_7 l eliminates any higher tail contribution. Finitely many small N have bounded width. This proves UI of negative part (h−m)_+.

## 4. Evaluate the exact width constant

From 4349, c=floor h, ξ=2^{h-c}, U=h−c converges to uniform on [0,1], and conditional limiting phases have equiprobability. The actual cutoff law gives m−c converging jointly with U to floor(log₂(4π²/3)+U)+B0, where B0 takes 0,1 each w.p.1/2 conditionally on U. Let a0=log₂(4π²/3). The Haar integral E floor(a0+U)=a0 (write integer plus fractional decomposition); E U=E B0=1/2. Thus the limit of m−h has mean a0. Sections 1–3 guarantee UI, so E(m−h)→log₂(4π²/3) for BOTH twins.

The separate logQ theorem gives E log₂Q_N→1−(γ+ln(κD_i))/ln2. Exact identity F−m=L−log₂Q_N−(m−h) follows by substituting Wrel=2^{-F}Wabs and h=log₂ Wabs−L−2l. Taking expectations and simplifying κ/(4π²/3)=3/8 yields the displayed constant. D_A>D_B from 4329 and subsequent sharpened cert in 4363. Distinguish actual stationary particle extent from effective width defined through speed; the latter has extra 3 log log N scale and is not solved by this exact physical cloud-width mean.


Independent cold reconstruction verified predictable rank coupling, the uniform top amplification and terminal two-wall kernel, finite-state fallback tail, mass-adapted typical-start count concentration, both left-offset UI arguments, and Haar phase cancellation. The limiting integer-span difference is exactly log₂(D_A/D_B)>0; this does not imply any speed contrast.

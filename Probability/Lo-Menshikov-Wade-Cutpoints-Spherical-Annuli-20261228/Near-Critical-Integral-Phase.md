# Sharp near-critical cutpoint phase for bounded adapted walks and locally finite Markov chains: Lo–Menshikov–Wade Problem 1.6

Internally audited theorem, 28 December 2026. Two independent cold mathematical reviews, director reconstruction and direct source/priority gates passed; external priority remains provisional. Source Chak Hei Lo, Mikhail V. Menshikov, Andrew R. Wade, *Cutpoints of non-homogeneous random walks*, ALEA19 (2022), 493–510, DOI10.30757/ALEA.V19-19, direct published author PDF https://discovery.ucl.ac.uk/id/eprint/10183767/2/Lo_19-19.pdf, printed pp496–497, arXiv2003.01684v2 https://arxiv.org/pdf/2003.01684. Problem1.6 explicitly asks sharp phase analogous to nearest-neighbor theorem of Csáki–Földes–Révész, *On the number of cutpoints of the transient nearest neighbor random walk on the line*, J Theoret Probab23 (2010)624–638, Theorem5.1: for drift gap 2x μ1(x)−1=(log log x)^−γ and μ2=1, finite cutpoints if γ>1, infinitely many strong cutpoints if γ≤1. That one-dimensional nearest-neighbor threshold is prior, not new. The source's Theorems1.2 and1.3, Proposition1.4, §4 Lamperti barrier method and §5 unweighted conditional second moment, §6 clustering strategy already supply the base machinery. The contribution here is extension to their general classes: a variable-scale drift barrier, exact summability threshold beyond their prior bounds, and weighted conditional second-moment to recover critical divergence. Dependencies: our prior-derived Conj1.5 strict overshoot clustering proof [Subunit-moment companion](Subunit-Moments-Conjecture-1-5.md) (independent hypercube cold PASS) and source positive-block event as in spherical companion [Spherical-annuli proof](README.md) (independent cold PASS). Same program, no separate first nearest-neighbor claim.

Prior gate: exact source ID 2003.01684 and title returned zero earlier indexed live main 60ffefad9cbd8a7ab96dbc002f5973fdc2ad6ae3; indexed exact Problem1.6, author names and cutpoint loglog phase, WRS and Diderot returned primary source and nearest-neighbor predecessor, not this general theorem. Direct specialist archive and author-literature checks performed 28 December 2026. Related prior: Zixuan He, WRS-P006439-v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006439/v/1/, addresses nearest-neighbor ordinary versus strong finiteness, marked extremes and count/entropy estimates. This is credited; the broader bounded adapted/Markov phase and last-radius law are distinct in scope.

## 1. Statement and precise scope

Let X=(X_n,F_n) be any adapted process on R_+ satisfying source conditions (B), (N), (V): |Δ_n|≤B a.s.; limsup X_n=∞ a.s.; conditional second increment moment v_n=E[Δ_n²|F_n] uniformly ≥v0>0 for sufficiently large X_n. Write m_n=E[Δ_n|F_n]. Let L(x)=l(log x) for sufficiently large x, where l≥1 is C¹ nondecreasing on a halfline and l'(s)→0 as s→∞. Define
```
 J_L = ∫^∞ dx/[x log x L(x)].
```
For the infinite side suppose constants 0<a≤b<∞ exist such that for all sufficiently large X_n=x, uniformly n and a.s.,
```
 a/L(x) ≤ 2x m_n/v_n − 1 ≤ b/L(x).              (A)
```
If J_L=∞, almost surely for all h>0,k∈N there exist infinitely many disjoint (h,k) cut intervals in the literal source interior strong-cutpoint sense, hence infinitely many strong cutpoints. No Markov assumption for this side.

For the finite side suppose (M) of source Thm1.3 as well (irreducible time-homogeneous Markov chain on unbounded uniformly locally finite X⊂R_+, with (1.6) uniform bounded-step probability δ0 of first reaching next state above current without exceeding current earlier). Suppose for all sufficiently large X_n=x,
```
 m_n≥0,  2x m_n/v_n − 1 ≤ b/L(x).                (B)
```
If J_L<∞, almost surely there are only finitely many ordinary cutpoints. This direction requires no lower bound on gap and allows transient/recurrent chains alike. No initial moment restriction on either direction. This provides full phase under two-sided comparability (A) and (M), with exactly the generality split in source finite/infinite baseline theorems.

In particular for any γ>0, L=(log log x)^γ at large x (l(s)=(log s)^γ), J_L=∞ iff γ≤1. For an arbitrary chain satisfying (M),(B),(V) and
```
 2x μ1(x)/μ2(x)−1 ≍ (log log x)^−γ
```
with positive comparison constants, this is the exact phase boundary. It answers Problem1.6 in the stated general adapted/Markov settings beyond nearest-neighbor walks. More generally the integral criterion covers additional iterated-log corrections satisfying l'(s)→0. We do not assert a phase for arbitrary oscillatory gap with no comparison or no monotone scale, or finite result without (M). In source envelope notation, sufficient infinite-side inequalities can be imposed on µ1 lower, µ2 upper and µ1 upper, µ2 lower to imply (A); directly conditional form is cleaner and weaker.

## 2. Scale barriers

Fix ν>0 and define for all large x
```
 H(x)=∫_{x0}^x dt/[t L(t)],
 w_ν(x)=x^−1 exp(−ν H(x)),
 F_ν(x)=∫_x^∞ w_ν(t) dt.
```
These are finite and F_ν positive decreasing to zero. To see finite and sharp magnitude, use s=log x, A(s)=∫^{s}du/l(u). Since l'→0 and l nondecreasing, l(s)=o(s) (or bounded, included). For every η>0 eventually l(s)≤η s, so A(s)≥η^−1 log s−C_η; exp(−νA) decays faster than any polynomial in s. Also l(s)e^−νA(s)→0. Differentiating in s gives (l e^−νA)'=(l'−ν)e^−νA. Integrate to ∞ and use l'→0 to squeeze:
```
 F_ν(x) ~ L(x) exp(−νH(x))/ν.                   (3)
```
Moreover local shifts by bounded additive amount in x change w by ratio 1+O(1/x), since
```
 w'/w=−(1+ν/L(x))/x,
 |w''(x)|≤C_ν w(x)/x².
```
The derivative bound follows from differentiating w'/w, using xL'(x)=l'(log x) uniformly bounded and L≥1. Bounds also uniform on bounded jump neighborhoods at large x. Extend F_ν to a bounded positive smooth monotone function at small x; chosen stopping regimes never depend on extension.

Taylor uniformly for conditional bounded increments at large X_n=x gives
```
 E[F_ν(x+Δ_n)−F_ν(x)|F_n]
 = −w_ν(x) m_n +(w_ν(x)/(2x))(1+ν/L(x))v_n
   + O(w_ν(x)/x²)
 = (w_ν(x) v_n/(2x)) [ν/L(x)−(2x m_n/v_n−1)]
   + O(w_ν(x)/x²).
```
Because v_n≥v0 and L(x)=l(log x)=o(log x) or bounded, in particular L(x)=o(x). Thus choosing 0<ν<a under lower gap (A) gives nonpositive drift outside fixed radius. Choosing ν>b under the upper gap from (A) or (B) gives nonnegative drift outside fixed radius. Remainder controlled uniformly relative to leading w/(x L), no implicit exact drift equality needed.

For stopping times t (conditional bounds valid by decomposition on {t=n}), let τ_r be first j≥t with X_j≤r, η_y first j≥t with X_j≥y. Fix a0,a1>0. If start X_t∈[r+a0,r+a1], r sufficiently large, then
```
 c/[r L(r)] ≤ P(τ_r=∞|F_t) ≤ C/[r L(r)]        (4)
```
under (A), and upper under (B) alone. Moreover for starting there and y≥r+a1+1,
```
 P(η_y<τ_r|F_t) ≤ C/[r min(log(y/r), L(r))].     (5)
```
Here all constants uniform t,history,r,y.

Lower (4): ν<a, nonnegative supermartingale F_ν(X_{j∧τ_r}), optional stopping finite horizon and Fatou. On hit F_ν(X_{τ_r})≥F_ν(r); hence hit probability≤F_ν(X_t)/F_ν(r). Difference F_ν(r)−F_ν(r+a0)≈a0 w_ν(r), divide by (3), yields c/(r L(r)). No conditioning on future transience.

Upper (4),(5): ν>b, stop at first exit of (r,y), finite by (N) if no lower hit. Bounded stopped F_ν submartingale gives, with p=P(η_y<τ_r|F_t),
```
 F_ν(X_t) ≤ E F_ν(X_exit) ≤ (1−p)F_ν(r−B)+p F_ν(y),
 p ≤ [F_ν(r−B)−F_ν(X_t)]/[F_ν(r−B)−F_ν(y)].
```
Numerator ≤C w_ν(r). For y→∞, event η_y<τ_r decreases to {τ_r=∞} (finite supremum before any finite hit, and (N) if never hits), so denominator tends to F_ν(r−B)≥c L(r) exp(−νH(r)). Gives upper (4). For finite y, integrate w on [r, r exp(min(log(y/r),L(r)))]. On this interval H(t)−H(r)≤log(t/r)/L(r)≤1 by monotone L, hence w≥c t^-1 exp(−νH(r)). Denominator ≥c exp(−νH(r)) min(log(y/r),L(r)), proving (5). This estimate handles short and enormous radial gaps in one bound.

For later pointwise separator bounds upper (4) also valid for X_t∈(r,r+a1] with no fixed positive lower margin, since only numerator upper is needed. If starting ≤r no escape event.

## 3. Infinite-side positive blocks and weighted second moment

Under (A), m_n≥0 for all sufficiently large X_n, and v_n≥v0 with |Δ|≤B imply uniform positive increment probability: E Δ_+≥(E|Δ|)/2≥v0/(2B); choose ε small and P(Δ>ε)≥δ>0 by E Δ_+≤ε+B P(Δ>ε). This is source Lemma4.1. Fix h,k, choose integer ℓ with ℓε>max(h,B(k+1)), and q>max(2ℓε,(2ℓ+2)B,1). Given deterministic time n, fixed large x above previous path maximum, define A_{n,x} exactly as in source §5 and the spherical companion: after η_{n,x}=first ≥x after n, next 2ℓ increments >ε and then never return to ≤x+ℓε. It forces the cut interval [x,x+ℓε] with k strictly interior positions at steps η+1,...,η+k, all visits monotonically strictly increasing, previous below and subsequent above. Grid x=q i gives pairwise disjoint intervals. Positive blocks have conditional probability≥δ^{2ℓ}, and final margin from x+ℓε bounded below/above by fixed positive constants. Apply (4).

Let J_n finite F_n-measurable threshold with qJ_n above all previous radii and deterministic large threshold. For grid i≥J_n, the marginal comparison uniformly in n is
```
 c e_i ≤ P(A_{n,qi}|F_n) ≤ C e_i, e_i=1/[i L(i)].
```
For i<j, q gap ensures first positive block ends before first ≥qj. Then apply (5) for intermediate crossing to qj without dropping below qi+ℓε, and upper (4) after second block. This gives
```
 P(A_{n,qi}∩A_{n,qj}|F_n)
 ≤ C e_j / [i min(log(j/i),L(i))].               (6)
```
Justification of changing fixed shifted/scale radii to i: l' bounded and l≥1 imply L(qi+c)/L(i) stays bounded above and below by constants (indeed tends to 1), and log[qj/(qi+ℓε)]≥c log(j/i) because q≥2ℓε and j−i≥1, so ratio≥1+c(j−i)/i. Uniform conditional bounds at stopping times; no independence.

The source's unweighted method has a divergent extra factor L near criticality. Use **weighted** events:
```
 Z_{J,N}=Σ_{i=J}^N [1/log i] 1_{A_{n,qi}},
 S_{J,N}=Σ_{i=J}^N 1/[i log i L(i)]
```
for J≥max(J_n,3). Conditional mean≥c S_{J,N}, diverging as N→∞ for every finite J when J_L=∞ by monotone integral test. We show conditional second moment≤C (S_{J,N}²+S_{J,N}+1), constants uniform J,n and history.

Diagonal: weight² times marginal ≤C e_i/log i, summing ≤C S. Near pairs i<j≤2i: log(j/i) between constant multiples (j−i)/i, ≤log2 and L(i)≥1; (6) ≤C e_j/(j−i). At fixed j indices i≥j/2 have weight product≤C/(log j)^2, harmonic difference sum≤C log j. Contribution ≤C Σ_j e_j/log j=C S.

Far pairs j>2i: if log(j/i)≥L(i), (6) ≤C e_j e_i, so weighted total≤C S². The remaining strip 2i<j<i exp(L(i)) has (6)≤C e_j/[i log(j/i)]. For fixed i,
```
 Σ_{2i<j<i exp(L(i))}
   1/[j L(j) log j log(j/i)]
 ≤ 1/[L(i)log i] Σ_{2i<j<i exp(L(i))} 1/[j log(j/i)]
 ≤ C(1+log L(i))/(L(i)log i).
```
First by monotone L, then ordinary integral comparison with the decreasing function 1/[x log(x/i)] for x≥2i; integral is log log(x/i) from log2 to L(i). Multiplying by the remaining 1/(i log i) yields total bounded uniformly by
```
 C Σ_{i≥3} (1+log L(i))/[i L(i)(log i)^2] <∞,
```
since (1+log v)/v bounded for v≥1. This proves second moment bound with no discarded dangerous near or moderately separated pairs.

Conditional Cauchy–Schwarz yields P(Z_{J,N}>0|F_n)≥c² S²/[C(S²+S+1)]. Let N→∞ for every finite J (including F_n-dependent thresholds by pointwise convergence), then J→∞ over J_n+m. This gives uniformly positive conditional probability of infinitely many A_{n,qi}, independent of n,past. The corresponding full-path event is the countable event of infinitely many valid first-from-zero grid cut intervals: each sufficiently large q i above all prior maxima has the same first upcrossing as from zero. Lévy upward convergence gives probability one. Countable intersection over integer h,k extends to all h>0,k by monotonicity, with at least k interior strong cutpoints in each interval. This proves infinite side, including γ=1.

## 4. Finite-side dyadic clustering, with strict overshoot

By upper (4), for any deterministic r large a separating point r must have no return to ≤r after first strict >r, with overshoot≤B if r≥X0. Thus P(r separating|F0)≤C/(r L(r)) on {r≥X0}. For J_x=[x,2x], I_x=[x/2,2x] with x>2X0 large, define E_x={some separating state-point r∈X∩J_x}, M_x=Lebesgue measure of separating points in I_x. Integrating pointwise upper yields
```
 E[M_x|F0]≤ C/L(x).
```
We use L(x/2) comparable L(x) by l' bounded, l≥1. The source §6 clustering argument, with our strict overshoot proof in Conj1.5 companion §2, establishes
```
 E[M_x|F0] ≥ c log x P(E_x|F0).
```
That lower clustering only assumes (M),(B),(V), nonnegative large drift, limsup infinite, not any log-scale bound. To make dependencies transparent, here are its steps: choose R rightmost separating **state-point** in J_x; for fixed r use first strict crossing >r at state z with predecessor w∈[r−B,r]. Given overshoot z, probability h_r(z) of R=r depends on future only (past all≤r), including no return ≤r and no greater separator-state in J_x. By (M) expected visits to predecessor band prior to first crossing uniformly bounded: each visit can launch fixed-step attempt through successive states to >r with uniform positive chance, hence geometric bound on visit blocks. Therefore P(R=r|F0)≤C Σ_{w,z>r} p(w,z) h_r(z). For regularly spaced integers y∈[x/2+1,r−C_*], after first ≥y force fixed positive block ending >y+1+δ, then reach exact first ≥w at w before returning ≤y+1 with chance≥c/(r−y), by nonnegative-drift submartingale stopped at ≤y+1 or ≥w−B plus (M) finite local steps to w. Then jump z and use h_r(z); pair events disjoint by actual crossing predecessor/overshoot. All (y,y+1) then separating. Harmonic sum over O(x) spaced y gives E[M_x 1_{R=r}|F0]≥c log x Σ p(w,z)h_r(z)≥c'log x P(R=r|F0). Sum over r. Full details and constraints in exact companion12335B; this local proof is independent of current L. It avoids the source first-hit versus final departure ambiguity for ordinary cutpoints, and proving the larger state-separator upper suffices.

Consequently P(E_x|F0)≤C/[log x L(x)]. Along x=2^j this is summable exactly when J_L<∞, since l monotone and integral test for ∫ ds/[s l(s)], with s=log x. For each finite random X0, all large j meet x>2X0; conditional Borel–Cantelli gives only finitely many occupied dyadic shells. Each finite bounded region contains finitely many state points. Hence only finitely many separating state-points and in particular ordinary cutpoints almost surely. No moment assumption X0.

## 5. Source phase and limits

For L(x)=(log log x)^γ, J_L=∫_{s0}∞ ds/[s (log s)^γ], divergent exactly γ≤1. This is the same sharp threshold as nearest-neighbor prior, but now all source bounded adapted walks satisfying actual uniform comparison (A) for the infinite side and all source (M) bounded Markov chains satisfying upper (B) for the finite side. Under (A) the walk is genuinely transient by lower barrier (a finite return radius hit probability tends zero from starts tending∞, limsup given); this is consistent with (N). No claim of more refined universal tail law or finite-side subunit moments for these new weaker drifts. Original source Conj1.5 proved from stronger (1.7) separately. No first claim for known one-dimensional scale-function or source cut-event strategy. Novel mathematical contribution is the weighted event count defeating the diverging near-critical factor and thereby exact integral dichotomy at arbitrary bounded jumps and conditional variance histories, with Markov crossing assumption only on the finite side. Direct current specialist prior check and two independent mathematical audits passed; no first-priority or external peer-review claim.
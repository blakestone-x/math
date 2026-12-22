# Strict nonuniversality of the third-order hard-selection offset at identical marked-spine law
Dec22 17:28 UTC. New complete candidate, independent referee requested. This directly resolves the structural barrier left in repository audit 4311: not just finite-N speed or different nonlinear killed recursion, but distinct actual asymptotic constants, indeed uncountably many. Uses internally audited exact bounded-law third-order formula (4461/4465 or broader 4485) as an explicit dependency. The derivative-reward comparison itself is independent of selected-speed theory. 

## Statement
Let h0=d=ln 2. Child displacements ±d; call bright (+d, raw weight2), dark (−d, raw weight1/2). For each parameter λ∈[0,1], offspring family consists with probability 6/7 of one dark child (total raw B=1/2). With probability 1/7 choose rich family of B=4 by mixing:
- λ times law A: (bright,dark)=(2,0) with prob3/4, (1,4) with prob1/4;
- (1−λ) times law B: (2,0) with prob7/8, (0,8) with prob1/8.
Use distinct notation B for raw total family mass only when not referring to endpoint law B. Families iid, bounded nonempty, arbitrary sibling dependence.

For every λ, tilted expected child law p assigns probability1/2 to each ±d, variance σ²=d², μ3=0, mean0. Rich conditional expected bright/dark counts (7/4,1), so weighted marked intensity Q(Y,log B) identical for all λ (including raw mass distribution and every integrated tail). Maximal difference span h=2d, origin span d. Ladder height J=d deterministic, discrete equilibrium overshoot O=0, thus c=EO=0,C=Ee^-O=1. This is precisely prior 4311 model at endpoints; the new result is asymptotic strictness, not rediscovery of its finite-height identity.

Let D_λ=lim Σ(-X_u)e^{X_u} in physical boundary normalization. Define γ̄_λ as average over physical spatial period d of bounded periodic limiting logarithmic reward
E log(1+s D_λ)/s−ln(1/s)
(as in exact bounded-law formula 4465/4485). Then **γ̄_λ is strictly increasing in λ**. For any λ>μ, actual N-rightmost speed difference satisfies
 lim_{N→∞} (ln N)^3 (v_N(λ)−v_N(μ)) = π² d² (γ̄_λ−γ̄_μ)>0.
So the tilted spine EXPLICITLY including joint marked raw family mass is insufficient to determine exact third-order correction, even for bounded two-level laws. There are uncountably many offsets with identical p,Q(Y,log B), all its tail functions, ladder moments, arithmetic spans, variance and skewness. This resolves 4311 asymptotic distinction question assuming the independently internally audited exact speed theorem. It does **not** show failure of offset convergence for a single law, does not assert selected-process stochastic dominance for each finite N, and no external novelty/peer review claim.

## Proof 1: Laplace ordering of physically normalized derivative limits
For any function f with values [0,1], nonlinear family survival operator T_λ f=1−E_λ∏(1−f(child argument)). Write u for bright failure, z for dark failure. Direct substitution gives
(T_λ−T_μ)f=(λ−μ)(u−z⁴)^2/56≥0.
(The rich failure expectation endpoint difference = (7/8−3/4)u² + (1/8)z⁸−(1/4)u z⁴ = (u−z⁴)^2/8; multiply rich 1/7.)
Each T order-preserving in f. Let W_n^λ=Σ e^{X_u} actual unrestricted generation-n critical additive martingale, initially one root. Starting f(t)=1−e^-t, iterating survival on multiplicative argument t e^δ yields T_λ^n f(t)=1−E_λ exp(−t W_n^λ), all t≥0. Hence λ>μ ⇒ Laplace transform of W_n^λ≤that of W_n^μ for every n,t. Aïdékon–Shi arXiv:1102.0217 Theorem 1.1, verified primary, states √n W_n→sqrt(2/(πσ²)) D∞ in probability under boundary/finite tilted variance/log integrability assumptions; no nonarith assumption. Both laws bounded, never extinct, same p, σ²=d², so asymptotic normalization constant identical. Evaluate inequalities at t√n /sqrt(2/(πσ²)) and take bounded-exponential expectations. Put φ_λ(t)=E exp(−tD_λ), then φ_λ(t)≤φ_μ(t) for all positive t. D_λ>0 a.s. finite, smoothing identity D_λ law=Σ e^δ D_λ,i from derivative branching and W_n→0; independent copies conditional family. D_λ nonconstant: constant D_λ=c>0 would imply c=cB a.s. but B takes values1/2,4. 

Let w(t)=φ_μ(t)−φ_λ(t)≥0. Write F_ν(φ)(t)=E_ν∏φ(te^δ), the failure smoothing operator. Using φ_ν=F_νφ_ν,
w(t)=[F_μ(φ_μ)−F_μ(φ_λ)](t)+[F_μ(φ_λ)−F_λ(φ_λ)](t).
First term nonnegative. Second is exactly (λ−μ)[φ_λ(2t)−φ_λ(t/2)^4]^2/56.
Strict Jensen for nonconstant U=exp(−tD_λ/2) gives E U^4>(EU)^4. Thus w(t)>0 for EVERY t>0, not just some t. Continuity follows bounded dominated convergence.

## Proof 2: strict persistence down to first-order Laplace scale
Pointwise Laplace order alone would NOT guarantee distinct logarithmic reward constants, since w(t)=o(t) would be compatible. We prove uniform lower w(t)≥c t for sufficiently small t.

Define g(x)=e^x w(e^-x), continuous strictly positive on all finite real x. Because log reward bounded periodic finitepart from exact theorem, E log(1+tD_λ)≤C t(1+ln(1/t)) for t small. Since 1−e^-u≤ln(1+u) for u≥0, 1−φ_λ(t)≤C t(1+ln(1/t)). Thus for x sufficiently large, all δ∈{±d} and all siblings, φ_λ(e^{-(x−δ)})≥1−C(1+x)e^-x. Bounded family count≤8 implies product over all other siblings ≥1−ε(x), ε(x)=C'(1+x)e^-x, choose x above fixed b0 so 0≤ε<1.

Telescoping product difference in first term of w:
∏φ_μ(te^{δ_i})−∏φ_λ(te^{δ_i})
=Σ_i w(te^{δ_i}) ∏_{j<i}φ_μ(te^{δ_j})∏_{j>i}φ_λ(te^{δ_j})
≥(1−ε(x))Σ_i w(e^{-(x−δ_i)}), for t=e^-x.
Average under law μ, multiply e^x; weights e^δ turn into p. Drop positive second term. Hence
 g(x) ≥ (1−ε(x)) E_p[g(x−δ)]   (x>b0).
This is an exact superharmonic survival inequality for the centered nearest-neighbor tilted walk with small multiplicative killing.

Fix b>b0 large. Start S0=x>b, increments −δ=±d symmetrically, τ=inf{n≥0:S_n≤b}, finite almost surely. For a given x the accessible absorbing site b_x lies in (b−d,b], and killed positive distances are j d, j≥1. Elementary gambler's ruin Green for simple symmetric walk absorbed at 0: expected visits to j from k≥1 equal 2 min(j,k), proof probability hit j before0 from k≤j=k/j, otherwise1, expected number of visits starting at j before 0 is 2j (at each visit terminal no-return probability 1/(2j), via next step j−1 then absorption before j, probability 1/j; departing upward eventually returns). Thus uniform x>b
 E_x Σ_{n<τ} ε(S_n)≤Σ_{j≥1}2j C'(1+b_x+jd)e^{-(b_x+jd)}≤C''(1+b)e^-b.
Choose b fixed so ≤1/2. Iterate g inequality stopped at τ∧n (nonnegative, arbitrary finite iterates); drop paths τ>n, let n↑∞ by monotone convergence on stopped-event contributions. Gives
 g(x)≥ E_x[g(S_τ)∏_{k<τ}(1−ε(S_k))].
Since terminal S_τ∈(b−d,b], m_b=min_{[b−d,b]}g>0 by continuity and strict positivity. Product≥1−Σ ε, expectation≥1/2. Therefore g(x)≥m_b/2=:c_*>0 for all x>b, uniformly phase x mod d. Equivalently w(t)≥c_* t for 0<t<e^-b. This is exactly strict first-order separation, independent of all lattice phases.

## Proof 3: strict logarithmic reward and actual third-order speed
Frullani identity for each nonnegative z:
 ln(1+sz)=∫_0^∞ e^-u (1−e^-usz) du/u.
Tonelli and nonnegative Laplace difference w imply
 (E_λ ln(1+sD_λ)−E_μ ln(1+sD_μ))/s
 =∫_0^∞ e^-u w(su)/(s u)du
 ≥ c_*∫_0^{e^-b/s}e^-u du → c_*>0 as lower bound.
The subtracted ln(1/s) cancels. At every arithmetic phase the limiting logarithmic reward difference is at least c_* (or directly integrate phase limit via bounded profile). Hence period-average γ̄_λ−γ̄_μ≥c_*>0. This uses correct LOG reward (not Laplace finitepart) in speed formula.

Invoke repository exact bounded-law theorem 4465, eq unified (or 4485 broad): in physical normalized coordinates
v_N=−K/L²+6K ln L/L³+2K[γ̄−ln(4κ0/C)+c−μ3/(3σ²)+A(h)+B(d)]/L³+o(L^-3).
All terms except γ̄ identical for λ,μ. K=π²d²/2. Subtract fixed-law asymptotics, gives asserted strictly positive limit. No uniform-in-λ remainder claimed.

## Novelty/status and next step
Primary prior-art search Dec22 targeted derivative martingale Laplace ordering, offspring convex order/smoothing, branching-selection third-order sibling dependence. Found classical AS derivative normalization Theorem1.1 arXiv:1102.0217, BIM derivative tail arXiv:2002.05215 and boundary smoothing fixed-point literature, not a matching strict first-order reward comparison or same joint marked-law third-order speed distinction. Repository 4311 explicitly says finite-height/small-N differences do not establish distinct third-order constants; this closes that gap. The proof's strict first-order propagation uses only bounded sibling operator order and killed Green on common tilted walk (extend to other bounded p given standard uniform killed Green and a positive lower interval for g); no simulation needed. Independent referee requested. If exact selected-speed theorem not externally accepted, state unconditional derivative reward strictness as standalone result and selected speed distinction conditional upon audited in-house formula.

## Stronger uniform separation in parameter (17:29, fresh audit requested)
The argument actually yields γ̄_λ−γ̄_μ≥c_unif(λ−μ) for all 0≤μ<λ≤1, with one positive constant (no numerical value required). Details remove dependence of killing bound and compact gap on parameters.
By already proved Laplace order, φ_1≤φ_λ≤φ_0 uniformly t>0. Therefore family D_λ tight at infinity: P(D_λ>K)≤(1−φ_λ(1/K))/(1−e^-1)≤(1−φ_1(1/K))/(1−e^-1)→0. Uniformly away from zero: P(D_λ≤ε)≤e^{tε}φ_λ(t)≤e^{tε}φ_0(t); choose t→∞ then ε↓0, since D_0>0 a.s. Thus any sequence λ_n→λ_* has subseq weak derivative-limit law D^* finite and strictly positive. The raw family law is continuous in λ in a finite set, and vector weights bounded/finite, so taking Laplace transform of the smoothing equation along weak convergence shows D^* satisfies the same smoothing equation for λ_*. It cannot be deterministic positive constant because total raw B has fixed nonconstant distribution. This does NOT require identifying D^* with canonically normalized D_{λ_*} (scale ambiguity harmless).
For any compact positive t interval [t_−,t_+], Jensen gap inf_{λ∈[0,1],t in interval} [φ_λ(2t)−φ_λ(t/2)^4] is strictly positive. Otherwise choose λ_n,t_n with gap→0, extract λ_*,t_*, and weak D^* as above; bounded expectations at t_n→t_* converge (uniform Lipschitz bound sup_{z≥0} z exp(−t_− z/2)<∞), giving zero Jensen gap for nonconstant positive D^*, contradiction. Laplace upper 1−φ_λ(t)≤1−φ_1(t)≤C t(1+ln1/t) uniformly λ; use endpoint reward bound. Thus killing ε(x) and cutoff b fixed independent λ,μ; choose it so uniform simple-walk Green sum≤1/2. For x in [b−d,b], product smoothing square gives g_{λ,μ}(x)=e^x(φ_μ(e^-x)−φ_λ(e^-x))≥(λ−μ)e^{b−d} g_Jensen²/56, where g_Jensen>0 is compact uniform inf on [e^-b,e^{-(b−d)}]. Propagate via stopped Green to all x>b, Frullani reward comparison as above. Universal c_unif>0 exists. Consequently actual asymptotic speed coefficient gap ≥π²d² c_unif(λ−μ) (still no uniform remainder in λ at finite N). This strengthens mere strict monotonicity, without continuity claims on canonical derivative normalization.
## Canonical continuity and an entire interval of third-order offsets (17:31)
The preceding strictness can be made wholly independent of in-house speed/periodic-reward inputs, except for final speed deduction. We prove continuous canonical derivative law, uniform phase-reward expansion, and continuity of γ̄_λ. This upgrade uses primary BIM Theorem 2.1 on all (including arithmetic) boundary laws under its logarithmic integrability conditions (bounded families satisfy).

### A. First-order normalized Laplace from primary truncated mean
BIM arXiv:2002.05215 Theorem 2.1 gives M_λ(r)=E[D_λ;D_λ≤r]∼ln r for each λ (Condition S, no nonarith required). Set U_λ(x)=e^x(1−φ_λ(e^-x)). Then U_λ(x)∼x as x→∞ by elementary Abelian argument. For t↓0 lower U_λ(ln1/t)≥[(1−e^-ε)/ε]M_λ(ε/t) for fixed ε>0. Upper≤M_λ(1/t)+P(D_λ>1/t)/t. For r→∞, r P(D_λ>r)≤Σ_{k≥0}2^-k [M_λ(2^{k+1}r)−M_λ(2^kr)]; divide by ln r, each fixed k term→0 and terms dominated by C 2^-k(1+k) from M upper (strict/non-strict endpoint convention adjusted without affecting inequality). Hence tail term o(ln r). Let ε↓0. In particular endpoint λ=1 gives 1−φ_1(t)≤Ct(1+ln1/t), and already proved Laplace order gives same uniform upper for all λ. This replaces the earlier proof's use of known periodic reward bounds in the killing ε(x): strict derivative reward comparison now needs only primary unrestricted BRW results and recurrence below, not exact speed machinery.

### B. Weak continuity of canonical D_λ by uniform killed martingale approximation
Fix a=md ≥0 integer lattice wall, kill every live lineage at first height>a. H_a(x)=a+d−x on retained x≤a, zero outside for weighted walk. Since p symmetric nearest neighbor, E_p H_a(x+δ)1_{x+δ≤a}=H_a(x) (at x=a outgoing upper term would be zero anyway). Thus nonnegative killed weighted derivative martingale
 M_n^{a,λ}=Σ_{|u|=n} e^{X_u} H_a(X_u) 1_{all ancestor heights≤a}
has mean a+d. Conditional variance of one increment ≤C Σ_retained e^{2x} H_a(x)^2 uniformly λ by bounded count/jumps and independent families. Weighted many-to-one bounds expectation by E_p[e^{S_n}H_a(S_n)^2; max S≤a]. In lattice distance to absorbing site a+d, k=(a+d)/d fixed old gap, j=(a+d−x)/d≥1. Killed simple walk transition density p_n(j−k)−p_n(j+k)≤C k j/(n+1)^1.5. Elementary verification: reflect at0; for nonnegative z with compatible parity, p_n(z)−p_n(z+2)=p_n(z)(2z+2)/(n+z+2)≤C(z+1)/(n+1)^1.5 by max binomial bound; telescope min(j,k) steps between |j−k| and j+k; incompatible parity zero. Hence expectation ≤C_a (n+1)^-1.5 Σ_{j≥1}e^-dj j³ ≤C'_a (n+1)^-1.5, uniformly λ. Orthogonal martingale increments give uniform L² Cauchy tail E|M_∞^{a,λ}−M_n^{a,λ}|²≤C_a(n+1)^-1/2. Finite-generation distribution continuous in λ (finite bounded reproduction outcomes), therefore killed limit law weak-continuous λ by uniform approximation. Full critical W_n nonnegative martingale, Ville P(any particle ever X>a)≤e^-a uniformly λ (if crossing, W_n≥e^a). On complement no killing all n, M_n^{a,λ}=D_n+(a+d)W_n→D_λ since W_n→0. Hence for bounded test f mismatch expectation ≤2||f||∞e^-a; uniform killed approximation as a↑∞ proves canonical D_λ law weak-continuous. No ambiguity of multiplicative normalization, and no uniform convergence assumption on full signed derivative martingale.

### C. Exact phase recurrence gives uniform finitepart and reward continuity
Let f_λ(t)=1−φ_λ(t), t=e^-x, define nonnegative smoothing deficit
 R_λ(x)=e^x E_λ[ Σ_i f_λ(te^δ_i) − {1−∏_i(1−f_λ(te^δ_i))} ].
By union bound and Bonferroni, it lies between0 and e^x E Σ_{i<j} f_i f_j. For x≥0, bounded family/jumps and endpoint uniform f bound give R_λ(x)≤C(1+x)^2 e^-x; for x≤0 use crude bounded count gives Ce^x. Both uniform λ. Weak-continuity D_λ and finite family law give joint continuity of R_λ(x) in (λ,x). Smoothing identity, common symmetric p, yields
 U_λ(x+d)−2U_λ(x)+U_λ(x−d)=2R_λ(x).
Fix phase s∈[0,d], U_j=U_λ(s+jd), R_j=R_λ(s+jd). As j→−∞, 0≤U_j≤e^{s+jd}→0, increments→0. Sum recurrence twice absolutely to obtain
 U_j−U_{j−1}=2Σ_{k<j}R_k,
 U_j=2Σ_{k<j}(j−k)R_k.
Slope asymptotic U_λ(x)∼x from A implies 2Σ_{k∈Z}R_k=d for every individual λ and phase. Consequently exact periodic finitepart
 r_λ(s)=−s−2Σ_{k∈Z}k R_λ(s+kd),
with U_λ(s+jd)−(s+jd)→r_λ(s). Error bounded by 2Σ_{k≥j}(k−j)R_k, which tends zero uniformly (λ,s) by uniform exponential-polynomial bound. Series absolute/uniform; joint continuity λ,s and periodic match at s=d from reindex and total mass d. Thus r_λ is a continuous periodic profile, continuous in λ uniformly phase. This proves finitepart directly for this family without prior speed theorem.

Frullani:
 e^x E ln(1+e^-x D_λ)=∫_0^∞e^-u U_λ(x−ln u)du.
Insert expansion, gives uniform phase-reward profile
 γ_λ(s)=∫_0^∞ e^-u [−ln u+r_λ((s−ln u) mod d)]du.
Uniform dominated argument: for x−ln u≥0, U−(x−ln u) uniformly bounded by recurrence; for x−ln u<0, U≤1, remainder ≤C+|ln u−x| and u>e^x exponential tail. On fixed compact u range error uniform→0; tiny u range same bounded error relative expansion. Thus exists bounded continuous periodic log reward with mean
 γ̄_λ=EulerGamma+(1/d)∫_0^d r_λ(s)ds,
continuous λ. The prior uniform first-order strict Laplace gap implies uniform linear separation as proved. Therefore λ↦γ̄_λ is continuous and strictly increasing; its image is a whole nondegenerate compact interval, and via exact formula the actual third-order constants fill a nondegenerate interval for identical p and marked family raw law. This is stronger than uncountability. No finite-N uniform remainder claimed.

Primary BIM Theorem 2.1 arXiv:2002.05215 verified explicitly covers Condition S, arithmetic allowed. Aïdékon–Shi primary Theorem1.1 no arithmetic restriction. The new derivative reward theorem (existence, uniform phase continuity, strict linear separation) no longer depends on any in-house exact speed theorem. Only the conclusion about selected-speed constants uses 4465/4485.

## General allocation convex-order theorem (17:32)
Let β=e^d>1, bounded nonempty offspring families with displacements ±d. Let random counts C_+ (bright), C_- (dark), raw total B=β C_++β^-1 C_-. Consider laws P_A,P_B with identical B distribution and identical conditional mean E[C_+|B]; assume common critical tilted p centered and normalized (then p=uniform ±d). Suppose conditional allocations under A are smaller in convex order than under B for every raw B atom, with a strict distributional difference on some B atom of positive probability. Convex order means expectations of every real convex function of C_+ are ordered A≤B. Then identical Q(Y,log B) follows because C_-=βB−β² C_+, and weighted marked expected bright/dark counts at each B atom only depend on these means. Both p and raw marked tail identical, arithmetic h=2d,d. If β² irrational the same-B allocation may be unique, making nontrivial hypothesis impossible; theorem simply applies whenever feasible.
For positive failure probabilities u,z, conditional family failure product at raw mass B is u^{C_+} z^{C_-}=z^{βB}(u/z^{β²})^{C_+}. Exponential in bright count is convex (strict when ratio≠1), giving F_A(φ)≤F_B(φ), T_A≥T_B on all [0,1] inputs by continuity at zero. If ratio≠1, conditional strict convex-order difference at some B implies strict expectation difference: for distinct finite laws in convex order, some call function (X−r)_+ has strictly different expectation, continuity of call difference gives interval, and integrate strictly positive exponential second derivative; equivalently strict Jensen under martingale coupling. Under derivative profile of A, ratio u/z^{β²}=φ_A(βt)/φ_A(t/β)^{β²}>1 for every t>0 by Jensen on nonconstant e^{-tD_A/β}. D_A cannot be constant because raw B≡1 would exclude any bright (weight β>1), contradict p positive both signs. Therefore strict smoothing gap at every positive t. The previous Laplace order, normalized g inequality, elementary killed simple symmetric walk Green and Frullani prove γ̄_A>γ̄_B. All bounded two-level law rewards exist by phase recurrence/BIM independently of speed input. Exact 4465/4485 formula gives strict lim (ln N)^3(v_N(A)−v_N(B))=π²d²(γ̄_A−γ̄_B)>0, other terms common.
Along mixture P_λ=λ A+(1−λ)B, same marked Q preserved, operator ordering linear λ; uniform weak continuity and Jensen gap over compact parameter as before, except now smoothing strict gap is continuous finite sum over raw B atoms and positive for every possible positive nonconstant derivative weak limit. Compactness (unconditional endpoint Laplace tight/away zero + smoothing identity) forces uniform positive base gap over compact t. Thus strict linear separation and continuity γ̄ along entire mixture, and the actual third-order coefficient covers a nondegenerate compact interval. Our explicit 4311 pair is a special case since rich allocation counts A in {1,2} versus B in {0,2}, same mean 7/4, latter larger convex order by endpoint convexity. This supplies a general structural reply: at fixed total family mass law and conditional weighted intensity, greater within-family allocation variability strictly slows the front at constant third-order scale, not merely at finite N. Scope bounded two-level ±d laws satisfying exact conditional order; no claim arbitrary displacements or arbitrary correlation changes.


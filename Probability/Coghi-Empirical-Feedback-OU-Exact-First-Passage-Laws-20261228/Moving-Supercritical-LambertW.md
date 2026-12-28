# Moving supercritical feedback OU: sharp Lambert-W escape transition, defective joint law

Two independent internal mathematical audits passed. Same program as fixed supercritical and moving subcritical, no additional named conjecture count. Source Coghi–Duvezin–Wettlaufer, J Stat Phys 192:128 (2025), DOI10.1007/s10955-025-03509-7, latest arXiv https://arxiv.org/html/2505.04489v3 Eq1 lines62–77 and §II.3 line157 explicitly asks to study fluctuations in excluded β>1 escape regime. This manuscript determines the narrow moving-supercritical transition; no claim source proved anything within this regime, no general nonlinear feedback or actual explosion claim.

Antecedents: fixed supercritical exact Kummer representation Fixed-Supercritical.md (same author, independently review pending); moving subcritical Moving-Subcritical.md; critical offset variance v=π²/8−1/2 and stationary OU killed spectral law independently audited in energy-lane antecedents. He WRS-P001361-v1 Dec1 exact fixed positive subcritical mean and late-time coupling already prior, not new here. The proof below recalls exact representation and develops additional uniform approximation, rigorous entire-infinite-time rare event bounds.

## 1. Theorem
Use unit-noise model dX=(-X+β M)dt+dB, X0=M0=0, M_t=t^-1∫_0^t X_s ds, same Brownian B as parameters vary. Threshold ℓ=b/√ε→∞. Let a=a_ℓ=β_ℓ−1>0 and assume
 aℓ²−logℓ+loglogℓ → w∈R.                         (W)
Thus β→1 from above. Put L=ℓ²/logℓ. Let A0 centered Gaussian variance v=π²/8−1/2 from the critical β=1 frozen offset using same B. Define deterministic extended function
 J_w(z)=−W_0(2 e^w z)   if z>−e^(−w−1)/2,
         +∞             if z<−e^(−w−1)/2.
Here W_0 is principal real Lambert function, inverse x→xe^x on x≥−1. Assign arbitrary value at equality (zero probability). Equivalently finite J_w(z) is the first real root of y+2 z e^(w+y)=0, negative for z>0, in (0,1) for negative z above threshold. For z=0 root0. Then one-sided τ_ℓ=inf{t:X_t>ℓ}, with log∞=∞, satisfies under common coupling
 [log τ_ℓ−ℓ²]/L → J_w(A0) in probability in extended real line.     (J)
Moreover 1_{τℓ<∞}→1_{A0>−e^(−w−1)/2} in probability, not merely tightness of defective log law. Therefore true eventual-hit probability tends to
 Φ(e^(−w−1)/(2√v)),
 strictly between 1/2 and 1. Its unconditioned limiting extended log law has CDF on finite y
 F(y)=Φ(y e^(−y−w)/(2√v)) for y≤1,
 F(y)=Φ(e^(−w−1)/(2√v)) for y>1.
The missing mass is at +∞. Conditional on eventual hit, divide this CDF by plateau mass. For two-sided σ_ℓ=inf{t:|X_t|>ℓ},
 [log σ_ℓ−ℓ²]/L → −W_0(2e^w |A0|) in probability,
 and exit sign converges to sign A0. All these are actual first passages, not optimum finite-time actions or stationary survival substituted at t=0. No moment or sharp subleading fluctuation claim, nor all moving-supercritical sequences outside (W) yet.

## 2. Uniform Gaussian decomposition from exact Kummer kernel
For each a≥0 fixed define
 G_a=Γ(a+2),
 φ_a(t)=e^-t Σ_(k≥0) [(a+2)_k/(2)_k]t^k/k!,
 U_a(t)=G_a^-1∫_0∞ e^-ts [s/(1+s)]^(a+1)ds,
 ψ_a(t)=e^-t U_a(t).
Antecedent derives homogeneous ODE tM''+(t+2)M'−aM=0, Wronskian −e^-t/(G_a t²), and forced zero-start exact representation
 M_t=G_a[φ_a(t) I_1(t)−ψ_a(t) I_2(t)],
 X_t=G_a[(φ_a+tφ_a')I_1(t)−(ψ_a+tψ_a')I_2(t)],       (F)
 I_1(t)=∫_0^t u U_a(u)dB_u, I_2(t)=∫_0^t u e^u φ_a(u)dB_u.
Direct verification by Itô: martingale terms cancel in M', Wronskian makes coefficient 1/t in dM', so X=M+tM', dX=(−X+(1+a)M)dt+dB, all continuous at zero. Positivity of kernels or mild Volterra Picard ensures uniqueness. We require additional uniform a∈[0,1/4] estimates, proved here.

For t≥2 uniformly in that interval,
 G_a φ_a(t)=t^a(1+O(t^-1)),
 G_a tφ'_a(t)=a t^a(1+O(t^-1)),
 U_a(t)=t^-a−2(1+O(t^-1)),
 U'_a(t)=−(a+2)t^-a−3(1+O(t^-1)).                 (K)
To see first two, write Poisson K with mean t, r_a(k)=Γ(k+a+2)/(G_a Γ(k+2)). Uniform gamma quotient expansion on compact exponent interval r_a(k)=(k+1)^a/G_a (1+O((k+1)^-1)), and r_a(k)/(k+2)=(k+1)^(a−1)/G_a(1+O((k+1)^-1)); exact derivative φ_a'=a E[r_a(K)/(K+2)]. The Poisson averages of (K+1)^c for c∈[-1,1/4] equal t^c(1+O(1/t)) uniformly: split K∈[t/2,3t/2], Taylor of (K+1)^c around t with mean K+1−t=1 and second moment O(t); exponential tails controlled polynomial bounds (negative power bounded by1), uniform c. This yields both including a=0 (derivative exactly0), with errors uniform. Gamma quotient expansion classical Stirling uniform compact shifts, or log Gamma derivative integration. Last two use u=ts in U integral:
 U_a(t)=t^-a−2/G_a∫_0∞e^-u u^{a+1}(1+u/t)^(-a−1)du;
use 0≤1−(1+x)^(-a−1)≤C x, uniformly a, and same derivative integral. Bounds for t≤2 follow directly series and positive integral, coefficients uniformly controlled near t=0 when multiplied by t if singular.

Let g_a(u)=u U_a(u), A_a=I_1(∞)=∫g_a dB. Uniform g_a ≤C min(1,u^-1−a) by integral and (K); pointwise continuous in a, dominated convergence gives A_a→A0 in L² and variances bounded away from0 for a near0. At a=0 g_0(u)=∫_0∞e^-us/(1+s)^2ds, thus same critical offset, variance v from prior exact computation. Tail I1(t)−A_a norm ≤Ct^-a−1/2 uniformly. From (K),
 G_a(φ_a+tφ'_a)=(1+a)t^a(1+O(t^-1)).
The second branch in X in (F) is a stochastic convolution with deterministic kernel
 H_t(u)=−G_a(ψ_a(t)+tψ'_a(t)) u e^u φ_a(u).
For t≥4 and u∈[t/2,t], (K) gives
 H_t(u)=e^-(t−u)(u/t)^(a+1)(1+O(1/t+1/u)).
Hence difference from e^-(t−u) bounded C e^-(t−u)(1+t−u)/t on this range. On u≤t/2, use |ψ+tψ'|≤Ce^-t t^-a−1 and φ(u)≤C(1+u)^a, so both kernels exponentially small in L² over early half. Thus second branch differs from O_t=∫_0^t e^-(t−u)dB_u by O_L²(1/t) uniformly. First branch differs from β t^a A_a by O_L²(t^-1/2+t^{a−1})=O(t^-1/2). For M_t the same formula (F) with ψ,φ, second branch O_L²(1/t) via ∫_0^t u²e^{2u}φ²du≤C e^{2t}t^{2a+2}; first branch t^a A_a+O(t^-1/2+t^{a−1}). Therefore with Y_t=O_t+e^-t ξ stationary OU, ξ independent equilibrium normal,
 X_t=Y_t+β t^a A_a+E_t,  ||E_t||₂+||M_t−t^a A_a||₂≤C t^-1/2.
Unit interval supremum error also: dE/dt=−E+β(M_t−t^aA_a)−β a t^{a−1}A_a (Brownian cancels), yielding by Gaussian Lp and integral Minkowski
 ||sup_[n,n+1]|E_t|||_p≤C√p n^-1/2, p≥2, n≥2.
In particular Gaussian tail Ce^-c n h² uniformly. This does not assume independent offset and Y.

Set c_a(t)=Cov(X_t,A_a)/Var A_a, and R_a(t)=X_t−c_a(t)A_a, independent of A_a as continuous Gaussian. Cov(Y_t,A_a)=∫_0^t e^-(t−u)g_a(u)du≤C/t (split half), thus
 c_a(t)=β t^a+O(t^-1/2), and R_a−Y=E_t+(βt^a−c_a(t))A_a.
The same unit sup error bound holds. For h=ℓ^-2 and T0=ceil(ℓ^24),
 P(sup_{u≥T0}|R_a(u)−Y_u|>h)≤Σ_{n≥T0−1} Ce^-c n h²=o(1)  (indeed faster than any ℓ or e^-ℓ²).
R has uniform unit sup Gaussian bound for n≥2 by this Lp estimate and stationary Y; on [0,2] compact-time mild Picard bound uniform a and Gaussian A_a suffice. Moreover c_a bounded on [0,T0] uniformly in ℓ under (W), since (T0)^a=exp(O(a logℓ))→1 and compact bound. Consequently conditional on A_a=z for any fixed z, early passage on [0,T0] has probability o(1) via uniform R unit tail times polynomial T0, even though eventual rare-time horizon exponential. All future comparison uses R independent A_a, evaluating marginal OU law with deterministic thresholds under each conditioned z, never conditioning Y on A_a.

## 3. Reference OU and exponent window

Recall for stationary OU, hit time H_q at high q>0 has principal spectral λ1(q)~q e^-q²/√π, survival P(H_q>t)=Σc_i e^-λ_i t≤e^-λ1 t, c1≥1−λ1 via full-line gap1, hence P(H_q≤t)≤λ1(q)(1+t). Standard killed oscillator/mean formula and constants independently audited in subcritical/critical antecedents. These inequalities valid for observation in any deterministic interval by stationarity. All use below high q→∞, with upper/lower principal equivalence uniform Q≥q_min→∞ simply by definition of asymptotic.

Write α=logℓ, L=ℓ²/α, aℓ²=α−logα+w+o1. For bounded real y and deterministic u=ℓ²+yL,
 e^{a u} = (ℓ/α)e^{w+y}(1+o1),                  (E)
uniform bounded y. Consequently for any fixed real z,
 [u−(ℓ−z e^{au})²]/L → f_z(y)=y+2z e^{w+y},     (B)
uniform on compact y. This also holds with β factor, c_a(t) error, shift ±h, and replacement u by u±O(1) because a→0, since those perturb exponent by o(L) there. In particular thresholds in these bounded windows are ≥ℓ/2 eventually. We do not conclude actual hit from hazard heuristic: next proves both early and late bounds, including infinite future on negative phase.

## 4. Conditional upper bounds on early passage and the entire future
Fix offset z with z≠0 or threshold tie (the zero case need not be proved pointwise, probability0). Conditional X=R_a+c_a z. From above, marginal R/Y closeness failure o(1) globally after T0. On good comparison event, if X reaches ℓ on interval [e^j,e^{j+1}], integer j with e^j≥T0/e, then Y hits a conservative threshold:
 - z>0: q_j=ℓ−z_+ e^{a(j+1)}, where z_+>z fixed margin.
 - z<0: q_j=ℓ+z_- e^{aj}, where 0<z_-<|z| fixed margin.
For sufficiently large ℓ, margin absorbs β−1, additive c error and h uniformly on all such times; for positive sign this uses e^{au}≥1, negative analogous. The first truncated interval starts at T0. For positive sign we use these thresholds only up to bounded y cutoff, so q_j≥ℓ/2. Negative sign all j and q≥ℓ. By stationary OU upper hit bound, interval chance ≤C(1+e^{j+1})q_j e^-q_j²≤C q_j exp(j−q_j²). Sum unconditional marginal reference bounds, valid for conditional R law because R independent A_a. Add startup and comparison failures once, not per bin.

If z<0 and f_z has no finite root, i.e. |z|>e^(−w−1)/2, choose z_- still above this threshold and <|z|. Then y−2 z_- e^{w+y}<0 for every y, with maximum strictly negative (maximum at y=−log(2z_-e^w), value y−1<0). Let u_- =ℓ²−B L and u_+=ℓ²+B L for a large fixed B, j integer. For j≤u_- we have q_j≥ℓ, and ≤Cℓ since e^{aj}≤e^{au_-}=O(ℓ/α); sum ≤Cℓ e^-B L by geometric series. In central j∈[u_-,u_+], (B) with z replaced −z_- gives exponents ≤−cL uniformly; only O(L) bins and q_j≤Cℓ. For all j≥u_+, set F(u)=u−(ℓ+z_-e^{au})². It is strictly concave, derivative 1−2a z_-e^{au}(ℓ+z_-e^{au}). By (E) and aℓ²/α→1, at u_+ derivative→1−2z_- e^{w+B}; choose B so derivative <−2. Hence F(u)≤−c L−2(u−u_+) for u≥u_+ eventually, while q_j≤q(u_+) e^{a(j−u_+)}≤Cℓ e^{a(j−u_+)}. Infinite future sum ≤Cℓ e^-cL since a→0. Thus conditional probability of EVER hitting is o(1), not merely delay beyond finite scaled window.

Suppose instead finite first root y*=J_w(z): if z>0 unique negative root with strictly increasing f_z, if z<0 below threshold then two positive roots y*∈(0,1), y**>1, positive between and negative below first. For any y_-<y*, choose margin z_+ slightly >z for z>0, or z_- slightly <|z| for z<0, such that respective modified limiting exponent is still strictly negative for y≤y_- (first root continuous away tangency, and monotonic up to first root). On bounded central interval [−B,y_-], uniform (B) gives sum exp(−cL) times polynomial. For earlier j≤ℓ²−BL: negative sign bound as above; positive sign q_j≥ℓ−C (ℓ/α)e^-B and q_j≤ℓ, so
 j−q_j²≤j−ℓ²+C e^-B L,
 sum ≤Cℓ exp(−(B−C e^-B)L)→0 choosing B large. Thus conditional passage by exp(ℓ²+y_-L) has probability o(1). This covers all earlier times, not just one representative.

## 5. Actual late hit on positive-exponent interval and log-limit

For finite-root z, choose any y_+>y* sufficiently close that f_z(y_+)>0 (if negative z stay below second root). Let t=exp(ℓ²+y_+L) and consider [t/2,t]. Conditional X=R_a+c_a z, and on R/Y good comparison event, Y reaching threshold q*=max_{s∈[t/2,t]}(ℓ−z c_a(s))+h implies actual X reaches ℓ; use tiny additional h if needed for strict inequality (does not affect asymptotic). Since a→0 and t huge, c_a(s)=β t^a(1+O(a))+O(t^-1/2), uniformly s in that interval. Equations (E),(B) give logt−q*²≥cL, q*≥ℓ/2. Principal lower λ1(q*)≥c q*e^-q*²; chance no Y hit over length t/2 is ≤exp(−λ1(q*) t/2)→0. Comparison failure o1. Therefore conditional probability hit by t→1. Taking y_- and y_+ arbitrarily close to first root proves conditional normalized log τ→y* in probability, AND conditional probability finite hit→1. On impossible negative offsets previous total future bound proves actual finite hit probability→0.

These conditional results hold for every fixed z except z=0 and exact tangency z=−e^(-w−1)/2; these are null under limiting A0. Gaussian A_a densities converge pointwise and dominated by C e^-c z² since Var A_a→v>0. For any η>0 integrate the above conditional failure probabilities against these densities; use bounded convergence with domination to show distance between normalized log τ and J_w(A_a)→0 in probability in compactified extended real metric, as well as mismatch of hit indicator and threshold event tending0. One may use arctan distance. Since A_a→A0 in L² under same B and J_w continuous except tangency (Gaussian null), convergence in probability (J) follows. This also gives joint law with A0. At z>0 and z<0 where finite, first root −W_0(2e^w z) by principal inverse; J_w decreasing when finite, range (−∞,1). Gaussian transformation yields CDF stated, mass∞ exactly threshold. Conditional finite-hit law follows joint hit indicator convergence by bounded tests.

For two-sided, apply one-sided proof to X and −X (same parameter, offset sign reversed). For z≠0 the side aligned with z has negative first root; opposite side has positive first root or no hit, so aligned side wins with probability→1. Thus σ log law as stated, exit sign sign A0. Each fixed a>0 actual one-sided unconditional defective mass>0 by fixed supercritical result; this moving result refines that probability in its transition window.

## 6. Scope and direct prior
Source Eq1 and §II.3 line157 exact positive-conditioned escape fluct question, no fixed or moving supercritical theorem there. Krapivsky–Meerson reference [59] nonlinear finite-time repulsion analogy, He WRS-P001361-v1 positive fixed subcritical mean/coupling prior, source deterministic stability discussion prior. Lambert W algebra itself standard; new substance is the scale logℓ−loglogℓ and actual whole-horizon threshold and joint defective law, not merely formal optimization. Standard Kummer, normal regression, killed spectral estimates credited. This rests on exact fixed-supercritical antecedent with additional uniform proof provided. WRS live 13,878 versions /100,792 pages: 'feedback Ornstein Lambert', 'empirical feedback escape Lambert', 'Coghi supercritical transition' all zero; prior fixed-supercritical and moving-subcritical separate broad checks also no additional matches. Conventional source/author/feedback nearcritical searches gave original source and unrelated works. External priority provisional; direct Diderot/Luminary still pending. No public edit. No claim w=±∞, actual limit at deterministic tangency offset, or exact finite-noise conditional moments in this moving window.
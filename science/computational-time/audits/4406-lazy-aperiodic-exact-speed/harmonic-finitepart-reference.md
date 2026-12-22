# Lazy harmonic finite-part identity, exact phase averaging and continuum reference

December 22, 2026, component proof. Fixed β>1, λ∈(0,1), independent holding model as in terminal-strong-adaptive-kernel.md, unselected terminal constants D=D_λ, μ=μ_λ and c=(1−β^-1)κ_λ D/(2 lnβ); write A_D=(1−β^-1)D. This is an unselected packet analytic theorem, not an actual selected fine-speed proof. It supplies the absolute reference constants for the actual D/M transfer.

## 1. Derivative reward coefficient unchanged by per-parent holding

Construct active original offspring tree with independent geometric(λ) waiting times attached to each active vertex; before its active family event reproduce a single staying child. This realizes independent per-parent holding at each chronological step by memorylessness. For integer upper kill H, active-tree harmonic martingale D_n^H=∑_{paths<H}β^X(H−X) has mean H and L² terminal limit D_∞^H by earlier 4331/general base proof (bounded parent variance and upper-killed Green). Chronological lazy exploration reveals a finite active past by each time; each surviving unexpanded active vertex contributes its harmonic expectation β^X(H−X) to conditional expectation of D_∞^H by subtree independence. Revealed waits, including failure-to-fire information, are independent of unrevealed active family marks. Hence chronological lazy killed harmonic sum is exactly E[D_∞^H|chronological exploration]. Every active vertex not killed is reached and fires at finite chronological time almost surely (finite geometric waits along finite ancestry; countable intersection). Exploration sigma-fields exhaust all nonkilled active-tree marks, so martingale convergence identifies the same D_∞^H exactly on coupling. Full active/lazy global maximum identical because holding has no new positions, and ≤ finite almost surely by β^-H hit bound. Full additive mass tends0 in both (killed raw supermart mean tilted survival→0, equal full on no contact H). Thus full integer derivative limits equal a.s. by H→∞, or choosing any H above common global max. The microscopic log-reward function γ(u) is therefore the original active γ:
 B E ln(1+𝒟/B)=log_β B+γ(log_β B)+O(B^-1(1+ln B)^2),
uniform large B; γ continuous period1 from original 4331 generalized-base proof. No equality of selected dynamics or terminal packet law presumed.

## 2. Uniform prior high contact occupancy

For h≥1, R large integer, H=h+R, m=h+floor(R/2), τ_H first global hit H. Show
 β^h ∑_n P(M_n≥h,τ_H≤n)≤C(1+R)^C β^-R/6.
If a successful terminal path crossed m before time n, charge its first-m seam ancestor; expected seam count β^-m by tilted recurrence. Fresh summed terminal success probabilities at threshold h−m≤0 are ≤C(1+m−h)β^{2(m−h)/3} by early-time truncation and all-positive-deviation terminal upper (as §3 lazy kernel). Thus normalized charge ≤C(1+R)β^{−(m−h)/3}. Otherwise choose a successful terminal path strictly below m and a prior H hit path. Neither ancestral to the other up to n; their MRCA x<m is in seam-stopped tree along the successful path. Ordered distinct child pairs bounded by M². One branch ever hits H (prob≤β^{x+1-H}); other has terminal success at h at n, summed delays ≤Cβ^{x+1-h} for x≤h−2 (bounded V at positive threshold), or ≤C(1+(x−h)_+)β^{2(x−h)_+/3} for x≥h−1. Integrated expected parent visits ≤C_λ(m−x)β^-x by lazy Green. Scale by β^h, sum x, obtain
 C β^-R [∑_{x≤h−2}(m−x)β^{x-h}+∑_{h−1≤x<m}(m−x)(1+(x−h)_+)β^{2(x−h)_+/3}]
 ≤ C(1+R)^C β^-2R/3.
Combine. This proves an all-time occupation cap-tail, no parity or first-hit proxy. Applies also to killed-tip≥h and prior full-tree hit H by subset inclusion.

## 3. Harmonic telescope and finite part

At old packet tip h<H write k=H−h≥1, A=∑β^-gP(g), A1=∑gβ^-gP, t,t1 fresh marked sums, Z=∑β^-g (signed step-weight sum) per parent. Holding marks Y=1,Z=0. E t=A,E t1=A1,E Z=0 conditional P. Define
 j_k(P,x)=ln(x+kA+A1)−E ln(x+kt+t1−Z), x>0.
Child harmonic weight β^δ(k+g−δ) exactly valid for δ∈{-1,0,1}; if hit H from tip k=1, weight zero, matches killing. Thus nonnegative Jensen.

For fixed H lazy killed harmonic martingale has L² bound H²+C β^H from either derivative equality or direct variance/Green calculation (parent variance ≤C β^{2y}(1+H−y)^2; visit≤C_λ(H−y)β^-y). Nonnegative log Jensen gaps telescope:
 B ln(1+H/B)−B E ln(1+D_∞^H/B)
 = B ∑_n E[ln(B+D_n^H)−E(ln(B+D_{n+1}^H)|𝔽_n^H)].
Empty killed cloud contributes zero; on killed tip h<H term is B j_k(P,Bβ^-h). Take B=β^{H−r+u}, r integer fixed large, u∈[0,1], H→∞. Replacing D_∞^H by full derivative incurs ≤C(1+r)β^-r uniformly u: difference nonnegative and vanishes on no full H contact, then bound B∫_0∞min(β^-H,C/[B(e^t−1)])dt by splitting at t0=ln(1+C β^H/B); derivative upper tail C/x from killed L² and hit bound (4331). Initial B ln(1+H/B)=H+o1, full derivative reward H−r+u+γ(u)+o1. Thus left side =r−u−γ(u)+O((1+r)β^-r)+o_H(1).

For k≥2 all individual harmonic child/parent ratios β^δ(k+g−δ)/(k+g) bounded in positive interval; family nonempty and bounded. Conditional variance Var(kt+t1−Z)≤C∑β^-2g(k+g+1)^2P≤Ck²A. Compact ratio Taylor gives
 0≤j_k≤C, j_k≤Ck²A/(x+kA)^2, x j_k≤C k min(1,kA/x).
For k=1 merely j_1≤ln(1+(A+A1)/x). Uniform full-threshold occupation log moments of raw+absolute-gap norm: for h≤C log_β y and short times n≤y^(1/4), expected normalized gap norm β^-h(1+h+sqrt n), so Markov and short sum give tail C[(1+h)y^-3/4+y^-5/8] after dividing by occupation; longer times terminal delay tail C(1+h+ln y)y^-1/8. For h>C log_β y transfer from that threshold via strong metric coupling, choosing C large: error on raw gap norm difference>1/2 controlled by geometric coupling. Exact-tip conditioning probabilities bounded below. Thus log moments uniform, also full uncentered packets. On killed tip h≥1 its packet is a subset of full threshold packet measured at h; raw A and gap norm bounded by full corresponding norms even after prior upper contact. Uniform raw tail P(A_h>y)≤C(1+ln y)y^-1/3 (lazy kernel), scaled full occupation mass ≤C. Consequently scaled h-occupation of x j_k for k≥2,x≥2k bounded by
 C k[(x/k)^-1/2+(1+ln(x/k))(x/k)^-1/6]
by splitting A at sqrt(x/k); for x<2k use Cx. For k=1 small x use Cx(1+|ln x|). Same bounds for limiting μ.

For h≤0 scaled full occupation ≤C(1+|h|)β^{h/3}; far h<−B0 log_β H have negligible sum using x j_k≤Ck and B0 large fixed. For remaining h≤0, k≈H and x=β^{H−r+u−h} exponentially large. Direct time truncation n≤y^{2/3} + Mallein later yields scaled occupation raw threshold mass A>y ≤C(1+|h|+ln y)y^-1/3 provided y≥β^{-h} (later shift nonnegative). Take y=sqrt(x/k), condition met for these h. The same x j split gives negligible exponential bound times polynomial H. So negative/zero tip contributions vanish H→∞.

Positive h, set k=H−h, x_k=β^{k−r+u}. Far k<r−B1 log_β r contribute o_r(1) using Cx_k and extra known r factor at k=1. Far k>r+B1 log_β r contribute o_r(1) using decaying x/k tail and B1 large fixed. Both uniform H,u and also for proposed full sum. Central k=r+O(log r), upper-killed occupation vs full exact-tip occupation differ only after prior full H contact; each scaled error ≤C x_k (1+k)^C β^-k/6 by §2 (since bounded j_k). Sum central errors o_r(1). For fixed r and central k, H→∞, exact-tip coefficient β^h m_h→A_D and packet law→μ in strong metric. For each x>0, j_k(P,x) continuous under matching counts and bounded marks in weighted-gap norm (log denominator≥x), bounded for k≥2; uniform u on compact x interval by derivative ≤2/x. Thus central contributions converge A_D x_k E_μ j_k. Comparing telescope and then r→∞ proves
 A_D ∑_{k≥1} β^{k−r+u} E_μ j_k(P,β^{k−r+u}) = r−u−γ(u)+o(1),
uniform u∈[0,1]. This is true all-time harmonic packet finite part for lazy law; σ² factor not inserted in this unselected identity.

## 4. Entropy phase neutrality needed for continuum correction

From lazy kernel §3, background j(P,x)=ln(x+A)−E ln(x+t) satisfies A_D ∑_{m∈Z}β^{u−m} E j(P,β^{u−m})=1, ∫E j=EH=lnβ/A_D. Thus the finite measure E j(P,x)dx phase log_β x mod1 is precisely EH·Haar. Conditional j'(x)=1/(x+A)−E[1/(x+t)]≤0 by reciprocal convexity. Fixed packet xj→0 at both boundaries by curvature bound, so ∫−xj'(x)dx=H(P). Integration by parts against smooth periodic g(log_βx) gives ∫g(−xj')=∫(g+g'/lnβ)j, with conditional Fubini absolute by finite entropy. Hence averaged measure −x E j' dx has same Haar phase. Peano formulation if desired: K_P(s)=E[(t−s)_+]−(A−s)_+≥0, ρ(ds)=E K_P(s) ds/s finite mass EH, periodized kernel ∑ logistic((u−m)lnβ) Fourier coefficients πξ/(lnβ sinh πξ)>0, ξ=2πn/lnβ, so log_β s mod1 phase Haar as in prior proof. None of these asserts Haar for old total phase log_β(A+x).

## 5. Continuum harmonic reference and exact finite part

For any fixed C0>0, s→∞, define real k_ref(P)=s+log_β(C0 A)≥2 eventually. Write r=floor(s−log_βs), ξ=s−r−log_βs∈[0,1). Phase averaging harmonic identity and dx=(lnβ)x du gives
 (A_D/lnβ) ∫_{β^{1-r}}∞ E j_{k_h(x)}(P,x)dx=r−1/2−γ̄+o1,
 k_h(x)=r+floor(log_β x).
Derivative in real k≥2 exists:
 ∂_k j_k=A/(x+kA+A1)−E[t/(x+kt+t1−Z)].
Expand reciprocal around mean and bound covariance using Var(t)≤C A, Var(kt+t1−Z)≤Ck²A, ratio positive compact, obtaining
 |∂_k j_k|≤C kA/(x+kA)^2
without any EA1 assumption. At x=s v, k/s→1, s∂_k j_k→A/(v+A)−E[t/(v+t)]=−v j'(P,v), conditional fixed packet, uniform along such k-paths.

Exact parameter difference at x=sv:
 k_ref−k_h=ξ+log_β(C0 A/v)+{log_βs+log_βv}.
On A≤β^{s/8}, v∈[β^-s/4,β^s/4] interpolation k∈[s/2,2s] eventually; integrated derivative bound after dx=s dv yields
 C A/(A+v)^2 (1+|ln A|+|ln v|),
joint integrable by substitute v=A y and E ln A finite. Replace s∂j by limit using dominated convergence, keeping bounded oscillatory sawtooth. Tail justification: A>β^{s/8} reference integral ≤C k_ref by variance, harmonic integral ≤C(s+ln A) by split at x=A(s+ln A+C) and bound j≤C/A below and ≤C k_h^2 A/x² above. Expected huge-A tail o1. Very small v<β^-s/4 contribution o1 by bounded kernels, exceptional k_h=1 interval length O(β^-r) with logarithmic bound and E ln(1+A+A1). Very large v>β^s/4 with A≤β^{s/8} yield integral ≤C s β^-s/8 by geometric/log tail variance. Thus
 ∫ E j_{k_ref}−∫ E j_{k_h} = (ξ+log_β C0+1/2) EH + K_log + o1,
where K_log=∫ E[log_β(A/v)(−v j'(P,v))]dv and sawtooth mean1/2 is exact by §4 Haar. Evaluate K_log: v=A y, z=t/A bounded positive, Ez=1. Then −v j'=1/(1+y)−E[z/(z+y)]≥0, bounded by C Var(z)/(1+y)^2. For fixed z,
 ∫_0^Y ln y·z/(z+y)dy = z[ (1/2)ln²Y−(1/2)ln²z+C_*]+o1
uniform z on compact positive interval, by y=z t substitution and ∫_0^T ln t/(1+t)dt=(1/2)ln²T+C_*+o1. Conditional mean cancels leading terms. Thus ∫ ln y (−v j')dy=(1/2)E[z ln²z], so K_log=−𝒦/(2lnβ), 𝒦=E[A E z ln²z]=E t ln²(t/A) finite by A Var(z)≤C. Combine phase average, r+ξ=s−log_βs, cancellation of half terms and 4c EH=2κ_λ:
 **4c ∫_0∞ E j_{k_ref}(P,x)dx = 2κ_λ[s−log_βs−γ̄+log_β C0]−(2c/lnβ)𝒦+o1.**

## 6. Ideal motion reference

Ordinary background normalized sine π/4; δ=4s/L, s=(α−2)l fixed α>2. Candidate log frame motion linear reference
 (4c/lnβ)∫_0∞ E[t ln((B+t)/(B+A))/(B+δ t)]dB.
Substitute B=A y, then y=z x with z=t/A, giving conditional integral A I(z,δ), I=z∫_{1/z}^1 ln(v/δ)/(v−δ)dv by log ratio integral and reciprocal product (oriented when z<1). On fixed z compact positive, for δ small expand I=z[(ln z)ln(1/δ)−(ln² z)/2]+R_δ(z), R_δ(1)=0,sup|R''|≤Cδ(1+ln(1/δ)) by differentiating smooth reciprocal difference on fixed interval. Conditional Ez=1 kills affine remainder, A Var(z)≤C removes need for EA. Original signed integral justified by conditional centered Hessian domination (for fixed δ, integrated y bound finite C_δ times A Var(z)). Then reference equals
 **2κ_λ[l−log_βl−log_β(4(α−2))]−(2c/lnβ)𝒦+o1.**
So reference M−D at s=(α−2)l, C0=C_lazy cancels 𝒦 and logloglog, leaving 2κ_λ[(3−α)l+γ̄−log_β(4C_lazy)]. This is an analytic reference cancellation, not yet actual stationary M/D limits; quantitative transfer of actual adaptive/static states and trimming required.

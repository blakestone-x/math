# Actual moving trim constant for the lazy holding model, conditional on positive-projection inverse-tail input

December 22, 2026. This reconstructs the absolute trim UI argument of 4387 for the aperiodic independent holding model, arbitrary fixed β>1 and 0<λ<1, using the actual stationary local/profile theorem [stationary-profile-and-wave.md](stationary-profile-and-wave.md). It is **conditional on** the two projector estimates stated below, now supplied by [positive-projection weighted tails](log-projection-weighted-tail.md): deterministic positive ratios and inverse-log tail. Neither is inferred from the leading local wave alone. No fine speed claim.

Notation L=log_β N, l=log_β L, a=l/L, κ_λ=λπ²/2, C_*=π²β²/[2(β−1)²]. Old narrow projection θ=π/(L+αl), α>2 fixed, h(W)=log_β(C_*W/(NL²)), G=Σβ^{X}/W sin(θ(X−h)), S=WG. Candidate and next selected sums in own centers S_U^new, S_T^new, moving trim Q=ln(S_U^new/S_T^new), next discarded set \mathcal D.

**Input P (proved in companion component):** deterministic floor \(G\ge c_\alpha a\) for all clouds at sufficiently large N, plus uniform positive compact comparison \(S_*/(WG)\) when candidate mass is continuously reduced to selected mass (any partial removal of actual discarded particles, own center throughout). Expected inverse-log UI of \((1+\log(1/G))/G\) in stationary shape and small-tail bound
 \[
 P(G\le t)\le C a t^\rho+C L^{-1/2}t^{1-\rho},\quad
 t\ge c_\alpha a,\ t\le t_0,\quad \rho=1/4
 \tag{P}
 \]
 at fixed sufficiently small positive t_0. This is the lazy version of deepest-static inverse-log UI, not merely E(1/G)=O(log L). The bound plus floor gives claimed inverse-log UI by layer cake: integrating t^-2(1+ln 1/t) from ca to fixed small t_0 against upper tail, the first term contributes O(a^\rho(1+|ln a|)) and second O(L^-1/2 a^-ρ(1+|ln a|)), both vanish as N→∞. On remaining t bounded away from0 integrand bounded. In particular P(G≤C a)=o((Ll)^−1), since ρ∈(0,1/2).

**Conclusion given P and the leading/local theorem:** the actual stationary variables
 \[
 L²\sum_{X\in\mathcal D}\frac{\beta^X}{WG}(1+|X-h(W)|)
 \tag{U}
 \]
 are UI, and
 \[
 L³ EQ\longrightarrow2κ_\lambda\left(\frac1{\beta-1}-\frac12-\frac1{\ln\beta}\right).
 \tag{Q}
 \]
 All new heat and central bounds below hold uniformly fixed λ,β, bounded active family law. No common parity used.

## 1. Actual high discard event via a variable upper wall

Fix b large, terminal observation T~bL² (or remaining time in [.9bL²,1.1bL²] after recovery). Start deterministic initial mass W_0, integer old frame c=floor(log_β(W_0/(NL²))), so Nβ^c≈W_0/L². Old upper-count H_t(x)=N^-1 #positions≥c+x, weighted tail u_t(x)=β^x H_t(x), clipped mean update P_λu and conditionally centered candidate noise as in lazy-profile §8.

For integers x∈[X_0,C_1 l], choose upper absolute wall K=ceil(log_β W_0+2l+ζ x), 0<ζ<1 (fixed close to one), lower wall in old frame A fixed negative. Width D=K−c−A=L+O(l) uniformly. Unselected martingale upper-hit probability ≤L^-2 β^-ζx. On no upper hit, the old weighted tail at x−1 has upper bound β^A+(P_{λ,A,K-c}^T u_0)(x−1)+M_T(x−1), stopped parent-centered noise sum. The deterministic heat term ≤C_b(x+1) by one-wall point bound C(x+1)/(T+1), Σu_0≈L².

For a parent at y=K−d, d≤D/4, the sum of weighted kernel contributions to the terminal tail noise at x−1 is bounded by
 C(x+1) β^y(d+1)/[(Nβ^c)L³].
This follows from opposite-end two-wall kernel C(x+1)(K−c−v)/L³ uniform all intermediate times, source distance ≤C_1 l<D/10, and geometric summation up to the child coordinate y+1−c. Far parent d>D/4 use Cβ^y/(Nβ^c). The two-wall bound is the lazy mixture of ordinary 4350 kernels and valid uniformly in active steps (proof lazy-profile §2). Integrated expected selected parent visits before upper hit ≤(2/λ)d W_0 β^-y by inclusion in full upper-killed forest. Sum conditional centered squared increment variances, obtaining
 \[
 E[M_T(x-1)^2\mid\mathcal C_0]
 \le C(x+1)^2 W_0\beta^K/[(N\beta^c)^2L^6]
             \sum_{d\ge1}\beta^{-d}d(d+1)^2
       +C W_0\beta^K/(N\beta^c)^2\sum_{d>D/4}d\beta^{-d}
 \le C(x+1)^2\beta^{\zeta x}.
 \]
 Far term exponentially small even x≤C_1 l. No typical initial shape needed here.

Choose fixed count threshold q<1/mbar, mbar expected family count, with strict gap. For x≥X_0 take X_0 large so β^A+C_b(x+1)≤(q/2)β^{x−1}. Thus H_T(x−1)>q on no upper hit implies martingale excess ≥c β^x, Chebyshev cost ≤C(x+1)^2 β^{−(2−ζ)x}. Conditional mean candidate count/N at x ≤mbar H_T(x−1); when latter parent tail≤q, Hoeffding cost for count>N is e^-cN. A discard at level ≥c+x requires candidate count there >N, including tied cutoffs. Consequently uniform all deterministic starts,
 \[
 P(\exists\text{ next discard at or above }c+x\mid\mathcal C_0)
 \le C(x+1)^2\beta^{-(2-\zeta)x}
       +CL^{-2}\beta^{-\zeta x}+e^{-cN},
 \quad X_0\le x\le C_1l.
 \tag{1}
 \]

## 2. True central projection lower, regular and tiny initials

Let J_0 be unpadded sine at h_0=log_β(W_0/(NL²)) with angle π/L. Uniform |G_0−J_0|≤C a: truncate x<h_0−K_0l (deterministic weighted mass O(L^-2-K_0)), all remaining positions x≤log_β W_0=h_0+L+2l have |x−h_0|=O(L), hence angle/center difference O(a). For fixed sufficiently large K_* call initial regular if J_0≥K_*a, then J_0≈G_0; otherwise G_0≤C a.

**Regular central lower:** narrow lower wall A_0=ceil(log_β(W_0/N)+A'l), upper H=floor(log_βW_0−B'l), fixed large A',B'. Initial strip tilted sine mass ≥c W_0J_0 by same uniform O(a) comparison of sine with shifted zeros, choosing K_* large. All killed labels genuinely retained whenever full unselected max additive mass<Nβ^{A_0}, probability failure ≤L^-A'. Killed spectral principal mode (lazy non-parity, large b) gives central terminal raw mass Y mean ≥c W_0 J_0 for central band [h_0+.3L,h_0+.7L]. Bounded parent variance, martingale backward test and many-to-one up to T give VarY≤C T W_0 β^H ≤C W_0²L^{2−B'}. Thus probability Y<c'W_0J_0 ≤L^-A for arbitrary fixed A by large wall powers. Raw upper Ville gives W_T/W_0≤L^A similarly. Therefore |h_T−h_0|≤C l and these retained central positions have positive sine≥c.

**Tiny initial with w_0≥L^ε:** ε=1/16 fixed. All initial positions below H=floor(log_βW_0−ε l/2), lower wall A_0=floor(log_β(W_0/N)−C_0), fixed C_0 large. Raw mass at or below A_0 ≤W_0 β^-C_0, every individual ≤W_0L^-ε. Choose deterministic subset of seeds strictly in strip with raw U_0∈[ηW_0/2,ηW_0], η small so U_0≤Nβ^{A_0}/4. Killed forest in strip may rank-couple until overflow count>N. For normalized particle mass w=β^{x-H}≤β^-1, take g(w)=w−η_0 w² on [0,1], η_0>0 fixed small. Before killing expected Σ w'=w by boundary mean, and EΣ(w')²=[(1−λ)+λ cosh(lnβ)]w², strictly larger than w². Thus EΣg(w')≤g(w)−η_0 λ(cosh(lnβ)−1)w² (killing only decreases nonnegative g). Bounded families give Σg(w')≤C w. For sufficiently small fixed τ>0, Taylor E exp(τ Σg(w'))≤exp(τg(w)), so exp(τ Σliving g(w_x)) supermartingale. Overflow count>N implies weighted normalized sum≥c Nβ^{A_0-H}, initial sum≤Nβ^{A_0-H}/4; choose η_0≤1/4 so gap positive. Ville gives overflow ≤exp(−c L^{ε/2}).

Central killed Y now mean μ≥c U_0/L since every seed strictly inside strip has initial sine≥c/L. Each initial root x has expectation ≤C β^x sin(π(x-A_0)/D)≤Cβ^H/L by spectral upper at diffusive b and geometric bound sup_{d≥1}dβ^-d. Parent variance improves via near-upper future central expected raw contribution≤Cβ^x(d+1)/L uniformly remaining time: central band separated by cL from upper, one-wall reflected Gaussian tail sup_t ≤C(d+1)/L. This bound for lazy follows by mixture of all ordinary times. Far parents use Cβ^x. Integrated upper Green yields
 VarY≤C U_0β^H/L² Σ_{d≥1}β^-d d(d+1)² + C U_0β^H Σ_{d>L/10}dβ^-d ≤C U_0β^H/L².
 Independent root variables Y_i≥0 satisfy Σ E Y_i²≤VarY+(max E Y_i)μ≤C β^H μ/L. Chernoff using exp(−tY)≤1−tY+t²Y²/2 gives P(Y≤μ/2)≤exp(−c U_0/β^H) superpolynomially small. On cap-safe event rank coupling gives actual selected central lower (monotone positive weighted sine as next paragraph). Thus current raw W_T≥cW_0/L, and upper Ville gives |h_T−h_0|≤C l.

To transfer rank coupling to sine, on x≥h_T and up to current front F_T the positive weighted sine β^x sin θ(x−h_T) is increasing for large N: derivative β^x[(lnβ)sin+θ cos], sine near upper tip has margin at least c a≫θ since F_T−h_T=L+2l−log_β(C_*w_T) and α>2. Extend by zero below h_T. Virtual central particles lie in the positive band with sine≥c, their real partners farther right, so actual positive sine≥cY. Negative sine mass ≤C W_T/L³ by θ distance and geometric lower weights; deterministic floor G_T≥ca makes negative piece o(S_T). Hence on good event,
 \[
 S_T\ge c W_0G_0\quad\text{regular},\qquad
 S_T\ge c W_0/L\quad\text{tiny and }w_0\ge L^\epsilon .
 \tag{2}
 \]
 Both fail at most L^-A for arbitrary fixed A (regular) or superpoly plus Ville (tiny).

**Recover small w_0:** normalize F_0=0, W_0=w_0<L^ε. From one top root upper-killed at1, raw mass Y_t at even or any t near L^{1/2} has expectation ≥c/√t by lazy survival, Var≤C/t: parent at distance d=1−x≥1 visited at generation s in expected count ≤Cβ^-x d/(s+1)^{3/2}; expected future raw suffix from child≤Cβ^x(d+1)/√(t−s) by lazy survival, bounded family parent moment and sum over s gives C/t after splitting at t/2 and geometric d. Paley-Zygmund yields probability≥c of Y_t≥c/√t. All paths from root remain ≥−t; full raw mass max <Nβ^{-t-1} ensures genuine retention, failure ≤W_0 β^{t+1}/N. Terminal Mallein upper at z=ceil(log_β W_0−log_β t+2log_β ln(t+2)): shallow initial j≤M√(t ln t) use per-root bound Cβ^{-j-z}t^-1√ln t, sum O((ln t)^−3/2); deeper j use tilted bounded-step Gaussian P(S_t≥j+z)≤e^-cj²/t, sum small choosing M large. Thus P(F_t≥z)=o(1) uniformly. On simultaneous events w_t≥c√t/(W_0 ln²t)≥L^ε. Retry O(ln L) deterministic blocks until recovered; uniform probability per block ≥c, failure L^-A after constants, elapsed τ=o(L²). Condition on recovered shape and reset old frame/mass, use remaining T−τ∼bL² uniformly. Stationary small-start probability ≤C L^-2+2ε by E P_2=O(L^-2), P_2≥w_0^-2. This avoids requiring regularity of recovered projection.

## 3. Joint position moment UI, not product of independent UIs

Observation time T in stationarity has actual frame h_T. Conditional old-frame mass shift controlled on central-good event, W_T≤W_0 L^A. Any discarded next child X satisfies Nβ^X≤W_{T+1}^abs≤Mβ W_T, so old bin x=X−c≤C_1 l for fixed C_1. Choose ζ sufficiently close1 that (1−ζ)C_1<1. On any actual cloud (no good event) positive discarded position distance ≤2l+C from same inequality and h_T=log_β(C_*W_T/(NL²)); raw trim≤Mβ, floor G_T≥ca. Thus deterministic maximal positive moment U is O(L³), and negative moment ≤C/G_T by geometric tail. All central/upper/recovery failures L^-A with A large are negligible.

Regular good initial: per old bin normalized weight L²Σ_{D,X=c+x}β^X/S_T ≤C β^x/G_0 by (2), because at most MN discards, Nβ^c≈W_0/L². Current positive distance ≤(x+log_β(1/G_0)+C)_+ since W_T≥S_T≥c W_0G_0. Put g_0=log_β(1/G_0)≥0. Combining with (1), conditional expected positive position moment in bins x≥X_0 is bounded by
 \[
 C/G_0\sum_{X_0\le x\le C_1 l}
  \beta^x(x+g_0+C)
 \left[(x+1)^2\beta^{-(2-\zeta)x}
          +L^{-2}\beta^{-\zeta x}+e^{-cN}\right].
 \tag{3}
 \]
 No independence between central event and count event needed: presence probability upper bound (1) remains true for their intersection. The first term summable exponentially in x; second ≤C L^{-2+(1−ζ)C_1} l(l+g_0)/G_0 and negligible by P; third trivial. To restrict positive distance>M, multiply (3) by 1_{x+g_0+C>M}; for x≥M/2−C use exponential tail sum with bounded inverse-log expectation; otherwise g_0≥M/2−C and inverse-log UI gives vanishing expected tail. Lower bins x<X_0 bounded with trivial count probability by geometric sum C(1+g_0)/G_0; distance>M forces g_0≥M-X_0-C, handled by UI. This proves uniform distance-tail vanishing for regular initials.

Tiny initial with recovered mass: replace G_0^-1 by L and g_0 by l in above, giving uniform conditional O(Ll) for entire positive moment. Initial tiny probability ≤P(G_0≤Ca)=o(1/(Ll)) by P, so all such contribution vanishes. Recovered small initial w_0: on recovered regular case conditional bound C(1+g_0)/G_0≤C L by deterministic floor, and on tiny recovered O(Ll), both uniform; multiply by initial small w probability O(L^-2+2ε) and account for recovery failure, giving o(1). This avoids any moment assumption on distribution of recovered G.

Negative distance: deterministic count bound MN and Nβ^{h_T}/W_T=C_*/L² imply
 \[
 L²\sum_{D,X<h_T-M}\frac{\beta^X|X-h_T|}{W_TG_T}
 \le C(M+1)\beta^{-M}/G_T
 \]
 for M large, and expectation bounded by P. Both distance tails vanish jointly. To prove full UI, repeat old-bin regular argument without distance factor: conditional mass tail for x>X_1 summable exponentially with 1/G_0, very negative x suppressed geometrically, and g_0 large suppressed by inverse UI; bounded x and G_0 bounded away from0 give deterministic finite bound. Tiny/recovered/failure contributions negligible by same estimates. This establishes UI of L²r/G. On bounded distance region |X−h_T|≤M, moment bounded by M L²r/G, hence UI there. Combined with uniform distance-tail expectation, proves (U). In particular no mere product of two separate UI random variables was used.

## 4. Actual moving trim evaluation

Remove discarded candidate weights continuously from candidate-own to selected-own frame. Physical derivative in own frame for raw weight w_x at integer coordinate X is
 ∂S_*/∂w_x=sin(θ(X−h(W_*)))−(θ/lnβ) C_*^{norm},
where C_*^{norm}=Σ remaining w_y cos(θ(y−h(W_*)))/W_* (here C_*^{norm} is cosine statistic, not center constant). Thus exact differential of log trim is weight removed times bracket /S_*.

Ordinary stationary probability: leading shape G→π/4, cosine→0, U,T→1 from participation and trim. Hence throughout interpolation W_*/W→1 in probability and normalized raw sine S_*/W→π/4, cosine→0, center change h(W_*)−h(W)=o_P(1). This is uniform on interpolation because omitted raw mass r=o_P(1), jumps ≤1 and sine/cosine Lipschitz at scale θ; fresh centered marks have variance O(P_2). For bounded old position distance X−h(W), sine/θ→X−h(W), and cosine derivative negligible. Therefore exact finite-coordinate expansion gives L³Q−4 L²Σ_{D}(β^X/W)(X−h(W))→0 in probability after tail removal: Lθ→π divided by π/4 equals4. Global absolute derivative is bounded, using positive ratio comparison P, by C L²Σ_D β^X(1+|X−h(W)|)/(WG) after multiplication by L³ (bounded center shift log_β(Mβ) and sine Lipschitz). This is UI by (U), legitimizing passage to expectation. The local stationary theorem §7 gives phase moment κ_λ/2 times g(f), f Haar, so
 L³ EQ→4(κ_λ/2)∫_0^1g(f)df=2κ_λ(1/(β−1)−1/2−1/lnβ).
This is the actual *signed moving* trim correction, not raw trim. Q may have negative mean.

**Scope:** given positive projection comparison and inverse-log tail (P), all absolute trim gates now reduced rigorously to old heat, central/recovery and local waveform estimates for the lazy law. Adaptive terminal rare kernel and D/M absolute finite parts separate. The listed inputs and transfer details passed independent internal audits; the combined result is in the synthesis.

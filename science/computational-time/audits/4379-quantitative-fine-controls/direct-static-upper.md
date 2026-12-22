# Exact static shrinking-sine rare measure (upper completion)

Dec22. This upgrades the one-sided static measure of [the adaptive thin-sine theorem](../4365-unconditional-adaptive-rare-law/theorem.md) (equations A,B) to equality for bounded continuous tests with compact support in total relative mass w and shifted sine statistic v. No next-order stationary speed claim. Uses new unconditional profile rate O(L^-1/2), previous exact adaptive Palm law, and several uniform forest estimates proved below.

## Statement and notation

Use the same lattice twins and parity stationary shapes. L=log₂N, l=log₂L, d=l/L, fixed α>2, ε_s=π(α−2)d, θ=π/(L+α l), C_*=4π²/3. Let F_t=max position, W_t absolute additive mass, Wrel_t=2^-F_t W_t, h_t^*=log₂(C_* W_t/(NL²)), P_t counts at gaps. Define
 V_t = 2^-F_t ε_s^-1 ∑_particles 2^x sin[θ(x−h_t^*)] − Wrel_t.
At stationarity, for every bounded continuous test g(w,P,v) supported in w≤w_+ and |v|≤v_+ (fixed finite constants),
 (L³/l) E_stat g(Wrel,P,V)
 →4(α−2)c_i ∫_0^∞ E_{μ_i} g(Z(P),P,v)dv,
 where μ_i terminal tip packet law, Z(P)=∑_{d≥0}2^-d P(d), c_i=3κD_i/(8 ln2).
This is an exact locally finite static measure at the l/L³ scale on bounded w,v. For signed g use positive/negative parts after nonnegative proof. Previously lower bound was established; we prove upper. No full mass or higher-moment convergence without compact test condition.

Fix large b, even T nearest bL². All estimates below uniform for any parity-compatible terminal t in [0.9 bL²,1.1 bL²], allowing short recovery stopping times. Conditional initial absolute cloud has mass W, h0=log₂(W/(NL²)) (without C_*), and J=∑ (2^x/W)sin[π(x−h0)/L]. Initial W can be arbitrary translate; Wrel=2^-F0 W. Let U=W 2^-F_T/d. Write E_static for the terminal event Wrel_T≤w_+, |V_T|≤v_+. Constants allowed to depend on α,w_+,v_+,b but not cloud or N.

## 1. Deterministic static constraint and monotone projection

On E_static, the terminal maximum obeys
 F_T−h_T^*=L+2l−log₂(C_* Wrel_T).
Since 1≤Wrel_T≤w_+, it lies below the upper sine zero h_T^*+L+αl by (α−2)l+O(1)>0. Thus all terminal sine summands at x≥h_T^* are nonnegative. For x<h_T^*, absolute (negative or positive) sine-weighted normalized mass is bounded by N2^{h_T^*−F_T}=C_* Wrel_T/L² (using |sin|≤1). The definition of V then gives
 2^-F_T∑_{x≥h_T^*}2^x sin[θ(x−h_T^*)] ≤ C d.
Moreover x→f_T(x)=0 for x<h_T^*, and f_T(x)=2^x sin[θ(x−h_T^*)] on [h_T^*,F_T], is nondecreasing on (−∞,F_T]. Indeed derivative at x≥h* is 2^x[(ln2) sin t+θ cos t], t=θ(x−h*). Nonnegative for t≤π/2; on remaining interval sin t≥sin(θ[(α−2)l+O(1)])≫θ, so derivative positive for large L. Therefore rank domination by actual terminal positions transfers lower bound on virtual sine sums from any virtual central particles (their ordered actual partners lie ≥virtual position and ≤F_T). If an independent killed/virtual forest produces central raw mass Y at positions x∈[h0+0.3L,h0+0.7L], and either genuine labels survive or rank coupling valid, on event |h_T^*−h0|≤C l the sine factor there is ≥fixed positive c. We obtain on E_static:
 Y 2^-F_T ≤ C d.
The event |h_T^*−h0|≤C l is automatic with high probability when Y≥c W/L (raw actual total≥Y by rank domination or label retention, so log₂(W_T/W)≥−O(l)); upper shift is bounded by Ville P(W_T/W>L^A)≤L^-A for any fixed large A. Hence lower central mass Y≥c W J gives U≤C/J, and Y≥cW/L gives U≤CL.

## 2. Uniform J-sensitive terminal maximum bound

For any initial cloud with mass W, let z an integer correct terminal parity satisfying −2l≤z−log₂W≤2l (constant O(1) margins allowed), and t∼bL² as above. Then
 P(F_t≥z | cloud) ≤ C W2^-z L^-2 (J_+ + l/L),    J_+=max(J,0).
Proof: choose r=ceil(10l), seam K=z−r, wide lower wall a=floor(log₂(W/N)−A l) with A≥20. Width D=K−a=L+O(l). Charge actual selected ancestors at or below a to unrestricted future hit: at most N per generation, probability of any later hit level z≤2^{a-z} by critical additive martingale. Including time-zero low roots, total charge ≤(t+1)N2^{a-z}≤C W2^-z L^{2−A}, smaller than claimed bracket. Every remaining selected terminal high path lies in full lower-killed forest.

For initial roots x≥K, unrestricted terminal Mallein bound used in 4321 (arXiv:1605.08292 Lemma 4.2) gives success probability ≤C 2^{x-z}(1+z−x+ln L)/L³ ≤C2^{x-z}l/L³, interpreting bracket via y=(z−x)ln2+1.5 ln t≥ln L−O(1)>0 because x≤log₂W and z−log₂W≥−2l. Also x≥K implies z−x≤r. Sum these root bounds.

For roots a<x<K, expose first ancestral exits through seam K in the lower-killed forest. Tilted many-to-one expected count at time s is 2^{x-K} times SSRW first-exit probability at K; at s≥t/2, killed sine spectral upper implies ≤C 2^{x-K} L^-2 sin(π(x−a)/D), since last step from K−1 has endpoint sine O(1/L) (parity concerns only reduce upper bound). To succeed terminally an exit must have a fresh descendant reaching z at remaining n=t−s. The unselected terminal success probabilities p_{r,n} satisfy ∑_n p_{r,n}≤C2^-r as in existing 4324/4361 (parity sum; incompatible times zero). Therefore late exit total bound ≤C2^{x-z} L^-2 sin(π(x−a)/D). For early s<t/2, Mallein bound p_{r,t-s}≤C2^-r l/L³, and all-time expected first-exit count≤2^{x-K} by tilted gambler ruin ≤1. Early contribution ≤C2^{x-z}l/L³. Union charge over exits valid even if several succeed.

Sum root bounds. The initial weighted truncated sine average in (a,K) is at most J_++C l/L: walls shift by O(l) from [h0,h0+L]; for roots close to endpoints outside strips, sine values O(l/L); for far below h0−l, total weighted mass ≤L^-3; all initial x≤log₂W=h0+L+2l. Uniform Lipschitz comparison inside overlap, zero extension outside. This proves claimed upper bound. In all applications below z from U≤C/J or U≤CL has discrepancy in [−2l,2l] for large L, even with upward parity rounding: d=l/L and J≥K0 l/L in first case; in second z−log₂W≥−log₂ l−O(1). If U≤constant, use original uniform adaptive upper (C) from thin worker note.

## 3. Lower central mass for starts with J≥K0 l/L

Choose fixed A,B≥30, narrow lower wall a=ceil(log₂(W/N)+A l), upper H=floor(log₂W−B l). D=H−a=L+O(l). Keep initial labels strictly in (a,H), kill outside throughout, same full forest. Their initial weighted sine in strip differs from J by O_{A,B}(l/L) uniformly as in Section 2; hence for large fixed K0 and J≥K0 l/L, the strip sine mass≥WJ/2. On full unselected martingale maximal mass <N2^a, all such narrow killed labels genuinely retained by top-N, since count of all full particles above a<N at each generation. Conditional failure ≤W/(N2^a)≤L^-A.

Let Y be terminal killed raw mass in central band [h0+0.3L,h0+0.7L]. Killed spectral leading pair lower shows E Y≥c WJ uniformly: relative higher-mode kernel bounds by |sin(kθ)|≤k sinθ and exp[−(k²−1)κt/D²], choosing b large. Summing central terminal parity sine gives constant positive factor. Crude variance sufficient: independent initial rooted forests, parent-level Doob variance bound ≤C2^{2x} for parent x (future expected central additive contribution ≤2^x; bounded family), integrated expected parent count via many-to-one, and x≤H, gives Var Y≤C t W2^H =C W² L^{2−B}. Thus Var/(WJ)²≤C L^{4−B}/l², making lower concentration error o(d/L²) by B large. Hence except uniform probability O(L^-20), Y≥c WJ. Ville upper raw shift O(l) except L^-A. By Section 1, E_static implies U≤C/J outside error. Applying Section 2 at upward parity threshold z=ceil_parity(log₂(W J/(C d))) gives
 P(E_static | cloud) ≤ C d L^-2 (J_++l/L)/J + O(L^-20) ≤ C d/L².
If J≥c>0, E_static itself implies U≤constant outside the same error. This latter deterministic threshold is crucial for final equality.

## 4. Lower central mass for all starts with Wrel≥L^ε0

Fix ε0=1/16. These starts satisfy every x≤F0≤log₂W−ε0 l. Set upper wall H=floor(log₂W−(ε0/2)l), lower wall a=floor(log₂(W/N)−C0) for fixed C0≥4. Width D=L+O(l). All initial particles are below H for large L, and initial raw mass at/below a ≤N2^a≤W2^-C0. Each individual mass ≤W L^-ε0. Choose subset of seeds strictly in (a,H) raw mass U0∈[ηW/2,ηW] for a fixed tiny η>0, feasible by greedily adding until target (max individual negligible). Choose η so U0≤N2^a/4 (since N2^a≥W 2^{−C0−1}). Run killed forest in this strip, coupled by rank until count reaches N; not claiming genuine labels here. We need two exponential probability estimates despite upper wall only a small logarithmic distance below log W.

**Exponential cap bound.** For a particle x<H set w_x=2^{x-H}≤1/2, g(w)=w−w²/4 on w∈[0,1]. For any family before killing, critical identities E∑w'=w, E∑(w')²=(5/4)w² (bright mean1/4 with factor2, dark mean1 with factor1/2). Therefore E∑g(w')=g(w)−w²/16. Killing children at or outside either wall only decreases sum g, all child w'≤1. Also 0≤G=∑ retained g(w')≤16w since ≤8 children and each w'≤2w. For fixed sufficiently small λ>0 Taylor yields E e^{λ G}≤1+λ Eg+ C λ² w²≤1+λ g(w)≤e^{λg(w)}, using E G≤g(w)−w²/16 and choose λ≤1/(16C) (Taylor C uniform for λ≤1). By parent independence e^{λ∑living g(w_x)} is nonnegative supermartingale. If ever killed count>N, its raw mass≥N2^{a+1}; then ∑g(w_x)≥(7/8)N2^a/2^H (since g≥(7/8)w for w≤1/2). Initial exponent ≤λ U0/2^H≤λ N2^a/(4 2^H). Ville implies P(cap overflow)≤exp(−c N2^a/2^H)≤exp(−c' L^{ε0/2}). (Use N instead of >N harmless; earlier rank comparison valid until overflow.) This improves naive polynomial cap risk.

**Central lower-tail bound.** Terminal Y in same central band has mean μ≥c U0/L≥c W/L from parity spectral lower: all seeds inside strip with source sine≥c/L regardless near endpoint. Kernel upper gives for each root at x expected central mass μ_x≤C 2^x sin(π(x−a)/D)≤C 2^{H}/L, using upper distance d_x=H−x, sin≤π d_x/D and sup_d d2^-d finite. For variance we improve crude bound using upper halfline Green. At parent x=H−d_x near upper (d_x≤L/10), expected future central additive mass from each possible child at residual time r ≤ C 2^x(d_x+1)/L uniformly in r. Indeed central band at distance cL from upper and from near-upper child; reflected SSRW tail at distance cL is ≤C(d_x+1)/sqrt(r+1) exp(−c L²/(r+1)), by binomial difference telescope; maximizing in r gives C(d_x+1)/L (when child distance exceeds sqrt r, ordinary Gaussian bound suffices; r=0 separated). Far parents use bound C2^x. Parent-level Doob increments squared bounded by C2^{2x}(d_x+1)²/L² near, C2^{2x} far. Integrated expected number of visits to x over all times in upper-killed forest ≤2d_x U0 2^-x by reflected halfline Green (lower killing only reduces). Hence
 Var Y ≤ C U0 2^H/L² ∑ d_x(d_x+1)^2 2^-d_x + C U0 2^H∑_{d_x>L/10}d_x2^-d_x ≤ C U0 2^H/L².
Independent initial root contributions Y_j≥0 satisfy ∑EY_j²=Var Y+∑μ_j²≤C U0 2^H/L² + (max μ_j)μ ≤C2^H μ/L by μ≥c U0/L. Elementary one-sided Chernoff for nonnegative independent variables via e^-tY≤1−tY+t²Y²/2 gives
 P(Y≤μ/2)≤exp[−μ²/(8∑ EY_j²)]≤exp(−c U0/2^H)≤exp(−c' L^{ε0/2}).
Thus cap and central lower both fail only superpolynomially. On success rank coupling transfers Y into monotone sine lower (Section 1) and raw mass lower. Ville handles upper frame shift except L^-A. Therefore on E_static, U≤CL except probability O(L^-20) uniformly all such recovered starts.

If J<K0 l/L, Section 2 at corresponding threshold z=ceil_parity(log₂(W/(C L d))) gives P(E_static|cloud)≤C L d L^-2 * (J_++l/L)+O(L^-20)=C l d/L². Combined with Section 3 this means every initial state with Wrel≥L^ε0 has static event conditional probability ≤C l d/L², and for J≥K0 l/L the sharper C d/L² holds even without recovery.

## 5. Recover from small Wrel in negligible time with high probability

Need bound from initial Wrel<L^ε0. We first show uniform success probability at least c>0 of reaching Wrel≥L^ε0 after t0=even nearest L^η, η=1/2 so η/2>2ε0. Normalize initial F0=0, W=Wrel≤L^ε0. Start one virtual top root but use actual full genealogy with upper killing at 1 (at x≥1). Let Y_t additive mass from this single upper-killed root at t=t0. Mean E Y_t=P_0(SSRW avoids upper 1 until t)≥c/√t by reflection (both parities). Variance O(1/t): parent at x=1−d_x≤0 has expected count at generation s ≤C 2^-x d_x/(s+1)^{3/2} by one-wall reflection from starting distance1. Future expected additive contribution for each child with residual r=t−s−1 is ≤C 2^x(d_x+1)/sqrt(r+1), since killed survival≤C distance/sqrt time. Sum parent-level squared increment expectations, with bounded family, gives
 Var Y_t ≤ C∑_{d_x≥1}2^-d_x d_x(d_x+1)^2 ∑_{s=0}^{t−1}(s+1)^-3/2 (t−s)^-1 ≤ C/t
by splitting s≤t/2 and s>t/2. Paley-Zygmund/Cauchy-Schwarz therefore P(Y_t≥c/√t)≥c'>0. All paths descend at least −t by bounded jumps; full unselected forest mass maximal <N2^{-t-1} ensures genuine retention of these paths, with failure≤W 2^{t+1}/N=exp(−cL+o(L)) by Ville.

Uniformly for these small-mass starts, let z=ceil(log₂W−log₂t+2log₂ ln(t+2)). Then P(F_t≥z)=o(1). Split initial gaps j≤M sqrt(t ln t) and deeper, M a sufficiently large constant. For shallow roots unrestricted terminal Mallein bound y=(z+j)ln2+1.5ln(t+1)≥0 gives per-root probability ≤C2^{-j-z} t^-3/2(1+j+|z|+ln t)≤C 2^{-j-z}t^-1 sqrt(ln t). Summing ≤C W2^-z t^-1 sqrt(ln t)=O((ln t)^-3/2). For deeper roots, direct unselected first moment gives per-root terminal exceedance at most 2^{-j-z} P(SSRW_t≥z+j)≤2^{-j-z} exp(−j²/(8t))≤2^{-j-z} t^{-M²/8} (z=O(lnL), so j+z≥j/2). Sum ≤C t^{1−M²/8}/ln²t=o(1). Thus selected F_t≤z with probability 1−o(1). On simultaneous genuine retention, top mass≥c/√t, and F_t≤z, Wrel(t)≥c sqrt(t)/(W ln²t)≥c L^{η/2−ε0}/ln²L≥L^ε0. Probability≥c uniformly for large L.

If initial state has Wrel<L^ε0, retry t0 blocks only while still below threshold, stop at first time τ of reaching threshold. Over K=ceil(C_A ln L) attempts, uniform failure probability ≤(1−c)^K≤L^-A for chosen A≥30. On recovery τ≤Kt0=o(L²), even. Strong Markov property at stopping time permits applying uniform conditional bound of Section 4 and 3 over remaining T−τ∼bL². Thus for these small initial states P(E_static|cloud)≤C l d/L²+L^-A too, though we will only need their small stationary probability. Stationary P(Wrel<L^ε0)≤C L^{-2+2ε0} by earlier E P2≤C L^-2 since top weight fraction ≥1/Wrel. 

## 6. Complete static upper measure

For stationary initial cloud, choose GoodBulk event that mass at x−h0∈[L/4,3L/4] ≥cW. From unconditional profile O(L^-1/2), P(GoodBulk^c)=O(L^-1/2) (fixed nonnegative Lipschitz test supported there, positive sine integral). On GoodBulk, J≥c'>0 for large L: sine bounded below on bulk, negative sine contributions above h0+L are O(l/L) since x≤log₂W=h0+L+2l, and below h0 raw weight ≤1/L². Section 3 then gives on E_static from GoodBulk, U≤C_*' outside O(L^-20) uniform probability.

On GoodBulk^c with J≥K0 l/L, condition on initial state and use Section 3's C d/L² bound. Contribution ≤C d/L² P(GoodBulk^c)=o(d/L²).
On GoodBulk^c with J<K0 l/L and Wrel≥L^ε0, Section 4 gives C l d/L²; multiply by P(GoodBulk^c)=O(L^-1/2) gives o(d/L²).
On starting Wrel<L^ε0 (any other condition), Section 5 gives C l d/L²+L^-A via recovery; multiply by stationary small probability O(L^-2+2ε0) gives o(d/L²). Thus P(E_static, GoodBulk^c)=o(d/L²), and P(E_static, U>C_*')=o(d/L²).

For nonnegative bounded continuous g with asserted support, use stationarity to write E g as terminal expectation. Insert continuous χ(u) compactly supported in positive interval, equal1 on [δ,C_*'+1], vanishing below δ/2 and above C_*'+2. Error upper bounded by ||g|| times P(E_static,U>C_*')+P(U≤δ), the first o(d/L²), the second ≤C δ d/L² from uniform adaptive bound (C) in 4365. By exact adaptive two-time law (A),
 limsup (L²/d) E g ≤ c_i e^-κb ∫ χ(u) E_{μ_i} g(Z(P),P,e^-κb u/[4(α−2)])du + C δ||g||,
 ≤ 4(α−2)c_i ∫_0^∞ E_{μ_i}g(Z(P),P,v)dv + C δ||g||.
Send δ↓0. Previously proved lower (B) matches. Compact v support makes right side finite. This proves exact static convergence. All bounds use only earlier verified dependencies and elementary forest arguments; no fine speed or unbounded test claimed.


## 7. Quantitative removal of the compact adaptive complement

The proof gives more than static equality: on every fixed compact static support (w≤w_+, |v|≤v_+), there is a fixed C_*' such that
 P(E_static, U>C_*') = o(L^-3).
Indeed the explicit exceptional terms from Sections 3–6 give, already using only original profile O(L^-1/2) for bulk and J tiny,
 P(E_static,U>C_*') ≤ C(d/L²)[L^-1/2+l L^-1/2 + l L^{-2+2ε0}] + O(L^-20),
which is o(L^-3) because d=l/L. With [4373 §8](../4373-fine-projection-order/theorem.md) ordinary J tail P(J<K0l/L)=O(l/L) and profile mean absolute error O(L^-3/5 (ln L)^{3/2}), a sharper bound is
 P(E_static,U>C_*') ≤ C(d/L²)[ L^-3/5 (ln L)^{3/2} + l²/L + l L^{-2+2ε0} ] + O(L^-20).
Also P(E_static, GoodBulk^c) obeys same bound. Thus the compact adaptive upper truncation and exceptional initial clouds are removable even at the actual L^-3 scale, not merely the l/L³ leading scale. This does not give a full L^-3 correction: finite-N compact conditional Palm kernels (including background angular projection and weighted packet tails) still need matching quantitative rates, and the lower-u limit or growing-static-support contributions require separate treatment.

This is an independent alternative to the Jensen-entropy saturation proof in [4376](../4376-exact-shrinking-static-law/theorem.md). Cold audit verified monotone rank projection, J-sensitive seam, exponential cap supermartingale, central-mass Chernoff and small-start recovery; the quantitative compact-complement bound is genuinely o(L⁻³), though a rate of the conditional Palm kernel is separate.

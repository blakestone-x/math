# Euclidean drift radial records with tangential ties: lexicographic ladder clocks and exact lattice prefactors

**Post-audit status (December 26, 2026):** Two independent cold mathematical and source reviews passed: [probability-audit.md](probability-audit.md), [prior-audit.md](prior-audit.md). Frozen original SHA-256 201417e1e5a1a70cd8ba81e49f00522e6c6bb355d048507496683eba486ac688. Candidate wording below describes pre-audit state; novelty remains provisional and no external peer review or first-priority claim is made. See [priority screen](priority-screen.md).

Candidate, 26 December 2026. Companion to good-drift finite-mean theorem exact11448B SHA4519296c98d73476b84b6cea8fe7f5fe4bcdd470b772ec5d6ef05b827f4c65ec (exact full hash as supplied in its receipt: 4519296c98d73476b84b6cea8fe7f5fe4bcdd470b772ec5f6ef05b827f4c65ec). Primary Edery–Kostinski–Berkowitz GRL38 L16403 (2011), DOI10.1029/2011GL048558, https://pages.mtu.edu/~kostinsk/records_yaniv.pdf §2 Eqs4a,b and §§14–19, specifically uses orthogonal lattice jumps with enhanced preferred coordinate direction, and observes linear count under drift numerically. Our previous good-direction theorem excludes actual Euclidean coordinate drift with tangential ties, because a step orthogonal to drift can still increase radius by a small positive amount. We now resolve that explicit case, and give a general directional random clock for asymmetric transverse laws. Positive measurement margin from previous actual maximum as in Edery–Kostinski–Majumdar–Berkowitz PRL2013 arXiv1302.0627 Eq3 also included. One-dimensional positive-drift ladder renewal and Sparre Andersen prior (e.g. Majumdar–Schehr–Wergen arXiv1206.6972), conventional multivariate CLT, martingale averaging all credited. Conventional exact radial/drift/tangential searches did not find this lexicographic radial theorem; source and earlier numerical results credited, no first-priority claim.

## 1. Statement

Let d≥2, ξ_j iid in R^d, E||ξ||^(2+ε)<∞ for some ε>0, mean μ=a e with a>0 and Euclidean unit e. Write parallel scalar Y=e·ξ, transverse vector V=ξ−Ye, hence E Y=a, E V=0. Assume covariance of V is positive definite on the (d−1)-dimensional transverse space e^⊥. No assumption of full covariance, lattice or atomlessness. Write S_j=Σξ, Y(j)=e·S_j, V(j)=S_j−Y(j)e, radial R_j=||S_j||, A_n=max_{j≤n}R_j.

For a transverse unit direction u, give the pair (Y(j),u·V(j)) lexicographic order (compare first coordinate, then second). Call u good if
 P(V(k)≠0, u·V(k)=0)=0 for every k≥1.                   (1)
These form a full surface-measure Borel set by Fubini (when d−1=1 both unit directions automatically good). For all u define L_u=first strictly lex-positive projected partial sum; H_u=Y(L_u)≥0 (may be zero), J_u=u·V(L_u). Write
 m(u)=E H_u=a E L_u, 
 κ(u)=1/E L_u.
Define p_0(u)=1 for strict ordinary records, and for δ>0
 p_δ(u)=P(H_u>δ or [H_u=δ and J_u>0]).                  (2)
The latter counts lexicographic ladder increments strictly above (δ,0), including a secondary sign for atoms at exactly δ. In particular p_0=1, not P(H_u>0); zero primary height can correspond to a genuine radial record.

Let B(t) be centered Brownian motion on e^⊥ of covariance Cov V, and U(t)=B(t)/||B(t)|| when nonzero, arbitrary unit direction otherwise. For fixed finite choices δ≥0, let N_n(δ) count ordinary strict radial records if δ=0, and records whose radial value exceeds previous actual maximum by >δ if δ>0. Then jointly on every compact time horizon [0,T], with uniform continuous-limit topology,

 (V(floor(nt))/√n, N_floor(nt)(δ)/n) 
 ⇒ (B(t), ∫_0^t κ(U(s)) p_δ(U(s)) ds).                 (3)

All positive finite moments of normalized counts and finite mixed count moments converge (bounded by T+1). For each positive δ, weak margin ≥δ has same limit as strict >δ (including atoms; special treatment of transverse equality below). For actual weak zero-margin record count, define L_u^w first lex-nonnegative partial sum; then replace κ by 1/E L_u^w in δ=0 formula. This count may differ from strict, since exact vector ties can occur. All rate statements below concern strict unless explicitly weak.

In addition, for each fixed δ≥0 the individual-time record probability converges:
 P(step n is a strict δ-radial record) → E[κ(U(1))p_δ(U(1))].      (4)
Same weak conventions as above. For δ>0 the expression is not the tail of H alone when H has atoms; the second coordinate is necessary.

Explicit series:
 κ(u)=exp[−Σ_{k≥1} P((Y(k),u·V(k))≤_lex(0,0))/k].     (5)
Weak zero instead uses strict lex-negative event inside sum. If (Y,V) is jointly invariant under (Y,V)↦(Y,−V) (transverse reflection symmetry), then for good u (5) is the constant
 κ=exp[−Σ_{k≥1}{P(Y(k)<0)+½P(Y(k)=0,V(k)≠0)+P(S_k=0)}/k].     (6)
Consequently unweighted strict count/n→κ in probability (every finite Lp), functional limit deterministic linear, and individual rate→κ. No almost-sure convergence claimed for general transverse direction proof, even symmetric. For weak zero subtract the P(S_k=0) term from exponent in (6).

## 2. Local lexicographic flattening, including positive margin atoms

Write current point x=b e+z with z transverse. Consider a deterministic sequence x_i for which b_i→∞, ||z_i||/b_i→0, ||z_i||→∞, and z_i/||z_i||→u good. For fixed displacement y=y_∥ e+w, compare
 ||x_i+y||²−||x_i||²=2 b_i y_∥+2 z_i·w+||y||².
If y_∥≠0 sign eventually that of y_∥, since z_i=o(b_i). If y_∥=0,w≠0 and u·w≠0, sign eventually that of u·w since z magnitude diverges. If y=0, difference exactly zero. By (1) this holds a.s. for all countably many partial displacements y=S'_k of a fresh path. Thus strict radial exit T_{x_i}=inf{k:||x_i+S'_k||>||x_i||} equals L_u eventually a.s. on the same fresh-path coupling; L_u finite since any strictly positive primary partial sum is lex-positive, and projected positive drift guarantees finite first strict exit. The same holds for weak exit vs L_u^w.

On that path radial overshoot at exit tends to y_∥ from expansion or difference of squares divided by sum of radii, since x_i/||x_i||→e, b_i→∞. At lex exit y_∥≥0; zero values are allowed. For positive δ, if y_∥≠δ, strict/weak H_{x_i} comparison settles by this limit. If y_∥=δ, compare to δ after squaring (radii positive):
 ||x_i+y||²−(||x_i||+δ)²
 =2 z_i·w+||w||²+2δ(b_i−||x_i||).
Here b_i−||x_i||=−||z_i||²/(b_i+||x_i||)=o(||z_i||). For w≠0, generic u ensures nonzero second dot, so sign eventually exactly sign u·w. If w=0, expression strictly negative for z_i≠0, as δ>0. Thus strict and weak positive radial margin indicators both converge pathwise to lex increment > (δ,0), with no exception at primary atoms. For δ=0 at strict actual exit the indicator always1, including lex zero-primary height; do not compare to H>0.

Uniform integrability: for x direction close e, use support covector x/||x|| with positive projection drift bounded below. First radial exit ≤ first strict positive projected ladder (weak also ≤strict). The uniform truncation positive-jump argument in good-drift companion §2 shows ET≤C, and final-jump domination yields P(H_x>v)≤C P(||ξ||>v) (adjust harmless constants) and hence uniform p-moment for p=2+ε. For lex L_u≤first strict positive primary exit, uniform EL finite, H_u≤||ξ_{L_u}|| by last primary increment since previous primary≤0 at a strict lex ladder. Thus same tail bound and moments. Wald gives E H_u=a E L_u (also weak), bounded above and away from0 uniformly: a EL_u≥a; for actual radial H_x can alternatively use one-step positive support jump to get uniform positive expected height. These estimates and the fresh-path convergence give
 E H_{x_i}→m(u),   E[margin indicator from x_i]→p_δ(u).
For u_i→good u, finite path lex comparisons stabilize in secondary sign and primary exact equality, with same zero handling; then L_{u_i}=L_u eventually and H,J signs for threshold settle (if V=0, exact second zero). Uniform integrable bounds show m(u_i)→m(u) and pδ(u_i)→pδ(u); thus both bounded Borel functions continuous at every good u. Consequently convergence estimates above are uniform near any compact C0 of good directions once b and ||z|| sufficiently large and ||z||/b sufficiently small. If uniformity failed, choose counterexample sequence approaching C0 with b,||z||→∞ and ratio→0, pass subsequence to u∈C0, contradiction. Same conclusions for weak L and mean.

## 3. Series and source axis symmetry

For fixed u let scalar projected increment Y+h u·V, h>0. It has mean a. Strict ladder time L_h converges a.s. to L_u as h↓0, by finite-path lex comparisons: if primary nonzero sign fixed, otherwise secondary sign exactly, exact double zero neutral. For all h≤1, by Rosenthal for p=2+ε (or smaller p>2), E|Σ_{j≤k}(Y_j+h u·V_j−a)|^p≤C k^(p/2). Thus
 P(L_h>k)≤P(Σ(Y_j+h u·V_j)≤0)≤C k^−p/2.
Summable tail gives EL_h→EL_u and same weak version. Generalized scalar Sparre Andersen gives EL_h=exp Σ P(scalar sum≤0)/k for strict, strict negative inside sum for weak. The uniform summable majorants and stabilized comparison give (5). This derivation avoids needing a separate Sparre Andersen theorem for ordered groups. Under transverse reflection conditional symmetry, for each k, on Y(k)=0,V(k)≠0 the sign u·V(k) equally likely ± and never zero at good u, yielding (6). Exact vector zero contributes to lex-nonpositive but not lex-negative, explaining weak variant.

## 4. Calendar occupation and marked height measure

SLLN pathwise uniformly on fixed compact times gives S_floor(nt)/n→t μ and A_floor(nt)/n→at. In particular actual radial record times τ_i→∞, radii r_i→∞, and x_i=S_{τ_i} eventually has b_i→∞, x_i/||x_i||→e, transverse ratio ||z_i||/b_i→0, by SLLN along record times. Absolute transverse magnitude need not diverge at all these times; this is why we use calendar occupation. Set u_j=V(j)/||V(j)|| when nonzero and arbitrary otherwise.

Donsker gives V(floor(nt))/√n⇒B(t) jointly with the deterministic radial linear limit. Work in a representation with uniform path convergence. Define calendar measure π_n=(1/n)Σ_{0≤j≤nT} δ_(j/n,u_j). Since for each deterministic t>0 B(t) has a nonsingular Gaussian density in transverse space, its direction has AC surface law and P(B(t)=0)=0. Fubini gives zero Lebesgue time for zero points and bad directions. Truncate away from scaled transverse norm≤η; then direction map continuous uniformly, Riemann sum or step-path integration against time dt gives weak π_n⇒π(dt,du)=dt δ_{U(t)}. Lost mass bounded in limsup by time spent with ||B(t)||≤2η, vanishing as η↓0. This is a deterministic continuous mapping argument under coupling. In particular Eπ finite and concentrated on good u. For any small η choose deterministic compact C0⊂good with Eπ([0,T]×(M\C0))≤η by finite Borel measure regularity.

Similarly define marked height measure at new records ν_n=(1/n)Σ_{τ_i≤nT} (r_i−r_{i−1}) δ_(τ_i/n,u_{τ_i}). Its time marginal is d(A_floor(nt)/n)⇒a dt. The same cutoff and uniform path convergence prove ν_n⇒aπ jointly: small transverse norm contribution bounded via Portmanteau on closed time set ||B(t)||≤2η and limit a dt. Use deterministic tests, same coupling, no independence needed. The previous record times τ_{i−1} have maximal gap to τ_i divided by n tending0 almost surely (including initial and terminal gaps). Indeed A_floor(nt)/n is constant between records and uniformly approaches strictly increasing at, so any gap of fixed length in scaled time would violate that convergence. At initial and terminal also flat interval argument. Consequently B path uniform continuity and Donsker imply
 sup_{τ_i≤nT} ||V(τ_i)−V(τ_{i−1})||/√n→0 in probability.
Thus replacing new mark u_{τ_i} by previous direction u_{τ_{i−1}} in ν_n gives same weak limit aπ: away from small transverse norms directions close uniformly, and small-norm height mass negligible as just shown. Denote old-mark measure by ~ν_n. At weak record times where height increment zero same argument still valid; gaps are no bigger than strict gaps. No assertion that transverse lattice directions themselves always good.

We also need unweighted counts of bad old directions. These old times are distinct integer calendar indices (one prior epoch per subsequent epoch). Thus for closed D⊂sphere, their number divided by n through time nT is at most π_n([0,T]×D). Likewise count of old |V|≤R fixed is at most full calendar count of those times, whose fraction tends0 in probability by Donsker cutoff ||V||/√n≤R/√n and Brownian zero-time argument. For D complement of ζ-neighborhood of compact C0, D closed and outside C0, Portmanteau upper bound π(D) with E≤η. Arbitrarily large b and small ratio hold for all late old record times pathwise by SLLN; finite early prefix negligible. Hence all conditions for local approximation §2 fail at only arbitrarily small fraction of record times in probability, after choosing large R and good compact C0. This crucial bound uses calendar count, not lower height bound for zero-height lex records.

## 5. Count clock and positive margin

At record filtration τ_i, H_i=r_i−r_{i−1} has conditional law H_{old point}. Conditional marks for positive δ are likewise from fresh exit. Define X_i=H_i or h(u_old)H_i, where h(u)=pδ(u)/m(u) bounded, and for δ=0 h=1/m. For old direction x/||x|| not yet near e set X_i=0 by predictable restriction; only finitely many exclusions a.s. SLLN for martingale differences with uniform second moment follows from conditional p moment in §2 (or finite-mean truncation proof in good-drift companion), yielding cumulative errors o(k) a.s. uniformly up to k terms, and for bounded record indicators same. Since number of records through nT≤nT, errors divided by n→0 uniformly. Conditional expectation difference is 
 E[mark_i|past]−h(u_old) E[H_i|past],
where mark_i=1 for ordinary count, or positive δ status. It is bounded uniformly for good drift neighborhood, tends uniformly to0 whenever old parameters approach good compact C0 with b,||z|| large, ratio small, by §2. The calendar occupation bound §4 controls remaining bad old contribution by arbitrarily small fraction in probability; finite early excluded terms negligible. Therefore uniformly in time on [0,T],
 (N_floor(nt)(δ)/n)− ∫_[0,t] h(u) ~ν_n(ds,du)→0 in probability.
Function h bounded and continuous π-a.e.; ~ν_n⇒aπ jointly with transverse path. Its weighted measure tends to a h(U(t))dt, atomless, so cumulative uniformly. Because m=a EL, this is (3). For weak zero use weak filtration and h=1/m^w, same proof. For every fixed positive δ weak/strict mark local comparisons share same limit (section2), so both included. Finite δ lists joint by finitely many errors, bounded all count moments automatically. No uniform margin statement across arbitrary atom discontinuities needed.

If transverse reflection holds, κ(u) constant at good u, so unweighted limiting clock κt deterministic, convergence in probability and Lp (uniform compact time). No almost-sure assertion from Donsker occupation.

## 6. Individual-time rate proof

Use the reversed iid partial displacement R_{n,k}=S_n−S_{n−k}, 1≤k≤n. Strict ordinary record at n iff for all k radius decrement ||S_n||−||S_n−R_{n,k}||>0; for strict margin δ replace 0 by δ (weak version ≥). For fixed K, joint distribution of first K reversed increments and V(n)/√n converges to independent iid increment list and centered nonsingular Gaussian G on e^⊥ of covariance Cov V: split off last K increments from earlier iid sums, contribution /√n negligible. Also S_n·e/n→a and ||V(n)||/n→0. Thus for fixed K, the current point x=S_n has b→∞, ||z||→∞ in probability, ratio→0, transverse direction→G/||G|| jointly independent of finite reversed list. Generic-good directions hold a.s. for G. By a finite-list coupling or continuous sign stability as in §2, comparison for each fixed k settles to lex (R_{n,k,parallel},u·R_{n,k,perp})>(δ,0). Indeed comparing decrements, square after ||x||−δ positive eventually:
 ||x||−||x−y||>δ iff 2 x·y−||y||²>2δ||x||−δ².
When y_parallel=δ the difference is 2 z·w−||w||²+2δ(b−||x||), same leading tangent sign; w=0 and δ>0 makes it strictly negative, and δ=0 with y=0 exact equality (weak counts, strict not). For primary difference nonzero sign matches, likewise as before. Thus probability that all k≤K comparisons hold tends to expected probability, over independent Gaussian direction, of all K lex partial sums above (δ,0) (weak zero ≥).

Uniform removal of large k: for sufficiently small fixed η>0, event
 ||R_{n,k}−k a e||≤η k for every K≤k≤n
has probability at least 1−P(sup_{k≥K}||S_k−k a e||/k>η), by joint reversal equals forward iid partial sums through n, and latter tail probability→0 by SLLN. On this event also x=S_n=na e+O(η n). For K≤k≤n, write y=ka e+O(η k), yielding
 2 x·y−||y||²≥a² nk−C_a η nk≥(a²/2) nk
for η chosen small; main term a²(2nk−k²)≥a²nk, error uniform n,k. Denominator ||x||+||x−y||≤C_a n. Accordingly radius decrement ≥c_a k>δ whenever K chosen large for fixed δ. This handles all steps beyond K regardless of tangent ties. Sending n→∞ then K→∞, limit actual record probability equals
 E_u P((Y(k),u·V(k))>_lex(δ,0) for every k≥1),
with weak zero ≥ variant and same positive-margin weak/strict limit.

To identify this probability, use ordinary projected vector pair in lex order for fixed u. Translation-invariant order ensures strict record epochs are a renewal process of iid ladder epochs and accompanying iid vector increments (strong Markov), with EL_u finite. A reward at an epoch is indicator lex ladder increment > (δ,0) (ordinary strict δ=0 reward always1). Renewal-reward SLLN gives total count/n→pδ(u)/EL_u a.s.; prove directly by SLLN of iid epochs and rewards, number of epochs inverse of partial epoch sums. Counts≤n, expectation same limit. Reversing increments at time j shows probability of lex δ-record equals q_j=P(all first j partial sums>_lex(δ,0)), because all previous pair values below current by lex increment > threshold. q_j decreases to infinite survival probability. Cesàro average of q_j equals expected reward count/n, hence limit q∞=pδ/EL. For weak zero use weak lex ladder renewal, q_j event ≥0. Applying this for each u proves (4) without any assumed independence between actual radial record events. This also proves the individual-time rate even when the transverse clock in (3) is random.

## 7. Concrete EKB axis-biased nearest-neighbor lattice

Original source Eq4a,b with drift parameter 0<ε<1 in d≥2 and unit steps chooses +e along one coordinate with probability p_+=(1+ε(2d−1))/(2d), −e with p_-=(1−ε)/(2d), and each other signed basis direction with p_- as well. Then mean a=ε, transverse covariance positive definite, and transverse reflection symmetry. Write R=Σ_{k≥1}P(S_k=0)/k. Projection to drift axis is one-dimensional lazy biased nearest-neighbor walk with strict ladder height identically1 and mean epoch 1/ε by Wald. Its strict projected record rate ε is classical. Compare projected strict nonpositive sum probability P(Y(k)≤0) to lex nonpositive probability in (6): difference ½P(Y(k)=0,V(k)≠0). Thus exact radial unweighted constant
 κ=ε exp[½ Σ_{k≥1} P(Y(k)=0,V(k)≠0)/k]
   = (ε/√p_+) exp(−R/2).                                   (7)
For the second equality, projection zero-return series equals −log p_+. A direct derivation: if p0=1−p_+−p_-, and t∈(0,1), factor
 1−t[p0+p_+ e^{iθ}+p_- e^{−iθ}]
 = A(t)(1−r_+(t)e^{iθ})(1−r_-(t)e^{−iθ}),
 A(t)=[1−t p0+√((1−t p0)^2−4t² p_+p_-)]/2,
 r_±=t p_±/A(t)∈[0,1).
A(t)≥t p_+ strictly for t<1 (evaluate quadratic at t p_+: t p_+(t−1)<0, between roots; hence upper root larger), similarly r_-<1. Average of log modulus over θ annihilates log factors by their convergent Fourier series; expanding original log for t<1 gives Σ t^k P(Y(k)=0)/k=−log A(t). As t↑1, A→p_+ since p_+>p_-, giving desired formula by monotone convergence. R finite by drift moment bound or same projected return domination. Since d≥2 has nonzero tangential return-projection possibilities (already k=1), κ>ε. This displays why treating all radial records as ordinary projected strict records gives wrong prefactor for literal source lattice. Weak radius zero-margin rate instead κ exp(R).

For every fixed 0<δ<1, (2) reward exactly H_u=1: at lex first exit primary coordinate either0 or1 because preceding primary≤0 and step≤1. Hence pδ=E H_u=a EL_u, and κ pδ=a=ε. For δ=1, the only possible primary 1 exit uses axial +1 from previous primary0 with previous secondary≤0; secondary unchanged, so lex reward > (1,0) never occurs. For δ>1 impossible as well. Thus fixed measurement-margin strict or weak positive limit rate is exactly ε for δ∈(0,1), and0 for δ≥1, whereas unweighted strict rate κ>ε. This includes atom threshold δ=1 and explains a discontinuity at δ=0 due to tangential record overshoots vanishing. Individual-time limit same by (4). At ε=1 all steps +e, radius increases by1 every time; deterministic strict zero count rate1, strict positive margin <1 rate1 and ≥1 rate0, weak threshold exactly1 rate1. This degenerate case lies outside nondegenerate transverse covariance theorem; keep its separate obvious convention distinction. At ε=0 centered theorem applies, different √n scale.

## Scope
Euclidean nonzero drift, transverse covariance positive and finite (2+ε)-moment, arbitrary asymmetric lattice or continuous laws. Exact limit random Brownian-direction clock, deterministic under transverse reflection, exact original EKB biased unit lattice prefactor and margin rates (strict and weak), individual-time rates. General arbitrary norms with ties at drift direction and higher-order fluctuation CLT are outside scope. Earlier finite-mean good-direction result applies broader norms but explicitly excluded these tangent ties. No empirical transport guarantee or first-priority claim.

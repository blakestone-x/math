# Infinite-mean generalized Lévy walks: nonlinear stable-gap path limit, exact outer tail and moment convergence

Internally audited companion to [the finite-mean rare-event manuscript](README.md). This is a distinct bulk regime, not an additional named solution count.

## 1. Source, prior and theorem

Use VBB's published Eq. (5) and Discussion: Vezzani–Barkai–Burioni, Scientific Reports 10,2732 (2020), DOI https://doi.org/10.1038/s41598-020-59187-w, arXiv1908.10975, full published source https://pmc.ncbi.nlm.nih.gov/articles/PMC7026067/. Their infinite-mean regime α<1, α<2ν has nonuniversal bulk dependent on the nonlinear intra-flight parameter η (source bulk discussion Fig.2d). This note gives its full random path law and far-tail constant.

Classical prior: coupled CTRW joint stable clock/jump limit (Becker-Kern–Meerschaert–Scheffler, Ann. Probab. 2004, DOI10.1214/009117904000000595), Magdziarz–Scheffler–Straka–Żebrowski, *Limit theorems and governing equations for Lévy walks*, arXiv https://arxiv.org/abs/1408.1737, SPA125 (2015)4021–4038, already proves the continuous ballistic functional limit ν=η=1. Teuerle–Żebrowski–Magdziarz, J.Phys.A45 (2012)385002, DOI https://doi.org/10.1088/1751-8113/45/38/385002, and Magdziarz–Teuerle–Żebrowski, *Scaling limits of overshooting Lévy walks*, Acta Phys. Pol. B43 (2012), give coupled wait-jump/overshooting models including nonlinear power dependence of jumps, not the exact finite-η ramp here. This note uses the classical marked point-process limit directly, not a novel generic CTRW theory. Prior VBB predicts outer tails; Albers–Radons arXiv2202.11653 generalized d-dimensional MSD and divergence specializations; Bera et al., *Complete decomposition of anomalous diffusion in variable speed generalized Lévy walks*, arXiv https://arxiv.org/abs/2512.16073, Phys.Rev.E113,064124 (12 June 2026), DOI https://doi.org/10.1103/jzwq-xymr, studies same nonlinear model's velocity correlations and anomalous-diffusion phases, including MSD. Exact ordinary ballistic theorem and previously known MSD/outer-tail predictions must be credited, provisionally distinct nonlinear finite-η continuous path theorem, strict moment convergence and exact limit-law tail constant. Indexed specialist/current searches for generalized nonlinear functional limit found these related results but no exact broad theorem; priority not settled. Exact source searches and current specialist searches found no matching full nonlinear limit theorem beyond the credited prior; not an exhaustive search.

Let τ_i>0 iid, Fbar(T)=P(τ>T) regularly varying of index −α, 0<α<1. Let C_i bounded iid R^d vectors of norm≤K, mean zero, independent of durations. Fix η>0 and ν>α/2. With S_0=0, S_i=Σ_{j≤i}τ_j, define
 X(t)=Σ_i C_i τ_i^(ν−η)min{(t−S_(i−1))_+,τ_i}^η.
All finite-time paths are continuous. Put Z_T(s)=X(Ts)/T^ν, 0≤s≤1. Write n_T=1/Fbar(T), not necessarily integer.

Take a Poisson point process of (u,v,c) in [0,∞)×(0,∞)×R^d with intensity du αv^(−α−1)dv Law(C)(dc). Let D(u)=Σ_{u_j≤u}v_j, a strictly increasing driftless α-stable subordinator with Laplace exponent Φ(q)=Γ(1−α)q^α. Set y_j=D(u_j−). The limit path is the following uniform sum (convergence specified below):
 Z(s)=lim_{δ↓0} Σ_{j:v_j>δ, y_j≤1} c_j v_j^(ν−η) min{(s−y_j)_+,v_j}^η,   0≤s≤1.       (1)
This constructs a continuous modification by a uniform limit in probability, with almost sure uniform convergence along dyadic δ. It describes all macroscopic flights, not just the largest. Then

 Z_T ⇒ Z in C([0,1],R^d), with uniform norm.                               (2)

The same theorem holds on every compact time interval, coherently using the same infinite Poisson process. It entails the scaling exponent ν, a ν-self-similar limit process by stable scaling, arbitrary centered bounded angular distributions and all finite-time nonlinear flight exponents.

Let β=α/(ν−η) if ν>η, β=∞ otherwise. For every 0<q<β, the terminal q-moments and sup-norm q-moments converge in (2). If ν≤η, this covers all positive q. If ν>η and P(|C|>0)>0,

 P(|Z(1)|>R) ∼ P(||Z||∞>R) ∼ K_* R^−β,
 K_* = E|C|^β B(α,ηβ+1)/[Γ(α)Γ(1−α)] >0.                       (3)

Thus the limit has exactly finite positive moments q<β, also infinite at equality q=β. The finite-time moment at equality may be finite or infinite depending on the slowly varying duration tail, but its normalized limit is infinite by weak convergence and nonnegative truncation. For q>β finite-time moment already diverges if C nonzero. If ν≤η then no power-tail assertion, but all positive moments of the limit are finite.

## 2. Uniform operational-time cutoff and marked point-process convergence

Let J_T=1+max{j:S_j≤T}, including the next start at an exact endpoint. Since
 P(S_j≤T) ≤ e(E e^(−τ/T))^j ≤ e exp(−(1−e^−1)jFbar(T)),
there are constants C,c>0 uniform in sufficiently large T such that P(J_T>Mn_T)≤C e^−cM (M≥1), accounting for integer parts. In particular U([0,T])=E J_T≤C n_T. For fixed M>0, the marked point process {(i/n_T,τ_i/T,C_i):i≤floor(M n_T)} converges on sets bounded away from duration zero to the PPP restricted to 0≤u≤M. This is the usual triangular independent rare-point limit: for continuous compactly supported nonnegative test g, product Laplace functional with factors 1−E(1−e^−g) has maximal term O(1/n_T), Riemann-sum log limit the displayed intensity by regular variation, and extends to bounded duration-above-threshold regions by truncating at large v (expected tail O(MH^−α)). Mark law independent.

The associated start locations of retained flights v>δ also converge jointly, for any fixed δ>0, to D(u_j−), not to the sum of only the retained durations. To justify this, temporarily compute starting locations using only jumps v>h with h∈(0,δ). There are finitely many such points within M almost surely; their temporal order and marks/size converge jointly by the PPP limit (no temporal ties, no fixed duration boundary atoms). The difference in any prelimit true start from this truncated start is at most Σ_{i≤floor(M n_T)} (τ_i/T)1_{τ_i≤hT}; its expectation has limsup ≤CM h^(1−α) by Karamata. The corresponding omitted stable-clock mass has expectation M α h^(1−α)/(1−α). Thus a converging-together argument as h↓0 gives true starts jointly. Very large durations can be capped at H for the convergence argument, with the probability of any exceeding H at most O(MH^−α), then H↑∞. This verifies joint start/duration/mark convergence without a discontinuous inverse mapping. For each fixed δ and M, the finite sum of paths Ψ(y_i,v_i,c_i)(s)=c_i v_i^(ν−η)min{(s−y_i)_+,v_i}^η, for all operational starts i≤floor(M n_T) with v_i>δ, converges in C uniformly in s∈[0,1]; this map is continuous in finite lists with v bounded away from zero. Starts beyond 1 have zero contribution and need no indicator.

## 3. Small flights and stable limit construction

For a fixed M, small prelimit flights v_i=τ_i/T≤δ have centered independent increments Y_i=C_i v_i^ν 1_{v_i≤δ}. Their maximal partial sum on the first floor(Mn_T) indices has second moment bounded by C M n_T E[(τ/T)^(2ν)1_{τ≤δT}], limsup ≤CM δ^(2ν−α). At physical s the omitted partially completed flight contributes at most Kδ^ν beyond these partial sums; exactly one flight is partial. Thus the norm of the entire omitted continuous path (restricted to first floor(M n_T) flights) tends to zero uniformly in probability after T→∞, δ↓0. For large M, full physical path equals the finite-operational-cutoff version except event J_T>floor(Mn_T) with probability Ce^−cM.

For the limiting stable subordinator, D(M) has Laplace E e^−qD(M)=e^−MΓ(1−α)q^α. Hence P(D(M)≤1)≤e^q e^−MΓ(1−α)q^α; D(M) eventually exceeds 1 a.s. For any 0<h<δ and finite M, the marked sum over h<v_j≤δ, u_j≤u≤M is a centered square-integrable martingale in u with second moment at M bounded by
 M E|C|² ∫_0^δ α v^(2ν−α−1)dv = C M δ^(2ν−α).
The compensation is zero because E C=0; finite truncation has no ambiguity. At a given physical time s, the completed contributions are a prefix of the chronological jumps because D is strictly increasing; there is at most one partial contribution, bounded by Kδ^ν. Thus maximal L² control of the difference of the finite continuous sums at cutoffs h,δ is at most C(M+1) δ^(2ν−α) for δ≤1. This shows C([0,1]) convergence in probability as δ↓0, and almost sure convergence along dyadic cutoffs: use summable expected norms of consecutive dyadic differences by Cauchy–Schwarz. The limit is continuous by completeness and uniform convergence. These limits agree for increasing M whenever D(M)>1, defining a coherent global process; operational-time endpoints M coincide with a jump with probability zero for deterministic M. The pair (δ, M) approximation above gives (2) by taking T→∞ first with fixed M,δ, then δ↓0, M↑∞. Identical arguments on [0,H_phys] give projectively consistent limits.

Stable time/size scaling is exact: replacing v_j by a v_j and u_j by a^α u_j preserves the intensity, and multiplies D by a. Since Ψ(ay,av,c)(as)=a^ν Ψ(y,v,c)(s), all path laws obey Z(a·) =_d a^ν Z(·). This limit generally retains η, because the interpolation within each stable jump gap depends on η.

## 4. Completed-background moments and uniform integrability

We prove uniform bounds on all polynomial moments of the completed-background path, despite the infinite mean of τ. For a path observed through time 1 in scaled units, let the completed-background path retain only flights whose entire duration ends by time 1, with the actual ramps kept during those flights and constant afterward. There is at most one additional flight (the one straddling the endpoint); its partial path has sup equal to its terminal magnitude. Exact endpoint renewals cause no issue (additional zero path). Given the whole duration sequence, the completed marks remain independent centered bounded vectors. The squared weight sum for completed normalized displacements is at most
 V_T=Σ_{i≤J_T} (τ_i/T)^(2ν) 1_{τ_i≤T}.
For a finite deterministic list of independent centered bounded vectors with weights a_i≥0, Hoeffding's lemma and the exponential-supermartingale maximal inequality applied coordinatewise give E(max_prefix|Σ a_i C_i|^r | durations)≤C_{r,d,K}(Σ a_i²)^(r/2) for every r>0 (optimize the Gaussian tail in each coordinate and integrate). The continuous within-flight background norm is no larger than the maximum prefix norm plus K, since all completed durations ≤1 after scaling. (It is also bounded by the endpoint maximum by convexity of each line segment.) It suffices to bound E V_T^r for arbitrary r>0.

For deterministic m=floor(M n_T) with M≥1, the iid summands W_i=(τ_i/T)^(2ν)1_{τ_i≤T} lie in [0,1] and have E W_i≤C/n_T by Karamata 2ν>α. For each integer k≥1, expand the k-th power of Σ W_i by index coincidences: E W_i^j≤E W_i; grouping by number l of distinct indices yields E(Σ_{i≤m} W_i)^k≤C_k Σ_{l≤k}(m/n_T)^l≤C_k(1+M)^k. Smaller real powers follow by Jensen. On each dyadic event 2^j n_T<J_T≤2^{j+1}n_T, V_T bounded by the corresponding deterministic sum (round up), so Cauchy–Schwarz and exponential count tail imply the restricted r-moment ≤C_r(1+2^{j+1})^r e^−c 2^j/2. Sum over j and include J_T≤n_T to obtain uniform finite moments of V_T of every fixed order. Thus completed-background path norms have all polynomial moments uniformly bounded, independent of η.

The unfinished normalized flight norm is at most K for τ/T≤1, and at most K max(1,(τ/T)^(ν−η)) otherwise. For H≥1,
 P(τ_{J_T}/T>H) ≤ EΣ_{i:S_(i−1)≤T}1_{τ_i>HT}
 = U([0,T])Fbar(HT) ≤ C Fbar(HT)/Fbar(T).
The first inequality is valid also when the last start is exactly at T. The equality follows from independence of current duration and its start, not from independence of J_T. Potter implies bound C_ε H^(−α+ε) uniformly in large T. Consequently all q'<β have uniformly bounded q'-th unfinished moments; if ν≤η the unfinished amplitude is uniformly bounded. Combining background and unfinished norms, for each q<β choose q<q'<β (or any larger q' if β=∞). Uniform integrability and (2) prove convergence of both terminal and sup q-th moments.

For the stable limit, completed background consists of jump intervals ending before (or at) 1. Its path norms likewise have all moments. Conditional on all duration marks and operational times, direction marks are independent, so the same weighted maximal bound extends from finite truncations by Fatou and the uniform convergence. The relevant squared weight sum is at most Σ_{u_j≤E(1), v_j≤1}v_j^(2ν), E(1)=inf{u:D(u)>1}. For deterministic M the sum of these bounded Poisson weights has all integer moments bounded by C_k(1+M)^k: its cumulants of every order l are M∫_0^1 αv^(2ν l−α−1)dv, finite because 2ν>α. Combine with the exponential E(1) tail established above, again by dyadic Cauchy–Schwarz. This proves the stable completed-background bound without assuming independence between inverse time and earlier jump sizes.

## 5. Exact outer tail of the infinite-mean scaling limit

A driftless stable subordinator crosses level 1 by a unique gap jump almost surely. Here is a direct verification avoiding assumptions about an arbitrary inverse: the potential measure ∫_0∞ Law(D(u))du has Laplace transform 1/[Γ(1−α)q^α], hence density U_α(dy)=y^(α−1)dy/[Γ(α)Γ(1−α)]. By Poisson compensation the expected number of jumps with D(u−)<1<D(u−)+v is
 ∫_0^1 U_α(dy) ∫_(1−y)^∞ αv^−α−1dv
 = B(α,1−α)/[Γ(α)Γ(1−α)] =1.
There can be at most one such jump by monotonicity, so it exists a.s. The duration v equals exactly a stable jump size, and the mark c remains independent of the crossing event. Compensation is valid for the predictable start D(u−); for deterministic u the distribution equals that of D(u). Zero probability of exact endpoints also follows from this strict-crossing identity.

For ν>η put a=ν−η>0 and β=α/a. The crossing-flight terminal absolute magnitude is Q=|C| v^a(1−y)^η. Its sup magnitude equals Q. For R>K, the condition v>(R/(|c|(1−y)^η))^(1/a) already implies v>1−y, since R>K≥|c|(1−y)^ν. The precise compensation formula therefore yields for all R>K,

 P(Q>R)
 = ∫_0^1 U_α(dy) E∫_{v>(R/(|C|(1−y)^η))^(1/a)} αv^−α−1dv
 = R^−β E|C|^β ∫_0^1 (1−y)^(ηβ)U_α(dy).
Interpret zero marks as zero contribution. The beta integral gives K_* in (3). If C is nonzero with positive probability, K_*>0. Let Q_bg be the sup norm of the completed-background path. The full terminal absolute magnitude and the full path sup both differ from Q by at most Q_bg, by the triangle inequality for norms. All moments of Q_bg are finite by §4. For fixed ε∈(0,1), sandwich either tail at R between P(Q>(1+ε)R)−P(Q_bg>εR) and P(Q>(1−ε)R)+P(Q_bg>εR). The background error is o(R^−β), by Markov with an exponent >β. Taking R→∞ then ε↓0 proves (3), no independence of Q_bg and Q needed. If ν≤η, Q≤K: when v>1, v^(ν−η)≤1; when v≤1 the elapsed fraction≤v and full displacement≤K v^ν. Thus all moments of Z finite by the background bound. For β<∞ limit moments at or above β diverge by (3), and convergence in distribution yields normalized prelimit divergence via bounded continuous truncations. For q=β the finite-T moment may or may not be finite according to Eτ^α; q>β is automatically infinite if C nonzero (first flight alone). This does not claim uniform two-variable outer tails in T,R or a pointwise density asymptote.

## 6. Second moment sanity check and prior overlap

When β>2, the exact limiting terminal second moment is obtained independently from compensation and centered marks. Conditionally, cross terms vanish; use conditional square-summability for completed path and integrability of crossing. The Rayleigh-like direction covariance need not be isotropic: replace E|C|² by E CC^T for the matrix identity. The scalar result is

 E|Z(1)|² =
 E|C|² α Γ(2ν−α+1)/[Γ(1−α)Γ(2ν+1)]
 × [1/(2ν−α)+1/(α−2(ν−η))].

Indeed completed and ongoing integrals over duration conditional on start y are respectively α(1−y)^(2ν−α)/(2ν−α) and α(1−y)^(2ν−α)/(α−2(ν−η)); integrate against U_α on [0,1]. This is consistent with existing MSD theory (Albers–Radons and later variable-speed studies) and not a first claim for the MSD. The added path theorem and moment/UI argument derive the law directly, including singular or anisotropic marks, without densities or asymptotic inversion.

No assertion of the Gaussian/subordinated Gaussian regime 2ν≤α, boundary α=1, eta=0 or eta=infinity (discontinuous paths), dependent marks, or sharp simultaneous T,R→∞ rare tails. Scope is α∈(0,1), 2ν>α, finite η>0, all fixed d. Two independent cold mathematical/source audits passed; external review and priority remain provisional.

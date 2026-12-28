# Cifani–Flandoli–Marino: exact stable and Brownian tracer laws, corrected finite-variance scaling

Two independent internal mathematical audits passed after the exact source Eq. (7) normalization correction. External review and priority remain provisional. No actual turbulent-fluid validation; mathematical tracer model only.

## Sources and priority

Paolo Cifani, Franco Flandoli, Lorenzo Marino, *Anomalous diffusion properties of stochastic transport by heavy-tailed jump processes*, arXiv:2602.21097v1, https://arxiv.org/html/2602.21097, Sect.2 Eq.(3),(5), Conjecture1, Conjecture2 and Remark Eq.(6),(7). Published CNSNS DOI10.1016/j.cnsns.2026.110070, https://www.sciencedirect.com/science/article/pii/S1007570426004296, publisher abstract confirms numerical study; publisher full text blocked by web retrieval, so exact statements below attributed to directly inspected preprint v1, not asserted unchanged in final inaccessible text. MathDB source question exact https://mathdb.com/p/o18bd621fc53/diffusive-limit-conjecture-for-stochastic-transport-by-heavy labels unresolved and displayed no posted solutions at direct search excerpt.

Mandatory prior Dejun Luo–Feifan Teng, *Eddy viscosity by Lévy transport noises*, arXiv:2510.13463v2 (Oct14 2026), https://arxiv.org/html/2510.13463, §1.2 cylindrical bounded-jump pure Lévy noise, Eq.(1.10),(1.11) explicit shear flow map x+tσ(x), §1.3.1/3.2 deterministic heat limit for random linear transport with small Fourier coefficients, plus Euler→Navier–Stokes. This exact Marcus geometry and finite-variance transport limit machinery are prior. Our results are single tracer path J1 with infinite jump variance and exact amplitude/normalization classification, including J2/J3 nondegenerate scaling corrected from source. Source itself credits Luo–Teng for J2 related theoretical result. Their later arXiv:2612.22105 Luo–Tang–Teng white-noise Euler limits also distinct. No claim novelty of generic martingale FCLT, stable generator, Nash inequality, or shear identity. Flandoli–Russo Gaussian-memory and Cifani–Flandoli numerical fBm arXiv2506.08068 distinct.

Direct current WRS (13,749 works/13,943 versions) exact 2602.21097 and Cifani query zero; Diderot 330-paper Cifani zero; live blakestone-x/math exact ID zero; indexed Luminary/TruReturing and broad conventional same-author/source searches no same theorem. Provisional priority, final independent registry gate recommended.

## 1. Exact source model and theorem

Let α∈(1,2), η→0, K_η={k∈Z²:1/(2η)≤|k|≤1/η}, N=N_η=|K_η|∼3π/(4η²), K^+ picks one from each pair ±k (source first nonzero positive). Let e_k=k^⊥/|k|, σ_k(x)=√2 cos(k·x)e_k for positive k, √2 sin(k·x)e_k for negative k. Signs of negative index irrelevant by symmetric noise. Independent identical scalar symmetric pure-jump Lévy processes Z^k, standard symmetric α-stable with characteristic exponent −|ξ|^α in J1; fixed positive cutoff ε or tempering A in J2/3 as source. More generally J2/3 below any fixed scalar symmetric pure-jump law with variance v2=∫z²ν(dz)∈(0,∞).

Source amplitude per mode a_η=b_η N^−1/α where b_η=u_η τ_η^{(α−1)/α}, positive. X_η(0)=x fixed (uniform in x for bounds); characteristic SDE
 dX_η=a_η Σ σ_k(X_η) ◇dZ^k
with Marcus integration. 

**Stable J1.** If b_η→b∈(0,∞), then X_η−x converges in Skorohod J1 law on D([0,T],R²) for every finite T to isotropic α-stable with exponent
  −t b^α 2^{α/2} M_α² |ξ|^α,
  M_α=(2π)^−1 ∫_0^{2π}|cos θ|^α dθ
      = Γ((α+1)/2)/(√π Γ((α+2)/2)).
If b_η→0 then X_η−x→0 uniformly on compact times in probability. If b_η→∞ then no tightness on D([0,T]) for T>0. Subsequence interpretation covers arbitrary positive b_η. In particular source Conjecture1 J1 true for fixed u,τ, and exact coefficient in Conjecture2 J1 is λ=(2^{α/2} M_α²)^{1/α} in multiplicative standard process convention. All fixed-time absolute moments of order 0<p<α converge at finite b; normalized stable limits and all their p<α moments also hold for fixed b time convention, independently of x.

**Finite variance J2/J3.** Define d_η=b_η N^{1/2−1/α}. For EVERY positive b_η, the spatially normalized paths (X_η−x)/d_η converge in J1 to Brownian motion with covariance matrix (v2/2)t Id. Hence if d_η→d∈(0,∞), unnormalized paths converge to Brownian covariance d² v2 t Id/2. If d_η→0 collapse uniformly on compact times in probability; if d_η→∞ not tight already at every fixed positive time. Exact finite-η covariance E[(X_η(t)−x)(X_η(t)−x)^T]=(v2/2)d_η² t Id holds with no limit. If noise has all positive moments (as fixed truncated/tempered α-stable does), all normalized supremum moments over finite T are uniformly bounded and fixed-time absolute moments converge, indeed supremum of path norm moments converge. In particular literal J2/3 for fixed u,τ have ZERO limit, not nondegenerate Brownian. Correct finite nonzero Brownian tuning is
 u_η τ_η^{(α−1)/α} η^{(2−α)/α}→positive constant.
**Important source distinction.** The source's Remark Eq.(7), u^{α/2} η^{1−α/2} τ^{(α−1)/2}∼1, gives exactly this nondegenerate balance upon raising both sides to power 2/α. We therefore credit the source for the correct balance and establish rigorously the corresponding fixed-law Brownian limit with explicit coefficient. Its Eq.(6), however, predicts an amplitude proportional to the α/2 power of this balance factor, instead of the factor itself; for fixed τ,u this would give scale η^{1−α/2} instead of η^{(2−α)/α}. Thus Eq.(6) is incorrect as a relative amplitude scaling outside the balanced window for the literal fixed cutoff/tempering model, even though Eq.(7) is correct and Eq.(6) can be fitted at a fixed nonzero balance. Exact diffusion multiplicative standard per-coordinate Brownian coefficient is sqrt(v2/2) d_η, where d_η∼(3π/4)^{1/2−1/α}u_η τ_η^{(α−1)/α}η^{(2−α)/α}. No fixed λ repairs Eq.(6) uniformly over off-balance amplitude sequences. Source dimension heuristic or moving cutoff/tempering may be another model, not contradicted here. This distinction corrects an earlier draft's misreading of Eq.(7), flagged in independent cold review.

## 2. Shear identity and jump characteristics

For each mode, k·σ_k(x)=0 and hence σ_k(x+sσ_k(x))=σ_k(x). Canonical single-jump flow exactly x+azσ_k(x). Among finitely many independent scalar Lévy processes, no simultaneous nonzero jumps a.s., by absence of deterministic jump times and countability after truncating sizes. The Marcus correction for the position is therefore identically zero; no continuous Gaussian part. Position is exactly the ordinary Itô stochastic integral with these predictable integrands. This identity is related directly to prior Luo–Teng Eq.(1.10) and is not new. Coefficients bounded and smooth Lipschitz for each finite η, ensuring unique nonexplosive SDE. Symmetric Lévy measure implies no drift, either with usual symmetric truncation or compensated large jumps when α>1. For paired k and −k, combined directional intensities yield sums of squared cos/sin or α powers; signs immaterial.

Finite variance: predictable bracket
 a² v2 ∫ Σσ_k σ_k^T ds = a² v2 (N/2)t Id.
Indeed paired modes contribute 2e_k e_k^T; full annulus invariant by quarter rotation, hence Σ e_k e_k^T=N Id/2 by covariance trace. This is deterministic exactly. Normalized martingale Y=(X−x)/d has coefficients σ_k(X)/√N (the argument X is still unnormalized, no issue). For each δ>0 its jump Lindeberg compensator on [0,T] is bounded by
 2T∫_{|z|>δ√(N/2)} z² ν(dz)→0.
Thus standard martingale FCLT with deterministic bracket proves convergence for all b sequences (no hypothesis on argument dependence). Doob gives collapse for d→0; for d→∞ normalized nondegenerate Gaussian at fixed t excludes tightness. For p≥2 with ∫|z|^p finite, BDG for compensated Poisson integrals gives
 E sup_{s≤T}|Y_s|^p ≤C_p[(T v2)^{p/2}+ T 2^{p/2} N^{1−p/2} ∫|z|^pν(dz)],
with coordinates if desired. Bounded all higher moments gives UI and convergence of every positive moment of fixed-time or path supremum norm, since J1 convergence implies supremum functional continuous. Exact variance statement follows Itô isometry. 

## 3. Stable symbol and càdlàg tightness

We first take b=1 exactly; the stable selfsimilar time change handles variable b afterward. The predictable Lévy kernel at X=x for one mode is stable along σ_k(x) with intensity N^−1, so for f_ξ(x)=exp(i ξ·x), the generator satisfies
 L_η f_ξ(x)=−f_ξ(x) A_η(x,ξ),
 A_η(x,ξ)=2^{α/2}/N Σ_{k∈K^+} h(k·x)|ξ·e_k|^α,
 h(z)=|cos z|^α+|sin z|^α.
This is exact by symmetric Lévy exponent, applying Itô to bounded exponential. h≥1 for α<2; h bounded, continuous periodic mean 2M_α. For all η,x,ξ, A_η≤C|ξ|^α. The joint Lévy kernel therefore has uniform tail and truncated variance upper bounds
 ν_x({|z|>r})≤C r^−α,
 ∫_{|z|≤r}|z|²ν_x(dz)≤C r^{2−α}.
They follow mode by mode from scalar stable measure and |σ|≤√2, sum N−1. For every stopping time S≤T and interval length ℓ, splitting into jumps larger than r/2 and compensated small-jump martingale gives conditional probability
 P(sup_{0≤t≤ℓ}|X(S+t)−X(S)|>r | F_S)≤ Cℓ r^−α
with constant independent of η, by compensator first-moment bound for big-jump count, no drift from removed symmetric large jump compensator, Doob for small jumps. This covers all r; min with 1. Initial deterministic x and this estimate yield compact containment and Aldous tightness in càdlàg J1. It also gives uniform E sup_{s≤T}|X(s)−x|^p for every p<α via integrate tail, and stochastic equicontinuity at deterministic times for subsequential limits.

## 4. Uniform torus smoothing from opposite sine/cos pair

Write torus T²=(R/2πZ)² with normalized Lebesgue. X mod torus is Feller Markov. Each shear x→x+zσ_k(x) is measure-preserving diffeomorphism with inverse for −z. Thus each generator summand is symmetric in L² and the total symmetric conservative Markov semigroup P_t. For rigor one can obtain symmetry of P_t by approximating the SDE using independent jumps above cutoff ζ, whose finite-rate generator is visibly symmetric, then take ζ↓0 using Lipschitz SDE convergence uniformly on finite times in probability (localize large jumps; finite truncated small-jump variance and Gronwall). Its Dirichlet form is the nonnegative symmetric jump form
 E_η(f,f)= c_α/(2N)Σ_k ∫dx∫_R |f(x+zσ_k(x))−f(x)|² |z|^(−1−α) dz,
where c_α is the one-dimensional standard stable Lévy constant. This expression holds on the actual form domain, or suffices as lower bound there, by the standard symmetric Markov jump-form/Beurling–Deny representation from the Lévy system; smooth functions have the equality. Explicitly the Lévy system is the pushforward of independent Poisson measures, and symmetry of shear maps identifies the jump kernel relative to dx. No assumption of smooth density of the coefficients globally in η is needed.

For paired k,σ direction e_k, the substitution y=z√2 cos(k·x) (and sin for the other mode), including zero coefficient term zero, yields
 E_η(f,f)= c_α 2^{α/2}/(2N) Σ_{k∈K^+}∫dx h(k·x)∫|f(x+y e_k)−f(x)|² |y|^(−1−α)dy.
Because h≥1, Fourier/Plancherel lower bound by translation-invariant directional energy:
 E_η(f,f)≥c/N Σ_{k∈K^+} Σ_{m∈Z²}|m·e_k|^α |f̂(m)|²
 ≥c' Σ_m |m|^α |f̂(m)|².
For last inequality, lattice annulus quarter-symmetry gives N^−1Σ_{k∈K^+}|m·e_k|²=|m|²/4, and |m·e|^α≥|m|^{α−2}|m·e|² for m≠0. Constants uniform! Fourier for arbitrary form-domain f follows Tonelli and directional translation in L²; no elliptic regularity claim.

For normalized torus, Fourier splitting at radius R≥1 gives ||f||²_2 ≤ C R² ||f||²_1 + R^−α C' E(f,f). Optimize R (or choose 1 if optimum smaller) to get fractional Nash
 ||f||_2^{2+α}≤ C (E(f,f)+||f||²_2)||f||_1^α.
Indeed dimension=2, standard 2+2α/d=2+α. Spectral semigroup energy identity for g=P_t f, u(t)=||g||²_2, u'=-2E(g,g). L1 contraction and Nash imply u'≤2u−c u^{1+α/2}||f||_1^−α. Set e^{−2t}u and integrate differential inequality to obtain ||P_t||_{1→2}≤C_t t^−1/α, with C_t bounded on fixed horizons. By symmetry and semigroup factorization, ||P_t||_{1→∞}≤C_T t^−2/α for 0<t≤T. Extend to deterministic initial positions: for continuous f, Feller implies P_t f continuous, so essential sup bounds actual supremum; Riesz/canonical transition probability then gives ∫|g|dP_t(x,.)≤C_T t^−2/α||g||_1 for all measurable g and all x (measure domination follows positive continuous testing). Thus torus positional density uniformly bounded for positive times bounded away from 0, including deterministic initial positions. No invariant initial law assumed. 

## 5. Exact phase averaging 

For fixed ξ, torus mean of A_η equals 2^{α/2}(2M_α)/N Σ_{k+}|ξ·e_k|^α, tending to A(ξ)=2^{α/2}M_α²|ξ|^α: annulus lattice Riemann sum of bounded continuous angular weight, boundary measure zero, directions asymptotically uniform. We show A_η−mean tends to zero in L²(torus). Approximate h−2M_α uniformly by a fixed real trigonometric polynomial with no constant term, possible by Fejér approximation. For polynomial frequencies 0<|j|≤J, each term has frequency jk and weight bounded by C_J|ξ|^α/N. Collision jk=j'k' implies for each k and ordered nonzero j,j' at most one k'; O(J² N) pairs. Parseval gives squared norm O_J(N^−1), while uniform polynomial approximation gives arbitrarily small uniform residual independent of η. Thus L²→0, hence L¹→0. No uniform-in-position phase average is asserted (at origin it can fail). 

For each ξ and finite T, uniform torus density for t≥δ>0 gives
 E∫_0^T|A_η(X_s,ξ)−A(ξ)|ds
 ≤ C|ξ|^α δ + C_{δ,T}T ||A_η(·,ξ)−A(ξ)||_{L¹}→C|ξ|^α δ.
Send δ↓0. This proves time-integrated averaging from arbitrary deterministic x with uniform bounds. Key is actual semigroup smoothing, not assuming tracer samples phases independently.

## 6. Stable identification and all amplitude scales

For every ξ, M_t=f_ξ(X_t)−f_ξ(X0)+∫_0^t f_ξ(X_s) A_η(X_s,ξ) ds is a bounded-on-finite-time-complex martingale. By integrated averaging we may replace A_η by constant A(ξ) up to error tending to zero in L¹ uniformly over upper integration limit. Along any tight J1 subsequence, pass identities testing bounded continuous functions of finitely many past positions at deterministic continuity times; stochastic equicontinuity above ensures all deterministic times are continuity times a.s. for limits (or use dense continuity set then right limits). Integrals of bounded continuous f of paths are continuous under J1 by a.e. pointwise convergence. Limit therefore solves exponential martingale problem with constant coefficient A(ξ). Scalar integration factor e^{t A(ξ)} gives conditional characteristic functions of increments exactly exp(−(t−s)A(ξ)), establishing independent stationary isotropic stable increments with claimed exponent; martingale identities extend to all ξ, times via continuity. No other possible subsequential limit. Moment convergence fixed times, and path supremum p<α, by higher p'<α uniform tail estimate. 

For variable b_η, the law of actual process is exactly the b=1 process time-changed by factor b_η^α, by scalar α-stable scaling and unique SDE, not a spatial scaling of phase functions. For b_η→b>0, deterministic time changes continuous at Lévy paths over finite horizons a.s. at deterministic endpoint; tightness, limit and moment UI follow. For b→0, tail estimate on shrinking time gives uniform collapse. For b→∞, at deterministic t_η=b_η^−α↓0, its law is the b=1 process at time1; nondegenerate limit contradicts necessary near-zero continuity in probability of any tight family with fixed initial position in D J1. This proves all amplitude subsequential phases and exact J1 coefficient.

## 7. Interpretation and limits

This resolves preprint's heavy-tail path statement at proper fixed or converging stable amplitude and gives exact coefficient. Its finite-variance Brownian type can be recovered by corrected tuning or spatial normalization; literal fixed parameters yield zero. J2 finite-variance related transport PDE heat limit is prior Luo–Teng, credited. Corrected off-balance Eq.(6), and rigorous confirmation of the source's correct balance Eq.(7), only for fixed laws as defined; no arbitrary variable truncation/temper or multidimensional joint tracer field limit. Identifying one tracer law does not establish convergence of random scalar solution field; only expectation consequences if separately justified. No empirical or engineering extrapolation. No public edits.

[Audit 1](Audit-Hypercube.md) · [Audit 2 on corrected manuscript](Audit-Geometry.md).

## Independently reviewed extensions
- [All moving cutoff and tempering phases](Moving-Parameter-Phases.md): exact tightness criterion and complete Brownian, stable and finite crossover angular-phase Lévy law for the stated families. Source Eq. (7) correct balance explicitly credited, no physical validation. [Audit 1](Audit-Moving-Prior.md) · [Audit 2](Audit-Moving-and-Field-Geometry.md).
- [Actual random passive scalar](Actual-Random-Scalar.md): exact multi-tracer common-jump limit and random path probability law for absolutely continuous initial densities. Ensemble-averaged fractional heat does **not** describe each realized scalar measure; explicit positive Fourier variance and conditional arcsine convolution. Finite-variance tuned limit gives independent Brownian tracer laws and deterministic heat measure, with Luo–Teng prior credited. No strong density or empirical fluid claim and no assertion that the original authors conjectured deterministic actual-field fractional heat. [Audit 1](Audit-Actual-Field-Probability.md) · [Audit 2](Audit-Moving-and-Field-Geometry.md).

- [Moving cutoff/tempering actual scalar](Moving-Actual-Random-Scalar.md): full joint tracer and random transported path-law phase classification, with Brownian deterministic limit, common-cloud random intermediate or stable regimes, tightness criterion and explicit Fourier fluctuations. Fixed-law antecedents, correct source Eq7 and Luo–Teng prior credited. [Complementary audit 1](Audit-Moving-Field-Energy.md) · [Complementary audit 2](Audit-Moving-Field-Geometry.md). Neither reviewer authored the moving theorem; one authored related fixed-law results and the other independently reconstructed the broad combined route. No strong scalar-density or arbitrary deterministic joint-start assertion.

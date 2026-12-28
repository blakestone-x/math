# Moving near-critical regular-tree GFF: full conditional measure-valued functional Feller limit with uniform type collapse

Two independent internal mathematical audits passed. External review and priority remain provisional. Extends exact22435B [Generation-Window.md](Generation-Window.md) from FDD to genuine process convergence. Separate from reduced-tree GHP companion (which studies only ancestors with terminal descendants). Here the process includes ALL particles of each generation up to T, including lineages dying before T.

## 1. Source, statement

Černý–Locher arXiv2510.14786, https://arxiv.org/pdf/2510.14786, Thm2.1–2.2 exact fixed-critical finite-time survival and Yaglom, Thm2.3 fixed-critical full cluster CRT. Earlier 2302.02753 critical total-size tail and nearcritical infinite survival. Source spectral mean operator and OU hypercontractivity are explicitly credited. Classical Feller diffusion limit for finite-type branching processes and BFRS arXiv2207.11612 nearcritical varying environment genealogy cited as prior, not first general branching FCLT. The present new provisional scope is actual moving threshold Gaussian-type branching with unbounded continuous type space, under rare survival conditioning, full measure-valued generation trajectory including all dead-before-T branches.

Notation follows antecedent: d≥2, ν Gaussian variance d/(d−1), OU type operator P correlation1/d, L_h=d1_[h,∞)P1_[h,∞), Perron λ_h, χ_h normalized positive eigenfunction, h* with λ=1, χ=χ_h*, c=(d−1)/(2d)⟨χ³⟩, a=⟨χ,1⟩. h_n moving with n(λ_h−1)→b∈R. For T>0 m_n=floor(nT), E_n={N_{m_n}>0}. Under E_n, define càdlàg finite measure process
 Z_n(t)=n^-1 Σ_{v retained at generation floor(nt)} δ_{φ_v}, t∈[0,T].
Root x_n→x≥h* admissible x_n≥h_n eventually (fixed above or exactly from retained side), or stationary ν root. Full tree root d+1 children or forward d allowed.

**Theorem.** Under E_n, Z_n⇒(M_t χ(y)ν(dy))_{0≤t≤T} in D([0,T], finite nonnegative measures on R with weak topology), J1, with CONTINUOUS limiting paths, where M is Feller branching excursion with mechanism ψ(u)=c u²−b u conditioned on M_T>0, starts M_0=0 and M_T∼Exp(mean c∫_0^T e^{br}dr). In particular convergence is C-tight (any limiting path continuous). Its finite-time transforms already exactly identified in antecedent, and reproduced by usual Feller branching semigroup V_t(s)=e^{bt}s/(1+c s∫_0^t e^{br}dr) under excursion conditioning. No new CRT or volume-tree topology follows without additional work; unlike reduced genealogy GHP, this theorem tracks population process over generation time.

Proof establishes stronger uniform type collapse:
 Y_n(t)=⟨χ_{h_n},Z_n(t)⟩,
 sup_{t∈[0,T]} d_BL(Z_n(t),Y_n(t) χν)→0 in conditional probability.           (1)
Thus moment-weighted population scalar carries all weak type measure at every time, not merely finitely many times. d_BL bounded-Lipschitz weak metric. Note χ unbounded but weighted sum finite at all finite generations.

## 2. Antecedent uniform bounds and raw moment lemma

Abbreviate h=h_n, λ=λ_h, χ_h. For n large near critical: λ=1+O(1/n), all λ^k and inverses λ^-k uniformly bounded 0≤k≤nT+O(1). Uniform χ_h lower m0>0 on support, uniform L^p(ν) every finite p, χ_h→χ all finite L^p; complement Q_h with ||L_h Q_h||₂≤γ<1. L_h maps L^p→L^q with q−1≤d²(p−1), norm≤d. In particular L²→L^5 and L^{2d}, L⁴→L^{4d}, bounded point evaluation (uniform compact retained roots) |L_h f(x)|≤C_J||f||₂. These are proven/credited in antecedent. Survival probability P(E_n)∼const/n with positive constant for all root conventions, so conditional probabilities can be bounded by C n times corresponding unconditional probabilities. Antecedent gives exact conditional finite-dimensional distributions for all fixed L² tests.

We need a uniform moment lemma with slowly varying types/tests. For forward subtree start x, let
 M_{p,k}^{f}(x)=E_x[(Σ_{v∈N_k}|f(φ_v)|)^p]
for integer p≥1, with support restriction at root. For every fixed p, uniformly over tests f with ||f||_{4p} bounded and over k≤nT,
 ||M_{p,k}^f||₂ + ||M_{p,k}^f||₄ ≤ C_{p,T}(k+1)^{p−1}.       (2)
The L² bound is in antecedent, but include proof and L⁴ extension. Initial f^p in L⁴. Multinomial expansion over d independent potential child subtrees: pth moment = L_h M_{p,k} + finite nonnegative sum of products of r factors L_h M_{p_j,k}, r≥2, p_j<p, Σp_j=p. Constants only d,p. In L², products bounded by hypercontractive L²→L^{2r} and Hölder (2r≤2d), induct p estimates O((k+1)^{p−r}); iterate linear recurrence (||L_h||^ℓ≤C_T) gives O((k+1)^{p−1}). For L⁴, bound first term in L⁴ by L²→L⁴ smoothing and just-proved L² M_{p,k}. For products use inductive L⁴ norms of lower moments and L⁴→L^{4r} (since 4d≤1+3d²), Hölder. Therefore same order in L⁴ by one-step estimate (no iteration of a possibly expanding L⁴ norm), plus initial. For p1, L² uniformly bounded by λ^k, then L⁴ via one L_h smoothing. This completes induction.

Uniform unconditional expectation/second moment from a compact retained deterministic initial root or stationary root, full or forward, follows by bounded compact evaluation of last L_h (or integrate against ν) and finite offspring recurrence. Full root at positive depth has d+1 independent possible children: raw p moment ≤(d+1)^{p−1} sum of child p moments, integrate each child ν for stationary root or bounded Gaussian evaluation for compact root. In particular
 E Σ_{v∈N_k} |g_h(φ_v)| ≤ C||g_h||₂ for k≥1,                (3)
 E (Σ_{v∈N_k}|g_h(φ_v)|)^2 ≤ C(k+1)||g_h||₄² for k≥1,    (4)
homogeneous in test by scaling, uniformly h,k≤nT. For k=0 and deterministic root use its actual value; for tests below that value uniformly bounded by compact Gaussian evaluation or direct boundedness in the specific uses (χ_h, variance functions). For stationary root test moments finite from uniform L^p. More generally pointwise moment of f for k≥1 bounded order(k+1)^{p−1} by recurrence and evaluation, even for h-dependent f with uniform norm. All these statements are unconditional.

## 3. Perron mass martingale and compact containment

Write unnormalized Perron mass X_k=Σ_{v∈N_k} χ_h(φ_v)≥0 on forward model; under unconditioned branching, E[X_{k+1}|F_k]=λ X_k. Full model same for k≥1, E[X_1|F_0]=((d+1)/d)λ X_0 where X_0=χ_h(root) (zero if killed). Set M_k=λ^-k X_k for k≥0 forward; in full case start martingale at k=1, or define M_0=((d+1)/d)X_0 so E[M_1|F_0]=M_0. From chosen root compact or stationary, E M_0 uniformly bounded, E M_0² uniformly bounded, using χ_h compact eval or L² unit. In full case M_0 discrepancy relative to X_0 negligible after scaling in conditional probability: unconditional E X_0²≤C, so P(X_0>εn|E_n)≤C n/(ε² n²)→0.

For k≤nT, λ^k uniform constants. Nonnegative Doob maximal:
 P(max_{k≤nT} X_k/n>R | E_n)
 ≤C n × P(max M_k> c nR) ≤ C/R.                            (5)
Thus scalar Y_n(t)=X_floor(nt)/n is compactly contained under rare conditioning. For early window K=o(n), (2) plus root arguments gives E M_K²≤C(K+1). Doob L² gives
 P(max_{k≤K} X_k/n>ε | E_n)≤ C(K+1)/(ε² n).                 (6)
Hence scalar starts near0 uniformly on shrinking early intervals, not just at t=0. Full root case using martingale M0 adjusted as above, X0≤C M0, no difficulty.

## 4. Aldous tightness under rare survival condition

We prove tightness under CONDITIONAL law without assuming M_k remains a martingale after conditioning. Use unconditional martingale stopped interval estimates and divide by P(E_n).

For retained parent type x, let σ_h(x)² be conditional variance of its total retained χ_h mass of the d immediate children. Independent potential children, each with mark χ_h(Y) zero below h, yield
 σ_h(x)² ≤ d P(χ_h²)(x)
on support; exact variance subtracts mean square, no need formula. Define V_h=σ_h²1_support. All finite L^p norms uniformly bounded by P contraction in each L^p and χ_h uniform higher moments. Hence
 sup_h ||V_h 1_{|x|>R}||₂→0 as R→∞,
and on |x|≤R, V_h(x)≤C_R by bounded evaluation of Pχ_h² in L² (χ_h L⁴). Since χ_h≥m0 on support, V_h1_{|x|≤R}≤C_R χ_h. Conditional one-step martingale variance for forward or full k≥1 therefore
 E[(M_{k+1}−M_k)²|F_k]=λ^{-2(k+1)}Σ_{v∈N_k} V_h(φ_v).     (7)
Full root k=0 variance different fixed factor d+1/d and initial adjustment, but unconditional E variance≤C; include its whole O(1) cost once, negligible scaled below.

Let τ be any discrete natural-filtration stopping time bounded by m_n, let ℓ≤δn+1 integer and σ=min(τ+ℓ,m_n). We need estimate E[(M_σ−M_τ)²]. By optional orthogonality it equals expected summed conditional variances over k=τ,...,σ−1. For bounded-type contribution, take k=τ+j, j=0,...,ℓ−1, use stopped nonnegative martingale E M_{(τ+j)∧m_n}=E M0≤C, so E[X_{τ+j}1_{τ+j<m_n}]≤C. Thus total bounded-type ≤C_R ℓ. For high-type contribution bound by entire horizon sum: using (3) each fixed k≥1 expectation ≤C||V_h1_tail||₂, initial compact x/R large or stationary uniform integrability, so total ≤C n sup||V_h1_tail||₂ +O(1). Therefore
 E[(M_σ−M_τ)²] ≤ C_R(δn+1)+ C n ε_R +O(1), ε_R→0.       (8)
Under E_n, P(|M_σ−M_τ|/n>ε)≤C n/(ε² n²) times RHS ≤C_ε(C_R δ+ε_R+o(1)). Send R→∞ after δ↓0. For Y=X/n, factor λ^k varying: |λ^σ−λ^τ|≤C(ℓ/n)≤C(δ+1/n), so difference from martingale increment ≤C δ max M/n in conditional probability, negligible by (5). Hence scalar Aldous increment criterion holds together with compact containment. For stopping times of conditional natural filtration use the same discrete measurable stopping-time representatives; null sets may be resolved in natural path sigma algebra, no enlarged filtration with future information. This suffices for Aldous on discrete-time embeddings; real stopping times rounded up to next integer at most1/n, absorb jump bounds below. No claim of conditional martingale property.

To strengthen to continuity, let Q_h(x) be fourth centered moment of parent retained offspring total. By bounded d and independence or inequality (Σ|z_i|)^4≤d³Σ |z_i|⁴, Q_h(x)≤C[P χ_h^4(x)+(Pχ_h(x))⁴] on support, all L^p uniformly bounded. For independent centered parent increments,
 E[(ΔM_k)^4|F_k]≤C[Σ Q_h(φ_v)+(Σ V_h(φ_v))²].
Unconditional expectation ≤C(k+1) for k≥1 by (3),(4), and ≤C at k0 compact root/stationary, full root same. Then
 P(max_{k<m_n}|ΔM_k|/n>ε | E_n)
 ≤ C n × Σ_{k<m_n} C(k+1)/(ε n)^4 = O_ε(n^-1)→0.        (9)
Also deterministic λ factor one-step difference O(1/n)×max M/n negligible by (5). Thus maximum scalar jump vanishes. Aldous+compact containment gives J1 tightness and (9) makes all subsequential paths continuous (C-tight). Standard criterion can be cited; for nonnegative real càdlàg martingale scaled under new law all hypotheses just verified. This is actual tightness under rare event, not inferred from unconditional tightness or FDD alone.

## 5. Uniform type collapse in conditional probability

Fix any bounded Borel f (including tail indicators), and let
 f_h=f−⟨χ_h,f⟩ χ_h.
Then ⟨χ_h,f_h⟩=0 exactly, and f_h has uniformly bounded all finite Gaussian L^p because f bounded and χ_h does; on retained support |f_h|≤C_f χ_h using lower bound m0 (|f|≤||f||∞, coefficient≤||f||₂). Want
 max_{k≤m_n} |Σ_{v∈N_k} f_h(φ_v)|/n→0 under E_n.           (10)
This is much stronger than fixed-time orthogonal residual. Take integer L=ceil(C0 log(n+1)) with C0 enough that n γ^L→0. For k≤2L, |sum f_h| ≤C_f X_k; (6) with K=2L gives early window negligible. For k>2L, condition on F_{k−L} (ancestor generation ≥1, so always forward d-child subtrees even full-root process). The final residual sum is sum over these ancestors of independent L-step subtree f_h sums. Its conditional expected value is
 U_k=Σ_{v∈N_{k−L}} L_h^L f_h(φ_v).
Since L_h^L f_h= L_h^L Q_h f_h, norm ≤Cγ^L. By first moment (3), E|U_k|≤Cγ^L. Conditional survival then
 P(max_{2L<k≤m_n}|U_k|>ε n | E_n)
 ≤ C n Σ_{k≤m_n} E|U_k|/(ε n) ≤ C_ε n γ^L→0.            (11)
No need to claim conditional subtrees still independent under E_n; this estimate is unconditional then divide.

For centered noise W_k=(Σ f_h at generation k)−U_k, independent centered conditional subtree outputs. Let m_{j,L}(x)=M_{j,L}^{f_h}(x) be raw moment of sum of absolute test in L-step subtree. Conditional
 E[W_k^4|F_{k−L}]≤C[Σ m_{4,L}(φ_v)+(Σ m_{2,L}(φ_v))²],
since centered fourth ≤C raw absolute fourth and variance≤raw second, and fourth moment sum identity for independent centered real variables. Uniform f_h L^{16} etc and (2) give ||m4||₂≤C(L+1)^3, ||m2||₄≤C(L+1). Applying (3),(4) to these nonnegative tests at generation k−L gives
 E W_k^4 ≤ C[(L+1)^3+(k−L+1)(L+1)^2] ≤ C[(L+1)^3+n(L+1)^2].
Thus after rare-conditioning division and union over k,
 P(max_{2L<k≤m_n}|W_k|>ε n | E_n)
 ≤ C n²[(L+1)^3+n(L+1)^2]/(ε^4 n^4)
 =O_ε(log²(n)/n + log³(n)/n²)→0.                           (12)
Combine early interval, (11),(12) to prove (10). This rigorous uniform block argument uses fourth moments, rather than a false union bound from variance. All uniform high test moments justified by (2) and χ_h Gaussian L^p. No assumption f continuous needed.

Now χ_h→χ in L² implies ⟨χ_h,f⟩→⟨χ,f⟩. By (5) and (10),
 sup_{t≤T}|⟨f,Z_n(t)⟩−Y_n(t)⟨χ,f⟩|→0 conditional probability
for EACH fixed bounded Borel f. For tail f=1_{|x|>R}, this gives
 lim_{R→∞} limsup_n P(sup_t Z_n(t)(|x|>R)>ε|E_n)=0
by uniform scalar compact containment and ⟨χ,1_tail⟩→0. Also total masses bounded in probability uniformly time, deterministically Z_n(1)≤Y_n/m0. The target Y_nχ ν obeys same tight tails. To upgrade to uniform weak metric, fix large compact interval [-R,R]; restrictions of unit bounded-Lipschitz class are totally bounded in sup norm by Arzelà–Ascoli. Choose finitely many representative global BL tests approximating restrictions to error η. Use preceding uniform convergence for this finite net, total mass bound to control η times masses on compact, and tail bounds for outside compact. Send η↓0,R→∞ and mass threshold→∞. This proves (1), no reliance on pointwise countable-test convergence alone; compact containment in type space explicitly handled.

## 6. Identify scalar limit and measure-valued path convergence

Antecedent conditional FDD applies to fixed f=χ∈L² at every positive time up to T, giving joint law of cumulative Perron-weight sums as Feller branching excursion M_t (since ⟨χ,χ⟩=1). Our scalar uses χ_h varying: for fixed t>0,
 E[|⟨χ_h−χ,Z_n(t)⟩| | E_n]≤ C||χ_h−χ||₂→0
by unconditional mean (3) and conditional survival normalization; at t=0 scalar tends0 by (6). Hence Y_n FDD exactly those M_t from antecedent. Section4 C-tightness means all limits continuous; FDD on dense times determine law uniquely (standard canonical Feller branching excursion with M_T>0; alternatively define its continuous law by these FDD and tightness). Thus Y_n⇒M in D, with continuous limit. The map y(t)↦ y(t)χν is continuous at continuous y for J1 (actually continuous under any fixed time change in bounded range), so Y_nχν⇒Mχν. Uniform d_BL discrepancy (1) gives same weak limit for Z_n by Slutsky in D; since M continuous, Z_n C-tight too. This completes full functional theorem including unconditioned root choice/full-root variant after E_n conditioning. We do not assert a pathwise empirical probability type profile when population vanishes (normalization undefined), but weak normalized finite measure collapse always true.

All time/mass scales exact: b is moving mean eigenvalue coefficient, c critical branching quadratic coefficient, time t in generations/n. Scalar M normalized via χ_h, actual total particle mass ⟨1,Z_n(t)⟩→a M_t uniformly in path law. This also yields convergence of integrated normalized volume n^-2 Σ_{k≤nT} N_k to a ∫_0^T M_t dt under E_n by continuous functional at continuous paths. No inference for total volume AFTER T or eventual extinction without further work (separate total-cluster rare-law companion).

## 7. Priority and scope

Antecedent 22435B proof credited for uniform spectral and one-horizon/multi-time law. Černý–Locher fixed-critical Yaglom and CRT, their source hypercontractivity, classical finite-type Feller limit/CSBP excursion, and martingale Aldous criterion acknowledged as prior. New provisional scope is full conditional measure-valued trajectory in moving nearcritical GFF, with uniform type collapse established via spectral log-block and rare-event fourth-moment control, not using general FCLT theorem whose assumptions may exclude unbounded Gaussian types. At b=0 we do not claim first fixed-critical branching-process diffusion limit in general; compare source full CRT and local-time consequences. Prior gate from antecedent: direct WRS13,941 versions/101,186 pages exact2510.14786,2302.02753, Locher Gaussian free field zero; Diderot330 and Luminary807 same zero; internal repo exact IDs and authors zero; 2026 thesis directly only fixed-critical generation/CRT plus infinite-horizon nearcritical. Conventional searches moving GFF finite horizon and critical nonlocal branching found prior papers, no matching full moving Gaussian generation functional limit. No external priority guarantee, full metric cluster GHP, finite-graph GFF, clinical/engineering application or arbitrary branching transition claim.

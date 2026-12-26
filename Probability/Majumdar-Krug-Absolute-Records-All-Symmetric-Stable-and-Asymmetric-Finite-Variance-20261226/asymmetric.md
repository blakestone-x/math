# Asymmetric centered absolute records: full signed clock, exact variance, and radius-stopped arcsine law

Candidate strengthening, 26 December 2026, of Majumdar–Krug symmetric finite-variance absolute-record theorem exact21568B SHA103c2eb877163a90fcab82432ceec9bdcb6b78b813a1b75b3132ed673f855650 (independently reviewed). Same source S.N. Majumdar arXiv0912.2586 conclusion p19, Krug footnote73, and source also explicitly discusses generalized asymmetric Sparre Andersen identities (39–42). Important additional prior located: Edery–Kostinski–Berkowitz, *Record setting during dispersive transport in porous media*, Geophys. Res. Lett.38 L16403 (2011), DOI10.1029/2011GL048558, primary PDF https://pages.mtu.edu/~kostinsk/records_yaniv.pdf studies absolute distance records numerically in 1/2/3 dimensions for several jump laws, reports square-root scaling and explores prefactors; that numerical ambient distance phenomenon is prior, not our claimed novelty. Ordinary asymmetric ladder constants and generalized Sparre Andersen classical; Pitman–Yor generic diffusion inverse-max process and excursions §2.5 as in parent. We derive explicit joint sign/time mark separation, exact asymmetric count mean/variance, individual signed rates and radius-stopped arcsine limit. Direct exact title/author, absolute record asymmetry and marked Brownian sign-clock searches found source, the cited 2011 numerical work, ordinary drift/record literature, and general inverse maximum excursions but no matching full marked asymptotics. Live exact source and module queries to be rechecked before freezing. No first-priority or extra source problem count.

## 1. Statement

Let X_i iid nonatomic real increments, E X=0 and 0<σ²=E X²<∞, without symmetry. Write S_n=Σ X_i. Absolute record time k≥1 iff |S_k|>max_{j<k}|S_j|. Let N_n^+,N_n^- count those with positive/negative current value, N_n=N_n^++N_n^-; zero initial record excluded. Define
 K=Σ_{n≥1}(P(S_n>0)−1/2)/n,                               (1)
which converges absolutely. Let c_±=e^{±K}/√π and α_±=√2 e^{±K}.

Let B be standard Brownian, A(t)=max_{s≤t}|B_s|, M^+(t)=max_{s≤t}B_s, M^-(t)=max_{s≤t}(-B_s). Define leading-maximum increments U_+(t)=∫_0^t 1{M^+>M^-}dM^+, U_- analogously for negative leader. Then U_++U_-=A. Let J(t)=U_+(t)−U_-(t). Jointly in uniform path topology after linear interpolation on every fixed compact time interval,
 (S_{floor(nt)}/(σ√n), N^+_{floor(nt)}/√n, N^-_{floor(nt)}/√n)
 ⇒ (B_t, α_+ U_+(t), α_- U_-(t)).                           (2)
All positive moments of count coordinates, finite-dimensional mixed count moments and count suprema converge. No high moments of the walk coordinates claimed. In particular
 N_n/√n ⇒ √2 [cosh K A(1)+sinh K J(1)],
 E N_n ~ √(π n) cosh K,
 Var(N_n)/n → (4 β(2)−π) cosh² K +(π²/4) sinh² K,            (3)
where β(2)=Catalan's constant.
Individual signed rates:
 P(n positive absolute record)~ √π e^K/(4√n),
 P(n negative absolute record)~ √π e^(−K)/(4√n).              (4)

The same unweighted record-time closed set and ranked-age ℓ¹ laws as parent hold, jointly with signed counts; their law depends only on Brownian A, not on K. Below we explicitly describe the joint marked inverse-radius clock, allowing the weighted count and full age partition to be generated jointly. At a fixed positive rescaled radius a, let τ_n(a)=inf{k:|S_k|>aσ√n}. Then
 N_{τ_n(a)}/√n ⇒ a [α_-+(α_+−α_-)U],
 U~Beta(1/2,1/2).                                           (5)
For K=0 this degenerates to √2 a. No independence of this U from the radius hitting time is claimed.

## 2. Absolute convergence of the persistence bias and signed renewal clocks

For completeness, finite variance alone guarantees absolute summability in (1), so no third moment or rate assumption. Let Y_n=X 1{|X|≤√n}, mean μ_n=−E[X;|X|>√n], variance s_n²→σ²>0. Replace each X in the sum of n independent increments by Y_n; probability of any difference≤n P(|X|>√n). Center Y_n and apply the classical Berry–Esseen bound with s_n bounded away from0 for large n. The normal CDF shift at zero is bounded by a constant times √n |μ_n|. Thus for n large, universal constants depending on σ and law through bounded variance,
 |P(S_n>0)−1/2|
 ≤ n P(|X|>√n) + C√n E[|X|;|X|>√n]
    + C n^(-1/2) [E(|X|³;|X|≤√n)+|μ_n|³].
The use of P(>0) rather than ≥0 causes no issue in normal approximation even when truncated sums have atoms (use distribution function at zero for complement). Divide by n and sum: first term sum P(|X|>√n)≤E X², second ≤C E[|X| Σ_{1≤n<|X|²}n^-1/2]≤C' E X², third ≤C E[|X|³ Σ_{n≥max(1,|X|²)}n^-3/2] + finite sum of uniformly bounded |μ_n|³ n^-3/2. Integral comparison gives |X|³(1+|X|²)^-1/2 ≤ const (1+ X²), so finite. This establishes absolute convergence; the conclusion also follows from classical finite-variance persistence (Feller Vol II Ch XII §7, as explicitly recalled in Berger ESAIM Proceedings and Surveys 2023 survey at p4).

Generalized Sparre Andersen (source Eq41–42, classical fluctuation identity) for q_n^+=P(S_1>0,…,S_n>0), q_n^-=P(S_1<0,…,S_n<0) gives
 Q_±(s)=Σ_{n≥0} q_n^± s^n = exp[Σ_{n≥1} P(±S_n>0)s^n/n]
 ∼ e^{±K}/√(1−s), s↑1.
Because q_n decreasing, standard Karamata Tauberian and monotone density theorem gives q_n^±~c_±/√n (Γ(1/2)=√π). Nonatomic increments give S_n≠0 a.s., so biases opposite. Ordinary positive record expectation E R_n^+=Σ_{k≤n}q_k^+~2c_+√n by reversal; analogous minus. Strict ascending first ladder epoch L^+ has tail q_n^− and E s^{L^+}=1−(1−s)Q_−(s), so 1−E exp(−L^+/n)≥c/√n uniformly n≥1 (adjust finite prefix). Negative ladder epoch similarly. Hence P(R_n^±≥j)≤e exp(−c j/√n), as in parent, yielding all moment UI and uniform positive liminf probability R_n^±≥ε√n. Both epochs finite a.s.

Apply parent's ladder-height tightness contradiction separately: if mean height m_± infinite, nonnegative iid ladder-height SLLN on truncations forces running max M_n^±/√n unbounded with fixed positive probability, contradict Donsker. Finite means m_± then uniform partial SLLN up to O(√n) records and exponential count tightness imply sup_{k≤n}|M_k^±−m_±R_k^±|/√n→0 in probability. UI by Doob L² and record tails gives m_± (2c_±)=σ√(2/π), i.e. σ/m_±=√(2π)c_±=α_±. These are ordinary fluctuation constants, not novelty claims. Donsker and uniform record-clock relation then imply ordinary signed count measures converge jointly to α_± dM^±.

The entire parent's selected-measure argument is path-based and does not require equal weights: exact discrete absolute records selected by current leader; atomless dM^+,dM^- mutually singular and signed BV level-set argument makes tie set null for both; Portmanteau with uniform leader difference fixes indicator limit. Thus selected signed absolute record measures converge α_± dU_± separately, proving (2). Sum dominated by ordinary record tails gives all positive count moments. Since α_±>0, sum measure support is exactly support dA, so parent's Hausdorff record contact and ℓ¹ ranked age argument applies without modification. Joint convergence throughout. Scaling extends unit horizon to each fixed finite interval.

For individual signed rate, reversing increments for positive (respectively negative) absolute record gives q_n^± times P(max of signed walk<2 terminal | strictly positive signed path), exactly. Finite-variance centered conditioned invariance principle (Bolthausen, as parent, applies to X or −X) gives same standard meander on either. Parent boundary atom argument and meander identity p0=P(sup meander<2 terminal)=π/4 hold. Therefore (4). This verifies rate constants independently of mean sum check.

## 3. Signed Brownian inverse-radius clock

Take Brownian on [0,∞), T_a=inf{t:A(t)>a} right-continuous inverse, S(a)=sign B_{T_a} for a>0. At fixed deterministic a, T_a equals first hit ±a a.s. and right sign well-defined. Pathwise B_{T_a} indeed has |B|=a by continuity, including jump endpoints (right end of flat interval at level a); S(a) is right-continuous on a>0 and has left limits. For justification, monotone T has right continuity and left limits, Brownian continuous at finite times, sign nonzero since a>0; at left endpoints |B_{T_{a-}}|=a by approaching from levels below. Let k=√(2λ), λ>0. For fixed b>a>0, given history to T_a and S(a)=+1, Brownian starts at +a and next exits (-b,b). The killed exit transforms from +a are
 E[e^-λ(T_b−T_a) 1{S(b)=+1}|S(a)=+1] = sinh(k(b+a))/sinh(2kb),
 E[e^-λ(T_b−T_a) 1{S(b)=−1}|S(a)=+1] = sinh(k(b−a))/sinh(2kb).           (6)
Solve u''/2=λu with boundary values (0,1) and (1,0), or optional stop exponential martingales; stopped integrands bounded. Reflect for start −1. Thus marginal time transform cosh(ka)/cosh(kb), and sign-parity-weighted transform sinh(ka)/sinh(kb), independent of start sign when expressed as product S(a)S(b). At λ=0, parity mean a/b, switch probability (1−a/b)/2. At deterministic a, T_a marginal sech(ka), sign symmetric independent of T_a by Brownian reflection. Markov strong property at deterministic-level stopping times gives these kernels for any finite increasing list.

Here is an exact marked Poisson realization. On (0,∞) level/time half-plane take two independent Poisson point processes:
- same-sign jump process intensity
  ν_s(da,dx)=(1/a) Σ_{j≥1} γ_j(a) exp(−γ_j(a)x) da dx,
  γ_j(a)=π²j²/(8a²);
- flip jump process intensity
  ν_f(da,dx)=da/(2a) * law of F_a(dx),                      (7)
  where F_a is first hitting time of radius 2a by standard 3D Bessel process from0, with transform E e^-λF_a=2ak/sinh(2ak).
The latter transform can be constructed without Bessel theory: let F_a be sum of independent exponential random variables of rates γ_j(a), j≥1. Their total expected sum Σ1/γ_j=4a²/3<∞. Euler sinh product gives product γ_j/(γ_j+λ)=2ak/sinh(2ak), which equals the classical BES3 hitting transform; the exponential sum definition suffices. Thus mark distribution fully explicit.

Let T_a be total sum of x of both PPP with levels≤a. Both first-moment integrals finite: same-sign gives ∫_0^b(1/a)Σ1/γ_j da=∫0^b (4/3)a da; flip gives ∫0^b (1/2a)*(4/3)a² da=∫0^b (2/3)a da, total b². So T_0=0 and càdlàg. Choose independent symmetric sign at level1; for any a>0 assign S(a) by flipping sign at every flip point between1 and a (for a<1 interval (a,1], for a>1 interval (1,a], giving right continuity). On any compact interval bounded away0 finitely many flips; near0 infinitely many, no sign limit assumed there. Conditional on the PPP, S(a) symmetric, so independent of the entire underlying point configuration for each fixed deterministic a.

From Euler sinh product or partial fractions,
 k coth(2ak)−1/(2a)=(1/a)Σ_{j≥1} λ/(λ+γ_j(a))
 =∫ (1−e^-λx) ν_s(da,dx)/da.
Flip transform contribution to ordinary exponent is 1/(2a)−k csch(2ak), and to parity-weighted exponent is 1/(2a)+k csch(2ak) (a flip contributes factor −e^-λx rather than e^-λx). Total ordinary and parity exponents thus k tanh(ak), k coth(ak), using coth(2z)∓csch(2z)=tanh(z), coth(z), respectively. Integrating from a to b and taking exp gives respectively cosh(ka)/cosh(kb) and sinh(ka)/sinh(kb). Their half sum/difference exactly (6). For a=0 ordinary transform sech(kb) by continuity; initial sign is independent symmetric at each positive fixed a, as Brownian. Hence the finite-dimensional laws of marked Poisson pair (T_a,S(a)) are exactly those of Brownian inverse/sign pair by Markov kernels and marginal at a. Both have càdlàg paths on (0,∞), T continuous at0, so agreement at rational levels gives equality of process laws. In particular signed flip times are actual jumps of inverse clock (no simultaneous points of different independent PPP since level intensity diffuse and countably many), with independent same-sign and flip marked point processes. The union recovers parent radius clock law; flip projection is homogeneous rate1/2 in logarithmic coordinate log a. Do not assume sign process independent of T: flip durations and levels enter both.

For any continuous running-radius path A, Stieltjes change-of-variables gives U_+(t)=∫_0^{A(t)}1{S(a)=+1} da and U_- analogously, a.s. To justify for Brownian, apart from countably many plateau levels, each a<A(t) corresponds to its unique time of hitting level a as A increases, and sign at that time is sign of B on contact, equal to its leader. More formally pushforward dA on [0,t] by A to Lebesgue on [0,A(t)] using continuity and monotonicity; intervals of constant A have dA-mass0. For a outside countable flat levels generalized inverse gives unique t with A(t)=a, and sign equality on dA-supported contact sets. Endpoint level t has zero Lebesgue mass. This yields J(t)=∫_0^{A(t)}S(a)da. Hence at time1, stop the Poisson jump intervals at1 exactly as parent; crossing level gives A(1), put weighted cumulative count equal ∫ to that level α_{S(a)} da. Joint sign-count/ranked-age simulation is explicit from (7).

## 4. Exact asymmetric variance by signed inverse Laplace identity

Reflection of entire Brownian swaps sign and leaves A unchanged, so E J(t)=E[A(t)J(t)]=0. Also E A(1)=√(π/2), E A(1)²=2 β(2) from parent. Since |J|≤A, all involved moments finite. We compute a new universal second moment
 E J(1)²=π²/8.                                             (8)
Brownian scaling gives J(t)≡law √t J(1). For a≤b, via deterministic-level inverse and (6),
 E[e^-λT_b S(a)S(b)]
 = E e^-λT_a * sinh(ka)/sinh(kb)
 = tanh(ka)/sinh(kb).
Now J(t)²=double integral over levels a,b≤A(t) of S(a)S(b). For deterministic b, {b≤A(t)} integrates in t exactly from T_b (strict exceed convention possible equality time endpoints null). Thus
 ∫_0∞ e^-λt E J(t)² dt
 = (2/λ) ∫_0∞ ∫_0^b E[e^-λT_b S(a)S(b)] da db
 = (2/(λ k²)) ∫_0∞ log cosh y / sinh y dy.
Fubini justified even signed integrand since absolute integrand ≤ A(t)², whose expectation grows linearly by Brownian scaling, integrable against e^-λt. Left is E J(1)²/λ²; k²=2λ. Integral substitute u=cosh y then v=1/u:
 ∫_0∞ log cosh y / sinh y dy = ∫_1∞ log u/(u²−1) du
 = ∫_0^1 (−log v)/(1−v²) dv = Σ_{j≥0}1/(2j+1)²=π²/8,
Tonelli nonnegative. This proves (8).
By signed-count convergence and moment UI, total limit α_+U_++α_-U_-=√2(cosh K A+sinh K J). Mean and variance (3) follow by reflection and (8): Var A=2β(2)−π/2, cov(A,J)=0. The signed counts also have explicit second covariance matrix via U_±=(A±J)/2; no independence claimed.

## 5. Arcsine mark occupation at a deterministic radius

For each fixed a>0 let U_a=(1/a)∫_0^a 1{S(y)=+1}dy. We prove U_a~Beta(1/2,1/2). In log-coordinate sign flips rate h=1/2. The last flip before radius a lies at Ra with R∈(0,1), P(R≤r)=r^h (no flip in (ra,a]), so R~Beta(h,1). The earlier Poisson points rescaled by Ra have same law and independent of R, by memoryless independent exponential spacings in log coordinate. Since endpoint sign S(a) is uniform independent of PPP, conditional on S(a)=+, occupation U^+ has the distributional equation
 U^+≡1−R U^{+'},
with R independent of an independent copy U^{+'}; indeed latest segment (Ra,a] all positive, previous history conditional ending negative has positive fraction distributed as 1−U^+ by sign reflection. Multiply by R and add1−R. This fixed-point law unique on [0,1] (couple iterations, difference bounded by product iid R, tends0 a.s.), or via moment recursion. Beta(h+1,h) solves it: for integer m≥0 product moments E R^m=(h)_m/(h+1)_m and E (U^+)^m=(h+1)_m/(2h+1)_m give R U^+~Beta(h,h+1), since probability measures on [0,1] determined by moments. Reflection yields one minus product Beta(h+1,h). The unconditional equally weighted mixture Beta(h+1,h) and Beta(h,h+1) equals Beta(h,h) by density sum. Set h=.5. The argument is purely sign-level PPP, not an assertion of independence from durations.

At discrete radius exit τ_n(a)/n ⇒ T_a jointly with count process: extend (2) over increasing finite horizons; Brownian hits deterministic a a.s., strictly below earlier times and immediately crosses afterwards, making first strict passage functional continuous at Brownian in uniform topology. The linearly interpolated walk crosses between integer times at most one step earlier; absolute value convex on each linear segment, so the first crossing occurs in a step whose terminal value exceeds threshold. Hence difference ≤1/n and count at most one, negligible normalized. Continuous limit count and finite hitting time truncation give N_{τ_n(a)}/√n ⇒ α_+U_+(T_a)+α_-U_-(T_a)=a[α_-+(α_+−α_-)U_a]. This proves (5), with no extra claim of random-exit count moment convergence.

## Scope
Asymmetric centered finite variance nonatomic jumps, all count moments fixed finite time, exact marked inverse process, fixed-time variance and radius-stopped distribution. Symmetric case K=0 recovers parent and unweighted ranked ages. No infinite-variance, lattice, nonzero drift, higher walk moments, physical transport, sign/time independence or external novelty acceptance. Prior distance-record numerical physics study Edery et al. (2011) explicitly credited, ordinary ladder and generic excursion methods standard. Same Majumdar source problem and expanded scope, not another separate named resolution.

# Complete moving-truncation and moving-tempering phase of Fourier-shear tracer transport

Two independent mathematical audits passed; external review and priority provisional. No physical turbulence or engineering validation.

## Source, antecedent and scope

P. Cifani, F. Flandoli, L. Marino, *Anomalous diffusion properties of stochastic transport by heavy-tailed jump processes*, arXiv:2602.21097v1 (Feb. 24, 2026), https://arxiv.org/html/2602.21097v1, DOI10.1016/j.cnsns.2026.110070. Direct inspected preprint lines78–102 give annular Fourier modes and amplitude; lines125–126 standard scalar alpha-stable normalization; lines135–147 truncation and tempering definitions; Eq5 Marcus characteristic; §2.3 Conjectures1–2 and Eq6–7. Source fixed cutoff epsilon>0 or fixed temper A>0; numerical crossover at long times. Here parameters can move jointly with eta. Source Remark Eq7 correctly predicts nondegenerate Brownian BALANCE after raising both sides to 2/alpha; Eq6 off-balance amplitude formula differs from exact theorem. No claim their Eq7 is erroneous. This is a new moving-parameter extension of the independently audited CFM fixed-law path theorem, not another claimed resolution of same named conjectures. Parent corrected editorial incorporates source Eq7 distinction; author Energy explicitly confirms no overlap and parent assigns this separate extension. Core fixed-law proof exact earlier 16185B and subsequent editorial; cold receipt7349B Cifani-Flandoli-Marino-And-Fily-ActiveBrownian-Hypercube-Recovery3-Independent-Cold-Audit-20261229.md.

Mandatory prior Dejun Luo–Feifan Teng arXiv2510.13463v2 §1.2 Eq1.10–1.11 shear map and finite-variance transport PDE limits. Classical stable/tempered/truncated noise Gaussian transition known (e.g. Fageot thesis §4.3 and tempered stable Lévy motion prior); no novelty for generic truncation CLT, stable scaling, fractional Nash, or single tracer martingale FCLT. New proposed content: complete unnormalized path tightness criterion for simultaneous physical cutoff and aggregate intensity, exact intermediate isotropic Lévy mixture including all finite positive crossover scales, distinct identifiable parameter laws, and endpoint moment classification in this oscillatory state-dependent shear model starting from arbitrary deterministic x. Conventional searches exact source title/ID + moving cutoff/tempering, critical Lévy tracer mixture, Fourier homogenization and specialist indexed WRS/Hexagon returned source and generic tempered-process prior but no identical theorem. Original program live WRS/Diderot/repo gate negative; Separate direct WRS, Diderot and source-specific registry search found no exact same theorem. Priority provisional.

## 1. Exact model and theorem

Fix alpha in (1,2). For eta→0, K_eta={k∈Z²:1/(2eta)≤|k|≤1/eta}, N=|K_eta|∼3π/(4eta²); K+ first nonzero coordinate positive, K−=−K+. e_k=k^perp/|k| and sigma_k(x)=sqrt(2)cos(k·x)e_k for K+, sqrt(2)sin(k·x)e_k for K−. Let C_alpha>0 normalize scalar symmetric stable Lévy measure C_alpha |z|^(−1−alpha)dz to exponent −|xi|^alpha. For each eta let independent identical symmetric pure-jump noises Z^k_eta have either

(T) hard truncation Lévy density C_alpha |z|^(−1−alpha) 1_{|z|≤epsilon_eta}, epsilon_eta>0;
(E) exponential tempering density C_alpha |z|^(−1−alpha) exp(−A_eta |z|), A_eta>0.

Choose one family T or E throughout (alternation is addressed as subsequences, not a single-type equivalence). Let X_eta start at fixed x∈R² and follow source Marcus SDE with per-mode coefficient a_eta=b_eta N^(−1/alpha), b_eta>0 arbitrary, encompassing source b_eta=u_eta tau_eta^((alpha−1)/alpha). Define physical cutoff/temper length
 c_eta=a_eta epsilon_eta in T, or c_eta=a_eta/A_eta in E.
Define mu_eta=N a_eta^alpha=b_eta^alpha, and
 lambda_eta=mu_eta min(1,c_eta^(2−alpha)).

All convergence below is in Skorohod J1 on each fixed finite time interval [0,T], for displacements X_eta−x.

(A) The family as eta→0 is tight iff lambda_eta is bounded for sufficiently small eta. It converges to the zero path iff lambda_eta→0. If lambda_eta is unbounded along a subsequence, that subsequence has a further nontight subsequence (indeed choose lambda_eta→∞); thus no other blowup phase.

(B) Suppose lambda_eta→lambda∈(0,∞) and c_eta→c∈[0,∞]. If c=0, limit is centered Brownian with per-coordinate covariance rate
  C_alpha lambda/(2−alpha) for T;
  C_alpha lambda Gamma(2−alpha) for E.
If c=∞, limit is isotropic symmetric alpha-stable with exponent −lambda 2^(alpha/2) M_alpha² |xi|^alpha, M_s=(2π)^−1∫|cos θ|^s dθ.

If 0<c<∞, put mu=lambda/min(1,c^(2−alpha)). Let theta and phi independent uniform [0,2π], e_phi=(cos phi,sin phi), sigma=√2 cos theta e_phi, and rho_c(z)=1_{|z|≤c} in T or exp(−|z|/c) in E. The exact limit is an isotropic symmetric pure-jump Lévy process with exponent −t Psi_c,mu(xi), where
 Psi_c,mu(xi)=mu C_alpha E_{theta,phi} ∫_R [1−cos(z xi·sigma)] rho_c(z)|z|^(−1−alpha) dz.      (1)
Equivalently the Lévy measure is mu times the angular-phase average of pushforwards under scalar map z↦z sigma. This is the genuine crossover: in T the limiting jump radius is at most √2 c, but the radial density is not simply sharp-truncated stable at c; in E it is a positive mixture of exponential temper scales. For finite c the law is neither Gaussian nor alpha-stable. Formula(1) includes exact stable limit at c=∞.

(C) In a fixed family T or E, convergence to a nondegenerate path law occurs iff lambda_eta→lambda>0 finite and c_eta has a limit in [0,∞]. All subsequential limits are exactly zero or the laws in (B), indexed by subsequential parameter limits. These parameters are identifiable for a nonzero limiting law. If allow alternation between T/E, take further subsequences of each family; common Brownian limits can coincide under suitable lambda constants, stable limits coincide, but finite positive c T/E laws are distinct (bounded vs unbounded jump radii). No single-type equivalence asserted for alternating families.

(D) If lambda_eta bounded, all path supremum moments of order 0<p<alpha uniformly bounded and converge whenever paths converge. If also c_eta bounded, ALL positive supremum and fixed-time absolute moments are uniformly bounded and converge. If c_eta→∞ and lambda_eta→lambda>0, fixed-time moments of order p≥alpha diverge for every t>0 by infinite stable limiting moments, so the p<alpha restriction there is sharp. No universal high-moment assertion at c_eta→∞ with vanishing lambda; rare jumps can dominate high moments.

For every finite c_eta, the exact covariance identity at finite eta is
 E[(X_eta(t)−x)(X_eta(t)−x)^T]=t C_alpha mu_eta c_eta^(2−alpha) R_2 Id,
 R_s=1/(s−alpha) for T, or Gamma(s−alpha) for E, s>alpha.
Intermediate law scalar cumulants at time t along any unit vector xi satisfy
 kappa_{2j}=t mu 2 C_alpha c^(2j−alpha) R_{2j} 2^j M_{2j}², j≥1;
odd cumulants zero. In particular kappa_4/kappa_2=(9/8)c² R_4/R_2. Thus spectral cutoff length and intensity separately recoverable from second and fourth cumulants.

## 2. Exact shear transform, bounds and finite covariance

The Marcus shear step x→x+a z sigma_k(x) is exact because k·sigma_k=0; independent processes have no simultaneous nonzero jumps. Thus X is centered Itô pure-jump martingale for each eta when c_eta finite; variance finite. Replace scalar physical variable u=a_eta z. Its measure per mode is (mu_eta/N) C_alpha rho_{c_eta}(u)|u|^(−1−alpha)du, with actual vector increment u sigma_k(X_-). Sign of negative-index modes immaterial by symmetry. For each eta this defines a unique global SDE (smooth bounded Lipschitz coefficients, finite variance, standard Poisson integral). All scalar measures absolutely continuous, symmetric. The following bounds hold uniformly in position; all constants may depend on alpha. Total vector tail≤C mu_eta r^(−alpha), truncated second moment≤C mu_eta r^(2−alpha), by ignoring cutoff profile≤1 and |sigma|≤√2. In addition full bracket is exact:
 sum_k sigma_k sigma_k^T=(N/2) Id from paired squares and quarter-turn symmetry. Scalar physical second moment per mode=(mu_eta/N) 2 C_alpha c_eta^(2−alpha) R_2. Therefore bracket deterministic t C_alpha mu_eta c_eta^(2−alpha) R_2 Id, proving stated covariance. For any s≥2 total conditional jump s-moment per unit time≤C_s mu_eta c_eta^(s−alpha), by scaling u=c_eta v and |sigma|≤√2. No unbounded small-jump first moment needed; symmetric compensation.

When c_eta≤1 and lambda bounded, Doob via full bracket gives conditional maximal bound C ell lambda/r², including after any stopping time S. When c_eta≥1, mu=lambda, split actual jumps at size r/2: big jump count compensator≤C ell lambda r^(−alpha), remaining square-integrable small-jump martingale bracket≤C ell lambda r^(2−alpha); removing jumps introduces no drift by symmetry at every position. Hence conditional maximal tail≤min(1,C ell lambda r^(−alpha)) for displacement during next ell. This also applies on stopped intervals; compensator bounds deterministic, not independent increments needed. Combine for fixed r: bound C ell lambda max(r^−2,r^−alpha). Bounded lambda implies compact containment (large r) and Aldous tightness (small ell) for deterministic initial x. Also fixed deterministic-time increments uniformly small in probability; along limits no deterministic time discontinuities. If lambda→0, choose ell=T and any fixed r in maximal bound, uniform path collapse. For p<alpha, integrate uniform sup tail at r≥1 (for c≤1 use r^−2) with p'<alpha larger than p to prove moment UI. For c bounded all higher moments by Poisson BDG: for s≥2,
 E sup_{t≤T}|X_t−x|^s ≤ C_s[(T mu c^(2−alpha))^{s/2}+T mu c^(s−alpha)].
These are uniformly bounded because ratio between mu c^(2−alpha) and lambda bounded for bounded c, and c^(s−2) bounded. J1 supremum norm functional continuous, deterministic-time evaluation continuous a.s. at Lévy limit; UI gives moment conclusions. Divergence of high moments at stable endpoint from portmanteau with bounded truncations of continuous norm powers.

## 3. Brownian endpoint c_eta→0

With lambda→lambda0>0 finite, exact bracket above converges to claimed constant times t Id, since min factor equals c^(2−alpha). Lindeberg: for fixed delta>0, total conditional vector jump square energy of increments exceeding delta is bounded by
 C mu_eta c_eta^(2−alpha) ∫_{|v|>delta/(sqrt(2)c_eta)} |v|^(1−alpha) rho_1(v) dv.
The prefactor lambda_eta bounded; integral→0 by integrability at infinity for both profiles. For hard cutoff this is eventually zero. Standard martingale FCLT applies to arbitrary eta-dependent state-dependent coefficients with deterministic limiting bracket and Lindeberg. Gives full Brownian path convergence for each finite T even if b_eta→∞ (indeed necessary here). No torus averaging or spatial-scale separation needed in this endpoint. Finite cutoff/tempering source fixed laws fall into this phase under corrected balanced amplitude: c_eta→0 because a_eta~N^−1/2, then lambda=mu (a epsilon or a/A)^(2−alpha). The exact variance coefficient agrees with source Eq7 balance and fixed-law antecedent.

## 4. Uniform torus smoothing when c_eta stays away from zero

Assume c_eta→c∈(0,∞] and lambda_eta→lambda0>0 finite; then mu_eta→mu0∈(0,∞) with formula above also when c=∞. In particular mu bounded above/below, c≥c0>0 eventually. The torus process X mod 2πZ² is symmetric conservative Feller: each individual shear is exact volume-preserving, inverse shear negative scalar jump; approximate by finite rates (truncate scalar jump away from zero, then L² convergence for each eta) to verify semigroup symmetry, as in audited fixed stable proof. Its symmetric jump Dirichlet form
 E_eta(f,f)=mu_eta C_alpha/(2N) sum_k ∫dx ∫rho_{c_eta}(u)|u|^−(1+alpha)|f(x+u sigma_k(x))−f(x)|² du
on normalized torus. Form identity at least lower bound on form domain via Lévy system and symmetric Beurling–Deny formula; trigonometric computations valid by Tonelli for L² translations.

For each pair at every x, one coefficient |sqrt(2)cos(k·x)| or |sqrt(2)sin(k·x)|≥1. Under y=u times that coefficient, measure becomes |coefficient|^alpha rho_c(y/|coefficient|)|y|^−(1+alpha)dy. On |y|≤c0, profile ≥1 in T (except endpoint measure zero) and ≥e^−1 in E. Pair thus dominates, POINTWISE in x, one direction jump integral over |y|≤c0; sign does not matter since y symmetric. Consequently
 E_eta(f,f)≥ C/N sum_{k+} sum_{m∈Z²} J_{c0}(m·e_k) |fhat(m)|²,
 J_{c0}(q)=∫_{|y|≤c0}(1−cos(yq)) |y|^−(1+alpha)dy.
For |q|≥1, substitute v=q y and restrict |v|≤c0; J≥C(c0)|q|^alpha. For |q|<1, J≥0≥C(c0)(|q|^alpha−1). Hence all q J≥C(c0)(|q|^alpha−1). Also N^−1 sum_{k+} |m·e_k|^alpha≥|m|^alpha/4 by quarter symmetry of sum squares and alpha<2 (m=0 trivial). Thus E_eta(f,f)+C'||f||²_2≥C''sum_m |m|^alpha |fhat(m)|² uniformly in eta. No false global lower bound on truncated single Fourier multiplier at arbitrary small q.

Fourier splitting R≥1 gives ||f||²_2≤C R²||f||²_1+C R^−alpha(E_eta(f,f)+C'||f||²_2). Optimizing R or setting R=1 gives standard fractional Nash
 ||f||_2^(2+alpha)≤C(E_eta(f,f)+||f||²_2)||f||_1^alpha.
As earlier fixed theorem, symmetry + energy identity u'=-2E(P_tf) and L1 contraction yield ||P_t||_{1→2}≤C_T t^−1/alpha and ||P_t||_{1→∞}≤C_T t^−2/alpha for 0<t≤T. For continuous f Feller upgrades essential sup to true sup. Riesz measure testing then gives all deterministic starting points a transition density bounded by C_T t^−2/alpha relative to normalized Lebesgue. No uniform regularity in individual mode derivatives assumed, no initial stationarity.

## 5. Exact moving-profile phase averaging

For fixed xi∈R² define scalar nonnegative symmetric symbol
 F_c(q)=C_alpha∫(1−cos(zq))rho_c(z)|z|^−(1+alpha)dz,
 with rho_inf=1. As c_eta→c∈(0,∞], F_{c_eta}→F_c uniformly for q in compact sets. Proof: (1−cos(zq)) bounded by min(2,K² z²/2) uniformly on |q|≤K, integrable against stable density. Profile converges pointwise except endpoints±c for hard truncation, so dominated convergence bounds the sup difference of symbols by integral of common dominating envelope times profile difference. In particular F_c continuous.

Using shear pairing, exponential generator −A_eta(x,xi)e^{i xi·x} with
 A_eta(x,xi)=mu_eta/N sum_{k+} H_{c_eta}(k·x,xi·e_k),
 H_c(theta,q)=F_c(√2 cos theta q)+F_c(√2 sin theta q).
Uniformly bounded, replace c_eta by c with o(1) uniform error, since mu bounded. For q in [-|xi|,|xi|], H_c jointly continuous and 2π-periodic in theta, so its Fejér polynomial in theta converges uniformly in theta,q by uniform continuity on compact product. Its constant Fourier coefficient is mean H_c=2 E_theta F_c(√2 cos theta q). For a fixed polynomial degree J, each nonconstant frequency term at x is j k and coefficient bounded uniformly in k/N. For ordered j,j' nonzero with |j|,|j'|≤J, collision jk=j'k' gives at most one k' for each k. Thus total collisions ≤4J² N, regardless of nonprimitive Fourier vectors. Orthogonality/Parseval yields L² norm squared O_J(1/N) for nonconstant sum. Let J→∞ after eta→0: centered A_eta tends to zero in L² torus. Mean of A_eta converges via annular lattice Riemann sum: full annulus angular law uniform, half annulus equivalent for even q symbol. Factor half paired count cancels mean2, giving
 lim mean A_eta = mu0 E_phi E_theta F_c(√2 cos theta xi·e_phi) = Psi_c,mu0(xi).
When c=∞, F_inf(q)=|q|^alpha by scalar normalization, giving exactly 2^(alpha/2)M_alpha²|xi|^alpha mu0. No equidistribution of individual deterministic position asserted: x=0 could violate pointwise averages, hence actual smoothing is essential.

Torus density domination for t≥delta and uniform bound of symbol gives
 E∫_0^T |A_eta(X_s,xi)−Psi_c,mu0(xi)| ds ≤ C delta + C_delta,T ||A_eta−Psi||_{L1(torus)}.
Send eta→0 then delta↓0. This gives integrated averaging for every deterministic x and fixed xi.

## 6. Lévy path identification and distinct parameters

Exponential martingale e^{i xi·X_t}−e^{i xi·x}+∫_0^t e^{i xi·X_s} A_eta(X_s,xi) ds holds by Itô. The integral error replacing A_eta by constant tends to zero in L1 uniformly over upper limit. Tightness from §2 and deterministic-time continuity in any limit allow passing identities with bounded continuous past cylinder tests under J1 (integrals continuous by almost-everywhere pointwise convergence and bounded integrands). The constant-coefficient exponential martingale problem implies conditional increment characteristic functions exp(−(t−s)Psi), via integrating factor and conditioning. Thus increments independent stationary; right continuity, uniqueness by finite-dimensional laws. Formula(1) is indeed Lévy–Khintchine for averaged pushforward since ∫(1∧|z sigma|²) rho|z|^-1−alpha bounded and averaged; no Gaussian term. This proves (B) also for finite c, infinity.

At finite positive c, scalar cumulants from jumps of finite moments and independent uniform phase+angle:
 ∫ z^(2j) C_alpha rho_c(z)|z|^−(1+alpha) dz = 2 C_alpha c^(2j−alpha) R_{2j};
 E(√2 cos theta e_phi·xi)^(2j) = 2^j M_{2j}² for |xi|=1.
Thus formula and ratio stated; kappa4>0 distinguishes Gaussian, finite second distinguishes alpha-stable with infinite variance; ratio kappa4/kappa2=(9/8)c² R4/R2 strictly determines c within each family and then kappa2 determines mu. Finite truncated law Lévy measure supported in radius≤√2c and has positive mass for annular radii sufficiently near that maximum (phase cosine near1). Tempered profile strictly positive all z so measure unbounded support; no equality across families. Endpoints also identifiable (stable intensity linear lambda, Brownian positive variance linear lambda). At stable c∞, fixed-time infinite variance and all p≥alpha divergence by limiting distribution and bounded test truncations. All positive limiting lambda processes nondegenerate at t>0.

## 7. Necessity of bounded intensity and complete phase

If lambda_eta→∞ along subsequence, choose further c_eta→c in compact extended [0,∞]. Consider X_eta at accelerated-small time t/ lambda_eta. The time-changed pure-jump kernel has exactly same cutoff c_eta and intensity mu_eta/lambda_eta (deterministic time change of Poisson drivers, equivalent to multiplying Lévy density). All proofs above depend only on physical kernel parameters mu,c and eta, not the particular decomposition a_eta,b_eta,epsilon_eta; so apply with new intensity-clock parameter lambda'=1. By (B), at t=1 the time-changed displacement converges to a nondegenerate law. But t_eta=1/lambda_eta→0, contradicting necessary initial continuity for any tight sequence in D([0,T],R²) J1 with common deterministic initial x. Explicit justification: if tight, by subsequence and Skorohod representation paths converge J1, time changes uniformly close to identity, right-continuous limit at 0, so values at t_eta→0 converge to x almost surely. Contradiction. If lambda merely unbounded, choose diverging subsequence. Converse tightness §2. If family converges zero but lambda fails→0, take further lambda positive finite or infinite: either nondegenerate limit or no tightness. For convergence to nonzero law, bounded lambda, every subsequence has parameter subsubsequence in compact [0,L]×[0,∞]; lambda cannot vanish on any subsubsequence by collapse. By (B), each gives one identifiable law, hence all parameter sublimits equal, so actual parameters converge. Conversely parameter convergence yields laws. This proves complete classification, including oscillating parameters by subsequences, and no finite-dimensional-only inference.

## 8. Final scope

The theorem is for unnormalized single tracer paths with arbitrary positive scalar amplitude and cutoff/tempering depending on eta in either fixed family. Other Lévy tail profiles and large-dimensional/multi-tracer random fields are not claimed. Critical kernel is averaged over phase AND direction; replacing by cutoff of already averaged stable law generally wrong. Ordinary Brownian balance in source Eq7 is prior correct, not a new error claim. No physical validation, no external submissions, no public edits.

[Audit 1](Audit-Moving-Prior.md) · [Audit 2](Audit-Moving-and-Field-Geometry.md).
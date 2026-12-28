# Exact functional stable CLT for the actual Riemann occupation estimator in every continuous potential

Full raw-estimator upgrade; two independent internal mathematical audits passed, external review and historical priority remain provisional. Parent rate theorem exact20876B [Sharp-Occupation-Rate.md](Sharp-Occupation-Rate.md). Oracle companion exact19718B [Oracle-Functional-Limit.md](Oracle-Functional-Limit.md). Here actual source raw estimator, not conditional oracle alone.  

## Source and prior

Pacheco–Pérez-Rojas, Environment Reconstruction for a Class of Diffusions (Jan2026), DOI10.1007/s11009-025-10231-0, https://link.springer.com/article/10.1007/s11009-025-10231-0, Definition7 Riemann sum with included final index, §5 Open Problem2 asks rough continuous potential rate. The parent establishes exact Θ(Δ^{3/4}) quenched RMSE, this manuscript proves complete functional stable Gaussian limit and exact risk constant for that actual estimator, plus joint law with oracle.

Mandatory prior: Ngo–Ogawa (2011), smooth diffusion indicator rate; Jacod (1998) Rates of convergence to local time of a diffusion (smooth local kernel CLT mechanism); Altmeyer–Chorowski (SPA2018) stationary spectral quadrature method; Altmeyer (Bernoulli2021 and arXiv1909.00474) related occupation estimators and regular Sobolev Itô-semi-martingale limits. Altmeyer–Le Guével (2022), arXiv2108.11632v1 https://arxiv.org/html/2108.11632, gives exact Brownian/symmetric stable raw MSE asymptotics in Theorem3, proof credited. Caution printed **arXiv v1** Theorem3 α>1 coefficient appears four times its own proof (see §7), final journal DOI10.1214/22-EJS2013 must independently verify before any published-version error claim. We derive constant independently without relying on printed prefactor. Ivanovs–Podolskij 2022 arXiv2001.02517 Thm3 Eq17 exact Brownian oracle process variance C_O prior (not new, credited in oracle companion), α-stable oracle CLT arXiv2210.07672 prior. Standard martingale-coboundary and Jacod stable FCLT prior: Jean Jacod, On continuous conditional Gaussian martingales and stable convergence in law (1997), Theorem3-2 https://www.numdam.org/item/SPS_1997__31__232_0.pdf, applicable to discrete deterministic meshes and continuous martingale with PRP. No claim of new method in generic semimartingales. Main distinction all continuous potentials even nonsemimartingale X, true rate+Gaussian function law from source and no modulus restriction. Direct current repo/WRS/Diderot/Luminary source gate negative in parent, broader conventional raw/rough-diffusion CLT searches yielded cited prior, no exact all-continuous potential theorem located. Priority provisional.

## 1. Theorem

Fix a continuous potential V, conservative recurrence-regular scale-speed diffusion X as in source, initial deterministic x0, fixed T, working quenched. Let ℓ_t(a) be continuous time-occupation density w.r.t. Lebesgue, ℓ_t(a)=e^{-V(a)}L^B_{A_t}(s(a)) by source scale-time representation and ordinary Brownian occupation formula. For finite bounded intervals [a,b] (a<b), and more generally real-valued compactly supported step functions f_j of finitely many fixed distinct thresholds z_1,...,z_m, let c_{jr} be signed jumps of f_j at z_r (choose right continuous representatives, endpoints immaterial except grid initial contribution OΔ). Then I_j(t)=∫_0^t f_j(X_s)ds, R^j_Δ(t)=Δ∑_{i=0}^{floor(t/Δ)} f_j(X_{iΔ}) (literal source convention), and O^j_Δ(t)=E[I_j(t)|G_Δ] oracle with G_Δ full regular grid observations up to T. Jointly, functional stable convergence relative to σ(X_s:0≤s≤T) in D([0,T]) J1 (limits continuous),
 Δ^{-3/4}(I_j−R^j_Δ, I_j−O^j_Δ)_j ⇒
 ( Σ_r c_{jr}[√C_O W_r(ℓ_t(z_r))+√(C_R−C_O) W'_r(ℓ_t(z_r))],
    Σ_r c_{jr}√C_O W_r(ℓ_t(z_r)) )_j,
all W_r,W'_r independent standard Brownian motions, independent of original path, with
 C_R = ζ(3/2)/(2π)^{3/2}≈0.165869,
 C_O = (13√2−15log(1+√2))/(45√π)≈0.065.
(Arbitrary fixed finite t≤T, exact value of C_R numerical ∼.1659 not relied on.) Signs consistent I−estimator. Exact squared risk also:
 lim Δ^{-3/2} E|I_j(t)−R^j_Δ(t)|²=C_R Σ_r c_{jr}² Eℓ_t(z_r).
Oracle analog C_O (parent companion). In particular literal source interval indicator has C_R[ℓ_t(a)+ℓ_t(b)] variance clock and RMSE constant, independent roughness of potential except occupation density. Exact strict inefficiency ratio C_R/C_O>1 in MSE, with independent Gaussian excess fluctuation. Stable halfline raw extension in law by spatial localization optional (§8), but only compactly supported f for exact RMSE here. No annealed uniform risk, growing T, growing thresholds or unknown-V oracle claim.

## 2. Setup and truncated corrector

Write μ=e^{-V}dx, P_t=e^{-tH} symmetric, ℰ=1/2∫|f'|²μ. Use parent all-continuous proof §2 local PHI one-sided sup_y p_s(x0,y)≤C s^-1/2 uniformly 0<s≤T, also uniform over starts x in fixed compact. Parent §3 spectral mollification yields for compact step f,
 ⟨f,min(1,ΔH)f⟩ ≤ C_f √Δ.                    (2)
For finite jumps mollify over ε-neighborhoods, ||f−g||²≤Cε, energy≤C/ε, choose ε=√Δ. μ path initial measure σ-finite stationary; integrated norm notation ||·||_{2,μ}. All integrals finite when stated.

Trapezoid error differs from literal left Riemann error O(Δ||f||∞) uniformly t, by telescoping endpoints and partial last interval. Thus analyze complete intervals i=0,...,m−1 with m=floor(t/Δ):
 δ_i(f)=Δ^-1∫_{iΔ}^{(i+1)Δ} f(X_s)ds−[f(X_{iΔ})+f(X_{(i+1)Δ})]/2.
It is bounded by 2||f||∞. Conditional mean at start b_Δ(X_{iΔ}), where
 b_Δ=B(ΔH)f=(∫_0^1 P_{rΔ}dr−(I+P_Δ)/2)f,
 B(z)=(1−e^{-z})/z−(1+e^{-z})/2, B(0)=0.
Taylor gives |B(z)|≤C min(z²,1), all z≥0. For fixed integer K≥1 define
 q=q_{K,Δ}=Σ_{l=0}^{K−1}P_{lΔ} b_Δ,   h=h_{K,Δ}=P_{KΔ}b_Δ.
These are bounded functions, ||q||∞≤2K||f||∞. Then (I−P_Δ)q=b_Δ−h, so
 D_i^K(f)=δ_i(f)+q(X_{(i+1)Δ})−q(X_{iΔ})−h(X_{iΔ})
 are bounded genuine martingale differences in continuous natural filtration sampled at mesh times. Exact identity for scaled trapezoid error:
 Δ^{1/4}Σ_{i<m}δ_i
  = Δ^{1/4}Σ_{i<m}D_i^K + Δ^{1/4}[q(X_0)−q(X_{mΔ})]+Δ^{1/4}Σ_{i<m}h(X_{iΔ}).
Middle vanishes uniformly t at fixed K by deterministic bound. Crucial last additive term must vanish in maximal L² as K→∞ after Δ→0.

## 3. Uniform spectral remainder, including deterministic start

For compact step f, define u∈L²(μ) via multiplier
 u = [e^{-Kz} B(z)/(1−e^{-z})]_{z=ΔH} f,
 multiplier assigned 0 at z=0. B small order z², denominator order z, so bounded, with
 |e^{-Kz} B(z)/(1−e^{-z})|² ≤ C K^{-1} min(1,z), K≥1.
Indeed z≤1 gives C e^{-2Kz} z²≤C K^{-1}z; z≥1 gives Ce^{-2Kz}≤C/K. Therefore ||u||²₂≤C K^{-1}√Δ by (2), and (I−P_Δ)u=h exactly μ-a.e. No divergence at constant eigenvalue. For a block of n mesh increments under stationary σ-finite μ,
 Σ_{i<m} h(X_{iΔ})=u(X_0)−u(X_{mΔ})+Σ_{i<m}[u(X_{(i+1)Δ})−P_Δu(X_{iΔ})], m≤n.
Thus
 E_μ max_{m≤n}|Σ_{i<m}h(X_{iΔ})|² ≤ C(n+1)||u||²₂ ≤ C(n+1)K^{-1}√Δ.
Use E_μ max_{m≤n}|u(X_mΔ)|²≤(n+1)||u||² by invariance; martingale Doob and integrated quadratic variance≤n||u||². Valid integrated σ-finite measure by applying Doob under P_x and integrating (each increment conditional martingale), versions μ-a.e. suffice. 

Transfer to point start: first term i=0 of h bounded ≤2||f||∞, normalized Δ^.25 vanishes. Dyadic index blocks [2^l,min(2^{l+1},floor(T/Δ))) start time s=2^lΔ, length nΔ≤s, n≥1. p_s(x0,y)≤C s^-1/2 dominates integrated measure. Normalized squared maximum within block ≤ C Δ^{1/2} s^-1/2 (n+1) K^-1√Δ ≤ C K^-1 s^{1/2}. Minkowski sum of block maxima ≤C_T K^-1/2 Σ s^1/4 ≤C'_T K^-1/2 (geometric). Thus
 limsup_{Δ→0} ||sup_{t≤T}|Δ^1/4 Σ_{i<floor(t/Δ)} h(X_{iΔ})|||_{L²(P_x0)} ≤ C_T /√K.     (3)
This is maximal, not merely terminal, independent K. For Brownian initial Lebesgue integrated stationary measure directly, same bound for normalized whole horizon with C_T. Boundary corrector q endpoints under Leb measure have ||q||₂≤2K||f||₂, so at fixed terminal their normalized L²→0 as Δ→0, though sup max not needed there. This latter stationary terminal comparison used only to identify universal constant.

## 4. Fixed-K near-threshold covariance profiles

For a single halfline F_a(x)=1_{x≥a}, define b,q,h and D^K by same Markov expectation formulas (bounded, even if F_a not L²). Compact step f is constant plus linear combination of finitely many distinct halfline indicators with jumps c_r; formulas linear, constants give zero error. Thus D^K(f)=Σ c_r D^K(F_{z_r}), and same for oracle residual below. We do **not** use spectral estimate (3) for halfline not L²; only for compact f.

Brownian scaled profile: at unit step standard Brownian W started z, define δ(F_0), B_0(z), q_{K,1}(z), h_{K,1}(z), D_0^K(z) by same formulas Brownian semigroup at Δ=1. Let
 g_K(z)=E_z[(D_0^K)^2]≥0, C_K=∫_R g_K(z)dz.
For physical diffusion denote g_{K,Δ,a}(x)=E_x[(D_0^K(F_a))²]. We have for fixed K,M
 sup_{|z|≤M}|g_{K,Δ,a}(a+√Δ z)−g_K(z)|→0,                 (4)
and crossing Gaussian envelope
 g_{K,Δ,a}(x)≤C_K^* exp(−c_K|x−a|²/Δ) on fixed compact K_0 containing a,x0; sup outside K_0 ≤C_K^*e^{−c_K/Δ}.             (5)
Here C_K^* finite bound constant not integrated C_K, and c_K>0. Brownian g_K obeys global analogous squared-Gaussian envelope; no discontinuity assumptions needed at z=0. 

Detailed justification (5): |δ|≤1 and nonzero only if path hits a during step; |b(x)|≤P_x(hit by Δ). Then |P_{lΔ}b(x)|≤P_x(hit a by (l+1)Δ) by Markov. Hence |q(x)|≤K times probability hit by KΔ, squared ≤K² times that probability. Also E_x q(X_Δ)²≤K² P_x(hit by (K+1)Δ). h term analogous. Sum of these bounds controls E D² by C_K^* P_x(hit by (K+1)Δ). Apply oracle companion natural-scale stopped martingale crossing bound (3) with duration (K+1)Δ; for x outside physical compact must first reach compact boundary or threshold crossing can't occur, then strong Markov. All K fixed. Distinct threshold cross expectation negligible uniformly x because at least one of two thresholds has distance≥half fixed separation (within compact), Cauchy–Schwarz (5). Outside compact both rare.

Proof (4): local rescaled paths from a+√Δ z, |z|≤M, converge weakly on [0,K+1] to unit standard Brownian from z, uniformly for starting z in compact (i.e. along any Δ→0,z_Δ→z). This follows directly using source scale-time construction: on fixed scaled compact interval, derivative of scaled scale function relative to w(a) tends uniformly to1 and inverse clock coefficient tends uniformly to1; couple via single Brownian path and stop on leaving a larger fixed interval; continuous path yields uniform time-space convergence before exit. Probability of exiting larger scaled interval bounded by 2exp(−c(A−M)²/(K+1)) by same crossing estimate; let A→∞. Equivalently derive finite-time kernels via parent killed spectral convergence and tightness from scaled local quadratic-variation bound. Occupation of halfline is a continuous functional of path at Brownian sample paths with zero time at0; fixed positive-time endpoint indicators continuous a.s. under Brownian. f(start) for z_Δ may not converge to f(z) at z=0, but algebraically separate this deterministic term, same Brownian comparison at z_Δ. Specifically b_Δ(a+√Δ z)=∫_0^1 P_{rΔ}F_a−.5F_a(start)−.5 P_ΔF_a; terms with r>0 converge to Brownian uniformly for bounded z for r≥ε by killed kernels, r<ε bounded contribution. In q and h, combine P_{lΔ}b terms using Markov; all positive-time terms converge uniformly, only deterministic F_a term (l=0) matches exactly F_0(z). Therefore q compares uniformly with Brownian q at same z, and h entirely continuous profile. For random endpoint of first interval, weak convergence, uniform convergence on compact plus tails, and Brownian endpoint density handle the sole possible threshold jump. For initial z_Δ→0 with differing side, D_0^K contains δ(start) plus −q(start): δ includes −.5 F(start); q contains −.5F(start) from b at l0, so these cancel exactly! h has no point term K≥1. Thus D_0^K's limiting profile is continuous in initial z, and expectations of bounded square converge uniformly by compactness plus path convergence. This proves (4), including z=0. No bridge conditional law convergence needed for raw D.

Oracle residual for threshold a in normalized step U_i=Δ^-1∫F_a,
 J_i(a)=U_i−E[U_i | endpoints].
It is martingale difference in full X filtration, bounded ≤1. Prior oracle companion proves its start-conditional variance v_{Δ,a} obeys same local convergence to g(z) and envelope. Exact mixed bracket:
 E_x[D^K(F_a) J(a)] = E_x Var(U|Y)=v_{Δ,a}(x),
since D=U plus functions of endpoints and starting-predictable terms, each orthogonal to J by definition. For distinct thresholds a,b, all raw/oracle covariance terms bounded by geometric mean of start-conditional variances, hence negligible exponentially. Thus the covariance clock for joint raw corrected+oracle vector has same-level 2×2 blocks integrated constants matrix[[C_K,C_O],[C_O,C_O]], all cross-level 0. PSD holds since conditional covariance PSD and integration/limit preserve it; C_K≥C_O.

## 5. Conditional variance-clock convergence and stable FCLT

The oracle companion §§2–4 proves grid local time consistency for *any* bounded exponentially localized measurable kernel g(z), via h_Δ=Δ^-1/2 g((x−a)/√Δ) truncated physical compact, ||h||²≤CΔ^-1/2, same stationary spectral general bound and dyadic transfer giving Riemann-integral error O_L²(Δ^1/4). Continuous integral → ℓ_t(a)∫g a.s. and L¹, uniform second-moment bound from local PHI in two successive time increments. Replacement of local kernel by Δ-dependent variance profile using uniform near-window convergence and tails (5) gives
 √Δ Σ_{i<floor(t/Δ)} g_{K,Δ,a}(X_{iΔ})→ C_K ℓ_t(a) in L¹ for each t;
analogous oracle v→C_Oℓ. The same proof applies with g_K here: no hidden regularity (measurable bounded decaying suffices). Uniform in t convergence in probability for each monotone bracket clock follows continuity of ℓ_t and finite deterministic mesh. Cross-level sum vanishes exponentially after scaling, uniformly. Centered difference increments scaled Δ^1/4 bounded by C_K^* Δ^1/4, hence conditional Lindeberg for fixed K. Therefore joint predictable covariance clocks converge to continuous random PSD clocks, including all same-level raw/oracle cross terms exactly C_O.

For stable (not simply weak martingale) FCLT check reference martingale and orthogonality. Natural scale Y_t=s(X_t) is source Brownian B_{A_t}; bracket A_t=∫_0^t e^{2V(X_u)}du. Let W_t=∫_0^t e^{−V(X_u)}dY_u, a Brownian motion by quadratic variation t. Use natural filtration of X with usual augmentation; all its martingales admit PRP in W. Indeed invertible continuous clock A_t is recovered from X trajectory, and B up to A_t recovered via Y and inverse clock; conversely X up to t reconstructed from stopped B path via source clock. Thus F_t^X=F^B_{A_t} for canonical Brownian representation with completed natural filtration. For bounded terminal variable Z∈F_T^X=F^B_{A_T}, martingale E[Z|F^B_u] has Brownian stochastic-integral representation, and optional time change gives E[Z|F_t^X]=E Z+∫_0^t ħ_s dY_s, equivalently W integral (local bounded positive e^V). Standard time-change theorem for Brownian stochastic integrals; no assumption of strong uniqueness of natural-scale SDE driven by W. A bounded martingale orthogonal to W is constant. This verifies the extra orthogonal-martingale condition in Jacod1997 Theorem3-2, with reference W square-integrable over fixed T; time rescaling and deterministic mesh versions from same discrete theorem.

Direct conditional cross bracket with W tends to zero uniformly: for one raw corrected component,
 |E[Δ^1/4 D_i^K (W_{(i+1)Δ}−W_{iΔ}) | F_{iΔ}]|
 ≤ Δ^3/4 √(g_{K,Δ,a}(X_{iΔ}))
because Brownian increment conditional variance Δ. Envelope (5), with exponent halved, and point density bound give Σ_i E√g≤C_K Δ^-1/2 as in oracle proof (i0 bounded, for i≥1 integrals C√Δ(iΔ)^−1/2). Thus total expected absolute cross bracket≤C_K Δ^1/4→0. Same for oracle. All drift means exactly zero. Discrete stable martingale theorem now gives joint functional stable convergence for fixed K, relative to F_T^X, to centered conditional Gaussian martingales with above clocks and independent across levels. They can be represented by independent new Brownian pairs common within level, raw corrected = √C_O W_r(ℓ)+√(C_K−C_O)W'_r(ℓ), oracle=√C_O W_r(ℓ). This representation valid even when ℓ flat or zero because clock continuous increasing. No issue absolute continuity of clock w.r.t. dt: Jacod Thm2-1(i) conditional Gaussian general continuous clock, not restricted (ii). Oracle continuous error differs from complete-step sum uniformly OΔ^.25 (normalized last partial). For actual compact step f_j aggregate via jump coefficients.

## 6. Identify C_K limit via independent exact stationary Brownian Fourier computation

No need printed stable-process prefactor. Consider standard Brownian motion under initial Lebesgue σ-finite stationary law, f=1_[0,1], n full mesh steps, nΔ→T>0. Error left Riemann integral−sum. Trapezoid differs by Δ(f(X_end)−f(X_0))/2, integrated L² norm ≤Δ||f||₂, negligible after Δ^-3/4. Spectral integral under Brownian H=−(1/2)d²/dx², Fourier convention ^h(ξ)=∫h(x)e^{iξx}dx. One-step unit signed quadrature η=du−δ0 on [0,1]. For λ rescaled z=Δξ²/2, let
 D(z)=∫∫ e^{-z|u−v|}η(du)η(dv),
 c_l(z)=e^{-lz}(∫ e^{zu}η(du))(∫e^{-zv}η(dv))≤0, l≥1.
Then variance kernel averaged per step v_n(z)=D(z)+2∑_{l=1}^{n−1}(1−l/n)c_l(z) nonnegative (covariance PSD), ≤C min(1,z) by diagonal bound parent. For fixed z>0, summable geometric correlations, hence
 v_n(z)→v(z)=coth(z/2)−2/z.
Explicit algebra:
 D=1+2e^{-z}/z−2(1−e^{-z})/z²,
 2∑c_l=2[(1−e^{-z})/z²−1/z−e^{-z}/z+1/(e^z−1)],
 sum v=1−2/z+2/(e^z−1). At z0 define0.

Integrated squared error
 E_μ(error²)= nΔ² ∫_R v_n(Δξ²/2) (2−2cos ξ)/(2πξ²) dξ.
Normalize Δ^-3/2 and substitute u=√Δ ξ:
 = nΔ ∫_R v_n(u²/2) (2−2cos(u/√Δ))/(2πu²)du
 → (2T)/(2π) ∫_R v(u²/2)/u² du
 =2T C_R. 
Dominated convergence for v_n replacement under integrable majorant C min(1,u²)/u²; then Riemann–Lebesgue lemma for oscillatory cos term. This is stationary Lebesgue integrated law with two interval endpoints, not point start law. Per-boundary
 C_R= (1/(2π))∫_R v(u²/2)/u² du
    = (1/(2√2π))∫_0^∞[coth(z/2)−2/z] z^{-3/2}dz
    = ζ(3/2)/(2π)^{3/2}.
For final equality, standard coth partial fraction coth(z/2)−2/z=4z Σ_{l≥1}(z²+4π²l²)^−1; Tonelli positive and ∫_0∞ z^-1/2/(z²+a²) dz=a^-3/2 π/√2 (scale and beta integral). Constants give exactly Σ(2πl)^−3/2. No numerical estimation.

Now match stationary Brownian corrected martingale variance at fixed K. Orthogonality of D_i gives normalized E_μ|Σ Δ^.25D_i(f)|²=Δ^.5 n ∫g_{K,Δ,[0,1]}(x)dx. By near-threshold (4), both endpoints contribute their ± halfline square profiles, and cross covariance exponentially negligible; integrated over x including outside compact: for Brownian all x global crossing exp tail in distance to fixed endpoints, so outside compact contributions o(√Δ); near endpoints substitute scaled x, use dominated tails. Hence →2T C_K with C_K=∫g_K. (In fact rescaled Brownian halfline profiles exactly selfsimilar, no convergence needed individually.) Compare to raw via (3) stationary version and q telescoping vanishes fixed K in L², gives
 |√(2T C_K)−√(2T C_R)|≤C_T/√K.
Thus C_K→C_R and no reliance on literature's questionable prefactor.

Return general V. For any fixed finite intervals step linear combinations, corrected joint stable FCLT §5 plus maximal approximation (3) and q telescoping permit K→∞ via standard convergence-together, stable because joint with any bounded path-measurable test is preserved under uniform small remainder. The limits at fixed K converge uniformly on [0,T] on same extension using shared W_r,W'_r and continuous clocks when C_K→C_R. This proves functional stable theorem §1. Exact fixed-t risk by L¹ of conditional brackets and martingale isometry, then L² triangle with (3), K→∞: scaled norm difference ≤C_T/√K. Thus raw risk constant C_R sums signed jump squares, and oracle C_O parent. Strict C_R>C_O follows explicit constants (e.g. C_R≥(2π)^−3/2(1+2^−1.5)>.085, C_O≈.065 or elementary inequalities), or direct positive extra variance known prior. Joint oracle/raw covariance exactly C_O same levels (section5), so limiting extra Gaussian independent given clocks (independent drivers). C_R exact new rough-potential conclusion, Brownian constant prior-derived up to correction below.

## 7. Specific arXiv v1 variance prefactor discrepancy, not final journal claim yet

Direct Altmeyer–Le Guével arXiv2108.11632v1 HTML lines99–101 prints theorem3 1<α≤2 coefficient T^{1−1/α} [2Γ(1/α)/(πα²)] E|X_1| ∫ψ(x)x^{−2+1/α}dx with ψ fractional-part variance. Their own proof lines290–293 states exact identity
 V_{T,n}=Δ²/4 + Δ²/8 E[ ψ(nD)/(D(1−D))]
 = Δ²/4 + Δ²/4∫_0^{n/2} ψ(x)/[x(1−x/n)] f_D(x/n) dx.
Lemma19 lines570–592 states endpoint x^{1−1/α} f_D(x)→[2Γ(1/α)/(πα²)]E|X_1|. Combining this stated identity and lemma (their dominated convergence bound line297) produces **one fourth** of the printed prefactor for α>1, not printed factor. At α=2, D=ratio of squares of independent equal-scale normals, exactly Beta(1/2,1/2); this independently confirms f_D endpoint1/π and their proof gives raw MSE coefficient √T/(4π) ∫ψ(x)x^-3/2 dx, not √T/π. Our Fourier constant gives exactly consistent dimensionless ratio after dividing expected Brownian occupation density Eℓ_T(0)=√(2T/π) under standard unit Brownian (α2 convention is √2 Brownian but positive-sign occupation same). The identity ∫_0∞ψ(x)x^-3/2 dx=−8ζ(−1/2) follows by partition integration or Abel sums, and zeta functional equation −ζ(−1/2)=ζ(3/2)/(4π). Thus proof coefficient equals C_R√(2T/π). Note factor discrepancy only verified against arXiv v1; final journal DOI10.1214/22-EJS2013 publisher full-text blocked in our web tool, HAL-03324325 availability not verified. Do not assert published version retains error until direct check. Source prior still credited for exact identity and objective. No separate all-α error theorem or proof of their finite identity asserted here; merely algebraic inconsistency of their v1 displayed formula vs proof, Brownian correct value independently proved above for compact intervals and via optional localization below only stable law. Final journal may already correct.

## 8. Scope, optional halfline functional stable law, and no overclaims

For halfline [a,∞), choose compact approximant [a,B], B>a. On event sup_{t≤T} X_t<B (probability→1 as B→∞ by continuous conservative path), true occupation and raw Riemann estimator agree for all t, apart from trivial equality endpoint case excluded by strict event. Limiting extra threshold clock at B vanishes on same event because occupation density supported in path range. Thus functional stable raw halfline follows by localization (finite thresholds jointly if desired), **not** automatic global exact halfline L² moment limit for unbounded potentials. Oracle estimator for halfline differs from compact oracle even on event path stays below B because conditional expectation includes other possible bridges; our oracle companion already proves true halfline risk and law separately, but this note restricts joint raw/oracle exact transfer to compact intervals or compact steps. No growing-horizon, varying V with Δ, unknown-law implementable oracle, local time estimator CLT, or numerical hardware claim. External prior and specialist review remain provisional; no public edits.

Additional primary source comparison: Ronan Le Guével's later [HDR thesis, Theorem 2.11, printed page 30](https://perso.univ-rennes2.fr/system/files/users/leguevel_r/HDR_Finale.pdf) restates the same printed coefficient as the v1 preprint. The final journal full text could not be accessed, so the discrepancy is asserted only for the directly inspected arXiv v1 and HDR statement, not the final journal. Brownian exact asymptotic mechanism and oracle coefficient remain prior. [Audit 1](Audit-Raw-Hypercube.md) · [Audit 2](Audit-Raw-Geometry.md).
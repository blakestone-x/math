# Sharp additive spectral asymptotics of the WFR KL flow beyond log-concavity

Internally independently audited theorem; external priority remains provisional. Source Carles Domingo-Enrich and Aram-Alexandre Pooladian, *An explicit expansion of the Kullback–Leibler divergence along its Fisher–Rao gradient flow*, TMLR 2023, latest arXiv2302.12229v1 https://arxiv.org/pdf/2302.12229, Eq(5), §1.1 and numerical WFR discussion. Their exact e^-2t FR asymptotic and LSI transport estimates are prior; they ask about additive WFR rates. More directly, Crucinio–Pathiraja, *Preservation of Log-Concavity and Convergence of Wasserstein–Fisher–Rao Gradient Flows*, arXiv2609.18118v1 (Sep16 2026) https://arxiv.org/pdf/2609.18118, Proposition1 already proves Jeffreys divergence bound exp[−(απ+1)t] under strong log-concavity/curvature conditions and without their earlier warm-start condition; §5 explicitly leaves weakly log-concave, nonconvex and multimodal targets open. Their earlier arXiv2511.18060 latest (Gaussian exact flow and splitting, Lemma3.1/Prop3.2) already gives exact multivariate Gaussian KL formulas and additive exponents. Lu–Lu–Nolen arXiv1905.09863 foundational WFR/BDL exponential convergence; Lu et al. later pure birth-death global rates; Carrillo et al. 2026 (cited as Thm5.6 in CP) Jeffreys gradient dominance. Mandatory additional direct prior Mustafi–Mukherjee arXiv2605.23879v1 https://arxiv.org/pdf/2605.23879 Lemma8 and Prop2 already derive compact-domain log-density ratio oscillation and pointwise envelope O(e^-t). We credit this mechanism and use a simple normalized-semilinear representation extending it abstractly, not claim first oscillation bound. Duan–Hertrich–Steidl arXiv2610.10278v2 studies discrete WFR JKO convergence without target geometry, not this sharp continuous spectral result. Recent primary conventional searches + indexed WRS, Hexagon, LTS, certXiv, aiXiv, AIProofWatch exact IDs/title/spectral gap no matching all-reversible profile; live blakestone-x/math source ID query no match. Negative gate provisional. The exact new theorem is a sharp Poincaré (not LSI) spectral exponent and asymptotic profile on the broad two-sided bounded-ratio class, with arbitrary L1 start for compact elliptic targets; no convexity, no particle/discrete solver performance claim, no unrestricted noncompact arbitrary initialization claim.

## 1. Setup and theorem

On probability space (X,π), let P_t=e^{-tA} be a strongly continuous, self-adjoint conservative Markov semigroup on L²(π) (hence positivity, constants preserved, L∞ contraction). Generator A≥0. Assume the bottom of spectrum on H0={g:∫g dπ=0} is λ≥0, finite, H0 nonzero. In particular λ>0 is the exact Poincaré spectral gap. For smooth reversible diffusion π∝e^{-V}, A=−Δ+∇V·∇, this is the actual source WFR KL PDE for density ratio u=dρ/dπ:

 (∂t+A)u=−u logu+u Eπ[u logu],  Eπu=1.                        (1)

For arbitrary abstract Markov semigroup we call (1) the analogous reaction-diffusion equation, not a literal Wasserstein geometry claim.

Assume initial u0 has 0<ℓ≤u0≤M<∞ almost everywhere, Eπu0=1. Then unique bounded-ratio mild solution exists globally. Write h=u−1, σ=1+λ, P_λ spectral projection of A|H0 onto {λ} (possibly zero even if λ>0, no isolated eigenvalue assumption). There is finite constant C depending on ℓ,M such that

 ||h(t)||∞ ≤ C e^-t,  ||h(t)||₂ ≤ C e^-σt ||h(0)||₂.            (2)

For some a∞∈ran(P_λ), we have

 e^{σt} h(t) → a∞ in L²(π),                                   (3)
 a∞=P_λ h(0)+∫_0^∞ e^{σs} P_λ N(h(s)) ds,

where N is the exact nonlinear remainder in (4) below. Hence for every fixed q≥1 finite (q=1 is KL),

 e^{2σt} R_q(ρ_t||π) → (q/2)||a∞||₂²,
 e^{2σt} KL(π||ρ_t) → (1/2)||a∞||₂²,
 e^{2σt} J(ρ_t,π) → ||a∞||₂².

All divergences decay O(e^-2σt), with positive exact coefficient whenever a∞≠0. If λ is isolated with next spectral bottom ≥λ+g, g>0, convergence in (3) has error O(e^-min(1,g)t) if g≠1, O((1+t)e^-t) if g=1. If no remaining spectrum it is O(e^-t). This is a direct spectral statement, not an assertion every initialization has exactly this decay exponent.

Sharpness: if P_λ≠0, arbitrarily small bounded mean-zero initial perturbations of 1 have a∞≠0. More generally, even if λ is not an eigenvalue, for every δ∈(0,1) there exist arbitrarily small bounded initial perturbations with ||h(t)||₂≥cδ e^{−(σ+δ)t} for all sufficiently large t. Thus no uniformly improved exponential rate beyond 2σ over the stated class, for any Markov target. This compares with pure W rate 2λ in the same bounded-ratio/spectral sense, and pure FR rate2; exact additive exponent. Since λ≥1/C_LSI whenever LSI from source Eq(3) holds, this also gives additive WFR asymptotic rate at least 2+2/C_LSI in this class, with optimal spectral rather than LSI constant. For λ=0 one still obtains rate2; if eigenspace λ=0 includes invariant nonconstant functions, the same projection statement holds.

No warm ratio on compact: if P_t is the conservative reversible elliptic diffusion on a connected compact smooth manifold without boundary with smooth strictly positive π (or a smooth connected compact reflecting domain with usual positive Neumann heat kernel), every nonnegative L1 density u0 of mass1 has a global solution regular and strictly positive for t>0, enters the bounded-ratio class at any fixed t0>0, and the same exact asymptotic statements hold with coefficient shifted in time. No log-concavity required; arbitrary multimodal V allowed. Standard elliptic heat kernel on such compact space has bounded strictly positive kernel at each positive time. Abstract analogue holds wherever P_t maps L1 to L∞ for t>0 and has positive lower kernel bounds, with the mild construction below. No claim for arbitrary initial singular measures/noncompact starts.

## 2. Scalar normalization and uniform comparison (prior oscillation credited)

Solve independent semilinear equation (∂t+A)v=−v logv with v(0)=u0. For bounded strictly positive initial data, use a globally Lipschitz truncation of the nonlinearity outside [min(ℓ,1),max(M,1)] and standard mild fixed-point on L², using conservative positive semigroup for comparison. Explicitly add a sufficiently large linear multiple cv to the nonlinear map to make it increasing on that interval, and Picard iteration in the variation-of-constants formula for A+c preserves order; constant scalar ODE lower and upper solutions keep all values in the interval. Hence the truncation is never used, solution unique there and global. The constant barriers are ℓ^{e^-t} and M^{e^-t}, since y' =−y logy. Taking mass Z=Eπv gives Z'=−Eπ[v logv]. Then u=v/Z satisfies (1): v logv/Z=u(logu+logZ), and Z'/Z=−Eπ[u logu]−logZ. Conversely given u bounded positive solving (1), Z'=−Z(Entπu+logZ), Z(0)=1 yields v=Zu; uniqueness follows. These quotient calculations can be justified in mild form by scalar integration product rule since bounded reaction and test-function weak formulation, or using semigroup smoothing for times>0.

As ∫dπ=1, Z between same two scalar barriers, giving pointwise

 (ℓ/M)^{e^-t} ≤ u(t) ≤ (M/ℓ)^{e^-t}.

Thus ||logu||∞≤ log(M/ℓ)e^-t, ||h||∞≤C e^-t (exponential inequality with bounded exponent). If u0=1+bφ, bounded mean-zero φ and small real b, same bounds with C=O(|b| ||φ||∞), uniformly for b small. This reproduces the compact case of Mustafi–Mukherjee Lemma8/Prop2 and gives a semigroup proof not requiring a spatial max on noncompact domains.

## 3. Spectral perturbation with integrable nonlinear remainder

Define g(z)=(1+z)log(1+z)−z. On the fixed range u∈[ℓ/M,M/ℓ], Taylor gives |g(h)|≤C h². Since Eπh=0, Entπu=Eπg(h). Exact equation on H0 becomes

 h'=−(A+I)h + N(h),  N(h)=−g(h)+(1+h) Eπg(h).                 (4)

EπN=0. The quadratic bound and probability mass yield ||N(h)||₂≤C||h||∞||h||₂ (use ||g(h)||₂≤C||h||∞||h||₂ and |Eg|≤||g||₂; bounded ||1+h||₂). Constants uniform in time and locally uniform in bounded positive initial ratio. With comparison §2 and semigroup norm ||e^{-t(A+I)}||H0≤e^-σt, Duhamel gives

 e^{σt}||h(t)||₂ ≤ ||h0||₂ + C∫_0^t e^-s e^{σs}||h(s)||₂ ds.

Gronwall gives second (2), and in particular ||N(h(t))||₂≤C||h0||₂ e^{−(σ+1)t}. For b-small perturbations h0=bφ, comparison constant O(|b|), hence remainder estimate improves coefficient to O(b²), uniformly all t≥0.

Let B=A|H0−λI≥0. Multiply Duhamel by e^{σt}:

 e^{σt}h(t)=e^{-tB}h0+∫_0^t e^{-(t−s)B} e^{σs}N(h(s))ds.

By spectral theorem e^{-tB} converges strongly to P_λ, even when the spectrum has no gap above λ. The integrand norm bounded by C e^-s times fixed initial norm, an integrable function. DCT in L² yields (3) and stated coefficient. If spectrum beyond λ at distance g, the complement term bounded by e^-gt||h0||+C∫_0^t e^{-g(t−s)}e^-s ds, and tail of P integral O(e^-t); gives rates listed. This derivation uses only the linear self-adjoint gap, not nonlinear convexity.

For fixed q>1, bounded ratio and h∞→0 give E u^q=1+q(q−1) E h²/2+O_q(||h||∞||h||₂²) by Taylor and mean zero; logarithm similarly. KL forward E u logu = E h²/2+O(||h||∞||h||₂²); reverse KL −E logu same expansion. This proves all divergence claims and asymptotic constants, including zero limit when coefficient vanishes. q=∞ not claimed. Pure W on bounded ratio is h=P_t h0, whose corresponding spectral asymptotic rate is 2λ; FR only A=0 gives known e^-2t and (3) coefficient centered log u0 from explicit formula. Thus precise additive interpretation with source normalizations.

## 4. Sharpness, even without bottom eigenfunction

If P_λ nonzero, bounded mean-zero φ with P_λφ≠0 exists by truncation/density in H0. For h0=bφ, small b, coefficient formula gives a∞=bP_λφ+O(b²) in L², so nonzero for sufficiently small b≠0. When λ=0 this includes nonconstant invariant functions.

For continuous spectrum or any other case, fix δ∈(0,1). Let Qδ be spectral projection onto [λ,λ+δ] in H0, nonzero by definition of inf spectrum (choose a smaller interval if desired). Choose bounded mean-zero φ with Qδφ≠0 and small b. On this subspace inverse semigroup e^{t(A+I)} is bounded for fixed t, with norm at most e^{(σ+δ)t}. Duhamel restricted to Qδ:

 e^{t(A+I)}Qδ h(t)=b Qδφ+∫_0^t e^{s(A+I)} Qδ N(h(s)) ds.

Remainder norm integral ≤C b²∫_0^∞e^{−(1−δ)s}ds. Hence left side converges to nonzero vector for small b; invert operator to get ||h(t)||₂≥||Qδ h(t)||₂≥c|b|e^{−(σ+δ)t}, large t. Since each fixed q divergence comparable to χ² at late time, no improved uniform exponent 2σ+η possible: take δ<min(1,η/2). This excludes an artificial spectral discreteness assumption for rate optimality, but not claims exact coefficient positive in continuous-spectrum case.

## 5. Compact elliptic target, arbitrary L1 density start

Detailed mild extension for P_t with compact positive heat kernel (or the stated abstract ultracontractive/positive lower bounds). Set f(v)=−v logv for v>0,f(0)=0, continuous, f≤1/e. First take bounded nonnegative initial min(u0,N), N≥1. Solve by strictly positive approximations min(u0,N)+a, a↓0 as in §2; comparison produces decreasing limit, bounded by max(N+1,1) on finite time ranges. DCT in mild formula with f continuous bounded on this interval proves existence and L² continuity; zero allowed initially. Solutions for successive N increase by comparison. Since f≤1/e and conservative positive P_t, variation of constants gives uniform envelope

 0≤v_N(t)≤P_t u0+t/e.

For every t0>0 and bounded time interval [t0,T], the envelope uniformly bounded by ultracontractivity at t0 and semigroup property. Thus the increasing pointwise limit v(t) satisfies mild equation on each [t0,T] by DCT, and is L1-continuous at0: positive part of v(t)−u0 bounded in L1 by ||P_t u0−u0||₁+t/e→0, negative part bounded by that for v_N(t)−u0 with limsup≤||min(u0,N)−u0||₁→0. P_t strongly continuous on L1 follows by probability-space density of L² and L1 contraction.

Mass positive at all positive times: choose N with positive truncated mass and v_N≤N (for N≥1 after approximation); its equation f(v_N)≥−log N v_N, so v_N(t)≥e^{-t log N}P_t min(u0,N), by linear variation of constants, and lower strictly positive inf for any t>0 via positive kernel lower bound. This also gives v bounded below and above at each t>0, both uniform on [t0,T]. Normalize by its finite mass to obtain global u(t) satisfying (1) for positive times and L1 trace u0 at0; enters bounded-ratio class at any t0>0. For uniqueness in this constructed locally bounded positive-time class, any two nonnegative solutions v,w with L1 traces obey the comparison inequality for positive-part difference D(t)=E(v−w)_+, D'(t)≤E 1_{v>w}[f(v)−f(w)]≤E f((v−w)_+)≤f(D(t))=−D logD. First inequality is Kato's inequality for positive Markov semigroup (for smooth diffusion integration by parts with smooth convex approximations to x_+; equivalently use semigroup L1 contraction and derivative), second follows f concave with f(0)=0 and f(x+y)≤f(x)+f(y), third Jensen. For times s>0 both solutions bounded, inequality integrates to D(t)≤D(s)^{e^{-(t-s)}}; letting s↓0 gives zero for common L1 trace, reverse sign likewise. This proves uniqueness of v, and hence u where quotient transformation extends to initial Z=1. For u arising by classical positive-time PDE with L1 trace, scalar inverse normalization requires Ent integrable near0; for our construction follows from mass balance and nonnegative v with v logv bounded below: ∫_0^T E v logv finite because Z continuous to1, and logZ bounded near0. To avoid any overclaim for exotic weak solutions with nonintegrable entropy, state unique among mild normalized solutions satisfying this natural entropy integrability condition, in particular all finite-entropy standard solutions. No assertion for singular initial measures. On smooth compact spaces classical positive-time regularity follows heat smoothing and smooth reaction on strictly positive bounded ranges.

## 6. Scope

Exact rate and profile are for the continuous WFR KL reaction-diffusion, not finite-particle algorithm, experimental speedup, general metric gradient-flow geometry outside diffusion, or all unbounded initial ratios. Strongly nonconvex and multiple wells allowed under Poincaré and initial two-sided ratio, and arbitrary L1 on compact elliptic settings. Existing Gaussian/strong-logconcavity bounds and compact log-oscillation clearly credited. New spectral argument identifies worst exponent even if bottom spectrum is continuous, plus exact leading profile/constant when eigenprojection survives. No claim every initial condition hits bottom eigenspace. No public edits, Lean or external acceptance.

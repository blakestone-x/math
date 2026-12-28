# Strong confinement for hard-wall active Brownian motion: exact Gauss-map process and escape laws

Two independent internal mathematical audits passed; external review and priority provisional. Mathematical projected wall only, rotational diffusion only; no physical performance claim.

## Source and priority

Fily, Baskaran and Hagan, arXiv:1402.5583v1 https://arxiv.org/pdf/1402.5583, Eq.1 projected hard-wall planar dynamics, Eq.2 tangent-angle evolution, Eq.7 strong-confinement curvature density. Their 3D treatment arXiv:1601.00324 https://arxiv.org/pdf/1601.00324 Eq.8 gives Gaussian curvature and linearized strong-confinement regime. Credit these predictions. The large-persistence angular Brownian first-passage reduction is also openly prior, *Active Brownian particles and run-and-tumble particles separate inside a maze*, Sci Rep 6, 37670 (2016), https://www.nature.com/articles/srep37670; point mean π²/3 classical and previously used. Angelani arXiv:2311.11873 §IV suggests ABP, other geometries and 3D. Paoluzzi–Angelani–Puglisi arXiv:2007.07864 uses a distinct soft-wall model, not solved here. Recent arXiv:2603.12080 channel duality is different, not curved normal-map asymptotics.

Direct current WRS (13749 papers, 13943 versions), exact source IDs 1402.5583, 1601.00324 and Fily query zero; Diderot 330-paper current active Brownian search zero; live blakestone-x/math exact two IDs and author phrase zero. Specialty/web queries gave prior physical reduction above but no same rigorous joint path and small-cap limit. This is limited negative search, independent final priority gate encouraged.

## 1. Model and claims

Let K be a compact convex body with nonempty interior in R^d, d≥2, C² boundary with all principal curvatures positive (uniform by compactness). q(e) denotes inverse Gauss map, the unique support point with outward normal e∈S^{d−1}. U is spherical Brownian motion with generator Δ_S, s=D_r t is physical time scaled by rotational diffusivity. The no-torque/no-translational-noise projected hard-wall model is

 ε X'_ε(s)+N_K(X_ε(s)) ∋ U(s), X_ε(0)∈K,

where N_K is the outward normal cone and ε=D_r/v in fixed length coordinates (ε=D_r R/v for domain scaled by R). This is the standard continuous monotone inclusion with unique absolutely continuous solution, tangent-cone projected velocity a.e.; it also follows by implicit projection Euler and monotonicity. Continuous dependence on initial position and U gives Feller and strong Markov pair (X,U).

For fixed H, under common U, X_ε(s)→q(U_s) uniformly on every [η,H], η>0, a.s. For aligned start X0=q(U0) uniformly on [0,H]. Also the actual path remains exactly on the boundary after an o(1) transient (for aligned start throughout [0,H] for small enough ε), normals converging uniformly on the corresponding interval. Closed-process stationary laws converge jointly to (q(U),U) with U uniform, hence positional density Gaussian curvature/|S^{d−1}|, recovering prior formula rigorously.

Let T_ε(a,w) be first contact with boundary target q({e:angle(e,w)≤a}), measured in s units. If a_ε→a∈(0,π), aligned start with heading outside cap boundary, T_ε→τ_a almost surely, where τ_a is spherical BM cap hitting time. For uniform heading convergence in distribution and all positive moments. Also holds for limiting a=π and uniform heading (limit 0). For d=2 same for a=0, including exact point target, as long as initially aligned, uniform or deterministic heading. For d≥3 if a_ε→0 then T_ε→∞ a.s. for initially aligned deterministic heading other than w or uniform heading. These claims also hold for initially centered particle in a ball, except centered deterministic heading exactly w and limiting point target is left out; finite positive cap inside heading gives zero limit. No claim unrestricted higher-d point targets.

Joint moving-cap theorem: d≥3, a=a_ε↓0 and a/(√ε log²(1/ε))→∞. Put m=d−1, I_m=∫_0^π sin^{m−1} r dr, and H(a)=I_m log(1/a) if m=2; H(a)=I_m a^{2−m}/(m−2) if m>2. Then

 T_ε(a,w)/H(a) ⇒ Exp(1)

with convergence of all positive moments, for aligned uniform heading or fixed heading different from w, and the analogous initially centered ball starts. No rates asserted below this aperture threshold.

## 2. Deterministic uniform tracking and actual contact

There is c>0 such that e·(q(e)−x)≥c|q(e)−x|² for all x∈K,e. Near support points write x=q+y−g e with y tangent and g≥0. Uniform positive curvature C² charts imply g≥c0|y|²; also g≥g²/D with D=diam K. Combining gives quadratic bound locally. Away from support compactness and strict support uniqueness give a positive minimum ratio. Gauss map and inverse are Lipschitz on their compact manifolds in extrinsic distance by bounded derivatives locally and finite far-distance bound.

For constant e flow Y, the normal cone inequality (Y−q)·ξ≥0 for ξ∈N_K(Y) gives
 d|Y−q|²/ds≤−2c|Y−q|²/ε, 
so |Y_s−q(e)|≤D exp(−cs/ε). For different continuous forcings u,v and equal initial X, monotonicity gives |X_s−Y_s|≤ ε^−1 ∫_0^s |u_r−v_r|dr (differentiate squared distance, regularize square root). Comparing on the last h interval against constant U_{s−h} gives, for h≤s≤H,
 |X_ε(s)−q(U_s)|≤D exp(−ch/ε)+(h/ε+L_q) ω_U(h;[0,H]).
For aligned initial and 0≤s<h, same bound without D term follows by comparison with frozen equilibrium q(U0). Spherical BM is a.s. Hölder every α<1/2. Taking h=ε^{3/4} and 1/3<α<1/2 proves uniform tracking.

Inside a fixed tubular neighborhood of boundary, let ρ denote interior distance and p unique closest boundary projection. When tracking error is small and X interior, n(p(X)) close to U uniformly, hence U·n(p(X))≥1/2, and ρ'≤−1/(2ε) a.e. on interior times (velocity U/ε). Each interior time component following boundary contact in the good interval would start at ρ=0 and strictly decrease, impossible. For arbitrary start, the good interval begins at h, ρ at most tracking error there; so contact occurs within 2ε error and no subsequent departure. For aligned start good interval begins at zero and there is no departure. Once on wall, angular normal discrepancy ≤C|X−q(U)|. The exact contact property, not only spatial proximity to wall, is crucial.

Compact Feller gives stationary laws. U marginal necessarily uniform. Tracking at time 1 tends to zero in probability uniformly over all initial states by rotational invariance of Brownian modulus. Stationarity transfers to initial joint law; all limits are supported on graph q, and Gaussian curvature is Gauss-map Jacobian, proving formula.

## 3. Fixed caps, point distinction and all moments

For positive aperture a<π starting strictly outside, liminf follows since strictly before τ_a compact prefixes have positive distance from limiting cap. For limsup spherical BM immediately visits cap interior following first boundary contact a.s.; locally signed radial coordinate is a 1D diffusion with nonzero variance and bounded drift, so Brownian sign regularity (local Girsanov/LIL) gives this. At an interior-visit time arbitrarily close to τ_a, actual normal also lies inside the cap eventually and actual path is on the wall. If aligned start strictly inside cap, killed from zero for small ε. Uniform initial heading avoids boundary. Limiting a=π uniform heading lies in cap eventually. 

d=2, a=0: circular BM hits w and arbitrarily soon after first contact visits both sides in a common small angular chart. At those two times actual normal is on corresponding opposite strict sides by uniform convergence, and continuous actual boundary path crosses w exactly. Lim inf from pre-contact positive distance. Aligned initial heading=w time zero. d≥3: a prescribed point is polar for spherical BM started elsewhere (radial scale integral ∫ sin^{−(m−1)}r dr diverges at zero for m≥2). On any finite interval avoiding w, compactness gives strictly positive minimum distance, hence actual path avoids shrinking cap for small ε. This gives divergence, not rate in arbitrary aperture regime.

For positive limiting cap, uniformly any starting heading, there is probability p>0 that spherical BM at time 1 lies in a strict inner cap by compact positive heat kernel. Restrict to bounded Hölder norm with probability loss at most p/2 uniformly (rotational invariance). For sufficiently small ε, deterministic tracking implies actual wall contact and cap absorption by time 1 on this event from ANY starting position. For d2 point target, require the Brownian heading in a strict angular subinterval on one side at time 1/3, and on opposite side at time 2/3 while remaining in a common local chart between. Uniform positive probability by positive heat kernel and Brownian support. Restrict to bounded Hölder norm same way. Actual normal crosses point exactly, after wall contact. Hence uniform block absorption probability from any state. Strong Markov yields uniform geometric tails, UI of every positive power and moment convergence.

Centered ball startup: frozen U0 trajectory from center is radial then stationary q(U0). Over [0,h] actual difference ≤hω(h)/ε=o(1), so whenever actual X on boundary its normal is near U0 (frozen radial point must then be near wall). For U0 outside closed limiting target positive margin excludes premature contact including until h+2ε error; inside positive cap hit by that time. For centered d2 uniform start and limiting point, U0≠w a.s. This proves same limit; deterministic centered U0=w with limiting point deliberately excluded. For shrinking higher-d cap, uniform start or deterministic U0≠w gives same safe startup. General arbitrary interior starts in nonball not claimed for hitting-time limit because frozen startup may scan target before alignment.

In d2 with aligned uniform start and half-angle a, complement interval length 2(π−a). Generator ∂², centered interval coordinate x; LT cosh(√z x)/cosh(√z(π−a)). Averaging and including already-absorbed mass gives E exp(−z τ)=a/π+tanh(√z(π−a))/(π√z), mean (π−a)^3/(3π), including π²/3 at point. This angular formula is prior; justified physical-model convergence and all moments are the contribution.

## 4. Quantitative tracking over polynomial horizons

For each fixed P,Q>0 set h=C0 ε log(1/ε), with C0 large. Uniformly over starting headings and T≤ε^−P, with probability ≥1−C ε^Q,
  ω_U(h;[0,T])≤C√(h log(1/ε)).
Indeed extrinsic SDE dU=√2(I−UUᵀ)dW−m U ds. Cover by grid windows length 2h, coordinate martingale brackets ≤4h on each window, exponential martingale maximal inequality gives subGaussian sup increment tail; bounded drift m contributes O(h). Union over O(T/h+1) windows yields stated probability choosing C large. Uniform over initial states. Tracking then gives actual spatial and angular discrepancy ≤δ_ε=C'√ε log²(1/ε) and exact wall contact throughout for aligned start or after 2h otherwise. Choose C0 large enough that exponential term negligible. In particular δ/a→0 under joint hypothesis.

For aligned start and on this event, T_ε truncated at T lies between spherical hitting times for larger cap a+δ and smaller cap a−δ, each truncated at T. Actual contact implies heading in larger cap, heading contact with smaller cap implies actual target hit. For centered starts, same after 2h, and probability of either earlier actual target hit or comparison cap hit tends to zero: on good event initial frozen radial comparison and heading modulus keep boundary normal near U0; its angular distance from w is positive a.s. Good event on polynomial horizon allows comparison at multiples of H(a), itself at most polynomial in ε^−1.

## 5. Spherical small cap all moments

Radial angle θ generator ∂²+(m−1)cotθ∂. Write u_k(θ)=E_θ τ_a^k, zero inside cap, u0=1 on complement. Green recursion:
 u_k(θ)= k∫_a^θ sin^{−(m−1)}r ∫_r^π sin^{m−1} v u_{k−1}(v) dv dr.
Integrate (sin^{m−1}θ u_k')'=−k sin^{m−1}θ u_{k−1}; zero flux at antipode. Regularity at π from inner integral cancellation giving derivative O(π−r). For fixed a, u1 bounded; stopped Dynkin yields finite mean, then identity by monotone convergence and vanishing survival. Higher moments follow Markov recursion and bounded Green operator, sup u_k≤k!(sup u1)^k.

For θ>0 fixed, u1/H(a)→1 by sin r∼r and inner integral→I_m near zero. Same for θ=π maximum since rest of integral finite, including near antipode. In particular sup u1/H bounded. Assume inductively u_{k−1}/H^{k−1} uniformly bounded and tends to (k−1)! at each v>0. Dominated convergence gives normalized inner integral→(k−1)!I_m jointly as a→0,r→0 (omitted [0,r] O(r^m)); divergent outer part near a gives u_k/H^k→k! at every θ>0, with uniform sup bound. Moments determine Exp(1); averages for uniform initial by dominated convergence. Larger integer moments imply UI for all positive noninteger moments. Uniform geometric tails on H scale from Markov and strong Markov using sup u1≤CH.

Under joint aperture assumption H(a±δ)/H(a)→1. Cap sandwich on any fixed polynomial H multiple therefore yields T_ε/H⇒Exp(1) for claimed starts. For uniform all-power UI from ANY initial state, use block length 2h+B H(a), B sufficiently large fixed. Conditional on heading at 2h, smaller cap hit probability ≥3/4 in B H from angular sup mean and Markov. Good modulus event probability tends to 1 uniformly, guarantees exact wall contact by 2h and discrepancy ≤δ. Thus actual hit probability ≥1/2 in block for all small ε. Iterating by strong Markov yields uniform exponential scaled tails. All positive moments converge to Γ(1+p).

## Scope

Mathematical hard wall, C² positive curvature, orientation diffusion only. No translational noise, inertial or torque dynamics, nonconvex domains, arbitrary shrinking caps below scale, or physical point-pore claim. Boundary caps are inverse Gauss map of angular caps, not Euclidean-radius patches. No first curvature-density or angular mean claim. Contribution: rigorous actual-process path and boundary contact limit, moment convergence and joint moving aperture theorem. No public edits.

Additional contextual prior: Baby–Gopalakrishnan–Vasisht [arXiv:2605.20938v1](https://arxiv.org/abs/2605.20938) gives finite-mass reflecting disk simulations and stationary FPE treatment; related 2026 translational-noise/channel and tangent-bundle ABP models have different assumptions. No identical quantitative path-and-escape theorem found in the searches conducted.

[Audit 1](Audit-Formal.md) · [Audit 2](Audit-Hypercube.md).
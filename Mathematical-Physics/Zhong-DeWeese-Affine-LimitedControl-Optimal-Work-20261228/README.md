# Globally optimal finite-time work protocols for affine potential families

28 December 2026. Two independent cold internal mathematical/source audits passed. Broad theorem for deterministic finite-dimensional affine control, including nonconvex anharmonic potentials. Not a physical implementation or a solution for arbitrary nonlinear/nonconvex actuator sets. No claim of first Pontryagin system, numerical efficiency, or unique optimizer. External priority remains provisional.

## 1. Exact source, conventions, and theorem

Adrianne Zhong and Michael R. DeWeese, *Limited-control optimal protocols arbitrarily far from equilibrium*, arXiv:2205.08662v2, Phys Rev E 106, 044135 (2022), DOI10.1103/PhysRevE.106.044135, current primary https://arxiv.org/html/2205.08662. Section III Eqs (12)–(18) fixes initial Gibbs equilibrium and final potential, with **unconstrained final state law** and mean switch work. Section V.A/B numerically solves linearly controlled quartic stiffness and double well, observes endpoint jumps. General remaining global work minimization problem explicitly currently listed as Physics Commons PC-676 (https://openrsi.foundation/openrsi-physics/commons/p/PC-000676/). Source first-law rewrite and Pontryagin equations are prior; they do not certify arbitrary numerical stationary points as global optimizers. We use the source's no speed constraint and free final distribution; imposing a rate bound or required final Gibbs law is a different problem.

Let d,m finite, K⊂R^m nonempty compact convex control set, a_i,a_f∈K, fixed duration T>0, mobility μ>0 and temperature energy Θ>0, D=μΘ. Consider affine potentials
  U(x,a)=V(x)+∑_{i=1}^m a_i W_i(x), x∈R^d.
Assume V,W_i∈C^4 and all derivatives up to order four (including order zero) of polynomial growth. Uniform semiconvexity ∇²_x U(x,a)≥−L I for all x and a∈K. Initial Gibbs density proportional to exp(−U(x,a_i)/Θ) exists, has full support and all polynomial moments; for example U(x,a_i)≥c|x|^ε−C with c,ε>0. If all potentials are interpreted as confining families, one may assume this coercive lower bound for every a; the switch analysis itself needs it only initially. Assume no nonzero c∈R^m has ∑c_i∇W_i identically zero. This removes control directions that add only constants; redundant such directions can be quotiented first (see §7). The initial law and coefficients are deterministic.

For a deterministic Lebesgue measurable control a:[0,T]→K, define the continuous diffusion
  dX_t=−μ ∇U(X_t,a(t))dt+√(2D)dB_t,
with initial Gibbs law at a_i. Endpoints of the control are prescribed as a_i just before 0 and a_f just after T; endpoint values do not affect the SDE but their work is included. For piecewise absolutely continuous or bounded-variation protocols, every smooth work increment is ∂_a U·da and jumps cost the potential change at fixed X. The natural first-law extension to all measurable controls is
  J[a]=E[U(X_T,a_f)−U(X_0,a_i)]+∫_0^T E[L(X_t,a(t))]dt,
  L(x,a)=μ|∇U(x,a)|²−DΔU(x,a).                   (1)
It agrees with actual mean work for all deterministic BV controls including endpoint jumps.

**Theorem.** In this class:
1. J attains its global infimum over deterministic measurable controls. Every minimizing sequence is relatively compact in strong L²([0,T];R^m), all limit points minimize J. In particular all optimal controls have an interior Lipschitz representative, extending to [0,T] with finite one-sided limits; only the independently prescribed endpoint quenches may be discontinuous. Thus the measurable infimum is an actual global BV work-minimizing protocol, not merely a relaxed value.
2. Deterministic Young-measure (rapid-switching) relaxation cannot reduce the value. Indeed every optimal relaxed control is Dirac almost everywhere.
3. Let J_N be the global infimum over N equally spaced time cells, each carrying one arbitrary value of K, with exact work including endpoint and internal jumps. It is attained and
                    0≤J_N−inf J≤C/N².             (2)
Constants depend on the fixed data and duration, not N. Optimal grid controls converge in distance in strong L² to the compact set of global optimizers; no uniqueness claimed. If K is sampled by a finite δ-net in K, global finite search of these N-cell controls changes the upper error to C(N^-2+δ). This is a rigorous, globally convergent approximation scheme (potentially exponential in N, no numerical speed claim), with exact conditional work evaluations. It is not a certificate that a local forward-backward solver globally converges.
4. In particular all dimensions and any finite number of linearly controlled smooth polynomial potential terms satisfying the conditions are covered, including source Eq (29) quartic double well with bounded bias and source quartic varying stiffness (if bounded away from zero for a uniformly confining family), arbitrary positive T, temperature and amplitude. Nonconvex V is allowed. No monotonicity assertion.

## 2. Well-posed state and control compactness

Write b(x,a)=−μ∇U(x,a). Uniform semiconvexity gives (x−y)·[b(x,a)−b(y,a)]≤μL|x−y|², b(0,a) bounded. Hence x·b(x,a)≤C(1+|x|²). Local smoothness in x uniformly a and measurable time yield the standard local strong SDE construction by localization. Itô on (1+|X|²)^p, stopped in balls, gives sup_t E(1+|X_t|²)^p≤C_{p,T}(1+E|X_0|^{2p}); use BDG on the martingale and Gronwall to obtain E sup_{s≤T}|X_s|^{2p}≤C_{p,T}(1+E|X_0|^{2p}) uniformly a. Explicitly the martingale quadratic variation has integrand bounded C(1+|X|²)^{2p−1}; BDG followed by Young permits absorbing half the expected sup and bounds the remaining time integral by C∫ E(1+|X|²)^p. Stopping then tends to infinity with no explosion. Pathwise uniqueness follows from one-sided bound by synchronous difference. Conditional/moment versions starting at a deterministic (t,x) have polynomial bound C(1+|x|^r) uniform t,a. Also ||X_{t+h}−X_t||_{L^p}≤C_p√h for h≤T up to a T-dependent constant, by integrating b of polynomial growth and Brownian increment. All moments below are finite uniformly.

The set of K-valued controls is bounded closed convex in L² hence weakly sequentially compact. Couple all state paths with the same initial point and Brownian path. If a_n⇀a in L², write
  X_n(t)−X(t)=∫_0^t [b(X_n(s),a_n(s))−b(X(s),a_n(s))]ds+R_n(t),
  R_n(t)=−μ∑_i∫_0^t (a_{n,i}−a_i)(s)∇W_i(X(s))ds.
For a fixed continuous sample path X, every integral against the deterministic-after-fixing-sample L² test function ∇W_i(X(s))1_{s≤t} tends to zero by weak convergence. Uniform boundedness of a_n, boundedness of X on [0,T] imply R_n equi-Lipschitz for that sample, hence convergence is uniform in t (dense countable time and continuity suffice). Let M=1+sup_t |X_t|. Until first |X_n−X| reaches one, the first integrand is uniformly locally Lipschitz on ball M, with sample-dependent but n-independent constant. Gronwall bounds the difference by sup|R_n| exp(C_M T), which eventually is <1. Thus on almost every path X_n→X uniformly throughout [0,T]. Combined with uniform high moments, for each polynomial-growth continuous function F appearing below, E F(X_n(t))→E F(X(t)) uniformly in t: truncate outside large compact ball, use uniform continuity there and almost-sure uniform convergence, then uniform moment tail. This also applies to polynomial functions of X_n(t), and to mixed path sup norms in finite L^p.

Expand the running cost:
  L(x,a)=μ a^T G(x)a+ℓ_0(x)·a+L_0(x),
  G_{ij}(x)=∇W_i(x)·∇W_j(x),
  ℓ_{0,i}(x)=2μ∇V(x)·∇W_i(x)−DΔW_i(x).
The terminal and lower-degree expectation coefficients converge uniformly under weak control convergence. For the quadratic term fixed positive semidefinite G_t=E G(X_t), ∫ a^T G_t a is weakly lower semicontinuous by the bounded Hilbert operator a↦G_t^(1/2)a. The uniform G_{n,t}→G_t error contributes o(1) since controls bounded. Thus J weakly lower semicontinuous and global minimizer exists. Equation (1) is bounded below finite by moment bounds, not assumed from thermodynamic inequality.

For BV controls, Itô product rule applied to V(X_t)+∑a_i(t)W_i(X_t) yields (1) including jumps, since X is continuous and expected martingale term zero by growth/moments. Deterministic finite-variation controls may have singular continuous parts; the same Stieltjes product rule works. Therefore optimizing (1) extends exactly the source work principle; §5 proves attainment by actual BV protocols.

## 3. Positive Gram and all minimizing sequences

For any measurable a and time t, law of X_t has full support. Indeed X_0 positive Gibbs density everywhere. For target y and t>0 take the deterministic Brownian reference path w(s)=−(2D)^(-1/2)∫_0^s b(y,a(r))dr, starting y. It is Cameron-Martin and keeps the controlled solution constant y. On a bounded neighborhood of y local state-drift Lipschitz bound and integral Gronwall ensure actual paths stay near y if X_0 near y and Brownian path close uniformly to w. Independent initial/noise give this event positive probability by Brownian full support, or Cameron-Martin. At t=0 Gibbs full support already suffices.

For c≠0, c^T G_t c=E|∑c_i∇W_i(X_t)|²>0 by continuous nonzero function and full support. Moreover there is g0>0 with G_t≥g0 I for **all** controls and t. If not, choose a_n, t_n→t, unit c_n→c with c_n^T G_{n,t_n} c_n→0. Extract weak limit a_n⇀a; uniform state moment coefficient convergence from §2 and continuity in t give c^T G_t c=0 contradiction. The matrix is uniformly bounded similarly. This is a coercivity bound depending on fixed finite T and control family, not global-in-time or dimension-uniform.

Take any minimizing sequence a_n and extract weak limit a; it is a minimizer by lower semicontinuity. All linear/constant/terminal terms converge and J[a_n]→J[a]. Therefore ∫ a_n^T G_t a_n→∫ a^T G_t a. Weak convergence makes mixed integrals converge, so μg0||a_n−a||²≤μ∫(a_n−a)^T G_t(a_n−a)→0. This proves strong precompactness of any minimizing sequence, compactness of optimal set and distance convergence for grid sequences with values tending to J*. Continuity of J for strong controls follows by same argument with quadratic convergence; finite grid optimization on K^N attains because it is compact.

## 4. No relaxation gap

A deterministic Young measure ν_t∈Prob(K), weakly measurable in t, has averaged drift ∫ b(x,a)dν_t(a)=b(x,ā(t)), ā(t)=∫a dν_t∈K. Its averaged stage cost on the same state X differs from ordinary J[ā] by
  μ∫_0^T E_{X_t} ∫_K (a−ā(t))^T G(X_t)(a−ā(t)) dν_t(a) dt.
Averaging gives the same G_t from barycentric state. This quantity is at least μg0∫∫|a−ā|² dν dt. Consequently relaxed optimum equals deterministic optimum, and every optimal relaxed control is Dirac a.e. This is open-loop temporal mixing only; not stochastic feedback or measurement-dependent controls. No assumption that arbitrary limits of chattering protocols have zero extra work.

## 5. Every optimizer is Lipschitz: exact averaged adjoint projection

We derive regularity rather than assuming the optimal control has a time derivative. Fix a given admissible a, let Y(t,s) be d×d derivative of state flow from t to s along X. It solves ∂_sY=Db(X_s,a(s))Y, Y(t,t)=I, with ||Y(t,s)||≤exp(μL(s−t)) by semiconvexity. Define adapted vector
  P_t=E[ Y(t,T)^T ∇U(X_T,a_f)+∫_t^T Y(t,s)^T ∇_x L(X_s,a(s))ds | F_t ].
This has all moments uniformly by conditional Jensen, derivative bound, growth and moments. As a deterministic Markov-control function P_t=p(t,X_t) with p(t,x) given by the same conditional-start expectation. We need the uniform bound
   |p(t,x)−p(t,y)| ≤ C(1+|x|^r+|y|^r)|x−y|.      (3)
To prove it, synchronously couple the flows starting at x,y at t. Difference norm ≤e^{μL T}|x−y| deterministically by one-sided bound. For corresponding flow derivative matrices Y_x,Y_y, variation of constants with propagators norm≤e^{μL T} gives
  ||Y_x(t,s)−Y_y(t,s)||≤C∫_t^s ||Db(X^x_r,a(r))−Db(X^y_r,a(r))||dr
  ≤C |x−y|∫_t^s (1+|X^x_r|^r+|X^y_r|^r)dr.
Use polynomial Hölder/moment bounds and polynomial derivative of ∇U_f and ∇L (C4 covers ∇²L) in the defining expectation to obtain (3). All constants uniform over a,t. This proof does not require a continuously differentiable optimal control, a smooth terminal-value PDE, or a time regularity theorem for an adjoint.

For a feasible interval direction h=c−a with c another measurable control in K, a+r h remains admissible for r∈[0,1]. Differentiation of the state equation by the real parameter r at 0 yields
  Z_t=∫_0^t Y(s,t) D_a b(X_s,a(s)) h(s) ds.
This follows from classical local ODE differentiation after subtracting Brownian path, then localization plus uniform bounds; the derivatives satisfy polynomial-moment bounds by the same contraction propagator and growth. More details and second derivative bounds are in §6. Differentiating cost and Fubini with moment integrability gives
  d/dr J[a+rh]|_{r=0} = ∫_0^T (2μ G_t a(t)+B_t)·h(t)dt,    (4)
where
  B_i(t)= E[2μ∇V(X_t)·∇W_i(X_t)−DΔW_i(X_t)−μ P_t·∇W_i(X_t)].
Here D_a b_i=−μ∇W_i; standard adjoint formula and trace signs match the mean-work (1).

Both G_t and B_t are Lipschitz on [0,T], with constants uniform over admissible a. The terms not involving P have generator derivatives bounded polynomially uniformly a; Itô expectation implies time Lipschitz, using C4. For completeness the term P need not be a pathwise differentiable process; write g=∇W_i. The multiplicative flow property and tower identity give for t+h≤T,
  P_t=E[Y(t,t+h)^T P_{t+h}+∫_t^(t+h)Y(t,s)^T ∇L(X_s,a(s)) ds| F_t].
Thus E[P_{t+h}·g(X_{t+h})]−E[P_t·g(X_t)] equals
  E[P_{t+h}·(g(X_{t+h})−g(X_t))]
  −E[P_{t+h}·(Y(t,t+h)−I)g(X_t)]
  −∫_t^(t+h)E[∇L(X_s,a(s))·Y(t,s)g(X_t)]ds.
Last two terms O(h) by Hölder moments, ||Y−I||≤C∫||Db|| and polynomial growth. For first term use Itô g(X_{t+h})−g(X_t)=∫A_{a(s)}g(X_s)ds+M, with L^p martingale increment O(√h) for each p≥2. Drift term O(h). Conditional Markov P_{t+h}=p(t+h,X_{t+h}); since p(t+h,X_t) is F_t-measurable and E[M|F_t]=0, martingale expectation is E[(p(t+h,X_{t+h})−p(t+h,X_t))·M]. Bound first factor in L² by C√h using (3), moments and L^4 increment bound, second by C√h, giving O(h). This establishes uniform Lipschitz without an unproved BSDE derivative bound.

At optimizer a, (4) nonnegative for all c. Testing on measurable time subsets and a countable dense family c∈K yields for almost every t the variational inequality
  [2μ G_t a(t)+B_t]·(c−a(t))≥0 for all c∈K.
Because G_t≥g0I, this characterizes a(t) as **unique** minimizer on K of strictly convex instantaneous quadratic
  Q_t(z)=μ z^T G_t z+B_t·z.                        (5)
This does not assert Q_t depends only on state (it includes the future adjoint), or give a sufficient first-order test for global optimality. Let a_*(t) denote this unique solution for each t∈[0,T] with G,B from the optimizer. Strong monotonicity of derivative, using the two inequalities at s,t, gives
  2μg0 |a_*(t)−a_*(s)| ≤ 2μ sup_K|z| ||G_t−G_s||+|B_t−B_s|
when vectors differ; trivial otherwise. Hence a_* globally Lipschitz on interval, agrees with original optimizer almost everywhere. Its work (including potentially nonzero jumps from prescribed a_i to a_*(0) and a_*(T) to a_f) agrees with (1). It has no interior jumps or singular variation in this representative, even for nonconvex potential V.

## 6. Global quadratic mesh error and approximating protocols

Here is a uniform second-order bound along admissible control line segments. Set a_r=a+r h, r∈[0,1] with h=c−a. The derivatives of X^r wrt scalar r solve
  ∂_t Z^r=Db(X^r,a_r) Z^r + D_a b(X^r,a_r) h,
  ∂_t H^r=Db H^r + D_x² b[Z^r,Z^r]+2 D_xD_a b[Z^r,h],
with zero initial values; D_a² b=0 by affine dependence. Pathwise these hold after Brownian subtraction by local finite-time parameter differentiation (a,h bounded measurable; vector field uniformly C² in state and parameter on local compacts). Nonexplosion and joint pathwise continuous dependence on r on compact segments may also be seen directly via one-sided state difference, with forcing |r−r'| times polynomial growth along one path: synchronous norm difference ≤C|r−r'|∫|h|(1+|X^{r'}|^R). For fixed reference path this gives continuous dependence locally and rules out nearby localized loss. At each r, derivative bound from Y and polynomial moments gives for every finite p,
  ||sup_t |Z^r_t|||_p≤C_p ||h||_{L²_t},
  ||sup_t |H^r_t|||_p≤C_p ||h||²_{L²_t}.
Indeed by contraction propagator, first bound C∫|h(s)|poly(X^r_s)ds; second C∫poly(X^r_s)[|Z^r_s|²+|h(s)||Z^r_s|]ds, then Cauchy-Schwarz/Hölder. Constants independent of a,c,r. These estimates also justify differentiation under expectation and integrals: local differentiation followed by bounds for difference quotients using fundamental theorem on each line, uniform integrability; equivalently integrate derivatives along line and use Fubini. Terminal U_f and L have first/second derivatives in x,a of polynomial growth (C4 sufficient). The chain rule for J along r gives a bounded second derivative, in absolute value ≤C||h||²_{L²}, using terms ∇²L[Z,Z], ∇L·H, 2D_xD_aL[Z,h], D²_aL[h,h] and terminal terms. Therefore
  |J[c]−J[a]−∫(2μG_t a(t)+B_t)·(c−a)(t)dt|≤C||c−a||²_{L²}. (6)
No convexity of the full trajectory functional J is assumed.

Fix any global Lipschitz optimizer a_*. Partition [0,T] into N cells of length Δ=T/N and define c_N to equal the cell average of a_*; c_N∈K by convexity. Then h=c_N−a_* has zero integral on each cell and ||h||∞≤Lip(a_*)Δ, ||h||²_2≤T Lip(a_*)²Δ². The gradient g(t)=2μG_t a_*(t)+B_t is Lipschitz by §5. Cell cancellation gives
 |∫_0^T g(t)·h(t)dt| ≤Σ_cells Lip(g) Δ∫cell |h|dt
                     ≤T Lip(g)Lip(a_*) Δ².
Apply (6), yielding J[c_N]≤J*+CΔ², while J_N≥J* and J_N≤J[c_N]. This proves (2), also feasible for active actuator constraints since average remains in K and no gradient-zero assumption used. Finite δ-net rounding of cell values changes control supnorm ≤δ, so (4)/(6) or direct path bound changes J by Cδ (δ≤fixed bound). Finite exhaustive search reaches the error. Any sequence of optimal grids or such approximations with δ→0, N→∞ has value→J*, hence strong compactness and convergence in distance to optimizer set by §3. No complexity claim about exponential menu cardinality or exact expectation evaluation; numerical quadrature certification is separate.

## 7. Redundant control directions and examples

The gradient independence assumption is natural modulo additive constants. Let E={c:∑ c_i∇W_i≡0}, let π be orthogonal projection to E^⊥ and K'=πK. Dynamics and L depend only on projected control, while fixed endpoint U_f,U_i absorb the specified additive constants and are not changed. Reparametrize using K' with independent new gradients (basis of E^⊥). All theorem conclusions apply to effective control. Measurable lifts into original K can be selected from each compact convex fiber (e.g. unique minimum-norm point and measurable selection), but a Lipschitz lift need not be asserted for arbitrary K; original controls in null directions do not affect J, hence compactness of all unprojected optimizers can fail. The theorem's strong compactness and Lipschitz claims refer exactly to independent parametrization. If original affine span is smaller, one may choose coordinates there; no requirement K has interior.

For U(x,a)=4(x²−1)²−16 a x, a∈[−1,1], uniform semiconvexity U_xx=48x²−16≥−16, all polynomial derivatives, nonzero ∇W, Gibbs all moments. The complete existence and Lipschitz optimality, no-relaxation-gap, and global unconstrained reversal-allowed mesh O(N^-2) theorem apply to the source E0=16 example at any duration including 1/5. It does not give its numerical optimizer, compare forward/reverse work values, or claim monotonicity. General quartic potentials with bounded affine tilt, many-dimensional harmonic stiffness/centering families written affinely in force coefficients (constants irrelevant), and uniformly semiconvex polynomial controls likewise. A nonlinear actuator map can be treated only if its effective force parameter set is compact convex and suitable independent coordinates are used; no generic nonlinear extension.

## 8. Priority and explicit limitations

- Source direct exact ID arXiv:2205.08662v2 and published 2022 PRE checked; current discussion of general unconstrained prescribed family at Physics Commons PC-676 (15 accepted results as of Dec28, not independently expert-confirmed). Direct accepted PC-676 #32 Jacob Damböck Dec2 2026 https://github.com/OpenRSI-Foundation/physics-commons/issues/32: exact 1D harmonic arbitrary compact stiffness and O(1/N+δ) general finite-grid infimum under drift/derivative/moment assumptions. Credit finite-grid + relaxation methodology; our contribution is strong actual deterministic attainment, every optimal independent control Lipschitz, all minimizing sequences strong compactness and no-relaxation-gap plus O(N^-2) in arbitrary-d/m smooth polynomial affine family. PC-676 Ziyu Wang 2026 accepted constructive monotone 1D uniform convex linear-tilt and O(N^-2) finite-menu theorem (source registry direct), credit that overlapping restricted rate. PC-676 Evin Van Outryve #233/4844 rigorous numerics for fixed quartic reversal, source 2022 numerical reversal prior; we do not claim a numerical schedule or first disproof monotonicity. Zhong–DeWeese 2024 arXiv:2404.01286 exact harmonic geodesic formulations prior.
- General Fokker-Planck control/weak direct method/first and second variation are established methods, e.g. *Second-order analysis of Fokker–Planck ensemble optimal control problems*, ESAIM COCV DOI10.1051/cocv/2022066; no first existence/adjoint theory generally. Specific source work cost is special: its force-square term controls temporal convexification without any extra regularizer, enabling exact deterministic compactness and Lipschitz/second-order approximation conclusion. Also 2026 arXiv:2603.11995 studies physical minimum-work formulation with speed constraints, distinct objective/constraints; explicitly our source no speed limit with allowed endpoint quenches and free final state law.
- Live GitHub full repository exact source ID 2205.08662 code search returned no matches. Direct WRS full-text same ID zero and broad minimum work protocol query returned 14 versions mainly distinct harmonic bounded-speed and stochastic return/energy-box; WRS-P000801-v1 bounded-speed harmonic translating trap explicitly distinct. Direct Physics Commons primary PC-676 existing 15 contributions screened. Indexed Diderot/Luminary/Evidence Press and standard search exact source/affine Lipschitz yielded no matched theorem beyond cited; direct Diderot/Luminary searches recommended before public editorial. Historical priority remains provisional; exact repo current duplicate check recommended. No physical implementation, external contact or claims. General non-affine families and nonconvex effective actuator sets, feedback controls, final-Gibbs constraints, or cost of speed limits remain outside theorem.

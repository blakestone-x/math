# Full near-critical time-window crossover for exterior catalytic branching: rare-population measure and all positive moments
28 December 2026. Two independent cold internal mathematical/source audits passed. Not external acceptance. Distinct from fixed critical transient and fixed-rate terminal PGF/cutoff companions.

## 1. Source, dependencies and scope
Grebenkov–Ye arXiv:2512.05637v3, https://arxiv.org/html/2512.05637, lines167–173 explicitly leaves q<=μ0 nonspherical exterior mean asymptotic open. Grebenkov arXiv:2606.14133v2, https://arxiv.org/html/2606.14133v2 §6 lines497–502 gives spherical transient regimes and asks extending nonspherical time-dependent analysis. Same source §5 lines491–493 asks generic terminal three-halves point probabilities; that distinct question is addressed in sibling note (not claimed here). Source fixed spherical d3 critical moments and higher-dimensional means prior. Grebenkov–Chaigneau arXiv:2407.09864v3 exact unweighted exterior Steklov small-p spectral expansions mandatory prior. The two privately frozen and independently cold-reviewed antecedents are:
- /agent_notes/Grebenkov-Ye-Chaigneau-ExteriorCatalyticBranching-AllSmoothGeometries-AllDimensions-Critical-AllFiniteTimeMoments-Exact-SpectralThreshold-Monopole-UniformTauberian-Review-20261229.md (19743B), for weighted spectral scale, first-reaction and moment recursion;
- /agent_notes/Grebenkov-ExteriorCatalyticBranching-Section5-Critical-TerminalPopulation-AllSmoothGeometries-AllDimensions-Exact-ThreeHalves-PointProbability-Constant-CompactRenewal-LyapunovSchmidt-Companion-20261229.md (12413B), for proper critical terminal law and left-eigen Fredholm complement.
All required dependence on these is stated below. No new fixed critical theorem count. Energy author explicitly owns fixed-rate cutoff fold, not finite-time changing-rate window. Conventional current search for near-critical catalytic branching, fractional Riccati, total population rare scaling and exact source ID found no matching boundary continuum crossover; standard catalytic branching on lattice, Bellman–Harris renewal, Mittag-Leffler and Riccati equations are prior mathematical tools. Direct broad current WRS, Diderot and Luminary searches by the prior reviewer found no matching rare-law or fractional-Riccati crossover; indexed OpenRSI Physics Commons search found no match (dynamic full collection not screened). The broader search did identify Zixuan He [WRS-P003323-v1](https://worldresearchstate.com/research/papers/WRS-P003323/v/1/), 4 December 2026, exact constant-profile Steklov threshold, subcritical terminal mean, and all d≥3 critical mean constants. This is mandatory prior for the normalization and fixed critical constant-profile mean, not a new claim here. WRS P004049/P004267 instead treat bounded domains with sinks; no overlapping exterior rare-population limit found. Priority provisional. No source outreach or physical implementation.

## 2. Model, constants, and theorem
Same smooth connected exterior Ω in R^d, d>=3, compact smooth boundary Γ, reflected Brownian diffusivity D>0, pure binary splitting at boundary local-time hazard q=θ a, a≥0 nonzero smooth, no death and escaped particles retained in total count N_θ(t,x). Local time convention outward derivative ∂ν=q for exponential positive weight. Initial particle at x in closure Ω. Let Λκ exterior Dirichlet-to-Neumann for (−Δ+κ²) and Pκ decaying extension, θ* critical defined by positive ground of Λ0−θ*a. Let q*=θ*a, φ>0 L²-boundary normalized kernel, U=P0φ>0. Define
 Q=∫Γ q* φ, c=∫Γ q* φ³, h=∫Γ a φ²>0, C=√(Q/c).
If e0(κ) is lowest eigenvalue of Λκ−q*, b(T)=1/e0((DT)^−1/2)→∞ is regularly varying index α=1/2 for d3, α=1 for d>=4. Antecedent explicitly proves
 b(T)∼ √(DT)/(4π A²) (d3),
 b(T)∼ DT/(π² A² log T) (d4),
 b(T)∼ DT/∫Ω U² (d>=5),
 A=Q/[(d−2)|S^{d−1}|].
Allow any deterministic θ_T>0 with
        h b(T)(θ_T−θ*) → ξ∈R.
For each T use constant rate θ_T for the entire time evolution, not time-varying hazard inside a process. All results for fixed t>0 and locally uniform in x unless weaker scope stated below.

Let I^α f(t) = ∫_0^t (t-u)^(α−1) f(u)du/Γ(α), and for s≥0 let y_s(t) be the unique locally bounded nonnegative solution with y_s(0)=0 of
        y_s=I^α(s Q + ξ y_s − c y_s²).                (R)
This continuous solution exists globally, is nondecreasing in t and in s. Then
 b(T) E_x[1−exp(−s N_θT(Tt)/b(T)^2)] → U(x)y_s(t).   (A)
This is a rare population limit, not an ordinary nondegenerate probability limit.

There exists unique positive measure ν_{ξ,t} on (0,∞), finite after weighting by x, such that
 ∫(1−e^(−s x))ν_{ξ,t}(dx)=y_s(t),
 b(T) Law_x(N_θT(Tt)/b(T)^2) → U(x) ν_{ξ,t} vaguely,
 and convergence holds weakly after weighting both sides by x on [0,∞), with no atom at0. Its small-x tail is exact:
             ν_{ξ,t}((x,∞)) ∼ C/(√π √x) as x↓0.      (B)
Here x in measure formula is scalar population size, not spatial position. The measure is nonzero for t>0. Ordinary probability scaled population tends0 in probability, since first moment O(b(T)).

All positive moment orders p:
(i) p>1/2:
 b(T)^(1−2p) E_x[N_θT(Tt)^p] → U(x) ∫ z^p ν_{ξ,t}(dz), finite positive.
(ii) p=1/2:
 E_x[√N_θT(Tt)] ∼ C U(x) log b(T)/√π.
(iii) 0<p<1/2:
 E_x[N_θT(Tt)^p] → E_x[N_θ*(∞)^p] finite, pointwise x. In particular this phase does not depend on ξ or t. Ordinary law N_θT(Tt)→N_θ*(∞) weakly, proper terminal law.
For positive integer k, define continuous profiles F_k(t), with convolution on [0,t], r_ξ(t)= t^(α−1) E_{α,α}(ξ t^α), E_{α,β}(z)=Σ_(m>=0) z^m/Γ(αm+β):
 F_1(t)=Q t^α E_{α,α+1}(ξ t^α),
 F_k(t)= c (r_ξ * Σ_(i=1)^(k−1) binom(k,i) F_i F_(k−i))(t).
Then ∫z^k ν_{ξ,t}=F_k(t), exact all-moment crossover. For α=1 the Riccati is ordinary ODE and F_1=Q(e^(ξt)−1)/ξ (ξ=0 limit Qt); for d3 fractional order1/2. At ξ=0 recovers exact preceding critical integer moments. No path-space claim.

## 3. Uniform near-threshold spectral reduction
For λ>0 put κ_T=√(λ/(DT)), B_T(λ)=ΛκT−θ_T a. The antecedent establishes convergence φκ→φ on Γ uniformly and in L² and positive second eigenvalue gap c0 as κ↓0. B_T differs from ΛκT−q* by bounded selfadjoint multiplication −δ_T a, δ_T=θ_T−θ*=O(1/b(T)). Standard simple isolated eigenvalue perturbation, or decompose eigenvector in φκ and orthogonal complement and use uniform inverse gap, gives lowest e_T=e0(κ_T)−δ_T〈aφκT²〉+O(δ_T²), gap persists, eigenvectors φ_T→φ in L². Local Robin smooth regularity upgrades uniform convergence as before. Because b is regularly varying,
          b(T)e_T→λ^α−ξ.
Choose λ large enough that λ^α>ξ, all large T B_T positive, e_T>0. First reaction K_T=(ΛκT+q_T)^−1 q_T positive. B_Tφ_T=e_T φ_T implies φ_T−2K_Tφ_T=e_T(ΛκT+q_T)^−1φ_T>0, hence ∥2K_T∥_φT<1. Inverse B_T positive. For any h_T continuous bounded uniformly, not necessarily convergent,
 || b(T)^−1 B_T^-1 h_T − φ〈φ,h_T〉/(λ^α−ξ) ||∞→0.    (P)
Indeed L² complement error O(||h_T||₂/b), leading eigenvalue and eigenvector convergent. For uniform upgrade, compare |h_T|≤Cφ_T and use positivity to dominate b^-1 B_T^-1 h_T by Cφ_T/(b e_T). Bounded extension and Neumann bounded flux q_T w + h_T/b give local W^{1,p}, p>d, and Hölder equicontinuity, as exact previous proof; leading projection continuous with bounded scalar. L² convergence implies sup convergence by compactness. Poisson extensions give same projection with U in place of φ locally uniformly. Also ΛκT1→Λ0 1 uniformly by Dirichlet comparison Pκ1≤P0 1, local smooth Dirichlet boundary derivatives and uniqueness. Thus 〈φ,ΛκT1〉→〈Λ0φ,1〉=Q. No fully uniform λ→critical pole needed: every fixed sufficiently large λ is enough.

## 4. Integer factorial moments and local monotone convergence principle
Use antecedent exact first reaction moment equations. Let M_k^T(t,x)=E_x[(N_θT(Tt))_k]/b(T)^(2k−1). Laplace in dimensionless t (denote hat at λ); on boundary
  hat M_1^T = 1/(λ b) + (1/b) B_T^-1 q_T/λ,
  hat M_k^T = (1/b) B_T^-1(q_T widehat[Σ binom(k,i) M_i^T M_(k−i)^T]), k>=2.
Interior for k>=2 apply PκT; for k1 initial constant correction as in antecedent. The time scaling powers in product cancel exactly: two lower moments produce b^(2k−2), inverse B contributes b. Actual moment transform finite for λ above appropriate order threshold by positive renewal norm ∥2K_T∥<1 and lower-order induction, not merely formal transform.

We use elementary monotone Laplace compactness: nonnegative functions nondecreasing in t with uniform Laplace bound at λ0 obey f(t)≤C e^(λ0(t+1)) by integrating over [t,t+1]. For any sequence of spatial points in fixed compact, Helly subsequence on positive times and this bound give convergence of transforms for λ>λ0 by dominated convergence; near0 bounded by f(1). If transform limit uniquely represents a continuous function on [0,∞), monotonicity then yields pointwise at all t>0 and uniform on compact time intervals (including0 if f(0)→0 and target continuous vanishing there). Sequential compactness in spatial x proves uniform jointly in compact time/space whenever target continuous there. This is ordinary transform uniqueness, not a uniform Tauberian claim for varying parameter.

For k1 use (P), transform →U Q/[λ(λ^α−ξ)]. Mittag-Leffler series absolutely convergent t>0, termwise Laplace for λ^α>|ξ| yields indicated F1, continuous at0. Uniform boundedness at one λ0 gives integer profile convergence by preceding principle. Inductively lower profiles converge uniformly on compact t and Γ and satisfy uniform exponential bounds. For λ sufficiently large (above sums of lower exponential rates), their products have uniformly convergent transforms by domination. Then (P) yields transform limit U c/(λ^α−ξ) times Laplace of Σ binom F_i F_j. Function r_ξ locally integrable with transform (λ^α−ξ)^−1 for λ^α>|ξ|, derived from series; convolution with continuous lower profiles gives continuous limit vanishing at0. A new λ bound gives uniform exponential control and finite actual transforms by renewal. Inductively all k converge locally uniformly, as stated. Nonnegative profiles inherited from actual monotone functions, so no positivity assertion of Mittag-Leffler kernel required in this proof. Ordinary kth moments have same limit by factorial expansion and b→∞. Strict positivity at t>0 of F1 follows its transform and monotone nonnegative; more directly F1 solves F1=I^α(Q+ξF1), so if zero at t>0 then zero earlier and positive contradiction. Higher positive moments later from rare measure.

## 5. Nonlinear deficit limit: construction and uniqueness
Fix population Laplace parameter s>=0, let ε_T=1−e^(−s/b²), and boundary deficit W_T(t)= b E[1−exp(−sN_θT(Tt)/b²)]. It is nonnegative nondecreasing in t and bounded above by s M_1^T(t), giving uniform exponential in t. Actual branching PGF identity on first event is v=ε no-event + K_time*(2v−v²) for unscaled deficit v. It is pointwise nonnegative since 0≤v≤1. Laplace (integrals finite since v≤1) and algebra of K give exact on boundary
 hat W_T(λ) = (1/b) B_T^-1[ b² ε_T ΛκT1/λ − q_T widehat(W_T²)(λ)].       (D)
Here transform λ large. Interior correction is (b ε_T/λ)(1−PκT1) + PκT hat W_T. This follows either first event or modified Helmholtz solution with initial constant ε. Thus initial interior correction vanishes.

Set v_T(t)=〈φ,W_T(t)〉. Monotone nonnegative with uniform exponential bounds, so Helly subsequence converges a.e. to locally bounded monotone v(t). Since bracket in (D) is uniformly bounded in C for λ above twice M1 exponential bound, projection (P) and 〈φ,φ〉=1 give
 ||hat W_T−φ hat v_T||∞→0
on Γ at every such λ. Interior extension gives hat W_T(x)−U(x)hat v_T→0 locally uniformly. By monotone Laplace compactness and uniqueness, along this subsequence W_T(t,x)→φ(x)v(t) uniformly on Γ at each continuity point t of v (same for interior U). Proof uniform by contradiction choose spatial sequence converging to x, Helly subseq of scalar W_T at that sequence, transform limit φ(x) hat v, values at continuity points follow. Product transforms then converge uniformly using a.e. continuity of monotone v, dominated exponential bound. Project (D), use b² ε_T→s, get
 (λ^α−ξ)hat v(λ) = s Q/λ − c widehat(v²)(λ).
Rearrange and invert Laplace via I^α kernel, obtaining a.e. (R). Its RHS is continuous on every bounded time interval since convolution of locally bounded measurable function with L¹ fractional kernel (extend by zero and translation-continuity in L¹). Thus v has unique continuous representative vanishing at0; monotone convergence yields all times. If two bounded continuous solutions on [0,L] differ, their difference ≤C I^α|difference| with local Lipschitz constant for quadratic; choose sufficiently short interval length so C L0^α/Γ(1+α)<1, giving equality by sup, then repeat on intervals (past difference zero). Hence unique globally locally bounded continuous solution. Subsequences all identical, so full locally uniform (A), and existence, nonnegativity and monotonicity in both s and t inherited. s=0 zero. No analytic continuation, branching law moment determinacy or exchanging infinite formal Taylor series needed.

## 6. Scalar bounds and exact large-s behaviour
Define positive stationary root r_s=(ξ+√(ξ²+4cQs))/(2c) for s>0. Every y_s(t)≤r_s: if a nondecreasing y ever exceeds r_s, polynomial f=sQ+ξy−cy² eventually bounded above by negative constant (strictly decreasing beyond root). Earlier finite-time contribution to I^α f is bounded O(t^(α−1)) as t→∞ (for α=1 O(1)), while negative constant integrated over later interval is −const t^α, contradicting y≥0. Similarly if nondecreasing limit y_s(∞)<r_s then eventual forcing bounded below by positive constant, yielding unbounded y and contradiction. Thus y_s↑r_s. Applies all ξ real and α in (0,1].
For fixed t>0, as s→∞,
               y_s(t)∼ C √s.                        (S)
Upper from root. If along s→∞ y_s(t)≤(1−η) C√s for some η>0, same holds for all u≤t. Then f(u)≥sQ[1−(1−η)^2]−|ξ|r_s≥c_η s for large s. Equation (R) yields y_s(t)≥c_η s t^α/Γ(1+α), inconsistent O√s. This proves exact. Also y_s(t)>0 for all t>0,s>0 by (R) if zero and monotone, and y_s(t)≤s F1(t) from actual finite-time first moment bound. 

## 7. Measure limit, integer moments, and small-size tail
For each fixed spatial start x0 and t>0 let ν_T=b Law(N(Tt)/b²) on (0,∞) and μ_T(dz)=z ν_T(dz). First moment convergence §4 bounds mass μ_T; second moment bounds tail μ_T((R,∞))≤C/R. So tight finite measures on [0,∞), permitting mass at0. For subsequential μ, test f_s(z)=(1−e^(−s z))/z, extended continuously at0=s, tends0 at∞. From (A), ∫f_s dμ=U(x0)y_s(t) for all s>0 (one can take countable dense s and continuity). Such finite μ uniquely determined: differentiating bounded derivative f'_s=e^(-s z) gives Laplace transform, uniqueness on [0,∞). Moreover μ({0})=lim_{s→∞}(1/s)∫f_s dμ=0 by dominated convergence and (S). Thus μ(dz)=U(x0) z ν_{ξ,t}(dz) defines positive measure independent of start by uniqueness; rare convergence and weighted weak convergence hold along full sequence. Uniform on compact starts in sense test functions, by same sequential x argument and uniform bounds. Nonzero from F1 limit and no loss of mass (tight and bounded first moments). k-th moment of ν for integer k>=1 equals F_k by weak μ convergence and uniform (k+1) bound; k1 ordinary total mass, k>=2 test z^(k−1) and UI. For any p>=1 noninteger same using higher integer moment. At t=0 not asserted (limit zero).

Tail identity y_s=s∫_0∞ e^(-s z) ν((z,∞)) dz by Tonelli. Monotone Tauberian at zero applied to (S) gives (B), with Gamma(1/2)=√π. This is a tail at small positive sizes of rare measure, not assertion of pointwise lattice local limit for finite T. Positive integer moments finite, lower fractional p integrability phase p>1/2 as inferred from (B) plus upper-tail moments.

## 8. Uniform terminal deficit bound across nearcritical rates
We now justify prelimit fractional moment phase. Write a general Laplace parameter ℓ>0 (distinct from s and boundary functional), ε=1−e^(−ℓ), and terminal boundary v_{θ,ε}=1−E[e^(−ℓ N_θ(∞));N_θ(∞)<∞], allowing supercritical infinite mass as deficit. It is in [0,1]. First reaction terminal equation after multiplying Λ0+qθ is
 (Λ0−θ a)v + θ a v² = ε Λ0 1.
Variations are smooth enough for projection because compact smoothing from original Kθ equation bootstraps; or use bounded resolvent formulation below. Project against φ with Λ0φ=q*φ:
        θ ∫ a φ v² = δ ∫ a φ v + ε Q, δ=θ−θ*.       (E)
Let l1=∫ a φ v≥0. Cauchy gives ∫aφv²≥l1²/∫aφ, so l1≤C0(|δ|+√ε) for θ in fixed neighborhood of positive θ*. We use exact bounded critical K*=(Λ0+q*)^-1 q*; write R*=(Λ0+q*)^-1, L=I−2K*. Then original equation rearranges
 L v = R*[δ a v − θ a v² + ε Λ0 1].
R* maps C to C bounded compact, and on hyperplane ℓ_*(w)=∫q*φw=0, L has bounded inverse by antecedent terminal proof. Write v=tφ+w, t=ℓ_*(v)/ℓ_*(φ)=O(l1), and w complement. Then
 ||w||∞≤C1(|δ| ||v||∞+||v||∞²+ε).
Uniformly as (δ,ε)→(0,0), these terminal deficits tend to zero in sup norm: family Kθ compact uniformly on bounded data (Rθ elliptic bounded inverse with θ in compact neighborhood, uniform smoothing), every limit solves critical ε=0 equation. Ancestor critical nonnegative uniqueness proves zero by ℓ(v²)=0 ⇒ q*v²=0 ⇒ L v=0 ⇒ v=0. Thus absorb small coefficients to derive
      ||v_{θ,ε}||∞ ≤ C2(|δ|+√ε).                     (T1)
For remaining ε away from0 extend constant since v≤1. Interior identity v= ε(1−P0 1)+P0 vΓ gives corresponding bound uniformly over x (or compact).

If ε↓0 and δ=o(√ε), then ||v||=O√ε, ||w||=Oε+oε. Project (E) again, δ term oε, t² θ*∫aφ³=ε Q+oε, t≥0, so
      v_{θ,ε}(x) ∼ C U(x) √ε                         (T2)
locally uniformly in x. This is leading double-limit terminal deficit, not fixed-rate cutoff fold. For fixed z=e^(-ℓ)<1, Gθ(z)→Gθ*(z) as θ→θ*: by compactness any boundary limit satisfies original critical PGF equation and ||G||∞≤z<1 (finite terminal population≥1). Two solutions within this bound have difference H=K*((G1+G2)H), norm ≤z||H||_φ, so unique. Interior by linear extension. This gives weak convergence of terminal law as critical proper limit, including defective supercritical mass vanishing (can recover probability via continuity of critical PGF at1).

For finite time deficit ≤terminal deficit pathwise since N(t) nondecreasing and assign e^(-ℓ ∞)=0. Thus under window,
 W_T(s,t,x) ≤ C(√s+1) for all s≥1, by (T1) and ε_T≤s/b², |δ|b bounded. For s≤1, first moment §4 gives W_T≤C_t s on compact t,x. This bound is uniform T large.

## 9. All positive moment phase
For 0<p<1, use identity z^p = [p/Γ(1−p)] ∫_0∞(1−e^(−s z))s^(-p−1)ds, by substitution/integration by parts. For p>1/2, dominated convergence using W_T≤C min(s,√s+1) with separate low/high bounds proves convergence of scaled p-th moments to U∫ z^pν. For p>=1 already proved via higher moment UI.

Unscaled law convergence for p<1/2 claim: Increasing catalytic rate can be coupled monotonically by interpreting binary split as parent remains plus new independent child; after branch the remaining parent residual Brownian and exponential hazard law unchanged by strong Markov and independent local-time Poisson clocks. Use common paths and nested marked reaction clocks for each existing particle; larger-rate population includes smaller-rate identities and descendants. Thus for every fixed η>0 small, T large θ*−η≤θ_T≤θ*+η, so terminal/finite-time deficit for θ_T,Tt is sandwiched between same θ*−η at any fixed time L≤Tt and θ*+η terminal. Send L→∞ then η↓0 using continuity of terminal PGF for fixed ℓ>0 established in §8. Hence deficit converges to critical terminal deficit, ordinary weak law proper. For 0<p<1/2, control small unscaled ℓ using E deficit≤C b ℓ until b^-2, then (T1) ≤C(√ℓ+1/b) until fixed small η. Integral over [0,b^-2] with ℓ^-p−1 is O(b^(2p−1)), over [b^-2,η] ≤C η^(1/2−p)+O(b^(2p−1)); both yield uniform small-parameter negligibility as T→∞ then η↓0. High ℓ bound1 integrable. Thus unscaled moment →critical terminal finite moment. Pointwise start suffices; terminal tail antecedent also gives finiteness for p<1/2.

At p=1/2 we prove sharp intermediate deficit:
      E[1−e^(−ℓ N_θT(Tt,x))] / √ℓ → C U(x)
whenever ℓ=ℓ_T↓0 and ℓ b(T)^2→∞, fixed t>0. Terminal upper by (T2), since δ/√ℓ→0. For lower, choose T′→∞ with b(T′)∼ℓ^-1/2, possible by continuous monotone b or asymptotic inversion of regularly varying positive index. Then T′/T→0 by Potter bounds (b(T′)/b(T)→0), and h b(T′)(θ_T−θ*)→0. Apply already proved crossover (A) at horizon T′, nearcritical parameter ξ′=0, scaled population Laplace s′=ℓ b(T′)^2→1 (sandwich near1 using monotonicity and continuity in s; continuity follows either unique Volterra solution local Lipschitz dependence or normalized first moment bound). For fixed L>0 and large T, T′ L≤Tt. Thus liminf scaled deficit ≥U(x)y_{1,ξ=0}(L). Let L→∞ to root C by §6. All these bounds locally uniform x. Sequential characterization makes this intermediate asymptotic uniform for ℓ in [H_T/b²,1/H_T] where H_T=log b(T)→∞; log H_T=o(log b). Integrate ℓ^-3/2 times deficit over this interval: main C U [2 log b−2 log H_T](1+o(1)). Outside lower interval, ℓ≤b^-2 use C b ℓ contributes O(1); b^-2≤ℓ≤H_T/b² use C(√ℓ+1/b) contributes O(log H_T+1). Above upper interval to1 same bound contributes O(log H_T+1), and ℓ≥1 trivial O(1). Multiply p/Γ(1−p)=1/(2√π), proving exact coefficient C U log b/√π. This threshold law includes ξ≠0 and every t>0, not merely critical fixed rate.

## 10. Consequences, limitations and verification map
Critical mean-scale growth b arises from rare probability scale b^-1 and population size scale b²; usual distribution N(Tt) tends proper critical terminal law. Rare measure small-size tail exactly same universal one-half power and geometric coefficient as terminal distribution. Full non-Gaussian crossover specified by fractional Riccati for d3 (α=1/2), ordinary Riccati d>=4 (α=1 with log or linear b). Every p>0 has explicit phase and all p>1/2 limiting moment constants through rare law. No claim of pointwise finite-time local probability asymptotics, process-level rare path measure, time-inhomogeneous θ(t), or fixed-rate noncritical cutoff (separate author). No extrapolation to d2 or killed particles. Core proof checks spectral isolated perturbation, positive renewal and transform scaling, nonlinear rank collapse without assuming spatial product convergence, no atom at zero in weighted measure, and terminal bound controlling fractional moment integrals. All private, dual cold audits before any release.

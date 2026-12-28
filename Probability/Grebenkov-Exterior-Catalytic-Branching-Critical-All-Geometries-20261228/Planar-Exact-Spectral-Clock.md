# Planar weak catalytic branching at its exact spectral clock: universal logarithmic Volterra rare law and all moment orders
28 December 2026. Two independent cold internal mathematical/source audits passed. Distinct refinement of planar coarse log-time percolation, and separate from d>=3 fractional crossover.

## 1. Sources, dependency and scope
Grebenkov https://arxiv.org/html/2606.14133v2 lines67–71 and 449 already notes any planar positive fixed rate makes eventual population divergence and mean exponential; §6 line502 asks transient nonspherical extension. Grebenkov–Ye arXiv2512.05637 exterior spectral setting; Grebenkov–Chaigneau arXiv2407.09864 planar small-frequency DtN and Christiansen–Datchev logarithmic capacity expansion cited as exact spectral prior. No first claim for fixed rate, critical mean in d>=3, or unweighted small-frequency expansion. Prior lane found He WRS-P003323-v1 Dec4 exact d>=3 critical mean/subcritical mean, distinct planar weak-rate scaling; mandatory credit on d>=3 manuscripts. New result resolves finite-time critical power window at actual spectral clock, whose coarse logarithmic time weak limit is critical Catalan but high moment behavior nonuniversal without finer scaling.

Dependencies: exact18367B /agent_notes/Grebenkov-Ye-Chaigneau-Planar-ExteriorCatalyticBranching-WeakRate-LogarithmicTime-AllSmoothGeometries-Exact-MarkedBinaryPercolation-M1-Process-Catalan-MomentDoubleLogPhase-Companion-20261229.md for planar Λ0 form and leading eigen asymptotics, first-reaction and GW comparisons; exact22977B d>=3 moving rare-population proof for analogous rank-collapse method (repeat all planar scaling arguments here); prior critical moment manuscript for exact renewal recursions. Standard Volterra function kernel and Mittag-Leffler methods classical; positive compact resolvent and Laplace uniqueness prior tools. Conventional recent search for planar weak catalytic branching logarithmic Volterra and rare population found related lattice/catalyst processes but no matching continuum exact spectral-clock law. Direct broad planar catalytic branching, logarithmic Volterra population, planar catalytic spectral clock, boundary autocatalysis weak rate, and Grebenkov weak catalytic aliases screened in WRS. P003062 fastest reaction, P004049 and P004267 bounded-domain sink models distinct. Diderot and Luminary catalytic branching/Grebenkov/logarithmic Volterra and spectral clock aliases no relevant hits. Indexed OpenRSI Physics Commons prior checks for the source found no match (full dynamic data not screened). Historical priority provisional. No historical priority assertion.

## 2. Model, spectral clock and theorem
Smooth connected planar exterior Ω of compact obstacle(s), Γ compact smooth, reflected Brownian diffusivity D>0, pure binary split at boundary local-time hazard qθ(y)=θ a(y), a≥0 smooth not identically zero. No killing, total population includes all particles. Let S=|Γ|, A=∫Γ a>0. For κ>0 exterior decaying modified Helmholtz DtN Λκ and Pκ. For θ small positive let κθ>0 unique root of lowest eigenvalue of Λκ−θ a equal0, actual positive growth exponent μθ=D κθ². Define exact spectral time Hθ=μθ^-1, Lθ=log(1/κθ)→∞. Leading known planar asymptotic gives θ Lθ→2π/A; no particular capacity constant needed for normalizing time. Throughout use θ constant during each realization and then θ↓0. Start at fixed spatial x in closure, convergence locally uniform x where indicated.

For scalar population Laplace parameter s≥0 define R(t) (t>0) by
       R(t)=∫_0∞ t^(v−1)/Γ(v) dv.
Positive locally integrable, Laplace transform 1/log λ for λ>1 by Tonelli. Let y_s(t) be unique locally bounded continuous solution vanishing at0 of
       y_s=2 R * (s − y_s²)                         (V)
(convolution on [0,t]); it is nonnegative and nondecreasing in t and s. Then for every fixed t>0
       Lθ E_x[1−exp(−s Nθ(Hθ t)/Lθ²)] → y_s(t).    (1)
The limit is UNIVERSAL: independent of obstacle shape, catalytic profile and compact starting point, after exact spectral clock and logarithmic size scale. A general horizon Tθ with Tθ/Hθ→t covered by local uniformity.

There exists unique positive rare measure ν_t on (0,∞), ∫ z ν_t(dz)<∞, given by exponent y_s(t)=∫(1−e^(−s z))ν_t(dz), with
       Lθ Law_x(Nθ(Hθ t)/Lθ²) →ν_t vaguely,
and after weighting by z, weakly on [0,∞) with no atom at0. Near-zero tail exact ν_t((z,∞))∼1/(√π√z), z↓0. All positive moment orders have exact phase:
- p>1/2: Lθ^(1−2p) E_x[Nθ(Hθ t)^p]→∫ z^p ν_t(dz) finite positive.
- p=1/2: E_x√Nθ(Hθ t)∼(log Lθ)/√π.
- 0<p<1/2: unscaled E_x Nθ(Hθ t)^p→E C0^p finite, where C0 has critical binary Catalan leaf law P(C0=k)=Cat_{k−1}/2^(2k−1). Also unscaled population converges to this proper law in distribution.
The phase moment assertions locally uniform x. Integer exact profiles F_k=∫ z^kν_t:
 F1(t)=2∫_0^t R(v)dv,
 F_k=2 R*(Σ_(i=1)^(k−1) binom(k,i) F_i F_(k−i))(t), k>=2.
These replace fractional kernels of d>=3 by logarithmic Volterra kernel (no α=0 formal substitution). No ordinary law on Lθ² scale except degenerate0; rare measure only. No finite-time point PMF asymptotic or full rare path law claimed.

## 3. Uniform planar spectral estimates
Use Λ0 bounded harmonic extension positive semidefinite, kernel constants φ0=S^-1/2 and positive gap above; Λκ≥Λ0 by energy minimization (prior and coarse companion). e0(κ)∼2π/(S log(1/κ)) by earlier radial test and energy lower. We sharpen only needed O(log^-2) remainder by elementary flux. All estimates below κ small and θ log(1/κ) bounded.

First, ||Λκ1||∞=O(1/l), l=log(1/κ). Pick a disk contained in an obstacle and large enclosing disk centered at its center. Radial exterior disk solution K0(κ r)/K0(κ r0)≤Pκ1≤1 in Ω, by comparison (on every obstacle boundary the disk solution≤1; at infinity decay). On any fixed compact collar, 1−Pκ1=O(1/l) by K0 small expansion; it obeys modified Helmholtz equation with source κ² and zero Dirichlet trace. Local smooth Dirichlet estimates on collars yield normal derivative O(1/l). This also gives Pκ1→1 locally uniformly with rate O(1/l).

For B=Λκ+cθ a with c=+1 or−1 or0, its lowest e=O(1/l) by Λκ1 bound and lower bound −θ||a||, uniform second eigen gap by minmax. Positive normalized ground φ_B from energy/maximum principle, compare φ0: residual Bφ0=O(1/l) in sup. Decompose φ0 along first eigenvector and complement; on complement B lower bounded uniformly away from0, hence L² norm of complement ≤C||Bφ0||₂=O(1/l). Positive orientation gives ||φ_B−φ0||₂=O(1/l). Also Λκ(φ_B−φ0)= (e−cθ a)φ_B−Λκφ0=O(1/l) in L². To upgrade to C: set f=φ_B−φ0. Poisson extension gradient energy ≤〈f,Λκ f〉=O(l^-2), collar L² controlled by trace and gradient =O(l^-2) in squared norm. Local elliptic Neumann H^{3/2} estimate on fixed collar from L² flux O(1/l) and H¹ bound O(1/l) gives trace H¹ bound O(1/l); one-dimensional boundary Sobolev embedding gives C bound O(1/l). Constants uniform for κ≤1, standard smooth boundary estimates. More generally same reasoning bounds C norm of any f having f and Λκ f O(1/l) in L². Therefore φ_B and its extension on compact are constant φ0+O(1/l), latter by comparison and Pκ1.

For unperturbed e0, flux identity ∫Γ Λκ φκ = κ²∫Ω Pκφκ (outer derivative at∞ zero). Integrate radial mean outside fixed circle R; mean βκ at R is φ0+O(1/l). Then
 κ²∫_{outside R} Uκ = 2π βκ κ R K1(κR)/K0(κR) = 2π φ0/l +O(l^-2),
bounded inner mass term O(κ²) negligible. Since ∫Γ φκ=√S+O(1/l), obtain
             e0(κ)=2π/(S l)+O(l^-2).                 (2)
Leading and logarithmic next correction prior; only coarse error used.

For small θ>0, lowest B_− eigenvalue negative at κ↓0 by constant trace (e test→−θ A/S) and positive at fixed κ for sufficiently small θ. Strict energy monotonicity and continuity ensure unique crossing κθ→0. Simple isolated perturbation by bounded θ a with uniform second spectral gap gives at root e0(κθ)=θ〈a φκθ^(unweighted)²〉+O(θ²). First use φκ→φ0 to deduce θ Lθ→2π/A; now (2) and O(1/L) ground estimate give strengthened
              θ A = 2π/Lθ+O(Lθ^-2).                 (3)
We do not specify exact coefficient of second term. α=1 spectral bound in d>=4 irrelevant here.

## 4. Red-shifted mass difference: exact log λ denominator
Write L=Lθ, κ0=κθ, κ=√λ κ0 with fixed λ>1. Let eθ(λ)>0 first eigenvalue of Bθ(λ)=Λκ−θ a, φκθ normalized ground, Uκ=Pκφκθ. At κ0 ground eigenvalue0, denote φ_* and U_*. Both traces and compact extensions converge to constant φ0 by §3. Green identity gives exactly
  eθ(λ) 〈φκθ,φ_*〉 = (κ²−κ0²) ∫Ω Uκ U_* .         (4)
Evaluate outside fixed circle radius R. Radial means are βκ K0(κr)/K0(κR), β0 K0(κ0r)/K0(κ0R), both β→φ0, denominator product∼L². Thus mean product integral ∼
 (2π/(S κ0² L²)) ∫_0∞ w K0(√λ w)K0(w) dw
 = (2π/(S κ0² L²)) log√λ/(λ−1).
Integral identity follows by Wronskian derivative of w(f′g−fg′), equal (λ−1)wfg; infinity zero, at zero value −log√λ using K0 small asymptotic. Lower limit κ0R omitted with negligible integral.

Mean-zero angular modes cross negligible: each radial multiplier for angular degree m≥1 bounded by harmonic (R/r)^m via ODE maximum principle. Hence L² angular norms ≤C R/r up to r0=κ0^-1 (and for all r). Integrating product up to r0 gives O(log r0)=O(L). Beyond r0, compare each multiplier with its value at r0 times exp[−κ(r−r0)/2], a radial ODE supersolution because derivative terms plus potential show (∂r²+r^-1∂r−κ²−m²/r²)exp(...)<0. Similarly κ0 for U_*. Angular norms at r0 O(κ0), so tail cross integral O(κ0²∫_{r0}∞ r exp[−c κ0(r−r0)]dr)=O(1). Mixed angular-radial integrals zero by orthogonality, bounded collar negligible. Therefore (4), 〈φκθ,φ_*〉→1, yields
             L² eθ(λ) → (π/S) log λ.                 (5)
This exact difference normalization is robust without knowing capacity constant, and positive for λ>1. Second eigen gap persists uniform. The same projection argument as d>=3 gives for bounded continuous forcing fθ not necessarily converging,
  || Bθ(λ)^−1 fθ / L² − φ0〈φ0,fθ〉 S/(π logλ) ||∞→0.    (6)
Positivity: Kθ(s)=(Λκ+qθ)^−1 qθ first reaction, with physical Laplace s=λ/Hθ. Bφ=eφ>0 gives φ−2Kφ=e(Λκ+q)^−1φ>0 and ∥2K∥_φ<1, so inverse B positive. Then L² complement O(L^-2), positivity dominates B^-1/L² f by Cφ, local Poisson extension and Neumann bounded flux yield equicontinuity as before. Interior extension converges same constant. Also L qθ→(2π/A)a uniformly and LΛκ1 uniformly bounded C by §3. Its projection satisfies
  〈φκθ,LΛκ1〉 = L(eθ〈φκθ,1〉+∫ qθ φκθ)→2π/√S,
so same scalar for φ0. This is all needed for initial deficit forcing, not full uniform limit of LΛκ1.

## 5. Moment and nonlinear Laplace limits
Use exact factorial and PGF first-reaction identities from prior all-moment manuscript (model identical). Nonexplosion finite all-time moments by short local-time GW domination. All N(t) and factorial moments nondecreasing in physical time. Define M_k^θ(t)=E[(Nθ(Hθt))_k]/L^(2k−1). Laplace in t at λ>1:
 M1 hat=1/(λ L)+(B^-1/L²)(L qθ)/λ;
 M_k hat=(B^-1/L²)[ L qθ widehat(Σ binom M_i M_(k−i))], k>=2.
Interior Pκ extension with initial constant term as previous exact identities. Positive renewal ∥2K∥_φ<1 ensures actual transforms finite whenever lower products finite, via nonnegative genealogical tuple expansion (not circular). Projection (6) yields M1 limit transform 2/(λ logλ), independently of x. For all k, recursively projection L qθ and constant lower profiles gives coefficient (S/π) φ0〈φ0,(2π/A)a〉=2. R kernel positive and Laplace1/logλ, locally integrable since ∫_0^t R=∫_0∞ t^v/Γ(v+1)dv finite by Stirling. Thus exact F1 and Fk as stated, continuous vanishing at0.

Justification convergence and finite higher transforms: as in preceding window, any nonnegative monotone time functions with transform bounded at λ0 satisfy uniform f(t)≤C exp(λ0(t+1)) by integrating [t,t+1]. Helly along sequences of points, dominated transform convergence at all larger λ and uniqueness determine continuous limit, hence locally uniform in t and x by squeezing and compactness. For k1 apply directly. For next k products of lower functions dominated by exponential with rate sum, so transforms uniformly convergent at sufficiently large λ; actual renewal transform then finite and projected. Inductively all k including ordinary moments (factorial lower orders smaller).

Let Wθ(t)=L E[1−exp(−sNθ(Hθt)/L²)], ε=1−exp(−s/L²). It is monotone and bounded by s M1θ. First branch deficit renewal yields exact
   hat Wθ=(B^-1/L²)[ (L² ε)(LΛκ1)/λ − L qθ widehat(Wθ²)].
Interior correction initial constant (L ε/λ)(1−Pκ1) negligible. Rank collapse (6) holds without assuming convergence of product forcing: bracket uniformly bounded at large λ by first moment exponential. Take Helly subsequence of boundary scalar averages vθ=S^-1∫Γ Wθ. Projection shows hat Wθ−hat vθ→0 uniformly boundary and on compact interiors. Monotone transform uniqueness implies Wθ(t,x)→v(t) at all continuity times of limiting monotone v, uniformly compact x via sequential argument. Product transforms then converge by a.e. continuity and exponential bound. Scalar projection of initial term by §4 and L²ε→s yields
        hat v = (2/logλ)(s/λ − widehat(v²)).
Invert as R convolution to get (V) a.e.; RHS continuous by locally L¹ kernel and bounded forcing, so continuous representative at all times including0. Local Lipschitz uniqueness: difference ≤C R*|difference|, choose short interval δ with C∫_0^δ R<1, iterate equality intervals as past differences vanish. Full subsequence convergence, monotonicity in t,s inherited. Thus (1), no assumed analytical Riccati series or spatial regularity of time product limit.

## 6. Uniform critical finite-horizon GW envelope
We need quantitative first-reaction CDF at horizons Hθ t times factors polynomial in L. Write λ=Hθ/physical horizon, so κ=√λ κθ. For λ∈[L^{-C},L^C] any fixed C, l=log1/κ=L−(logλ)/2∼L. First reaction plus inverse Λκ+θa, ground e+=e0(κ)+θ〈aφκ²〉+O(θ²)= 2π/(S l)+2π/(S L)+O(L^-2) by (2),(3). Its normalized ground and compact extension φ+=φ0+O(1/L). Projection Kθ(λ/Hθ)1 = [θ〈a,φ+〉/e+]φ+ + remainder. Remainder L²-bound O(1/L) by uniform second gap applied to θ a, satisfies Λκ remainder=O(1/L) L² via equation, hence C-bound O(1/L) by collar energy and Neumann argument of §3. Interior extension same O(1/L) by comparison. This gives uniformly compact spatial starts
       Kθ(λ/Hθ)1 = l/(L+l) + O(1/L)
              =1/2+O((1+|logλ|)/L).                 (7)
To convert to CDF at horizon Hθ/λ with same error, use elementary bound for x≥0
   |1_{x≤1}−e^(-x)| ≤ C0 (e^(-x/2)−e^(-2x)).
At x=0 both zero, as x↓0 ratio finite by Taylor; on finite positive interval denominator positive; x→∞ ratio bounded. Apply to x=τ λ/Hθ and bound expectation difference by C0[Kθ(λ/(2Hθ))1−Kθ(2λ/Hθ)1], using (7) at all three λ's (slightly enlarge polynomial range). Hence
 P_x(τ≤Hθ/λ)=1/2+O((1+|logλ|)/L)                   (8)
uniformly on boundary and compact initial starts. In particular fixed t horizon Hθ t gives p^+=1/2+C_t/L upper. Actual finite-time genealogy dominated by infinite binary GW with split probability p^+ (∞ leaves allowed) since conditional branch before remaining time≤horizon. Its terminal deficit for z=e^-ℓ, ε=1−z, is positive solution
   V=[2p^+−1+√((2p^+−1)^2+4p^+(1−p^+)ε)]/(2p^+).
This is direct Catalan/PGF quadratic with defective probability if supercritical. Thus actual deficit ≤V, which gives for all ℓ≥0
   E[1−e^-ℓNθ(Hθ t)] ≤ C_t(√ℓ+1/L).
For scaled s (ℓ=s/L²), Wθ≤C_t(√s+1), also ≤C_t s for small s from mean. More precisely for fixed s, take θ→0 in explicit GW root with p^+=1/2+C_t/L to get y_s(t)≤2C_t+√(4C_t²+s). Hence limsup large s y_s/√s≤1. If y_s(t)≤(1−η)√s along large s, same for all earlier times by monotonicity; then (V) gives y_s(t)≥2(2η−η²)s∫_0^t R(v)dv, contradicting O√s. Consequently
              y_s(t)∼√s, s→∞ for every t>0.          (9)
No assumption of global bounded monotone root in this logarithmic kernel (it has transform pole at1 and is not a fractional integral).

## 7. Rare measure, all p>1/2, and nearzero tail
Repeat elementary measure construction: νθ=L Law(N/L²), μθ(dz)=z νθ(dz). Uniform first-moment bound controls total finite mass, second-moment bound controls tails. Every weak subseq μ on [0,∞) satisfies ∫[(1−e^-s z)/z] μ(dz)=y_s(t), continuous at z=0 by value s. Uniqueness via differentiate in s to Laplace transform of finite measure. Atom at0 zero because y_s/s→0 by (9) and bounded dominated test. Thus μ=zν_t, full convergence vague and weighted weak, no drift at0. Uniform compact spatial starts by same sequential argument. Integer moment and noninteger p>=1 from higher moment UI; all p∈(1/2,1) by identity z^p=p/Γ(1−p) ∫(1−e^-s z)s^-p−1 ds and uniform bounds Wθ≤C_t s near0, ≤C_t(√s+1) at∞. Limit moments positive since F1>0 and finite rare mean. Rare tail transform y_s=s∫e^-s z ν_t((z,∞))dz, monotone Tauberian at0 from (9) gives exact coefficient1/√π z^-1/2. This concerns rare measure tail near zero, not lattice PMF.

## 8. Ordinary critical Catalan law and low moment convergence
At fixed t>0, individual waiting lifetime divided by Hθ converges on compact [0,∞] to 0 with prob1/2 and ∞ with prob1/2, by (8) at each fixed λ. Uniform on Γ and compact initial x. Finite genealogy conditioning gives independent such limits. For finite ancestral path, sum of these extended lifetimes equals0 iff all 0, else∞, addition continuous on [0,∞] for nonnegative variables. Thus finite-depth population thresholds at Hθ t converge to critical binary GW active subtree as in preceding coarse log-time proof; proper Catalan law C0. This weak convergence uniform compact starts. It also follows by coarse log-time squeeze, since θ log Hθ→4π/A and exponent1 at critical.

For p<1/2 unscaled fractional moment convergence via same Laplace integral with ℓ variable. First mean bound C_t L gives deficit ≤C_t Lℓ up to L^-2. For ℓ∈[L^-2,η] envelope ≤C(√ℓ+1/L). Integrals weighted ℓ^-p−1 contribute O(L^(2p−1)) + Cη^(1/2−p); high ℓ≥η dominated by1. Weak law gives fixed ℓ convergence, so all p<1/2 moments →critical Catalan finite moments. Uniform compact starts by bounds. Note this is finer tuned rate than broad critical-log-time condition, which allowed divergence for p<1/2.

## 9. Sharp p=1/2 transition
Need uniform intermediate ℓ deficit rather than just rare scaling. Prove
  E_x[1−e^-ℓ Nθ(Hθt)] /√ℓ →1                         (I)
whenever ℓ↓0 and L√ℓ/log L→∞, fixed t>0; locally uniform x. Upper by GW envelope p^+=1/2+O(1/L) and exact root V/√ℓ→1.

Lower: n=floor L, B=Hθ t/n. By (8) first reaction within B uniformly ≥p^-=1/2−C_t log L/L (positive for large L). Retain a particle's two children only if lifetime≤B and auxiliary acceptance p^- / actual conditional success probability, ensuring exact independent binary GW split probability p^- given past. Stop at depth n. Each retained leaf born by nB=Hθ t; whether later actual branches or was rejected, has at least one alive descendant, all disjoint. Hence actual N dominates truncated GW leaf count. Its deficit v_j for depth j obeys v0=ε=1−e^-ℓ,
 v_(j+1)=(1−p^-) ε+2p^- v_j−p^- v_j².
Positive fixed root r solving p^- r²−(2p^-−1)r=(1−p^-)ε satisfies r∼√ε because |p^-−1/2|=o(√ε). Starting ε≤r and monotone update on [0,r], v_j↑r. Direct subtraction
 r−v_(j+1)=(r−v_j)[2p^-−p^-(r+v_j)]≤(r−v_j)(1−p^- r),
nonnegative factor since p^-≤1/2 and r+v_j≤2. Thus (r−v_n)/r≤exp(−p^- r n)→0 because L√ε→∞. Therefore truncated deficit ≥(1−o(1))√ℓ, giving (I). This argument explicitly handles finite horizon genealogical depth, not unjustified terminal limit.

For p=1/2 integrate ℓ^-3/2 times deficit using identity coefficient1/(2√π). Choose intermediate interval [(log L)^4/L²,1/log L]; all sequences there satisfy (I), hence uniform relative error on that interval by contradiction. Integral principal term ∫dℓ/ℓ=2log L−5loglog L. Below L^-2 use C L ℓ giving O(1); between L^-2 and (log L)^4/L² use envelope C(√ℓ+1/L) giving O(loglog L+1). Above 1/log L to1 same envelope gives O(loglog L+1), beyond1 trivial integrable. Therefore E√N∼(log L)/√π uniformly compact spatial starts. No unjustified uniformity at ℓ~L^-2; that range only bounded for integral.

## 10. Scope and remaining questions
This is the tuned spectral clock refinement for d2, universal after exact shape-dependent Hθ=1/μθ. Full positive moment phases and finite rare law are distinct from d>=3 fractional kernel, and coarse θ log time phase already separately stated. No explicit Volterra solution except integral characterization, no local point PMF or rare path-space law, no large-z tail exact cutoff for ν_t, and no arbitrary θ(t) model. Shape only in spectral clock and corresponding L (with known leading θ L), not universal next-order capacity. Proof is self-contained at necessary planar spectral estimates modulo standard smooth-boundary elliptic regularity and earlier first-event model. Requires independent audits; no external contact/publication.

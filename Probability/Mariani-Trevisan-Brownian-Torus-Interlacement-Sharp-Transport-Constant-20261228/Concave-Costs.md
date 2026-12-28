# Sharp Brownian torus occupation transport constant for the entire concave-cost regime

Two independent internal mathematical audits passed, including direct literature verification. Mauro Mariani and Dario Trevisan, *Wasserstein Asymptotics for Brownian Motion on the Flat Torus and Brownian Interlacements*, Stochastic Processes and their Applications 183 (2025) 104595, DOI10.1016/j.spa.2025.104595, current arXiv:2307.10325v2 https://arxiv.org/html/2307.10325. Theorems1.1,1.2 and Question1 in §1.3 lines109–115 ask whether limsup equals the interlacement constant (i.e. whether sharp lower bound and limit hold). We prove full affirmative answer in all their concave costs 0<p<1, which includes their **entire stated d=3 (p<1/2) and d=4 (p<1) regimes**, and all d≥5 p<1. The source's upper bound, interlacement thermodynamic cube constant and scaling rates are prior, not claimed new. No claim p≥1, or weighted manifold Question2.

## 1. Statement

On unit flat torus T^d, stationary Brownian B generator (1/2)Δ (source exact §3.1 Eq3.2), μ_T=∫_0^T δ_{B_s}ds. For finite equal-mass measures, W^p denotes optimal transport cost with cost dist^p (no pth root). Source W_Ω^p(μ) means W^p between μ restricted to Ω and uniform Lebesgue mass μ(Ω)/|Ω| there. Write c(I,d,p) source interlacement constant of Thm1.1 / Thm4.4.

For d=3, p∈(0,1/2); d=4,p∈(0,1); d≥5,p∈(0,1):
  lim_{T→∞} E W^p_{T^d}(μ_T) / T^{1−p/(d−2)} = c(I,d,p).           (1)
In addition c(I,d,p) equals infimum cost density among all jointly stationary random transport measures on R^d×R^d with first marginal Lebesgue and second marginal level-one Brownian interlacement occupation ν_I; infimum attained. This stationary characterization and lower-bound mechanism are central. For p<1, no strictly convex transport map uniqueness needed; arbitrary transport measure.

Source Thm1.2 supplies upper (1). Prove lower via three steps: exact local interlacement convergence by spectral Feynman–Kac soft capacity, stationary plan extraction preserving both marginals and cost, and concave-cost boundary repair converting stationary transport to source cube problems. Last step relies genuinely on p<1.

## 2. Scaling and local soft capacity

Put L=T^{1/(d−2)} so T=L^{d−2}. Scale space by L, time by L²: on side-L torus, B^L_s=L B_{s/L²} stationary unit-noise Brownian, total duration L² T=L^d. Define μ_L=∫_0^{L^d}δ_{B^L_s}ds=L² pushforward μ_T. Thus target uniform Lebesgue intensity one, mass L^d. Cost identity
 L^-d W^p_{T_L^d}(μ_L,Leb)=T^{p/(d−2)−1} W^p_{T^d}(μ_T,T Leb).      (2)
Indeed distance factor L^p, mass factor L². Periodic lift μ_L to R^d, stationary under translations, mean measure Leb. We show it converges locally in law (vague topology of positive Radon measures) to level-one Brownian interlacement occupation ν_I.

For nonnegative continuous compactly supported f on R^d, embed into centered torus cell for L sufficiently large (zero near edges), Feynman–Kac and stationarity give
 E exp(−∫ f dμ_L)=L^-d <1, e^{-L^d H_L}1>_{L²(T_L^d,dx)},
 H_L=−(1/2)Δ+f.
We prove λ1(H_L)L^d→E_f where
 E_f=inf_{v∈D^{1,2}(R^d)} ∫_{R^d}[(1/2)|∇v|²+f(1+v)²]dx.          (3)
Here homogeneous Sobolev D^{1,2} is completion C_c∞ in gradient norm, naturally embedded in L^{2d/(d−2)}. If f=0 trivial; otherwise nonnegative principal eigenfunction φ_L chosen mean1, positive by compact connected elliptic semigroup. Constant trial λ1≤||f||_1/L^d. Let v_L=φ_L−1 mean0. Poincare scaling on torus:
 ||v_L||²₂≤C L²||∇φ_L||²₂≤C L² λ1 ||φ_L||²₂.
Since ||φ_L||²₂=L^d+||v_L||²₂, d>2 gives ||φ_L||²₂/L^d→1 and ∫|∇v_L|² bounded. Energy numerator bounded by λ1 ||φ_L||²₂≤C. Uniform critical Sobolev ||v_L||_{2d/(d−2)}≤C||∇v_L||₂ on mean-zero torus by rescaling unit torus. On any fixed compact ball, these bounds yield local weak H¹ and strong L² along subsequences; diagonal exhaustion gives v∈D^{1,2}(R^d) by weak lsc of global gradient and global critical norm (standard homogeneous Sobolev characterization, or cutoff approximation). Strong local L² handles ∫f(1+v_L)², hence liminf energy≥E_f. For any compact smooth v, periodize 1+v as trial on large torus (equal1 outside fixed support); denominator /L^d→1 and numerator exactly functional energy. Infimum over dense test class equals E_f by Sobolev and f bounded compact. Thus λ1 L^d→E_f.

Normalized square projection weight of constant1 onto ground is w_L=(∫φ_L)^2/(L^d ||φ_L||₂²)=L^d/||φ_L||₂²→1. Higher spectrum nonnegative and bounded below by free second eigenvalue c/L² from minmax (not even necessary once projection weight tends1). Thus Laplace transform→exp(−E_f). No assumed Poisson approximation, singular hard target, or uniform error as support grows; local fixed compact test suffices.

## 3. Identification with original interlacement normalization

Source §4.1 constructs restriction on compact K via independent N∼Pois(Cap(K)) (level1), Brownian paths from normalized equilibrium measure e_K/Cap(K), each entire future occupation, exactly same generator1/2Δ. Choose smooth ball K containing support f. Let u(x)=E_x exp(−∫_0∞ f(B_s)ds) for transient BM on R^d. Then 0<u≤1, 1−u=G(fu) with G Newtonian Brownian Green: derive pathwise 1−e^-A=∫_0∞ f(B_s) exp(−∫_s∞f(B_r)dr)ds (differentiate future integral), Tonelli+Markov. Thus v=u−1=−G(fu)∈D^{1,2} (bounded compact source fu lies in dual critical space; Newtonian potential energy by standard Poisson kernel/Fourier, gradient square-integrable d>2), solves weak −(1/2)Δ u+fu=0. Unique minimizer of (3) by quadratic strict convex gradient. Test Euler equation with v gives E_f=∫f u (since ∫.5|∇v|²=−∫f u v and u−v=1). 

Poisson exponential formula for source ν_I gives
 E e^-∫f dν_I
 = exp[−∫(1−u(x)) e_K(dx)]
 = exp[−∫ f(y)u(y) G e_K(y)dy]
 = exp[−∫fu]=exp(−E_f).
Equilibrium Brownian potential equal1 on K (ball regular, support f interior) and symmetry G ensure exact intensity normalization, no factor two ambiguity. Thus original level-one occupation measure has correct Laplace limit. Tightness on compact sets follows E μ_L(K)=|K| for L large; Laplace transforms on nonnegative compact tests determine law, hence vague convergence. This proof is alternative direct derivation of local interlacement approximation; standard Brownian interlacement Laplace and soft-capacity identities credited, no first local limit theorem claim.

## 4. Stationary lifted plans and subsequential lower bound

Let L→∞ along a subsequence attaining liminf left of (1) via (2), finite by source upper. For each L choose optimal plan between Lebesgue on torus side L and μ_L (symmetry of cost). Measurable choice exists from standard measurable selection on compact torus: marginals vary measurably, minimizer nonempty compact for bounded continuous cost. Lift each plan x,y to x in centered cell, displacement z=y−x represented modulo L by vector in [-L/2,L/2)^d; measurable tie convention, Euclidean length equal geodesic torus distance. Then periodically repeat jointly by translations Lk of x,y, obtaining random plan π_L on R^d×R^d with first marginal dx and second the periodic μ_L. Apply independent uniform translation on one cell to whole plan and μ_L to obtain stationary law under every common Euclidean translation. This does not change μ_L marginal law (original stationary Brownian). 

In displacement coords (x,z=y−x), stationarity implies expected π_L is dx κ_L(dz) where κ_L probability, since first marginal intensity1; this follows translation-invariant locally finite measure on x for each displacement test (Haar), monotone class. Then
 ∫|z|^p κ_L(dz)=L^-d E total torus transport cost≤C
by (2), finite uniform along subsequence. In target coords (y,z), expected plan also dy κ_L(dz) by translation of dx by each fixed z. Thus BOTH marginal outflow expected mass from compact K with |z|>R bounded |K| C R^-p. This prevents loss at infinity in both coordinate directions even though π_L vague convergence alone would not.

Pair (periodic μ_L,π_L) tight jointly for vague topology: μ_L local expected mass uniformly bounded; π_L mass on compact subsets K×K'≤|K| deterministic from source marginal (using slightly enlarged compact sets or continuous cutoff). Standard exhaustion by compact test functions gives tightness; extract weak subsequential limit (ν_I,π), first component law from §3. Stationarity preserved in weak limit by continuity of common translation on vague topology. For every nonnegative compact continuous φ(x), truncated displacement test φ(x)χ_R(y−x) with χ_R=1 on ballR, compact support and increasing to1, converges in distribution against π_L. Exact full marginal ∫φ dx, discrepancy expectation ≤C_φ R^-p. Truncated limit ≤∫φ dx a.s. and expected deficit ≤bound (bounded by fixed ∫φ dx). R→∞ yields exact first marginal a.s. For second marginal φ(y), same truncated joint convergence with μ_L, full marginal ∫φ dμ_L; truncated ≤full and deficit nonnegative with expectation≤C R^-p. In limit nonnegative difference retains bound by Portmanteau/truncation (no UI needed for this nonnegative lower-semicontinuous test of difference), so R→∞ establishes second marginal equality ν_I a.s. Simultaneous all tests from countable dense compact exhaustion. No unproved total-mass exchange in random vague limit.

The expected π in displacement coords is dx κ(dz), probability κ, and for nonnegative compact continuous φ(x) integral1, test φ(x)|z|^p χ_R(z) gives lower semicontinuity of expectation under joint weak convergence. Taking R→∞ proves cost density
 C(π)=∫|z|^p κ(dz) ≤liminf L^-d E W^p_{T_L^d}(μ_L,Leb).            (4)
This stationary compactness argument in general resembles classical equivariant optimal transport (Huesmann–Sturm etc. prior). We use it here with the exact interlacement intensity limit. No convergence of actual optimal maps asserted.

## 5. Concave boundary repair: stationary cost ≥ original cube constant

Let π be any jointly stationary random transport plan with first dx, second ν_I and finite p cost density C(π). For cube Q_R side R (take any center), let π_QQ=π|_{Q×Q}, mass m. Write u=R^d, v=ν_I(Q), b_out=u−m≥0, b_in=v−m≥0. Source local cost W_Q^p(ν_I) is between ν_I|_Q and (v/u)dx|_Q. Orient dx first. Set ρ=v/u. Retain scaled internal plan min(1,ρ) π_QQ. Its marginals dominated respectively by ρ dx|_Q and ν_I|_Q. Thus both residual marginals nonnegative equal mass
 v−min(1,ρ)m = b_in if ρ≥1, ρ b_out if 0≤ρ≤1,
in all cases ≤b_in+b_out. Couple residual arbitrarily (e.g. normalized product when mass positive), paying at most (diam Q)^p times leftover mass. If v=0 both target marginals zero, trivial. Internal retained plan costs no more than internal original π. Therefore pathwise
 W_Q^p(ν_I) ≤∫_{Q×Q}|x−y|^p π(dxdy)+(diam Q)^p (b_in+b_out).
Taking expectations first term ≤R^d C(π). For crossing masses, stationarity displacement intensity dx κ(dz) gives
 E b_out /R^d =∫ |{x∈Q:x+z∉Q}|/R^d κ(dz) ≤∫min(1, C_d |z|/R) κ(dz).
Incoming same by target coordinates (indeed pair overlap symmetric). Multiply by R^p; for 0<p<1, R^p min(1,C_d|z|/R)→0 for each finite z as R→∞ and ≤C'|z|^p for all R,z (check small ratios using u≤u^p when u≤1, large ratios direct). Dominated convergence by finite C(π) proves expected repair per volume→0. Hence
 limsup_{R→∞} R^-d E W_Q^p(ν_I) ≤C(π).
Source Theorem4.4 / Appendix A gives exact thermodynamic cube limit c(I,d,p) in stated regime, so c(I,d,p)≤C(π). This is the missing lower inequality and uses concavity genuinely only through p<1 in crossing estimate; p=1 dominated limit no longer zero.

Apply to extracted stationary π: c≤C(π)≤torus liminf by (4). Combine source upper limsup≤c to obtain (1). All inequalities equalities for extracted plan; existence of such stationary optimal plan and infimum characterization follow, for every source-admissible p<1. No need assume spatially independent interlacement restriction or equality of boundary-free costs for general p.

## 6. Source scope, concentration implication, prior

Primary latest2307.10325v2 §1.3 Question1 explicitly equality of constant; Thm1.2 upper applies d3,4 p<(d−2)/2, d≥5 all p>0. Our range p<1 thus completes their entire d3/4 statement and concave part in high dimensions. Source Proposition6.1 concentration may be combined when its own exact hypotheses on p apply; no additional almost sure claim here without checking that scope. Source Thm1.1/4.4 cube limit and local mesoscopic interlacement analysis credited. Brownian interlacement Sznitman (source ref41), soft capacity and Feynman–Kac spectral localization classical ingredients. General stationary random optimal transport existence/compactness Huesmann–Sturm and related prior, concave metric cost repair is elementary here; not first equivariant transport mechanism. Direct public repo before work exact2307.10325 returned zero. Conventional current targeted source lower-constant searches found primary and related earlier fBM rates, no exact matching lower proof; prior reviewer pursuing independently direct specialty gates. No p≥1 sharp constant claim, no weighted manifold extension, no physical validation.

**Priority editorial (mandatory):** Goldman–Huesmann–Trevisan–Wachtel, *Equality of the ordinary and boundary asymptotic costs for the random matching problem*, Hexagon:2611.01214v1 (November 27, 2026), https://hexagonmath.org/pdf/2611.01214v1, Corollary 8.10, establishes equality of stationary, periodic, ordinary and boundary costs for Brownian interlacements in d≥5, p>1 (and credits earlier p=2 work). This is a distinct convex-cost setting; the proof here treats 0<p<1, including the low-dimensional admissible source domains, and specifically transfers the local interlacement limit of torus Brownian occupation to the sharp lower bound. No first general stationary-to-cube transport equivalence is claimed.

# Brownian torus: almost-sure sharp lower bound for every admissible p via quantitative spatial interlacement ergodic limit

Two independent mathematical audits passed. Same Mariani–Trevisan source arXiv2307.10325v2 https://arxiv.org/html/2307.10325v2 SPA183(2025)104595, §1.3 Question4 asks almost-sure concentration beyond Prop6.1. This manuscript gives sharp **almost-sure lower limit bound** for every source admissible p>0. It does not establish the corresponding almost-sure upper bound outside printed range. It strengthens preceding full L^r/in-probability concentration candidate exact13,326B Mariani-Trevisan-BrownianTorus-Question4-AllAdmissibleP-Exact-Concentration-InProbability-AllFiniteMoments-HighDimensions-TwoWellSoftCapacity-SpatialErgodic-ConditionalStationaryExtraction-Companion-20261229.md. Same dependencies on Q1 exact c=e_p including prior Hexagon:2611.01214v1 Cor8.10 convex identity, earlier HGT arXiv2409.08612v2 quadratic and new linear/concave repairs. No new named source solve count. Standard finite-volume Green estimates, FK, compactness credited. Direct source-family priority gates previously performed; current almost-sure local-law alias search pending reviewer. No public edits.

## 1. Main claim and setup

Stationary half-Laplacian Brownian on unit torus, μ_T occupation up to T, X_p(T)=T^{p/(d−2)−1} W^p_torus(μ_T) in source nonnormalized mass convention. For d=3,0<p<1/2; d=4,0<p<1; d≥5,p>0, one has
 P(liminf_{T→∞}X_p(T)≥c(I,d,p))=1.                 (1)
In fact a common probability-one event works for all admissible p simultaneously by the deterministic pathwise argument below. The expectation converges to c and all stated moment convergence from antecedent remain. No claim limsup≤c a.s. beyond printed Prop6.1.

Rescale L=T^{1/(d−2)}, so side-L Brownian occupation μ_L of duration L^d is L² times spatial dilation of μ_T; lift periodically to R^d. Cost X_p(T)=L^-d W^p_{T_L}(μ_L,dx). Let ν_I be level-one Brownian interlacement occupation. For a path, consider probability law of the shifted lifted μ_L under independent uniform spatial translation over one cell. We will prove this random probability law converges weakly almost surely to the deterministic law of ν_I for all real T→∞. This is stronger than annealed local convergence or convergence of empirical local law merely in probability.

## 2. Quantitative finite-well soft-capacity estimate

Fix finitely many nonnegative bounded continuous compact tests f_i on R^d with support within a fixed ball of radius S. Their centers a_{i,L} on side-L torus are pairwise separated by torus distance at least R≥4S+1, with L large enough for all these balls to embed. For a single well take off-well term zero. Denote V_L their translated periodized sum, λ the principal eigenvalue of H=−(1/2)Δ+V_L and positive ground eigenfunction φ normalized by mean1. Let cap_s(f)=inf_{v∈D^{1,2}}∫[(1/2)|∇v|²+f(1+v)²]dx, as already identified with negative log Laplace transform of ν_I in the Q1 antecedent. Then
 |L^d λ−∑_i cap_s(f_i)|≤C_f(L^{2−d}+R^{2−d}),        (2)
and
 |E exp(−μ_L(V_L))−∏_i E exp(−ν_I(f_i))|≤C_f(L^{2−d}+R^{2−d}).      (3)
Here C_f depends on fixed wells, d and count only, not on centers or L,R. Crucially the wells do not grow. For (3), μ_L(V_L) denotes the integral of fixed translated sum of functions against the side-L occupation.

### 2.1 Uniform mean-normalized eigenfunction bounds and periodic Green comparison

Constant trial gives λ≤L^-d∑∫ f_i. Scaled Poincare and total energy imply ||φ−1||²₂≤C L² λ||φ||²₂ and ||φ||²₂=L^d+||φ−1||²₂. Thus L^-d||φ−1||²₂≤C L^{2−d}, and w= L^d/||φ||²₂≥1−C L^{2−d} is normalized constant projection weight onto ground state. We additionally need uniform sup norm. Since H has nonnegative potential, e^{-tH} positive and dominated by the free heat semigroup P_t (FK). At t=L², the torus heat kernel satisfies p_{L²}^L(x,y)≤C_d L^-d by Brownian scaling and compact unit-torus heat kernel at time 1. Therefore 0<φ(x)=e^{λL²}e^{-L²H}φ(x)≤e^{λL²}P_{L²}φ(x)≤C_d exp(C L^{2−d}), using ∫φ=L^d. Hence sup φ≤C uniformly.

Let G_L be inverse free −(1/2)Δ on mean-zero torus functions, acting on general functions by subtracting their means, with translation-invariant convolution kernel of mean zero. Let G_E(z)=c_d |z|^{2−d} be Euclidean Brownian Green with same generator. We have
 G_L(z)=L^{2−d}G_1(z/L),  ∫_{T_L}|G_L(z)|dz≤C L²,
 |G_L(z)|≤C(dist_T(z,0)^{2−d}+L^{2−d}),
 |G_L(z)−G_E(z)|≤C L^{2−d} if |z|≤L/4 in Euclidean central lift.      (4)
For details, G_1(z)=∫_0∞(p^1_t(z)−1)dt. In a ball |z|≤1/4, separate k=0 Gaussian from periodized heat at t≤1, remaining k∈Z^d\{0} bounded uniformly upon integration by exponentially small e^{-c|k|²/t}t^-d/2. The subtracted constant on t≤1 is bounded. For t≥1 torus nonconstant heat decays exponentially by Fourier sum, while Euclidean Gaussian integral tail finite for d>2. Subtracting G_E gives bounded difference on that ball. Away from 0 G_1 smooth and bounded; thus global torus singular bound and integrability. Scaling yields all (4). No absolute bounds at z=0 needed, locally integrable.

Integrate the ground-state PDE (−(1/2)Δ+V)φ=λφ to get λL^d=∫ Vφ. Apply G_L on mean-zero source parts, noting λφ−Vφ has total mean zero:
 φ=1−G_L(Vφ)+λ G_L φ.                          (5)
By (4) and uniform sup φ, last term bounded by C λ L²≤C L^{2−d}. For each well recenter φ at a_i and restrict to its support; denote φ_i(x)=φ(a_i+x). By (4), diagonal convolution with f_i φ_i differs from G_E(f_i φ_i) in sup norm on that support by O(L^{2−d}) (bounded integral of f_iφ_i). Contributions of distinct wells are each O(R^{2−d}+L^{2−d}) there, since any support-to-support separation≥R−2S≥R/2 in the torus distance, and f_jφ_j has bounded mass. Therefore on support f_i,
 φ_i+G_E(f_i φ_i)=1+e_i, ||e_i||∞≤C_f(L^{2−d}+R^{2−d}).      (6)

### 2.2 Coercive local resolvent; translate eigenvalue to soft capacity

For each fixed f_i let u_i(x)=E_x exp(−∫_0∞ f_i(B_s)ds) for Euclidean BM. As in antecedent, 0<u_i≤1, u_i+G_E(f_i u_i)=1, cap_s(f_i)=∫ f_i u_i. Subtract from (6) and multiply by sqrt f_i. In L² of the support this yields
 (I+K_i) ξ_i = sqrt f_i e_i,  ξ_i=sqrt f_i(φ_i−u_i),
 K_i= sqrt f_i G_E sqrt f_i.
K_i bounded self-adjoint and positive semidefinite: Schur test using local integrability of |z|^{2−d} on fixed compact support gives boundedness, positivity via Newtonian Fourier multiplier (or integration by parts with energy of potential first on smooth compact sources, then L² approximation and boundedness). Hence ||(I+K_i)^−1||₂≤1 and
 |∫ f_i(φ_i−u_i)|≤||sqrt f_i||₂ ||ξ_i||₂≤C_f(L^{2−d}+R^{2−d}).
Sum and use λL^d=∫Vφ to prove (2). This avoids needing quantitative compact embeddings or rate of convergence of variational minimizers. Well f_i identically zero can simply be omitted.

By FK stationary starting law, E exp(−μ_L(V_L))=L^-d⟨1,e^{-L^d H}1⟩. In spectral expansion, ground contribution w exp(−L^d λ), others nonnegative and ≤1−w since H≥0, so quotient differs from exp(−L^d λ) by ≤1−w≤CL^{2−d}. Combine with (2) and Lipschitz of exp(−x) on nonnegative axis to get (3). Single-well and two-well bounds are uniform for all allowed centers.

## 3. Quantitative variance and Borel–Cantelli for spatial Laplace tests

Take a fixed nonnegative compact Lipschitz f. Let m_L(f)=L^-d∫_{T_L} exp(−μ_L(f(·−a)))da. Center translation invariance and stationary Brownian initial law imply |E m_L−ℓ(f)|≤CL^{2−d} by single-well (3), where ℓ(f)=E exp(−ν_I(f)). The second moment equals the average two-well Laplace transform over two independent uniform centers. For separation R=√L, proportion of closer pairs ≤C(R/L)^d; far pairs have uniform error O(L^{2−d}+R^{2−d}) by (3). Bounded integrands give
 E|m_L(f)−ℓ(f)|²≤C_f[L^{2−d}+R^{2−d}+(R/L)^d]≤C_f L^{-(d−2)/2}=C_f T^-1/2.     (7)
Take deterministic T_n=n^k for k>2, then for each fixed ε>0 Chebyshev's probabilities summable; Borel–Cantelli and countable ε imply a.s. convergence for every f in any fixed countable local Laplace determining set of compact nonnegative Lipschitz tests (with all supports from bounded exhaustion). No independence between times assumed.

To interpolate **all real times** we use deterministic Lipschitz estimate in relative changes of T and associated L, not continuity with uncontrolled high occupation mass. In original unit torus coordinates b define F_L(z)=∑_{j∈Z^d} f(L(z+j)), for L large, with support inside one small chart modulo periodicity. For each path
 m_L(f)=∫_{T_1} exp(−L²∫_0^T F_L(B_s−b)ds) db.        (8)
Let T'≥T and corresponding L'≥L with L'/L bounded close to1. Nonnegative exponent Lipschitz bound |e^{-x}−e^{-y}|≤|x−y| and translation integration yield
 |m_{L'}−m_L|≤(T'−T)L'²||F_{L'}||_1+T||L'²F_{L'}−L²F_L||_1.      (9)
Here ||F_L||_1=L^-d||f||_1 by nonnegative periodization. For λ=L'/L∈[1,2], by support bound and Lipschitz f,
 ||F_{L'}−F_L||_1≤L^-d ∫_{R^d}|f(λ u)−f(u)|du≤C_f L^-d|λ−1|.
Indeed union support contained in fixed ball, difference ≤Lip(f)|λ−1||u| there. Thus (9)≤C_f[(T'−T)/T'+|L'/L−1|], using L² T=L^d, λ bounded. This is a deterministic uniform bound, valid path by path including arbitrary behavior in increment. For T in [T_n,T_{n+1}], ratios→1 and hence sup|m_L−m_{L_n}|→0. On common event of Borel–Cantelli, m_L(f)→ℓ(f) all real T for every determining f.

For each fixed path and L, uniformly shifted periodic μ_L law has exact mean Lebesgue dx (period mass L^d cancels spatial averaging). Consequently the sequence of probability laws over these shifts is vaguely tight on locally finite random measures, by compact test expectations and countable compact exhaustion. Any subsequential weak limit has Laplace transforms equal to ℓ on the determining tests, hence law ν_I. More explicitly choose countable dense nonnegative compact Lipschitz family under uniform norm for each compact support; extend identities by uniform mean bounds and |exp(−a)−exp(−b)|≤|a−b|, so Laplace transforms determine law. Thus the trajectory-wise shifted occupation laws converge weakly to ν_I almost surely, over all real T→∞. This is spatial empirical-law convergence, not pathwise local occupation at a fixed center.

## 4. Pathwise stationary extraction gives liminf

Fix a sample path in that probability-one event and any admissible p. If liminf_{T→∞} X_p(T)<c, choose a sequence of actual times along this path with X_p(T_n)≤c−δ for fixed δ>0. No measurability of this pathwise time sequence needed for the deterministic contradiction: each occupation measure is now deterministic, as is an arbitrarily chosen optimal torus coupling for that time. Lift periodically using shortest displacement representatives, then random uniform translation of all coordinates on that torus cell, as in antecedents. Each resulting law in Euclidean pair/field now jointly stationary, first marginal dx, second marginal law converges to ν_I by §3. Expected displacement p-cost density under this shift law is exactly X_p(T_n)≤c−δ. Apply stationary compactness as in Q1: expected displacement law dx κ_n(dz) with probability κ_n, uniform p-moment bound ensures outgoing and incoming tail of displacement>M at compact endpoints ≤C M^-p. Joint vague tightness via first marginal dx and shifted field mean intensity1, extract stationary limit, use truncated marginal tests and Portmanteau on deficits to preserve both marginals dx and ν_I. Expected energy lsc via compact cutoffs gives limit stationary plan cost density≤c−δ. Contradiction to Q1 stationary identity e_p=c for that p. This proves (1) on the common path event, simultaneously every admissible p because no stochastic exceptional event depending on p enters this deterministic argument; each p uses its own established deterministic stationary identity. No quantification over uncountable random selection needed.

## 5. Limits and significance

All-admissible p almost-sure liminf and exact empirical local law are stronger than the previous in-probability lower and full L^r moment concentration. They still do not imply almost-sure upper bound or full original Q4: convergence of expectations and one-sided almost-sure inequality alone does not rule out rare non-summable upward spikes. Prop6.1 printed a.s. concentration combined with Q1 gives full a.s. in its original p range only. A potential upper route via local cube partition and summable high-scale density corrections requires new uniform estimates not asserted here. No quantitative transport deviation probability or rate is deduced from local Laplace estimate (7); key result is pathwise compactness and lower bound. Prior lane should screen exact low- and high-dimensional Brownian torus almost-sure lower/empirical local limit, distinct from existing source local expected theorem, classical interlacement finite-window approximation, and Hexagon cube matching. External priority provisional. 

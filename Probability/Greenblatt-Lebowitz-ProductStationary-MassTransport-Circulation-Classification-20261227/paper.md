# Product measures for bidirectional zero-range mass transport: exact circulation classification, continuous conjecture and discrete theorem counterexamples

27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. No accepted erratum or first-priority claim.

Primary source R. L. Greenblatt and J. L. Lebowitz, *Product measure steady states of generalized zero range processes*, J. Phys. A 39 (2006), 1565–1573, DOI 10.1088/0305-4470/39/7/003, arXiv:cond-mat/0506776v3. Direct published author-site PDF https://cmsr.rutgers.edu/images/people/lebowitz_joel/publications-archived/greenblatt_509.pdf and preprint https://arxiv.org/pdf/cond-mat/0506776v3. Published §2 Eq21 is a sufficient condition for continuous-mass product stationarity, explicitly conjectured necessary in p1569 and Conclusion p1572. Published §4 Eq36 (also Eq9, and preprint Eq34) is claimed necessary for bounded multiple-particle transfers in the discrete model. We give strict positive rate counterexamples to both, even in symmetric nearest-neighbor systems on every standard torus. More substantially, we give the exact missing stationary-rate parametrization for the full bounded-jump discrete model and the continuous model with a positive C1 product density and continuous rates. The only missing freedom is a two-variable circulation for each pair of opposite directions.

Important prior: Fajfrová–Gobron–Saada, *Invariant measures of mass migration processes*, arXiv:1507.00778, Proposition3.10 and Eq61 p11, already prove a necessary and sufficient implicit stationarity condition for symmetric mass migration zero-range processes, explicitly state that the conventional product-rate factorization is only sufficient for symmetric jumps, and indicate possible additional solutions. Their result for asymmetric spatial kernel times a common jump-shape function remains valid and is recovered below. They do not give the finite circulation-matrix parametrization or the explicit symmetric bounded-multiple-jump example in the inspected section. Chatterjee–Mohanty arXiv:1704.05386, J. Stat. Mech. 2017 093201, Eq10, already give non-proportional asymmetric one-particle rates with product stationarity (the K=1 asymmetric subcase below). We claim no discovery of that subcase or the general stationarity master equation. Evans–Majumdar–Zia arXiv:cond-mat/0602564 derive sufficient product rates on arbitrary graphs, distinct. Primary exact forms checked directly; no priority certainty.

## 1. Model and exact discrete classification

On a finite torus of side lengths sufficiently large that all chosen displacements are distinct modulo the torus and nonzero, use a finite symmetric set E of nonzero lattice displacements, writing E as a union of pairs {q,−q}. A missing direction has zero rates. A transition from i to i+q moves u∈{1,...,K} particles when current source occupation m≥u at rate α_q(u,m)≥0 depending only on source mass, not destination. Rates zero for infeasible moves. Assume rates uniformly bounded in m (fixed K and E); this includes the counterexample and permits both finite and infinite graphical processes. Let p_m>0 for all m≥0 be a prescribed probability distribution; put p_n=0 for n<0. On a finite torus product p^⊗Λ is stationary if and only if for each opposite direction pair, there exist g_q(u),g_{−q}(u)≥0 and a real K×K matrix Ψ^q=(ψ_{j,u}) such that
\[
\begin{aligned}
\alpha_q(u,m)p_m
 &=g_q(u)p_{m-u}+\sum_{j=1}^K\psi_{j,u}\,p_{m-u-j},\\
\alpha_{-q}(u,m)p_m
 &=g_{-q}(u)p_{m-u}-\sum_{j=1}^K\psi_{u,j}\,p_{m-u-j}.
\end{aligned}\tag{1}
\]
All rates given by these formulas must be nonnegative and satisfy the stated boundedness assumption; that is the only remaining admissibility restriction. This is a complete classification for a specified full-support marginal. If one wishes to classify rates admitting some such marginal, take the union over full-support probability p. The parameters are unique for fixed p and a fixed orientation of each direction pair: g_q(u)=α_q(u,u)p_u/p_0, and the matrix determined by formal division below. A zero direction forces Ψ=0. Equal rates in opposite directions are equivalent to g_q=g_{−q}, Ψ skew-symmetric. In particular K=1 symmetric dynamics satisfy the usual product-rate form, but for K≥2 symmetry permits K(K−1)/2 real circulation parameters, subject to positivity. If the two directions have different positive constant spatial factors multiplying an identical mass-jump shape, then Ψ=0; this includes the asymmetric common-shape MM-ZRP case of Fajfrová–Gobron–Saada. For geometric p any sufficiently small matrix preserves strict positivity when starting from positive baseline g_q and g_{−q}; thus the nonzero dimension corresponds to genuine open parameter families.

The theorem also holds for the infinite translation-invariant process on Z^d with bounded rates, and product p of finite first moment (indeed local bounded-rate construction does not require the moment), with same necessary and sufficient formulas. For a fixed torus direction pairs must have no aliases, as explicitly imposed; no claim for collapsed edge directions on very small tori.

### Proof

Write P(z)=Σ_{n≥0}p_n z^n as a formal series, invertible since p0>0. For u∈{1,...,K}, v≥0 define
\[
g_q(u)=\alpha_q(u,u)p_u/p_0,\qquad
C_q(u,v)=\alpha_q(u,u+v)p_{u+v}-g_q(u)p_v.
\]
Thus C_q(u,0)=0. This subtracts exactly the conventional product-rate baseline, which is stationary by direct inflow-outflow balance after summing over torus sites. For clarity, a directed edge from i with mass x to j with mass y has weighted relative inflow, for the perturbation, equal to
\[
\frac{H_q(x,y)}{p_xp_y},\quad
H_q(x,y)=\sum_{u=1}^{\min(K,y)} C_q(u,x)p_{y-u},
\]
and loss at its source x equal to
\[
\ell_q(x)=\frac1{p_x}\sum_{u=1}^{\min(K,x)}C_q(u,x-u).
\]
The relative inflow formula follows by reversing a proposed u transfer: initial masses x+u,y−u have product weight p_{x+u}p_{y-u}, then subtract baseline. These H vanish whenever x=0 or y=0. The stationary master equation divided by product mass is thus
\[
\sum_{i,q}\left[H_q(m_i,m_{i+q})/(p_{m_i}p_{m_{i+q}})-\ell_q(m_i)\right]=0.\tag{2}
\]
Fix adjacent distinct i,j=i+q. Apply a mixed rectangle difference varying only m_i and m_j from 0 to x,y, respectively. All terms depending on at most one of them vanish; because no displacement aliases, the only joint terms are the two directed edges. Their axes vanish, so
\[
H_q(x,y)+H_{-q}(y,x)=0\quad(x,y\ge0).\tag{3}
\]
This is necessary, independently of all other sites. Sufficiency for the gain terms alone is apparent; the loss terms will vanish for the same parameters.

Define formal bivariate series A_q(s,t)=Σ_{u=1}^K Σ_{v≥0} C_q(u,v)s^v t^u. The generating function of H_q is P(t)A_q(s,t). Equation (3) therefore is P(t)A_q(s,t)+P(s)A_{−q}(t,s)=0. Divide by the invertible P(s)P(t):
\[
A_q(s,t)/P(s)=-A_{-q}(t,s)/P(t).\tag{4}
\]
The left side is polynomial of degree ≤K in t and a power series in s; the right side degree ≤K in s and a power series in t. Equality of formal coefficients forces both to be bivariate polynomial, degree at most K in each variable. Their constant terms in both variables vanish (u≥1, C_q(u,0)=0). Thus A_q/P(s)=Σ_{j,u=1}^K ψ_{j,u}s^j t^u, A_{−q}/P(s)=−Σ_{j,u}ψ_{u,j}s^j t^u. Coefficient extraction gives (1) exactly. This uses formal division, not the positivity of polynomial continuation beyond a convergence interval. Conversely (1) implies (4), hence (3); and
\[
p_x(\ell_q(x)+\ell_{-q}(x))
 =\sum_{j,u=1}^K(\psi_{j,u}-\psi_{u,j})p_{x-u-j}=0.
\]
So summing all paired directions and sites gives (2), establishing sufficiency. Factorized baseline separately stationary since for each q the relative inflow is Σ_{u≤y}g_q(u)p_{y-u}/p_y, which is the same loss function shifted by q, telescoping around torus. No infinite series convergence needed in formal derivation. On finite torus the generator is bounded and stationarity equation is equivalent to invariance (or restrict to each finite total-particle sector).

For equal opposite rates, A_q=A_{−q}, hence the polynomial is skew under transpose; conversely. For α_- =c α_+ with c>0, (4) implies Ψ(s,t)=−c Ψ(t,s); applying swap twice gives Ψ=c² Ψ, so c≠1 forces Ψ=0. If one direction absent its A vanishes. For geometric p_m=(1-r)r^m, 0<r<1, p_{m-u-j}/p_{m-u}≤r^{-j}, so small matrices relative to positive g keep rates uniformly positive whenever feasible and bounded. In this case the K² unrestricted direction-pair and skew symmetric dimensions are actual finite-dimensional families.

## 2. Symmetric two-particle witness and exact failure of published proof

On every simple undirected graph (with rates independently assigned identically on each edge in both directions) allow jumps of 1 or 2 particles when feasible, with symmetric rates
\[
a_1(m)=\begin{cases}1&m=1,2,\\1-\eta&m\ge3,\end{cases}
\qquad
a_2(m)=\begin{cases}1&m=2,\\1+\eta&m\ge3,\end{cases}\tag{5}
\]
and infeasible rates zero, for fixed 0<η<1. Each rate positive and bounded. Total rate out along one edge is unchanged from baseline a_1=a_2=1 when feasible. For any geometric p, pair product stationary; indeed relative inflow difference from oriented x→y is
\[
h(x,y)=-\eta\,1_{\{x\ge2,y\ge1\}}+\eta\,1_{\{x\ge1,y\ge2\}},
\]
so h(x,y)+h(y,x)=0 identically and losses unchanged. Every pair generator separately preserves p⊗p; hence their sum on arbitrary finite undirected graph does too. On each fixed-total sector the distribution is uniform over all weak compositions; on connected graph the positive unit transfers make that finite sector irreducible. Infinite bounded-degree graph statement follows by local graphical approximation with independent product initial law, or finite induced subgraphs (see §4). An explicit rational example uses η=1/2.

These rates cannot have the conventional form a_u(m)=g(u)f(m-u)/f(m) for any full-support f whatsoever. It would imply a_2(m)/(a_1(m)a_1(m−1)) is independent of m≥2, whereas at m=2 it equals 1 and at m=3 it equals (1+η)/(1−η)>1. Thus the witness refutes the published universal necessity assertion Eq36 and Eq9, not merely the representation relative to one selected marginal. It directly realizes the possible extra symmetric solutions of Fajfrová–Gobron–Saada Eq61, satisfying even bounded transferred particle number K=2. The symmetric K=1 case has no such freedom by (1); hence two is minimal in this sense. Asymmetric K=1 counterexamples are already prior Chatterjee–Mohanty.

The primary published proof pp1571 Eq31 says the generating ratio φ_q(u,z) is nonnegative for every z≥0; the defining numerator and denominator need not converge over that whole half-line. For (5), p_m=(1-r)r^m and direct sums give, for 0≤z<1/r,
\[
\phi(1,z)=r[1-\eta(rz)^2],\qquad
\phi(2,z)=r^2[1+\eta rz].
\]
They are nonnegative precisely as required on their valid positive-domain interval, but the first polynomial has negative leading coefficient and becomes negative at sufficiently large z outside that interval. The source uses global leading-coefficient positivity in Eq34 and downward polynomial-degree induction to infer constancy. These two explicit generating polynomials satisfy the actual mixed equations (published Eq33): at k=2 both second derivatives of φ(2,z) vanish; at k=1 the φ(1) linear-derivative contributions and 2z φ(2)' cancel. The induction conclusion is therefore false, not an issue with finite-dimensional numerical testing. The published Eq36 result survives with extra common-shape asymmetric assumption, or with Ψ=0 as explicitly required, and the paper's sufficient direction and time-reversal statement are unaffected.

## 3. Continuous masses: full stream classification and smooth symmetric counterexample

Use same torus and E, now source mass m∈[0,∞), continuous transfer u∈(0,m) at nonnegative rate density α_q(u,m)du. Assume α_q continuous up to boundaries of feasible wedge, locally bounded (in particular at u=0), and sup_m ∫_0^m α_q(u,m)du<∞ per direction. The product marginal is a specified strictly positive C1 probability density p on [0,∞) with p(0)>0. The positive smooth example below is within the source, even if its general formulation permits other p.

Put
\[
g_q(u)=\alpha_q(u,u)p(u)/p(0),\quad
C_q(u,v)=\alpha_q(u,u+v)p(u+v)-g_q(u)p(v).
\]
The exact characterization is that the weighted defect inflow
\[
H_q(x,y)=\int_0^y C_q(u,x)p(y-u)du
\]
and H_{−q} satisfy
\[
H_q(x,y)=\Psi_q(x,y),\qquad
H_{-q}(x,y)=-\Psi_q(y,x),\tag{6}
\]
for a continuously differentiable stream function Ψ_q on the closed positive quadrant, vanishing on both axes. Here is an explicit parametrization, not merely a stationarity equation: choose nonnegative continuous g_± and such a Ψ_q. For each x, recover C_q(·,x) as the unique continuous solution of the Volterra equation
\[
p(0)C_q(y,x)+\int_0^y p'(y-u)C_q(u,x)du
 =\partial_y\Psi_q(x,y),\tag{7}
\]
and C_{−q} with right hand side −∂_y Ψ_q(y,x) (derivative in y of the transposed function). Set
\[
\alpha_{\pm q}(u,u+v)=[g_{\pm q}(u)p(v)+C_{\pm q}(u,v)]/p(u+v).\tag{8}
\]
The only remaining restrictions are exactly nonnegativity, continuity and bounded total rates of the resulting α (individual baseline and perturbation need not be uniformly bounded separately; for the example they are). These formulas give all stationary continuous-mass rates in the stated class. Symmetric opposite rates iff baselines equal and Ψ skew under transpose; missing direction or proportional opposite rates with unequal positive constants force Ψ=0. Hence the Greenblatt–Lebowitz form is recovered exactly at zero circulation.

Proof: same pairwise gain and loss calculation as §1 with integrals. All local functions continuous and H vanishes on axes. Finite-torus stationarity a.e. implies pointwise master balance by continuity; bounded generator and finite product guarantee integrability of actual gains and losses. Mixed rectangle differences again yield H_q(x,y)+H_{−q}(y,x)=0. Conversely paired gains cancel if (6). For loss cancellation set L_q(t)=∫_0^t C_q(u,t-u)du. This is the weighted relative defect loss p(t)ℓ_q(t). Integrating the paired gain relation along x+y=m gives, by Fubini on compact integration domains,
\[
0=\int_0^m [H_q(x,m-x)+H_{-q}(x,m-x)]dx
 =\int_0^m p(m-t)[L_q(t)+L_{-q}(t)]dt.
\]
If a continuous L has p*L=0 on the positive half-line, differentiation gives p(0)L(m)+∫_0^m p'(m-t)L(t)dt=0. On each compact interval p' bounded, so |L(m)|≤C∫_0^m|L(t)|dt implies L=0 by Gronwall. Thus L_q+L_{−q}=0, exactly the loss cancellation needed after summing over sites. Baseline product rates separately telescope pointwise as in §1; this algebra is valid even if baseline rate integral not uniformly bounded in m (only the original process needs bounded total rates). This proves stationarity equivalence. Since H for continuous C and C1 p is C1 in y, and its transpose equal to −H_{−q}, it is also C1 in x with continuous partials. Thus actual rates yield admissible Ψ. Conversely (7) is well posed on every compact [0,R]×[0,R], its usual Picard/Neumann series converges uniformly because convolution iterations bounded by constants^n R^n/n!, and solution unique by Gronwall. Joint continuity follows uniformly on compacts. At x=0, Ψ(0,y)=0 implies C_q(y,0)=0. Integrating (7) from 0 to y and using Ψ(x,0)=0 yields (6); analogous for −q. This establishes full parametrization.

For a completely explicit, real-analytic strictly positive witness, take p(m)=e^{-m}. Define
\[
\Theta(x,y)=xy(x-y)e^{-(x+y)},\qquad
a(u,m)= e^{-u/2}+\frac1{36}\partial_2\Theta(m-u,u),\quad 0<u\le m.\tag{9}
\]
Use same a in both directions. The derivative ∂₂Θ(x,y)=x[(x−2y)−y(x−y)]exp(−x−y), bounded in absolute value by 18 e^{-y/2} for x,y≥0 (apply x^k e^{-x}≤k!, y^k e^{-y/2}≤2^k k! and triangle to the four terms). Thus 0.5e^{-u/2}≤a(u,m)≤1.5e^{-u/2}; rates are strictly positive on feasible transfers and total per directed edge ≤3. The relative perturbation gains for edge x→y are Θ(x,y)/36 by direct integration of derivative, and opposite gains cancel by antisymmetry. Relative loss per site is ∫_0^m ∂₂Θ(m-u,u)du/36=0: by antisymmetry, integral of ∂₁Θ(m-u,u) equals negative integral of ∂₂Θ under swap u↔m-u, while difference ∂₂−∂₁ integrates to Θ(0,m)−Θ(m,0)=0. So each undirected edge separately preserves the exponential product of its two endpoints, and every finite graph with these symmetric rates has its exponential product invariant. On every fixed-total sector this conditional measure is uniform Lebesgue on the simplex, also follows directly from pairwise mass-preserving uniform sector balance. No claim of uniqueness for uncountable sectors needed.

The source Eq21 would make a independent of m for fixed u under exponential p. But at u=1, derivative term is −(m−1)e^{-m}, nonzero and varying for m>1. In fact no separable rate representation with any other positive f can work: such representation imposes
a(1,m)a(1,m−1)/a(2,m)=g(1)^2/g(2), constant for m>2 (if a.e. representation, use the cocycle for almost every u,v and continuity to extend to u=v=1). As m→∞ the perturbations vanish and ratio→1, since e^{-1/2} squared divided by e^{-1}=1. As m↓2, a(1,2)=e^{-1/2}−e^{-2}/36, a(1,1)=e^{-1/2}, a(2,2)=e^{-1}; ratio is 1−e^{-3/2}/36<1. Contradiction. This is not an inadmissible signed-rate example, not spatial heterogeneity, and not a singular density. It directly refutes the conjectured necessity in published Eq21, already with symmetric directions, and does not conflict with the sufficient direction or their Section3 result requiring time reversal to remain a zero-range MTP. Here time reversal depends on destination mass by their Eq25 (or direct exponential-ratio substitution).

## 4. Infinite lattice, and why the conclusions are genuinely local

Uniform per-directed-edge total rates permit the actual graphical process on every bounded-degree locally finite graph: independent Poisson clocks at upper-bound rate with independent uniform random numbers, accept a jump according to the normalized total rate and choose its transfer using the source-dependent CDF. These update only the two endpoints. For finite set of observation sites and fixed time t, backward dependence along a chronological path of k adjacent edges is bounded by C^k t^k/k!, where C depends only on degree and rate bound (sum edge choices and integrate ordered k clock times). Hence almost surely no arbitrarily long dependency path, and finite-volume process agrees with infinite one in each fixed observation cylinder with probability→1. This proves existence and consistency without assuming bounded mass or, for construction, finite mean. On growing periodic boxes with local law coupled from same iid product, exact finite-volume invariance passes to the infinite process at each fixed time by this localization. The same approximation using finite induced subgraphs for the two explicit symmetric pairwise-invariant examples yields product invariance on every bounded-degree graph, not only translation-invariant graphs. This is sufficiency.

For necessity of the classification on Z^d, test the stationary generator against F(m_i)G(m_j) for a neighbor pair i,j, where bounded F,G are centered under p. Every edge except the pair itself either leaves the product untouched or involves only one of i,j, and its expectation is zero by independence of the untouched centered factor (zero-range source-only applies even if the other edge involves a third site). Thus just the two pair directions remain. Their relative gain-minus-loss function is integrable against p⊗p by bounded total rate and normalization. Loss relative terms are separate one-site functions. The baseline gains are likewise separate one-site functions. For the actual relative pair gain W, vanishing against all products F(x)G(y) of centered bounded functions implies W(x,y) is a.e. equal to a function of x plus a function of y: subtract its two conditional expectations and add total expectation; the remaining integrable function has zero integral on every rectangle, hence vanishes a.e. (use indicators minus means). On discrete space p has full support, and for continuous space W is continuous on feasible quadrant with p positive, so its mixed rectangle difference vanishes everywhere, extending from almost-everywhere via continuity. This remains true after subtracting the continuous baseline separate functions whether or not the baseline alone is globally integrable. The resulting H_q,H_- defects vanish on axes; taking reference values 0 in the rectangle identity yields exactly (3) or (6). Thus necessity follows without unproved infinite-volume boundary flux assumptions.

The examples are pairwise stationary but generally not reversible. Product invariance is a cancellation of signed probability flows across transfer sizes, not a pointwise detailed balance identity. The source reverse MTP criterion is correct and isolates the zero-circulation subclass; it cannot be used to infer necessity of factorization from product stationarity alone.

## 5. Priority and boundaries

Direct published GL Eq21 conjecture and Eq36 bounded-discrete assertion, proof Eq31–35 and reverse Eq25–27, verified at author-hosted primary PDF, pp1569–1572. Direct Fajfrová–Gobron–Saada 1507.00778 p10–11 Proposition3.10, Eq61, exact comment that other symmetric solutions may exist: their implicit criterion is prior, and their asymmetric common-shape case is the zero-circulation specialization of (1). Direct Chatterjee–Mohanty 1704.05386 Eq10 already gives all-compatible asymmetric one-jump examples; no novelty for those. Current conventional search exact source/author, bidirectional continuous mass/factorized necessity, and symmetric bounded multiple-jump product rates retrieved these works and Evans–Majumdar–Zia arbitrary graph sufficiency; no exact stream parametrization or symmetric explicit pairwise max2 counterexample retrieved. Live repo exact source 0506776 and broad Greenblatt Lebowitz zero range searches at indexed main f8f68b4ff6b01e9ea9ed7fe6969edb00edf1e7ba returned zero. Indexed WRS/Hexagon/aiXiv source phrase search no exact solution returned, direct archive completeness not established. Priority provisional; no accepted erratum, no external submission.

The corrected discrete classification assumes prescribed positive marginal on all nonnegative integers and bounded jump size, bounded total rates for infinite graphical scope. Continuous classification assumes positive C1 density at 0 and continuous locally bounded rate densities, bounded total jump rates for process scope. No claim for singular marginal, atoms mixed with density, unbounded rate process existence, or collapsed displacement aliases. The conjecture and claimed theorem are false even within all these strong regularity restrictions. Finite sector uniform invariant law in the counterexamples, general exact circulation matrix and Volterra construction, and one-way/asymmetric special-case reduction are mathematically distinct from prior implicit stationarity condition. Treat together as one source program, with no novelty assertion on standard single-jump asymmetric formula or prior implicit criterion.

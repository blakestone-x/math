# Plyukhin–Plyukhin correlated traps: exact coordinate-block survival classification, mixed power/logarithmic laws and weak-killing transitions

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [formal-audit.md](formal-audit.md), [probability-audit.md](probability-audit.md), [energy-audit.md](energy-audit.md). Frozen pre-status SHA-256 1e4d18aa6987f2456fccb7eff9046c7006ea61571cee96fb1f9df33e8dad2c57. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Dimension two description corrected; source examples not claimed refuted.

Candidate, 26 December 2026. No accepted erratum, no external validation, no claim of first discovery of the classical single-trap laws.

## 1. Source, significance and scope

D. Plyukhin and A. V. Plyukhin, *Random walks with fractally correlated traps: Stretched exponential and power law survival kinetics*, Physical Review E 94 (2016) 042132, DOI 10.1103/PhysRevE.94.042132, arXiv:1610.04801, https://arxiv.org/pdf/1610.04801. Source Eq(3) is a continuous-time nearest-neighbor walk with rate w along each edge, killed at rate w_a on a prescribed trap subset. Their Eq(19) heuristic exponent alpha=1−(d−d_a)/d_w is applied to initial stretched-exponential approximation, and Section7 Eq(47) reports matching power tail for the **examples simulated**, with prefactor proportional to inverse absorption probability. The paper's §2 explicitly leaves noncompact exploration (spectral dimension d_s>2) open, and p4 specifies starting on or within fixed distance of a trap. Their Appendix A gives the single-site one-dimensional resolvent and weak/late asymptotics. We credit those and standard single-site resolvent, local-time, heat-kernel and Tauberian theory.

We solve the full explicit family of static traps that are unions of coordinate-block sublattices in Z^d, including intersections at which the absorption rate remains the single source rate, not a sum of rates. The result gives complete asymptotic classification and constants at every positive absorption rate and full weak-killing crossover. It shows that dimensions alone cannot determine the decay exponent in an unrestricted extrapolation of the source heuristic, including marginally recurrent dimension two and noncompact d>=3. It does NOT refute their individual reported simulation examples, assert their Eq47 as a rigorous universal conjecture, or address any order of limits involving uniform initial sites over a growing finite trap system. The fixed-start assertions also apply to any bounded-support distribution of initial positions (e.g. a random initial point on or within distance one of the trap). No conjecture about general fractal lattices claimed.

Priority: live repo exact source ID 1610.04801 returned zero immediately before freeze. Conventional author/title/source and intersecting coordinate-hyperplane soft trapping searches found source (2016), its conference abstracts, and related classical random-walk trap/heat-kernel literature, no exact uniform-rate union-of-blocks prefactor/classification. The rank-one single-site laws are classical, and the source Appendix verifies q=1. The explicit union Duhamel comparison is the distinct candidate. Specialty aiXiv direct access earlier 403; no bypass. No first-priority claim.

## 2. Definitions and result

Let the walk on Z^d have generator w sum_i [f(x+e_i)+f(x−e_i)−2f(x)], w>0. Coordinates evolve independently as continuous-time one-dimensional walks; split some coordinates into m>=1 nonempty disjoint blocks of sizes q_j>=1, sum q_j<=d. Unused coordinates play no role. Write X^j for the block projection on Z^{q_j}. Let A_j={x:x^j=0}, A=union A_j. Actual source-style killing rate is W(x)=λ 1_A(x), λ=w_a>0, with a single rate even at intersections. Survival
f_W(t,x)=E_x exp(−∫_0^t W(X_s)ds).
Define separable comparison V(x)=λ sum_j 1_{A_j}(x), U=V−W>=0; let P_t^W,P_t^V denote killed semigroups.

For dimension q, rate λ and fixed block position y, define a_q(t) for t>=2 as t^{-1/2} if q=1, 1/log t if q=2, and 1 if q>=3. Extend for smaller t with any positive bounded version, using e.g. (1+t)^{-1/2} and 1/log(e+t) globally without changing asymptotics. Let p_t^{(q)}(y,z) be the free heat kernel and
G_s^{(q)}(y)=∫_0∞ e^{-st} p_t^{(q)}(y,0)dt.
For q=2 define the finite potential-kernel difference a(y)=∫_0∞ [p_t^{(2)}(0,0)−p_t^{(2)}(y,0)]dt.
For q>=3 let G(y)=G_0^{(q)}(y).
Define positive functions
h_{1,λ}(y)=(|y|+2w/λ)/sqrt(pi w);
h_{2,λ}(y)=4pi w (1/λ+a(y));
h_{q,λ}(y)=1−λ G(y)/(1+λ G(0)), q>=3.
Set H_λ(x)=product_j h_{q_j,λ}(x^j) and b(t)=product_j a_{q_j}(t).

**Theorem A (exact all fixed λ union classification).** For all fixed x,
f_W(t,x) ~ b(t) C_λ(x), 
where
C_λ(x)= H_λ(x)+∫_0∞ [P_s^W(U H_λ)](x) ds ∈ (0,∞).
In particular, if m_1 counts blocks of size1 and m_2 counts blocks of size2,
f_W(t,x) ~ C_λ(x)t^{-m_1/2}(log t)^{-m_2}.
When m_1=m_2=0 survival tends to the strictly positive C_λ(x), rather than vanishing. If m=1 then U=0 so the constants are explicit classical rank-one quantities above. For a union of m coordinate hyperplanes (all q_j=1), the exponent is m/2 for every λ, while trap dimension is always d−1 independent of m. All constants are genuine exact integral formulas; the integral is over a specified bounded-rate killed Markov semigroup, not an optimizer or an unspecified asymptotic constant.

**Theorem B (single codimension q transient survival deficit).** When m=1,q>=3 and x^1=y, 
f_W(t,x)−h_{q,λ}(y) ~ λ h_{q,λ}(y) h_{q,λ}(0)(4pi w)^{-q/2} t^{1−q/2}/(q/2−1).

**Theorem C (weak killing).** Let λ=λ(t)>0 tend to zero, with x fixed.
- If m_1>0 and λ√t→ell∈[0,∞), survival tends to [exp(ell²/(4w)) erfc(ell/(2√w))]^{m_1}. If λ√t→∞, survival tends to zero.
- If m_1=0,m_2>0 and λ log t→ell∈[0,∞), survival tends to (1+ell/(4pi w))^{-m_2}. If λ log t→∞ survival tends to zero.
- If m_1=m_2=0, survival tends to one as λ→0.

This is a precise crossover at t~λ^{-2} or log t~λ^{-1}, not a stretched exponential over the entire crossover. As ell→0, the first formula has 1−m_1 ell/√(pi w)+O(ell²), agreeing with the small-absorption first-order stretched-exponential heuristic. The source Eq47 prefactor inverse λ for its q1 example is credited. We do not interchange t→∞ at fixed λ with λ↓0; theorem A constants need not be inferred merely by extrapolating C.

## 3. Single-site ingredients, exact constants and uniform estimates

For the q-dimensional projection with killing λ δ_0, write f_{q,λ}(t,y)=E_y exp(−λ L_t), L_t=∫_0^t 1_{X_s=0}ds. The resolvent identity for rank-one killing gives
∫_0∞ e^{-st} f(t,y)dt = (1/s)[1−λG_s(y)/(1+λG_s(0))]
 = (1/s)[1+λ(G_s(0)−G_s(y))]/[1+λG_s(0)].
It follows directly by solving Duhamel's scalar Volterra equation for f(t,0) and then f(t,y), using bounded potentials and nonnegative integrands. Also killed kernel at origin has Laplace transform G_s(y)/(1+λG_s(0)). All kernels here are continuous-time, no parity issue.

Free heat kernels have Fourier formula
p_t^{(q)}(y,0)=(2pi)^{-q} ∫_{[-pi,pi]^q} exp(−2wt sum_i(1−cos θ_i)) cos(y·θ)dθ.
Thus sup_{y,z} p_t(y,z)≤C(1+t)^{-q/2}, p_t(0,0)≥p_t(y,0) by integrand inequality, and for fixed y, p_t(y,0)~(4pi w t)^{-q/2} by θ→θ/√t, quadratic cosine limit and dominated Gaussian bound. The difference p_t(0,0)−p_t(y,0) is nonnegative and O_y((1+t)^{-q/2-1}) by 1−cos(y·θ)≤|y|²|θ|²/2. In particular the q=2 potential kernel a(y) exists, a>=0. Also G_s(0)−G_s(y)≤a(y) for q=2, by e^{-st}≤1.

For q=1 explicit solution of the difference resolvent gives G_s(0)=1/√(s(s+4w)), G_s(y)=G_s(0) r_s^{|y|} where r_s=(s+2w−√(s(s+4w)))/(2w)∈(0,1). Indeed this solves the recurrence (s+2w)G_s(y)−wG_s(y+1)−wG_s(y−1)=1_{y=0}, decaying at infinity. As s↓0, 1−r_s~√(s/w); plugging yields transform ~ [|y|/√w+2√w/λ]s^{-1/2}. Since f(t,y) nonincreasing, Karamata Tauberian theorem with monotone density gives f(t,y)~h_{1,λ}(y)t^{-1/2}. This matches source Appendix A17–18 at y=0. For q=2, G_s(0)~(4pi w)^{-1}log(1/s) by heat kernel asymptotic and Laplace integration; difference tends to a(y). Transform ~ h_{2,λ}(y)/(s log(1/s)), so same Tauberian theorem gives f~h_{2,λ}(y)/log t. For q>=3, G(0)<∞ and monotone f(t,y) has limit h_{q,λ}(y) by bounded Abel limit, strictly positive because G(y)≤G(0). This proves all marginal f(t,y)~h_{q,λ}(y)a_q(t).

We require uniform-in-y bound f(t,y)≤C_λ h_{q,λ}(y) a_q(t) for all t>=0 (using the global extensions of a_q). For q1,q2, monotonicity gives f(t,y)≤[1/(1−e^{-1})] s∫e^{-su} f(u,y)du at s=1/t. q1 use 1−r_s^{|y|}≤|y|(1−r_s), G_s(0)≥c s^-1/2 and 1−r_s≤C√s for s small; q2 use the difference≤a(y) and G_s(0)≥c log(1/s). For t≤2 use f≤1 and positive lower bound of h times a. For q>=3 f≤1 and h>=1/(1+λG(0)), so uniform bound immediate.

All h_{q,λ} are positive killed-harmonic, P_t^{λδ0}h=h. For q=1, generator applied to |y| equals 2w δ_0, giving cancellation at zero with λ h(0). For q=2, wΔ a(y)=δ_0(y) by integrating heat equation for p_t(y,0) and using its limit zero. For this, finite neighbor difference commutes with absolutely convergent differences (or first integrate to finite T then pass to limit). Then wΔ h=4pi w δ_0=λ h(0)δ_0. To justify semigroup equality for these unbounded h, note a(y)≤C(1+|y|²) by the same Fourier difference integral; linear/polynomial growth plus Poisson jump count on a fixed finite time interval permits stopped Dynkin formula and dominated passage to limit. For q>=3 harmonic equality for h=f∞ follows by Markov property and bounded convergence. For any fixed 0<κ≤λ, h_{q,λ}≤C h_{q,κ}: immediate for q1,q2 (both use same positive potential kernel plus reciprocal rate) and q>=3 by bounded positive h. This implies P_s^{κδ0} h_{q,λ}(y)≤C h_{q,κ}(y), uniformly s.

Finally, killed transition kernel K_t^{q,κ}(y,z) is symmetric (free generator symmetric and real diagonal potential) and dominated by free kernel. Factorize semigroup into three t/3 pieces. Bound the middle piece by free sup Ct^{-q/2}, sum outside row/column masses f(t/3,y), f(t/3,z), to obtain
K_t^{q,κ}(y,0)≤C_{y,κ}(1+t)^{-q/2} a_q(t)^2.
This is integrable in t for every q: q1 exponent 3/2, q2 1/[t(log t)^2], q>=3 exponent q/2>1. This proof avoids any pointwise Tauberian inversion for a nonmonotone off-diagonal kernel.

## 4. Exact union prefactor by Duhamel, including mixed powers/logarithms

Since V>=W>=V/m, Feynman–Kac dominance gives P_t^V≤P_t^W≤P_t^{V/m} on all nonnegative functions. Separable potentials V and V/m give products of independent block killed semigroups. In particular f_V(t,x)=product_j f_{q_j,λ}(t,x^j)~H_λ(x)b(t). This is not generally f_W because uniform rate at intersections is smaller than sum.

The nonnegative perturbation U=V−W satisfies U≤λ sum_{i<j}1_{A_i∩A_j}, since a−1≤choose(a,2) for a occupied blocks≥1. The Duhamel identity for bounded potentials is
f_W(t,x)=f_V(t,x)+∫_0^t [P_s^W(U f_V(t−s,·))](x)ds.
Derive by differentiating P_s^W P_{t−s}^V on bounded functions (bounded generator on ℓ∞ finite rate) so derivative P_s^W(V−W)P_{t−s}^V. m=1 immediate. Let m>=2 and κ=λ/m.

For 0≤s≤t/2, f_V(t−s,y)/b(t)≤C H_λ(y) since all a_q(t−s)/a_q(t) uniformly bounded for t large and s≤t/2. At each fixed s, this ratio converges pointwise in y to H_λ(y) by marginal asymptotics. For integrating with kernel, P_s^W(UH_λ)(x) is bounded by C_x sum_{i<j} K_s^{q_i,κ}(x^i,0) K_s^{q_j,κ}(x^j,0). Indeed each i,j constrained to zero contributes kernel times h_{q,λ}(0); other factors P_s^{q,κ}h_{q,λ}(x) uniformly bounded by harmonic h_{q,κ}. The displayed bound integrable over s≥0 by each zero kernel bound (kernels bounded and individually integrable). This proves domination across (s,y), equivalently apply dominated convergence for each s then dominated convergence in s extended by zero beyond t/2. Therefore early integral divided by b(t) converges to ∫_0∞P_s^W(UH_λ)(x)ds, finite.

For t/2≤s≤t, use product dominance by V/m again. For pair i,j, the two constrained factors are at most
C_x (1+s)^{−(q_i+q_j)/2} a_i(s)^2 a_j(s)^2 a_i(t−s)a_j(t−s);
for each remaining block k, simply bound f_{q_k,λ}(t−s,y)≤1, so factor ≤f_{q_k,κ}(s,x^k)≤C_x a_k(s). Here shorthand a_i=a_{q_i}. Divide by b(t); all a_k(s)/a_k(t) bounded, leaving normalized pair integral bounded by
C_x t^{−(q_i+q_j)/2} a_i(t)a_j(t) ∫_0^{t/2} a_i(u)a_j(u)du.
This is o(1): integral≤C t, if q_i+q_j>2 then factor t^{1−(q_i+q_j)/2} vanishes, and if equality both q=1 then additional a_i(t)a_j(t)=O(t^-1). There are finitely many pairs. Thus all late contributions negligible and theorem A follows. Positivity from H_λ>0. This proof covers any mixture of q=1,2,≥3 without hidden exchange of limits or assumption intersection terms negligible at early times. The exact coefficient dependence on intersections is the integral correction.

If all q_j≥3, exponential survival factor at t→∞ bounded below by exp(−V occupation) expectation product h, finite strictly positive, matching theorem A. No claim of a universal separate tail-deficit constant for every multi-block transient union.

## 5. Exact single transient deficit (Theorem B)

q>=3 fixed, let f∞(y)=h_{q,λ}(y). Want K_t^{q,λ}(y,0)~p_t(y,0) f∞(y) f∞(0). Use free bridge from y to zero at time t. For fixed T>0, first and last T path segments (last read backward) jointly converge in distribution, in fact total variation, to independent free path segments from y and zero: their joint RN factor relative to independent segments is p_{t−2T}(Y_T,Z_T)/p_t(y,0). By free LLT fixed endpoints ratio→1; uniform heat bound yields constant domination for t≥4T, hence L1 convergence. This proves convergence of bridge expectation of exp(−λ times endpoint-local-times) to f_{q,λ}(T,y) f_{q,λ}(T,0).

The expected bridge occupation at zero over middle [T,t−T] is
∫_T^{t−T} p_s(y,0)p_{t−s}(0,0)/p_t(y,0) ds ≤ C∫_T∞ s^{−q/2} ds=O(T^{1−q/2})
for large t≥4T by splitting at t/2 and heat bounds/LLT denominator. For soft λ fixed, subtracting exponential with/without middle occupation changes bridge expectation by ≤λ times this expected occupation (1−e^{-z}≤z). Hence taking t→∞ then T→∞, bridge expectation of exp(−λ L_t) tends to f∞(y) f∞(0). This is exactly desired killed-kernel ratio. Since f'(t,y)=−λ K_t^{q,λ}(y,0) by Feynman–Kac and bounded generator, integrate from t∞ and use p_t(y,0)~(4pi w t)^−q/2 to obtain theorem B. No hard-trap bridge estimate or pointwise conditional occupation derivative assumed.

## 6. Weak-killing transition (Theorem C)

The normalized occupation of a single block has elementary moment limits. For r positive integer, Kac ordered time integral gives
E_y L_t^r = r! ∫_{u_i≥0, sum_i u_i≤t} p_{u1}(y,0) product_{i=2}^r p_{ui}(0,0) du.
For q=1 set u_i=t v_i. Divide by t^{r/2}, apply fixed-y heat asymptotic and dominate each √t p_{t v_i}≤C v_i^-1/2 on simplex, integrable. Dirichlet simplex integral gives moment limit r!/( (2√w)^r Γ(1+r/2)) = Γ((r+1)/2)/(w^{r/2}√pi) by duplication identity. This equals moments of |N(0,1)|/√(2w); halfnormal moment-determinate (entire moment generating function), tightness by first moment, uniform integrability of each power by next moment. Therefore L_t/√t converges to this halfnormal. Its Laplace at ell is exp(ell²/(4w)) erfc(ell/(2√w)), obtained by completing square in the Gaussian halfline integral.
For q=2, each ∫_0^T p_s(y,0)ds~c log T with c=(4pi w)^-1 independent of fixed y. Bound ordered simplex from inside by all u_i≤t/r and outside by all u_i≤t; resulting product integrals squeeze E L_t^r/(log t)^r→r!c^r. Exponential distribution of mean c moment-determinate, same tightness and UI. Thus normalized occupation converges in law to Exp(mean c). For q>=3, total occupation finite a.s. since expectation G(y)<∞. Blocks independent for each t, so joint convergence of any normalized occupation vectors by independence.

Sum of block occupations counts time in intersections multiple times. For any two distinct blocks, by independence and free heat supremum,
E_x ∫_0^t 1_{A_i∩A_j}(X_s)ds≤C∫_0^t(1+s)^−(q_i+q_j)/2 ds.
This is O(log(e+t)) when q_i=q_j=1 and O(1) when qsum>2. Exact difference between sum occupations and occupation of union is nonnegative bounded by sum pair-intersection occupations. Therefore if any q1 and λ√t bounded, multiplication by λ makes difference go to zero in L1; q2 and transient contributions vanish likewise by expectation estimates. Bounded exponential test is Lipschitz in its nonnegative argument, so survival converges to product Laplace of independent halfnormals with ell. If no q1 and λ log t bounded, intersection correction O(λ), transient occupation vanishes and independent q2 exponential limits give product (1+c ell)^-m2. At ell=0 formula gives1; if scaled λ grows unbounded, for any fixed L compare monotonic survival with smaller λ'=L/√t or L/log t, take limsup then L→∞ to get zero. If all q>=3, union occupation bounded in L1 by sum finite Green values, implying survival→1 as λ↓0. This proves all of C.

## 7. Hard traps and exact dimension insufficiency, with source boundary

For hard killing λ=∞ and any x with each x^j≠0, survival of union equals product of single-block probabilities of never hitting zero before t. For q=1 fixed nonzero y, the rank-one resolvent formula extends by λ→∞ to f̂(s,y)=(1−r_s^{|y|})/s, hence f~|y|/√(pi w t); q=2 f~4pi w a(y)/log t; q>=3 f∞=1−G(y)/G(0)>0 (strict positivity for y≠0 by irreducibility Fourier strict difference). If initial point in any trap hard survival identically zero for t>0. These are classical independent projection consequences; for finite λ theorem A applies even starting at traps.

For the family of unions of m distinct coordinate hyperplanes (q_j=1) on Z^d, 1≤m≤d, the trap set has dimension d−1 in the exact sense that its intersection with any radius-R box centered at a point of the trap has cardinality between c_d R^{d−1} and C_d m R^{d−1} uniformly R≥1 (one plane gives lower, each gives upper). All are proper subsets, connected when d≥2, and host walk has d_w=2, d_s=d. Start at x with all trapped coordinates equal1, or randomly in {−1,1}^m (and unused coordinates fixed), so distance one from nearest trap; this meets source initial-distance hypothesis. For every finite λ>0 exponent m/2, same exponent for hard. In d=2, m=1 yields exponent1/2 predicted by dimension-only heuristic; m=2 yields exponent1 despite identical trap dimension and walk dimension. For d>=3, where source explicitly leaves noncompact exploration open, exponents can be any m/2 within that host. Single codim2 gives logarithmic survival, with positive limiting survival codim>=3; mixed independent blocks combine powers and logs as theorem A. Thus no universal survival exponent determined only by (d,d_a,d_w) for all such static sublattices under fixed nearby initial law. This is a rigorous source-related extension and correction to unrestricted extrapolation, not a claim that their fractal examples or numerical curves are wrong.

No experimental validation or claims about actual material kinetics, finite lattices at t→∞, growing-volume uniform initial conditions, or general arbitrary trap subsets. Independent audit required.

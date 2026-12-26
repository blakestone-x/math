# Global stationary-set measure turnpike for the fully controlled cubic heat equation with arbitrary L² data
Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 552888648f8844a061cd1b2ab0379f050d0a02497b8faa0911485c3c42979578.

## 1. Exact original question, prior and scope
E. Trélat and C. Zhang, *Integral and measure-turnpike properties for infinite-dimensional optimal control systems*, arXiv:1705.02762, Math. Control Signals Systems 30 (2018), DOI10.1007/s00498-018-0209-1, §5 closing discussion, PDF p26 Eq(5.1), explicitly asks whether the measure-turnpike property holds for fully controlled semilinear heat y_t−Δy+y³=u, zero Dirichlet, quadratic tracking/control cost, without smallness of the L² target. Their prior Example4 and Theorem3 need smallness for strict duality. Their Definition 2 concerns distance to a fixed optimal static pair, not a set. We prove the global stationary-set measure property for every fixed initial L² datum (uniform over a bounded set of such data), every L² target, all finite dimensions. This is a substantive partial answer to the original question and implies its single-pair conclusion when the static optimizer is unique. We do not prove single-pair selection or uniqueness in general. If a horizon-dependent initial state is allowed with unbounded L² norms, no uniform assertion is intended.

Essential intervening primary prior: Dario Pighin, *The turnpike property in semilinear control*, arXiv:2004.03269, ESAIM COCV 27 (2021), 48, DOI10.1051/cocv/2021036. His Theorem0.4, Lemma2.1/Eq(12) and Lemma2.3 establish the gradient-action split, convergence of average costs, and uniform integral of squared time derivative for full-domain controls with bounded data/targets and energy initial data (dimensions 1–3). This identity is explicitly his prior mechanism, not new. His stronger Conjecture4.1 is exponential closeness in L∞ to a selected single stationary optimum, also including local controls; that is NOT established here. The addition below is a static near-minimum compactness argument, energy chain rule via standard Hilbert maximal monotone subgradient evolution (Brézis, *Opérateurs maximaux monotones et semi-groupes de contractions dans les espaces de Hilbert*, North-Holland 1973), and an arbitrary L² initial-data transfer with a uniform excess-action estimate. This yields actual state/control set closeness in measure, stronger state spatial norms, uniform absolute bad time (not just vanishing fraction) and integral turnpike, with no smallness or dimension restriction. No uniqueness of static minimizer presumed.

Current live repo exact source ID 1705.02762 search zero. Conventional author/title and measure-turnpike large-target searches found the Pighin theorem above and local/small target/sensitivity results but no exact matching arbitrary L² measure transfer. Direct indexed aiXiv/Hexagon no relevant exact match; no inaccessible archive bypass. Priority provisional, result transparently dependent on known Pighin gradient identity. Original target is a question in a 2017/18 source, not an open exponential theorem.

## 2. Setting and theorem
Let Ω be any bounded smooth open subset of R^d, finite d≥1. Let H=L²(Ω), V=H¹_0(Ω)∩L⁴(Ω), λ_1>0 a Dirichlet Poincaré constant. Define the proper convex lower-semicontinuous energy on H
Φ(y)= 1/2 ∫|∇y|² + 1/4 ∫|y|⁴ for y∈V, and +∞ otherwise.
Let A=∂_H Φ (maximal monotone subgradient), concretely A y=−Δy+y³ whenever this distribution belongs to H, with y∈V. It is single-valued on its domain. This holds in all dimensions: no unsupported H²→L∞ regularity is used. Indeed directional derivatives against V identify the subgradient by convexity and integration by parts; distribution identities extend from smooth compact tests to V by simultaneous density (truncate to bounded functions then smooth approximation in H¹ and L⁴), or use the variational definition directly.

Let C:H→Z be a bounded linear operator to a Hilbert space Z and z∈Z arbitrary, covering C=identity and any fixed observation subregion by restriction (including constant tracking weight in C and z). For horizon T>0 and any u∈L²(0,T;H), solve y'+A y=u with fixed y(0)=y_0∈H in maximal monotone evolution sense. Define
J_T^{y0}(u)= 1/2∫_0^T (||u(t)||²+||Cy(t)-z||²)dt.
Let J_s(v)=1/2(||v||²+||C A^{-1}v-z||²), and m=min_v J_s(v). Let
S={(A^{-1}v,v): J_s(v)=m}.
Distance d_2((y,u),S) uses H×H norm; d_V uses the product norm ||y||_{H¹_0}+||y||_4+||u||_2, with any equivalent standard choice.

Theorem. S is nonempty and compact in V×H. For every fixed y0∈H, fixed z, and every fixed K≥0, there exists C_* independent of T (uniform when ||y0|| and K bounded) such that
|inf_u J_T^{y0}(u)−Tm|≤C_*.
For any K-near-optimal family u_T, i.e. J_T^{y0}(u_T)≤ inf J_T^{y0}+K, and every ε>0,
meas{t∈[0,T]: d_V((y_T(t),u_T(t)),S)≥ε} ≤ C_ε,
with C_ε independent of T. In particular the original L² measure-turnpike, with relative bad time O_ε(1/T), and stronger state spatial norms hold. Furthermore
(1/T)∫_0^T d_2((y_T,u_T),S)^2 dt →0.
The full stationary set is used, not an arbitrarily chosen minimizer. No claim of exponential decay, selected unique steady state, bounded slew controls, or controls supported only in a proper subset. We prove for near-minimizers so existence of exact dynamic optimum need not be an additional assumption; the result applies to every exact optimum if used.

## 3. Static inverse and near-minimizer compactness
For every v∈H the strictly convex coercive functional Φ(y)−〈v,y〉 attains unique minimum on V by direct method. This gives 0∈A y−v, i.e. y=A^{-1}v. Strong monotonicity follows by calculating for y,w∈D(A)
〈A y−A w,y−w〉=||∇(y−w)||²+∫(y³−w³)(y−w)
≥ λ_1||y−w||² + (1/4)||y−w||_4^4.
The elementary cubic inequality follows (a³−b³)(a−b)=(a−b)²(a²+ab+b²)≥(a−b)^4/4. Also the uncompressed gradient term remains available. Thus
||A^{-1}v−A^{-1}q||≤λ_1^{-1}||v−q||, and ||A^{-1}v||≤λ_1^{-1}||v|| since A0=0.

For a bounded sequence v_n, testing A y_n=v_n by y_n gives ||∇y_n||²+||y_n||_4^4 ≤ ||v_n||||y_n||, hence V bounded and y_n precompact in H by Rellich. If v_n⇀v and along subsequence y_n→y in H, then y=A^-1 v: for every w∈D(A), 〈v_n−A w,y_n−w〉≥0 passes to limit, hence graph membership by maximal monotonicity. (Alternatively direct convex minimizing inequalities). This proves weak-to-strong H resolvent compactness.

Static minimization: a minimizing sequence has bounded v in H; use weak compactness, inverse compactness, continuity of C in H and weak l.s.c. control norm to attain m. Moreover any sequence J_s(v_n)→m converges along a subsequence strongly in H to a static minimizer v. Indeed state y_n→y in H and v_n⇀v, so minimality and the exact quadratic objective imply ||v_n||²→||v||², and Hilbert norm plus weak convergence gives strong. Then subtract A y_n−A y and pair with y_n−y:
||∇(y_n−y)||²+(1/4)||y_n−y||_4^4≤ ||v_n−v||||y_n−y||→0.
Thus the pairs converge strongly in V×H. Applied to sequences of static minimizers, S compact; applied to approximate minimizers, for every ε>0 there is a gap δ_ε>0 such that
J_s(v)−m≥δ_ε whenever d_V((A^-1 v,v),S)≥ε.
Indeed any failure supplies minimizing sequence not approaching S. This does not assume strict local second variation or an explicit quadratic error bound.

## 4. Gradient-action identity at zero or finite-energy initial datum
Hilbert subgradient-flow theory for proper l.s.c. convex Φ gives the unique strong solution for finite-energy initial condition and u∈L², with y' and A y∈L²(0,T;H), and chain rule
Φ(y(T))−Φ(y(0))=∫〈A y,y'〉dt.
For arbitrary H initial datum, the unique mild/energy solution is continuous in H, locally strong for positive time, lies in L²(H¹_0)∩L⁴(L⁴) on finite intervals, and satisfies contraction for common forcing. These facts follow from the standard maximal monotone evolution theorem and the energy inequality obtained testing by y; the common-force difference energy inequality below follows from monotonicity, via approximation with finite-energy data when needed. No semilinear classical solution in arbitrary dimension asserted.

For finite-energy initial datum Pighin's exact representation follows immediately from u=y'+A y:
J_T^{y0}(u)= ∫_0^T J_s(A y(t))dt + (1/2)∫_0^T ||y'(t)||²dt + Φ(y(T))−Φ(y0).
In particular for initial zero, define Y(t) the corresponding solution under any control u and D=J_T^0(u)−Tm. Then
D = ∫_0^T G(t)dt + (1/2)∫||Y'||² + Φ(Y(T))≥0,
where G(t)=J_s(A Y(t))−m≥0 a.e., since Φ(0)=0. Consequently ∫G≤D and ∫||Y'||²≤2D. This is exactly the prior gradient split in a dimension-free weak setting, not yet the desired turnpike.

## 5. Uniform arbitrary initial L² comparison, the main transfer
Let y(t) be the solution from arbitrary y0 under the same control u. Strong monotonicity gives
||y(t)-Y(t)||≤ e^{-λ_1 t}||y0|| for all t.
For finite-energy approximants the difference equation has
(1/2)d||y-Y||²/dt + ||∇(y-Y)||² + (1/4)||y-Y||_4^4 ≤0.
Passing to arbitrary initial y0 by strong H approximation, contraction and weak lower semicontinuity yields
∫_0^T [||∇(y-Y)||²+(1/4)||y-Y||_4^4]dt ≤ ||y0||²/2.
Alternatively integrate from a positive time and let that time decrease to zero by H continuity. These estimates are uniform in T and u.

First get an upper bound independent of horizon for the true minimum: pick a fixed static minimizer (ys,us)∈S and use constant u=us. Contract y(t) to stationary ys with initial distance ||y0−ys||e^-λ1t. Control costs identical, tracking cost difference bounded in absolute value by
∫[||Cys-z||||C|| ||y(t)-ys|| + (1/2)||C||²||y(t)-ys||²] dt ≤ const(y0,ys,z),
so inf J_T^{y0}≤ Tm+C. For a K-near-optimal control, J_T^{y0}(u)−Tm≤C+K.

Now extract a uniform bound on D for this same control with initial zero, without assuming Φ(y0)<∞. Control terms cancel in difference of J's. Write e=y−Y. Expanding the tracking square yields
|J_T^{y0}(u)−J_T^0(u)| ≤ ||C|| ∫||e(t)|| ||CY(t)-z|| dt + (1/2)||C||²∫||e(t)||² dt.
Since ||CY-z||²≤2J_s(A Y)=2(m+G), use exponential contraction to get
∫||e|| ||CY-z|| ≤ sqrt(2)||y0||∫ e^-λ1 t (sqrt(m)+sqrt(G(t)))dt
≤ C_1 + C_2 sqrt(∫G) ≤ C_1+C_2 sqrt(D).
Here Cauchy–Schwarz with ∫_0^∞e^-2λ1t finite is the crucial bound. Hence |J_T^{y0}−J_T^0|≤C(1+√D), no T factor.
Combining with upper J_T^{y0}−Tm≤C+K gives
D≤C'(1+√D).
Solving the scalar quadratic in √D gives D≤C_* uniformly in T and the near-optimal control. Consequently actual cost ≥Tm−C_* too for near-minimizer; to bound inf choose K=1 approximate minimizer for each T. This allows arbitrary initial L² data uniformly over bounded norms, without requiring trace finite-energy at t=0.

## 6. Actual uniform measure turnpike and integral turnpike
From §5 and zero-state split,
∫G≤C_*, ∫||Y'||²≤2C_*.
For every ε>0 the set where d_V((Y,A Y),S)≥ε/3 has measure ≤C_*/δ_{ε/3} by static gap. Since u−A Y=Y', the set where ||u−A Y||≥ε/3 has measure ≤18 C_*/ε². The set where ||y−Y||_{H¹_0}+||y−Y||_4≥ε/3 has measure bounded by the difference energy inequality and Markov (threshold split, powers 2 and 4). Outside their union triangle inequality yields d_V((y,u),S)<ε. This proves uniform absolute bad time; measurable because pairs strongly measurable in their respective Bochner spaces and S compact. Any t with state outside V is a null set by energy class.

For the integral L² turnpike, let d2 denote H×H distance. At a.e. t, taking any fixed static pair in S and applying growth bound ||Y||≤λ_1^-1||A Y|| gives
d2((Y,A Y),S)^2 ≤ C(1+J_s(A Y))=C(1+m+G).
On the bad set d2≥ε, the integral of this bound is O_ε(1) by static gap (since V-norm dominates H up to constants) and uniform ∫G. On complement, integral ≤ε²T. Divide by T, then ε↓0. Finally actual pair difference from (Y,A Y) has squared H×H distance at most const(||y−Y||²+||Y'||²), uniformly integrable in time by exponential contraction and §5. Triangle and averaging transfer limit to (y,u). Thus genuine control and state turnpike in the strongest stated sense, not just cost or small time derivative.

## 7. Optional weak-solution justification and exact scope
All-dimension cubic formulation uses the convex energy Φ and V, not any embedding H¹→L⁶ (which would fail in high dimensions). For u∈L² and y0∈H, maximal monotone solution also satisfies the distributional equation via the variational identity, zero trace in H¹_0 a.e. Testing by y gives L²H¹∩L⁴ space-time energy. Strong solution from zero has y' and A y in L², allowing gradient chain and static comparison. Pairing weak differences can be justified for intervals starting positive time by local strong regularity and integration of subgradient identities, then limiting to 0. The source Eq5.1 tracks full Ω, included by C=identity. Bounded-projected tracking is an added harmless generality; full control essential to represent u as y'+A y without range constraints. No exponential/local-control conjecture, unique center, arbitrary nonsmooth initial norms uniform without boundedness, or physical prototype asserted. Two independent cold mathematical audits passed on this proof, with the single-pair versus stationary-set scope correction incorporated. No general single-pair or exponential turnpike claim.
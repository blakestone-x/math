# Exact product stationarity on arbitrary directed mass-transport graphs

27 December 2026. Companion to the independently audited Greenblatt–Lebowitz circulation theorem (one research program, not a new named solve count). Primary parent exact clean editorial:
 [the parent proof](../paper.md)
 23,447 UTF-8 bytes SHA256 8efecf8262f4fdea59952b6f15d14ae8f395d0d1a90034168b7edaf741917c3f.
 Two independent internal mathematical/source audits passed. Priority provisional.

Additional exact primary source: M. R. Evans, S. N. Majumdar, R. K. P. Zia, *Factorised Steady States in Mass Transport Models on an Arbitrary Graph*, J. Phys. A 39 (2006) 4859–4873, DOI10.1088/0305-4470/39/18/006, arXiv:cond-mat/0602564. Direct primary PDF https://arxiv.org/pdf/cond-mat/0602564#page=13 , §4 Eq42 and Eq44, explicitly gives a sufficient condition for random sequential dynamics on a general finite directed graph, allowing vertex-dependent weights f_i:
 rates α_ij(u,m)=x_ij(u)f_i(m−u)/f_i(m), and at each i the convolution equality Σ_j x_ij*f_i=Σ_j x_ji*f_i. Our exact classification adds all missing bidirectional circulation terms and proves necessity of the corrected conditions for sequential dynamics with full-support prescribed marginals. Their sufficient condition is the zero-circulation subfamily, not newly discovered. Their parallel-update results are outside our scope. Their §4 uses exactly one directed-link transfer at a time in the continuous-time limit. Prior Greenblatt–Lebowitz 2006, Fajfrová–Gobron–Saada 2015 and Chatterjee–Mohanty 2017 credit as in parent. No claim of novelty for the standard generator balance test, convolution inversion or prior sufficient subclass.

## 1. Discrete theorem: arbitrary jump size, prescribed heterogeneous marginals

Let G be a finite simple directed graph, no loops, with possibly both opposite edge orientations; missing edges have identically zero rates. More generally one may combine parallel edges with the same ordered endpoints into one summed rate; they cannot be individually identified by the dynamics. At every vertex i prescribe a full-support probability p_i(n)>0 on n∈N_0, and p_i(n)=0 for n<0. A jump along i→j transfers u∈{1,...,m} particles when source i has mass m, at rate α_ij(u,m)≥0 depending on i,j,u,m but not the destination occupation. No fixed maximum transfer size is required. Assume per-edge total rate bounded uniformly in m; on an infinite graph below one single bound works over all edges. For discrete finite mass sectors the same finite-volume classification actually holds without a uniform rate bound as long as every rate is finite, since each total-mass sector is a finite state space.

Then the product measure ⊗_i p_i is stationary **if and only if** the rates have the following form. For every ordered pair of distinct adjacent sites define a nonnegative sequence g_ij(u), u≥1, and a real coefficient array ψ_ij(a,u) (a,u≥1), where
\[
\psi_{ji}(a,u)=-\psi_{ij}(u,a).
\tag{1}
\]
For an absent edge set g=0 and ψ=0, which by (1) forces the opposite stream also zero. Require
\[
\alpha_{ij}(u,m)p_i(m)
=g_{ij}(u)p_i(m-u)+
\sum_{a=1}^{m-u}\psi_{ij}(a,u)p_i(m-u-a)
\quad(1\le u\le m).
\tag{2}
\]
The right side must be nonnegative and fulfill the bounded-rate assumption for the process in question. Finally for every vertex i and integer w≥1 impose
\[
\sum_j[g_{ij}(w)-g_{ji}(w)]
+\sum_j\ \sum_{\substack{a,u\ge1\\a+u=w}}\psi_{ij}(a,u)=0 .
\tag{3}
\]
All sums in (3) are finite on locally finite graphs. No convergence condition on the infinite coefficient array is necessary beyond nonnegativity and the required actual rate bounds in (2), since each rate is a finite sum.

The parameters are unique for fixed p_i: g_ij(u)=α_ij(u,u)p_i(u)/p_i(0); the coefficients are found by ordinary formal power series division. If each direction has a maximum K_ij (possibly zero or infinity), then ψ_ij(a,u)=0 whenever u>K_ij or a>K_ji, and g_ij(u)=0 for u>K_ij. Thus in the bounded K case the stream on a bidirectional edge is a rectangle of size K_ji×K_ij, not necessarily a square. With no bidirectional edges all ψ vanish and (3) is exactly the transfer-size-wise balance of g entering/leaving each site.

### Finite-volume proof

For each edge set
\[
C_{ij}(u,v)=\alpha_{ij}(u,v+u)p_i(v+u)-g_{ij}(u)p_i(v),
\]
with v≥0; by definition C_ij(u,0)=0. Write the baseline destination gain and weighted defect loss
\[
B_{ij}(x)=\frac{\sum_{u=1}^x g_{ij}(u)p_j(x-u)}{p_j(x)},\qquad
L_{ij}(x)=\sum_{u=1}^x C_{ij}(u,x-u).
\]
The first formula is a function of the destination mass, evaluated using the destination's p_j; the baseline source loss uses the same g_ij but p_i. A direct change of pre-state x+u,y−u gives weighted defect inflow at current (x,y) for i→j:
\[
H_{ij}(x,y)=\sum_{u=1}^y C_{ij}(u,x)p_j(y-u).
\]
Normalized by p_i(x)p_j(y), it is the remaining contribution after subtracting baseline gain. Its values on both axes vanish. These are finite local sums for every x,y.

Divide the stationary master equation by product probability. Its mixed rectangle difference varying masses x,y at i,j from zero to their specified values isolates the only genuine two-site term, namely the sum of both defect gains. Therefore stationarity implies
\[
H_{ij}(x,y)+H_{ji}(y,x)=0 \quad\forall x,y.
\tag{4}
\]
Conversely these two-site terms cancel globally if (4) holds, leaving a sum of one-site baseline and defect loss functions.

For formal independent variables s,t put P_i(s)=Σ_{n≥0}p_i(n)s^n,
A_ij(s,t)=Σ_{v≥0,u≥1} C_ij(u,v)s^v t^u. Their formal series products are well defined coefficientwise, with no analytic radius needed. Generating (4) gives
\[
P_j(t)A_{ij}(s,t)+P_i(s)A_{ji}(t,s)=0 .
\]
Both P_i have positive constant term and are formal units, hence
\[
\Psi_{ij}(s,t)=A_{ij}(s,t)/P_i(s)
=-A_{ji}(t,s)/P_j(t)=-\Psi_{ji}(t,s).
\]
It has no constant-in-either-variable terms. The coefficient ψ_ij(a,u) gives (1) and (2) by coefficient extraction and proves uniqueness. If u support is bounded K_ij, the series degree in t is bounded; the reverse relation bounds s by K_ji. No other constraints arise from two-site balance.

The residual one-site relative loss at vertex i (out minus in) is D_i(x)/p_i(x), where
\[
D_i(x)=\sum_{u=1}^x\left(\sum_j[g_{ij}(u)-g_{ji}(u)]\right)p_i(x-u)
+\sum_j L_{ij}(x).
\tag{5}
\]
At x=0 this is zero. Since the full master equation after (4) is Σ_i D_i(m_i)/p_i(m_i)=0, fixing all but one mass at zero yields D_i(x)=0 individually. Substitution of (2) shows the generating series of D_i is P_i(s) times the series whose coefficient at w is the left side of (3); formal invertibility gives (3). Conversely (1)–(3) imply (4), D_i=0, hence pointwise stationarity. Finite bounded total generator makes this equivalent to invariance. Even without the bound, finite-total sectors are finite Markov chains and local balance gives stationarity of the product restricted to each sector, so the normalized mixture remains invariant. No moment assumption on p_i needed.

## 2. Continuous masses: arbitrary directed graph and heterogeneous density

For each vertex i let p_i be a positive C1 probability density on [0,∞), p_i(0)>0. An edge i→j moves u∈(0,m) at density α_ij(u,m)du depending only on original mass m of i. Assume nonnegative continuous rates on the closed feasible wedge 0≤u≤m (locally bounded), zero on absent edges, with uniformly bounded total rate ∫_0^m α_ij(u,m)du per edge. Define
\[
g_{ij}(u)=\alpha_{ij}(u,u)p_i(u)/p_i(0),\qquad
C_{ij}(u,v)=\alpha_{ij}(u,u+v)p_i(u+v)-g_{ij}(u)p_i(v).
\]
Then product stationarity is **equivalent** to the following parametrization and one-site balance. Choose nonnegative continuous g_ij and C1 functions Ψ_ij on [0,∞)^2, vanishing on both axes, with
\[
\Psi_{ji}(x,y)=-\Psi_{ij}(y,x). \tag{6}
\]
Missing edges force g=Ψ=0 as before. For every fixed x, solve the unique local Volterra equation in y (note the destination density!)
\[
p_j(0) C_{ij}(y,x)+\int_0^y p_j'(y-u)C_{ij}(u,x)du
=\partial_y\Psi_{ij}(x,y). \tag{7}
\]
Set
\[
\alpha_{ij}(u,u+v)=[g_{ij}(u)p_i(v)+C_{ij}(u,v)]/p_i(u+v).
\tag{8}
\]
Require actual rates nonnegative and the stated bounded total-rate condition. Finally define weighted defect loss L_ij(t)=∫_0^t C_ij(u,t-u)du and require at every vertex i and x≥0
\[
\int_0^x\left(\sum_j[g_{ij}(u)-g_{ji}(u)]\right)p_i(x-u)du
+\sum_j L_{ij}(x)=0 .\tag{9}
\]
This is an explicit parameterization: choose the edge stream profiles, solve independent scalar linear Volterra equations, and impose linear one-variable node conservation and positivity. No hidden condition involving full configurations remains. It covers all rates for the specified marginal class. If no bidirectional edge, Ψ=0 and p_i*Σ(g_out−g_in)=0, which by p_i(0)>0 convolution injectivity gives Σg_out=Σg_in. More generally Ψ=0 recovers exactly Evans–Majumdar–Zia Eq42 and Eq44. Their sufficient condition need not be necessary when a bidirectional stream exists, as parent smooth example shows. On a homogeneous torus with common p_i and translation-invariant rates, (9) follows automatically from (6) and weighted diagonal convolution, reproducing parent.

### Proof

In the finite-volume continuous master equation, gain from i→j at masses x,y is obtained from pre-state x+u,y−u, transfer u∈(0,y), with product density p_i(x+u)p_j(y−u). The weighted defect H_ij(x,y)=∫_0^y C_ij(u,x)p_j(y-u)du is continuous, zero on axes, and gain normalized by p_i(x)p_j(y) plus a baseline one-site destination term. The loss decomposes into source baseline and L_ij(x)/p_i(x). Local continuity makes the density master equation pointwise even if initially inferred a.e.; all actual gain and loss integrals under product probability finite by uniform total-rate bound and change of variables. No need to assume g integrable beforehand (it is locally continuous).

Mixed differences as in finite discrete proof imply H_ij(x,y)+H_ji(y,x)=0. Thus (6) with Ψ_ij=H_ij is necessary. Since H_ij is C1 in destination variable y with continuous partial, and H_ji is C1 in its destination (x after transposing), relation (6) makes both partials of Ψ continuous. Differentiation gives (7). Conversely for prescribed Ψ, solve (7) by Volterra Neumann series on each compact range of y, with joint continuity in x,y; iterate the kernel p_j'/p_j(0) bounded on [0,R], nth iterate norm ≤C^n R^n/n!, so existence, uniqueness and compatibility of compact ranges follow. At x=0 the right side vanishes (Ψ(0,y)=0), hence C_ij(y,0)=0. Integrating the Volterra equation recovers H_ij=Ψ_ij and the pair cancellation. After it, the entire master equation reduces to a sum of one-variable functions, precisely the expression in (9) divided by p_i(x) at vertex i. Its value at x=0 is zero; therefore setting all other variables zero proves (9), and conversely (9) makes master equation vanish. Bounded generator ensures invariance.

For the zero stream assertion, convolution p_i*f=0 with continuous f implies p_i(0)f(x)+∫_0^x p_i'(x-u)f(u)du=0; Gronwall on compacts yields f=0. The homogeneous torus property follows by pairing directions and integrating the edge relation along x+y=t; H_ij diagonal integration equals (p_j*L_ij)(t). When p_i=p_j, sums of the two directional losses convolve to zero and hence cancel; baseline incoming/outgoing sums equal by translation invariance.

A useful integrability detail for infinite graphs: despite defining g from boundary α(u,u), its global integrability is automatic once paired gain cancellation is imposed. Indeed actual summed relative inflow for pair {i,j} is nonnegative and integrable against p_i⊗p_j by bounded total rates. By cancellation it equals the two nonnegative baseline functions
\[
\frac{\int_0^y g_{ij}(u)p_j(y-u)du}{p_j(y)}
+\frac{\int_0^x g_{ji}(u)p_i(x-u)du}{p_i(x)} .
\]
Their expectations are respectively ∫_0^∞g_ij(u)du and ∫_0^∞g_ji(u)du by Tonelli and p_i normalization. Thus each is finite. The same argument in discrete space uses sums (also follows directly g_ij(u)≤R p_i(u)/p_i(0)). Baseline losses integrable for the same reason; defect losses are differences of actual and baseline, hence integrable. This justifies later expectation decompositions without any uniform bound on p_i(0) or boundary rates.

## 3. Countably infinite heterogeneous graphs with bounded degree/rates

Both theorems extend to a countable locally finite simple graph with uniformly bounded number of incident directed edges per vertex and a common uniform bound R on each edge's total rate. No translation invariance or finite total global mass is needed. Product is the countable independent product of prescribed marginals; apply the same local conditions at each edge pair and vertex.

The actual graphical process exists: independent rate-R Poisson clocks per directed edge, accept a nonzero transfer with probability its current total rate/R, and draw the transfer by normalized conditional mass distribution using independent uniform mark. Every interaction involves only two endpoints. The expected number of chronological chains of k neighboring arrows back from fixed finite support in time t is bounded by |S|(D R t)^k/k! for a finite degree constant D (enlarge to include both orientations and endpoint choices). This gives almost sure finite dependence, local coupling to induced finite graphs as volume exhausts. It does not imply finite induced graph stationarity, since node conservation may fail at their boundary; we do not use that inference here.

For necessity, assume product invariant. Bounded total rates and finite support justify generator integration for any bounded cylinder test. Fix neighboring i,j and test F(m_i)G(m_j) with F,G bounded centered under p_i,p_j. Edges involving neither do not change this test; edges involving only one have zero integrated contribution since the other centered variable is independent and untouched. Only the two directions of their pair remain. In the adjoint expression the loss terms are one-site functions, so the actual relative pair inflow W is orthogonal in product integration to every centered F⊗G. This W is L1 by bounded rates. Subtract its conditional expectations in two variables and add its total expectation: the remaining function has zero integral against every product rectangle indicator (expand centered products), hence zero a.e. Thus W has an additive one-variable decomposition. In discrete space full support makes this pointwise; for continuous state W is jointly continuous, so its mixed rectangle difference vanishes everywhere by extending the a.e. identity (four independently sampled variables have the identity a.e., and continuous function with positive densities vanishes everywhere). Boundary values at 0 now yield the same defect gain cancellation (4) or (6). Baseline integrability follows by the preceding argument. Next test a bounded one-site function F(m_i) centered. For each incident edge pair the two-site defects now cancel; all one-variable contributions at outside neighbor vanish after multiplying centered F. What remains is minus expectation of F times D_i/p_i (where D_i is (5) or (9)'s left side). Hence D_i/p_i is constant p_i-a.e. by arbitrary centered tests. Full support or continuity extends constant to zero mass where D_i=0, so node balance exactly. Formal or Volterra inversion then yields the stated parameters.

For sufficiency, first show ∫ Lf dμ=0 for every bounded cylinder function f, μ the product. Sum generator contributions only over directed edges touching support S of f, and group them by unordered endpoint pairs. Relative paired gains cancel their two-site defects, leaving one-variable terms only. For vertices in S all incident edges are included and their sums vanish by node balance. Terms at neighboring vertices outside S have no remaining dependence on S; by product independence their integrals against f equal Ef times the sum of their individual expectations. That sum must be zero, since the total one-variable sum for the same finite included edge set integrates to 0 against f=1 (each actual edge generator kills constants; at S node terms already zero). Thus ∫Lf=0. All expectation exchanges finite by automatic integrability established above.

For completeness this local generator identity implies actual infinite process stationarity without assuming special Feller continuity: each edge generator L_e maps bounded functions to bounded functions, operator norm ≤2R. If a function depends on S, L_e annihilates it when both endpoints outside S; otherwise dependence expands by at most one vertex. Expand L^k f as ordered composition of edge generators. The number of nonzero candidate terms at each step is at most D(|S|+r) after r previously chosen edges, with D uniform incident degree. Therefore
\[
\|L^k f\|_\infty
\le \|f\|_\infty (2RD)^k |S|(|S|+1)\cdots(|S|+k-1).
\tag{10}
\]
The bound holds uniformly for any finite-volume restricted generator as well, and for fixed k sufficiently large volumes give exactly the unrestricted L^k f (all touched vertices within distance k of S). The power series Σ_{k≥0}t^k L^k f/k! converges absolutely in sup norm for |t|<1/(2RD), by the rising factorial coefficient (polynomial in k times geometric). For finite-volume bounded-generator semigroups it is the exact exponential series. Graphical localization gives convergence of their P_t f to the infinite P_t f uniformly in starting state (dependency path bound independent of masses), while the uniformly summable bound gives convergence of the series term by term. Thus P_t f equals this series on the stated small time interval. Every L^{k-1}f is again a bounded cylinder function (local finite support, finite sum), so ∫L^k f dμ=0 by the generator identity. Integration termwise proves ∫P_t f dμ=∫f dμ, equivalently μP_t=μ on the full product sigma field for small positive t. Semigroup composition proves for all t≥0. This handles heterogeneity and arbitrary bounded-rate jump sizes without relying on a common finite-volume stationary approximation.

## 4. Consequences and prior scope

* Discrete symmetric homogeneous bounded K classification of the parent is a special case; for general graph ψ_ij is an oriented edge stream, with (1) reversing index roles. Node equation (3) is exact conservation of the diagonal coefficient sums at each node, plus conventional transfer-size g flow. In particular arbitrary antisymmetric matrices ψ_ij on edges with equal forward/reverse g satisfy node conservation separately per incident edge. Positive geometric marginals with different parameters at different vertices allow sufficiently small such perturbations on finite graphs, since p_i(v-a)/p_i(v) bounded for fixed a. Thus the extension is not vacuous heterogeneity.
* With all ψ=0 the discrete result becomes classical transfer-by-transfer balanced g; for continuous, (9) is exactly Eq42 of Evans–Majumdar–Zia with v_ii=p_i, g=x_ij, and (8) becomes Eq44; their sufficiency fully credited. Necessity of this subclass when there is no bidirectional edge follows by local mixed cancellation. The general case has explicit additional terms.
* Source Greenblatt–Lebowitz conjecture false already for its symmetric torus, and discrete asserted bounded theorem false, as parent explicit counterexamples. Here arbitrary directed graph and arbitrary nonnegative integer jump size do not require a new counterexample or another named count. The continuous theorem needs full positive density C1 at origin and rate continuity at feasible wedge boundary, not arbitrary singular measures. It is a complete characterization in that class for a prescribed product distribution, not a claim to have enumerated every stationary nonproduct measure, thermodynamic phase or parallel update.
* Primary direct Evans–Majumdar–Zia Eq42, Eq44 random sequential sufficiency, §4.1 exact homogeneous GL reduction, §4.2 classical ZRP on arbitrary graph, verified directly via PDF p13–14. Earlier unidirectional result cond-mat/0406524 already necessary-and-sufficient in its scope, credited. Fajfrová–Gobron–Saada Thm3.1 general implicit invariant balance and symmetric Eq61 prior, not overwritten by explicit coefficient classification. Conventional searches for arbitrary directed graph continuous mass product necessary condition and stream parametrization returned EMZ, GL, one-direction source and FGS; no exact matching circulation characterization identified. Direct registry specialist review remains pending. No claim of first priority, accepted erratum, external peer review or physical implementation.

# Deterministic heavy traffic beyond a=1/2 for complete-interference QB-CSMA

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [trajectory-geometry-audit.md](trajectory-geometry-audit.md), [trajectory-formal-audit.md](trajectory-formal-audit.md). Frozen pre-status SHA-256 d9a23713252776f58804846b819089d7e650cc6adad6afbfe87f46ca4ace27d9. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

Status: exact candidate for independent mathematical review; no external acceptance or first-priority claim.

Primary source: E. Castiel, S. Borst, L. Miclo, F. Simatos, P. Whiting, *Induced idleness leads to deterministic heavy traffic limits for queue-based random-access algorithms*, Annals of Applied Probability 31(2), 941–971 (2021), arXiv:1904.03980, https://arxiv.org/pdf/1904.03980. Section 2.1 actual model, (2.3) near-critical rates, (2.4) invariant manifold, Theorem 2.2 trajectory result for a<1/2. Section 8.1, printed p.34, explicitly asks if Theorem 2.2 extends to 1/2<a<1. Source Proposition 3.4 gives a weaker averaging approximation already for a<1; the issue is its insufficient order when multiplied by N^a on the heavy-traffic scale. Source's own discussion and result for a<1/2 are prior, not new. Later Castiel *Fluid limits for QB-CSMA with polynomial rates, homogenization and reflection*, Queueing Systems 107 (2024), 109–157, arXiv:2011.06397, ordinary fluid law and zero queue boundary handling, is directly relevant but is not this longer heavy-traffic limit. Current focused conventional author/source/threshold searches retrieved these, no exact settlement. Author page https://sites.google.com/view/eyalcastiel/publications lists a (unlinked) stationary study in preparation, important priority caveat for the separate stationary companion. 2019 thesis Chapter5 covers deterministic process theorem, full thesis not accessible through direct search tool. Live repository exact source and QB-CSMA zero at main 2db7925541913395f57e477050afe95bae61ebec before program commenced. Priority remains provisional.

## 1. The source theorem throughout 0<a<1

Finite m>=1 queues, lambda_i>0, sum lambda_i=1, arbitrary real gamma vector, Gamma=sum gamma_i. For large N, arrival rates lambda_i^N=lambda_i-N^{-a}gamma_i positive; service at an active nonempty queue at rate 1. Schedule sigma in {0,1,...,m}; idle 0 activates i at A_i(q)=(q_i+1)^a/(1+(q_i+1)^a), and active i deactivates at d_i(q)=1/(1+(q_i+1)^a) irrespective of emptiness. Denote the raw chain by (Q(t),sigma(t)) with its N-dependent rates, and set Y_N(t)=Q(N^{1+a}t)/N. The invariant manifold is
\[
{\cal I}=\{y\ge0:\ y_i^a=\lambda_i\sum_j y_j^a,\ i=1,\dots,m\}.
\]
Let 0<a<1, including 1/2, and suppose Y_N(0) converges in probability to fixed y_0 in I\{0}. Initial schedules arbitrary. Define S(t)>0 by
\[
\dot S(t)=\mu S(t)^{-a}-\Gamma,\quad S(0)=\sum_i y_{0,i},\quad
\mu=\Big(\sum_i\lambda_i^{1/a}\Big)^a,\quad
y_i(t)=(\lambda_i/\mu)^{1/a}S(t).
\]
**Theorem.** For every finite T, sup_{0<=t<=T}|Y_N(t)-y(t)| converges in probability to zero. Thus every exponent explicitly asked about in source §8.1 holds, including endpoint a=1/2. No assertion at a=1 or about uncollapsed/zero starts. No assumption Gamma>0 for this trajectory result.

The proof separates the fast attraction to the manifold from the slow total-population motion. It does not demand an O(N^{-a}) approximation of each individual service process on the entire heavy-traffic horizon. Instead, individual indicators are approximated only on successive ordinary-fluid blocks of raw length N, with exponentially small failure probabilities, and the idle indicator has its own bounded fast Poisson corrector.

## 2. Localization and exact Poisson correctors

Fix T. The scalar ODE has a unique positive finite solution on [0,T]: its smooth drift points away from zero and is bounded at all sufficiently large S. Hence the deterministic y path lies in the interior of a compact rectangle K=[l,u]^m, with 0<l<u finite chosen with a positive distance from every boundary face. For uniform estimates use a slightly larger rectangle K^+ contained in (0,infinity)^m. Stop raw process at tau_N, the first time Q(t)/N exits K (set tau_N=0 for an initial state outside K, an event of vanishing probability). At the stopping jump the state remains in K^+ for sufficiently large N. All constants below uniform on raw states q/N in K^+, with q_i positive.

Let L_s,L_f be slow and fast generators. Frozen schedule stationary weights are
\[
\pi_0(q)=\frac1{1+\sum_j(q_j+1)^a},\qquad
\pi_i(q)=\frac{(q_i+1)^a}{1+\sum_j(q_j+1)^a}.
\]
For a fixed label j in 1,...,m, the explicit function
\[
h^j(q,0)=0,\qquad
h^j(q,i)=\frac{\pi_j(q)-1_{\{i=j\}}}{d_i(q)}
\]
satisfies L_f h^j=1_{sigma=j}-\pi_j(q); for active i this is immediate and at idle follows by sum_i A_i/d_i=sum_i(q_i+1)^a and stationarity. Similarly
\[
h^0(q,0)=0,\qquad h^0(q,i)=\frac{\pi_0(q)}{d_i(q)}
\]
satisfies L_f h^0=1_{sigma=0}-\pi_0(q). In K^+ direct differentiation of these rational powers or mean value bounds gives uniformly
\[
|h^j|\le C N^a,\quad |\Delta_q h^j|\le C N^{a-1}\ (j\ge1);
\qquad |h^0|\le C,\quad |\Delta_q h^0|\le C/N. \tag{1}
\]
Indeed derivatives of (q_i+1)^a are O(N^{a-1}); derivatives of pi_i are O(1/N) and of pi_0 are O(N^{-a-1}); d_i^{-1}=1+(q_i+1)^a. These bounds include neighbouring states at a stopping jump. One may extend these functions boundedly outside K^+ for each N; Dynkin's identity up to tau_N needs only their displayed values and the neighbouring states.

## 3. Uniform ordinary-fluid averaging on polynomially many blocks

Divide the raw horizon [0,N^{1+a}T] into at most ceil(T N^a)+1 intervals of length <=N with deterministic starts bN. Work conditionally on the history at a block start before tau_N and stop within the block at tau_N (if already stopped, all subsequent increments zero). We show simultaneous on all blocks and all partial block durations, uniformly for j>=1,
\[
\frac1N\sup_{0\le t\le N}
\left|\int_{bN}^{(bN+t)\wedge\tau_N}
(1_{\{\sigma(s)=j\}}-\pi_j(Q(s)))\,ds\right|=o_{\mathbb P}(1). \tag{2}
\]
The integral is defined as zero for blocks starting after tau_N.

In a stopped block, schedule deactivations (active to idle) have intensity <=C N^{-a}, hence their count D_b is upper-tailed by Poisson(C N^{1-a}) via the exponential counting-process inequality (or standard thinning from a Poisson clock). In particular for sufficiently large fixed C_1,
\[
\mathbb P(D_b>C_1 N^{1-a}\mid\mathcal F_{bN})\le e^{-cN^{1-a}}.
\]
The activation count A_b differs from D_b by at most one, pathwise, because the schedule alternates between idle and active. Let U_b be raw time spent idle before stopping in this block. The predictable compensator of A_b is Lambda_b=int 1_idle sum_i A_i(Q) ds>=c_0 U_b (sum_i A_i bounded below by positive constant on K^+). For any fixed z>0, exp(-z A_b+(1-e^{-z}) Lambda_b) is a nonnegative counting-process supermartingale with initial value one, also for stopping within the block. Hence
\[
\mathbb P(\Lambda_b>C_2 N^{1-a}, A_b\le C_1N^{1-a}+1 \mid\mathcal F_{bN})
\le e^{-cN^{1-a}}
\]
for sufficiently large C_2. Consequently U_b<=C_3 N^{1-a} with failure at most C e^{-cN^{1-a}}. This argument handles a block starting idle and does not assume independent frozen holding times.

Apply Dynkin's identity to h^j. Its martingale M^j on this block has jumps of size <=C N^a, and predictable quadratic variation by the block end bounded by
\[
C N^{2a} U_b + C N^{2a} N^{-a}N + C N^{2a-2}N
\le C' N^{1+a}
\]
except on the just-controlled rare event. The first term is the idle activation jump contribution, second active deactivation contribution, third slow queue jumps (total intensity bounded). Since quadratic variation is increasing this bound holds for all partial blocks on the same event. The bounded-jump Freedman inequality in continuous time yields for 0<r<=1
\[
\mathbb P\left(\sup_{t\le N}|M^j(t)|>rN,\ \langle M^j\rangle_N\le C'N^{1+a}
\mid\mathcal F_{bN}\right)
\le 2\exp(-c r^2 N^{1-a}).
\]
Use \(r_N=N^{-(1-a)/4}\), then the exponent is \(c N^{(1-a)/2}\). Dynkin's identity says the integral in (2) is the change of h^j minus its slow-generator integral minus M^j, and the first two terms after division by N are bounded by C N^{a-1} (from (1) and total queue jump rate). Since a<1 all these errors vanish. A union bound over m labels and O(N^a) blocks preserves convergence, indeed yields a common deterministic error tending to zero on an event of probability tending to one. No independence between blocks is required: all failure probability estimates hold conditionally uniformly at starts.

The raw queue compensated arrival and service martingales in each block have jumps bounded by 1 and predictable variation <=CN, so the same Freedman argument gives uniform vanishing scaled /N errors over all these blocks. Before tau_N every queue is nonempty. Uniformly on K^+,
\[
\lambda_i^N=\lambda_i+O(N^{-a}),\qquad
\pi_i(q)=\frac{(q_i/N)^a}{\sum_j(q_j/N)^a}+O(N^{-a}+N^{-1}).
\]
Thus for every block b simultaneously, write z_b(s)=Q(bN+Ns)/N for 0<=s<=(1,(\tau_N-bN)/N)_min until stopping. There exist errors e_{b,N}(s), with supremum over all such blocks and partial times tending to zero in probability, such that
\[
z_b(s)=z_b(0)+\int_0^s F(z_b(v))\,dv+e_{b,N}(s),\qquad
F_i(z)=\lambda_i-\frac{z_i^a}{\sum_j z_j^a}. \tag{3}
\]
This is a uniform ordinary-fluid approximation valid for a polynomially long heavy-traffic horizon. No source Proposition 3.4 rate multiplied by N^a has been used.

## 4. Exponential deterministic attraction and uniform collapse

For the fluid ODE \(\dot z=F(z)\), the total s=sum z_i is constant; its equilibrium on the positive simplex of total s is \(z_*(s)=((\lambda_i/\mu)^{1/a}s)_i\). Take the function
\[
V(z)=\sum_i \frac{z_i^{a+1}}{(a+1)\lambda_i},\qquad
E(z)=V(z)-V(z_*(\sum_i z_i)).
\]
It is nonnegative: V is strictly convex, and at z_*(s) all gradient entries \(z_i^a/\lambda_i\) agree, so z_* minimizes V under sum constraint. On a compact positive rectangle containing K^+ and all z_*(s) for s in the sum-range of K^+, the Hessian of V is uniformly positive definite and bounded. Thus
\[
c|z-z_*(s)|^2\le E(z)\le C|z-z_*(s)|^2. \tag{4}
\]
Let X(z)=sum_i z_i^a, w_i=z_i^a/lambda_i, D=sum_i lambda_i(w_i-X)^2. Direct derivative along fluid flow gives
\[
\frac{d}{dt}E(z)=\sum_i w_i(\lambda_i-z_i^a/X)=-D/X.
\]
We have D>=c|z-z_*|² on any such compact region. For a detailed argument, z-z_* has sum zero, so
\[
(\nabla V(z)-\nabla V(z_*))\cdot(z-z_*)
=\sum_i(w_i-X)(z_i-z_{*,i})\ge c|z-z_*|^2
\]
by Hessian lower bound. Cauchy-Schwarz and min lambda_i>0 yield the claim. Therefore \(dE/dt\le-\kappa E\) uniformly on the compact positive region.

Choose the enlarged compact region to include a fixed small neighbourhood of every z_*(s) for s in the sum-range of K. It lies strictly in the positive orthant; enlarge its upper bound as necessary. If a fluid ODE starts in K with E small enough, the bound (4) and monotone decrease of E prevent exit of that neighbourhood, so for its whole first unit of time it stays in this enlarged region, and E(\Phi_s^{fl}(z))<=e^{-\kappa s} E(z). The integer m=1 case is also covered with E identically zero and trivial fluid flow; inequality D>=c|z-z_*|² is then vacuous.

On a probability tending to one event, all approximation errors in (3) are bounded by a common deterministic eta_N->0, and E(Y_N(0))->0. For any block starting with E(z_b(0)) sufficiently small, compare with its fluid ODE solution up to the stopped end of the block. On the union of the two compact positive trajectory regions F is uniformly Lipschitz (use a single positive rectangle containing both). Gronwall's inequality applied to (3) yields uniformly |z_b(s)-\Phi_s^{fl}(z_b(0))|<=C eta_N. Likewise E is Lipschitz on that region. For full blocks before stopping,
\[
E(z_{b+1}(0))\le e^{-\kappa}E(z_b(0))+C\eta_N.
\]
By induction, all full block starts before stopping have E uniformly bounded by initial E plus C eta_N/(1-e^{-\kappa}), which tends to zero and in particular stays below the required small threshold. For every partial block, including the final one up to exit, the uniform comparison and monotonic deterministic energy give E<=the same bound plus C eta_N. This induction proves
\[
\sup_{0\le t\le T\wedge\tau_N/N^{1+a}}
|Y_N(t)-z_*(\sum_i Y_{N,i}(t))|\ \longrightarrow_{\mathbb P}\ 0. \tag{6}
\]
At a stopping jump the new state remains in K^+ and the comparison covers it. This avoids any unjustified summation of o(1) errors over N^a blocks: only the contracting recursion is used.

## 5. Exact bounded idle corrector and total-population evolution

Apply Dynkin's identity to h^0 from time 0 to raw horizon N^{1+a}T stopped at tau_N. Using (1), the endpoint change divided by N is O(1/N); the integrated slow-generator contribution divided by N is O(N^{a-1}); the martingale has jumps bounded by C and predictable variation <=C N^{1+a} by the bounded total raw jump intensity (no sharper idle-clock estimate needed for this bounded corrector). Thus its maximal /N magnitude tends to zero in L² by Doob because a<1. We conclude
\[
\frac1N\sup_{u\le N^{1+a}T\wedge\tau_N}
\left|\int_0^u (1_{\{\sigma(s)=0\}}-\pi_0(Q(s)))\,ds\right|
\longrightarrow_{\mathbb P}0. \tag{7}
\]
In particular this is exactly the source's required approximation o(N^{-a}) in its heavy-scaled time, obtained using the idle-specific corrector, not as a sum of errors for individual service coordinates.

Let S_N(t)=sum_i Y_{N,i}(t), and t_N=tau_N/N^{1+a}. Its realized total service before exit is 1-1_idle. The sum of its compensated queue jumps over the stopped raw horizon, divided by N, tends uniformly to zero in L² by the same bracket O(N^{1+a}). The total arrival rate is exactly 1-N^{-a}Gamma. Hence by (7),
\[
S_N(t\wedge t_N)=S_N(0)+
\int_0^{t\wedge t_N}[-\Gamma+N^a\pi_0(Q(N^{1+a}v))]\,dv+o_{\mathbb P}(1),
\]
uniformly t<=T. The integrand \(N^a\pi_0(q)=1/[N^{-a}+\sum_i(q_i/N+1/N)^a]\) converges uniformly over the compact to 1/X(q/N). By (6) and uniform continuity on the positive region, this is uniformly close in probability to \(\mu S_N(v)^{-a}\), as \(X(z_*(s))=s^a/\mu\). The function s->mu s^{-a}-Gamma is uniformly Lipschitz on the positive sum-range of K^+ enlarged to contain the scalar deterministic path. Comparing the two integral equations up to t∧t_N and applying Gronwall, we obtain
\[
\sup_{0\le t\le T\wedge t_N}|S_N(t)-S(t)|\longrightarrow_{\mathbb P}0.
\]
Together with (6) this gives uniform stopped convergence of Y_N to y. Since y stays at positive distance from the faces of K, exit before T would contradict the stopped convergence (the exit value is outside K, and y at that time lies strictly inside). Therefore P(t_N<=T)->0 and the unstopped convergence follows.

## 6. Significance, precise scope and prior credit

This proves exactly the trajectory theorem at the remaining subunit polynomial exponents asked in source §8.1 (and a=1/2). The main estimates are elementary explicit finite-star schedule Poisson correctors, a blockwise maximal martingale bound with the idle activation count controlled by alternating schedule jumps, a contracting ordinary-fluid Lyapunov function, and a separate bounded idle corrector. The ordinary fluid law and the original deterministic heavy traffic result for a<1/2 are fully credited; this proof also recovers the latter. Arbitrary initial schedules and arbitrary fixed real gamma are allowed as in the source. The approach does not address a>=1, arbitrary interference graphs, or arbitrary uncollapsed/zero initial scaled states. The distinct §8.3 stationary interchange has a separate candidate for a<1/2; this theorem alone is not a stationary tightness proof for larger exponents. No claim of settled priority or independent human acceptance.

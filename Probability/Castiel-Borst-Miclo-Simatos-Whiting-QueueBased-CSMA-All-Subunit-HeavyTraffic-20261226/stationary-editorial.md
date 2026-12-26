# Stationary deterministic heavy traffic for complete queue-based CSMA: a shifted Poisson corrector

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [stationary-geometry-audit.md](stationary-geometry-audit.md), [stationary-formal-audit.md](stationary-formal-audit.md). Frozen pre-status SHA-256 77a4b44e3e791fadac614675b80944b4475efea5bf73e511052a170d2c47348a. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). Proof text identical to dual-audited frozen original f0cf1edea4b769c4f11fd5c0951a5ef42e9fdf1a534620cb0d08ee8218dcf83e; bibliography and priority paragraph corrected before publication.

Status: mathematical manuscript for independent review; no external acceptance or first-priority claim.

Source: E. Castiel, S. Borst, L. Miclo, F. Simatos, P. Whiting, *Induced idleness leads to deterministic heavy traffic limits for queue-based random-access algorithms*, arXiv:1904.03980, Annals of Applied Probability 31(2), 941–971 (2021), DOI 10.1214/20-AAP1609, https://arxiv.org/pdf/1904.03980. Section 2.1 gives the actual Markov generator and polynomial activation/deactivation; (2.3) is the near-critical family; Theorem 2.2 proves a deterministic path limit for positive collapsed initial conditions; §8.3 printed pp.35–36 explicitly asks whether stationary laws converge to the deterministic equilibrium or display a different random scaling. Theorem 2.2 and its estimates are prior, not claimed here. Castiel's later *Fluid limits for QB-CSMA with polynomial rates, homogenization and reflection*, Queueing Systems 107 (2024), pp.109–157, DOI 10.1007/s11134-024-09911-4, covers zero initial queues in the ordinary fluid limit. Focused conventional searches for stationary interchange or stationary deterministic heavy traffic retrieved the source and this follow-up, not a direct settlement of §8.3; priority remains provisional. Author publications page https://sites.google.com/view/eyalcastiel/publications lists an unlinked study titled *Steady State Analysis of Queue-Based CSMA under homogenization Regime* as in preparation; priority relative to that unavailable manuscript is unknown. His 2019 thesis Chapter 5 concerns deterministic trajectories, but full thesis was not accessible via direct primary search. Live repository search exact 1904.03980 and QB-CSMA yielded zero at main 2db7925541913395f57e477050afe95bae61ebec. No specialist completeness assertion.

## 1. Statement and model

Fix finite m>=1, 0<a<1/2, positive lambda_i with sum lambda_i=1, and real gamma_i with Gamma=sum gamma_i>0. Let epsilon=N^{-a}, lambda_i^N=lambda_i-epsilon gamma_i, so for sufficiently large N all rates positive, bounded, and sum 1-epsilon Gamma<1. Write q=(q_i) in nonnegative integers and schedule sigma in {0,1,...,m}. Each queue has arrival rate lambda_i^N, an active nonempty queue has service rate 1, and only one active queue is allowed. From idle 0, schedule i activates at A_i(q)=(q_i+1)^a/[1+(q_i+1)^a]; an active i deactivates at d_i(q)=1/[1+(q_i+1)^a], even when empty, as in source. This is the source's generator, not a Markov queue-length approximation. All total rates are bounded. For sum arrivals <1, use the source's stated positive recurrence (or the drift derived below, which tends to -infinity for fixed epsilon outside finite sets, proving it). Let (Q^N_st,sigma^N_st) have its stationary law, with raw, unscaled Q^N_st.

**Theorem.** For this full source parameter family,
\[
N^{-1}Q^N_{\rm st}\ \longrightarrow_{\mathbb P}\ \big((\lambda_i/\Gamma)^{1/a}\big)_{i=1}^m.
\]
Moreover there is a finite constant C independent of large N such that, S=sum Q_i,
\[
\mathbb E[(1+S)^{-a}]\le C\epsilon,\qquad
\mathbb E[(1+S)^{a}]\le C/\epsilon,
\]
and the unscaled service-weight quadratic imbalance
\[
\mathbb E\frac{\sum_i ((Q_i+L)^a-\lambda_i X)^2/\lambda_i}{1+X}\le C,\qquad X=\sum_i(Q_i+L)^a,
\]
for a fixed finite L>=2 depending on source parameters only. The last inequality gives stationary state-space collapse on the nonzero scale.

This answers the stationary interchange in §8.3 at the source's scale N. It does not rule out centered finer-order fluctuations, nor cover a>=1/2 where the cited path theorem is not available.

## 2. A shifted corrector that works even at empty queues

Write L_s for queue transitions at fixed schedule and L_f for schedule transitions at fixed q. Use S=sum q_i, x_i=(q_i+L)^a and X=sum x_i, where fixed L>=2 will be chosen sufficiently large. Define
\[
w_i(q)=\begin{cases}x_i/\lambda_i&q_i>0,\\0&q_i=0,\end{cases}\quad
\bar w=\frac{\sum_i x_iw_i}{1+X},\quad
D=\sum_i (x_i-\lambda_i X)^2/\lambda_i.
\]
Take the discrete potential V(q)=sum_i sum_{j=1}^{q_i}(j+L)^a/lambda_i. Thus an arrival increases V by w_i(q+e_i) and an active legitimate departure decreases it by w_i(q). In particular the absence of service at an empty active node is treated exactly by its zero w_i. Set
\[
{\cal A}=\sum_i \lambda_i^N w_i(q+e_i),\quad B_i=x_i/A_i=x_i+r_i,\quad
r_i=\left(\frac{q_i+L}{q_i+1}\right)^a,\quad
h(q,0)=0,\quad h(q,i)=(\bar w-w_i)B_i .
\]
All these are finite at q_i=0. Since A_iB_i=x_i and d_iB_i=r_i, direct schedule algebra gives
\[
L_f h(q,0)=-\bar w,\qquad
L_f h(q,i)=r_i(w_i-\bar w).
\]
Consequently for F=V+h,
\[
LF(q,0)={\cal A}-\bar w,\qquad
LF(q,i)={\cal A}-\bar w+(w_i-\bar w)(r_i-1)+L_s h(q,i). \tag{1}
\]
The shift L has changed the effective weights but preserved exact idle cancellation. It introduces a favorable residual when an active coordinate is small, precisely where an unshifted corrector's gradients may be too large. This is the central device.

Constants denoted C below are independent of q, epsilon and L, unless subscripted L. They may depend on m,a,lambda,gamma; all arrivals are bounded by a fixed such constant throughout. Since rho<1 each individual rate is <=1 as well. For j=1,...,m the concavity of t^a gives
\[
0\le x_j(q+e_j)-x_j(q)\le aL^{a-1}.
\]
The unshifted binomial identity is exact:
\[
\sum_i x_i^2/\lambda_i=X^2+D.
\]
The omission of empty q_i=0 terms in bar w removes at most C L^{2a} from its numerator. Thus
\[
{\cal A}-\bar w
\le 1-\frac{D}{1+X}-\epsilon\sum_i\gamma_i x_i/\lambda_i
 +C L^{a-1}+\frac{C L^{2a}}{1+X}. \tag{2}
\]
Indeed A=X-epsilon sum gamma_i x_i/lambda_i+O(L^{a-1}) using the arrival increments, and X-X^2/(1+X)=X/(1+X)<=1.

## 3. Uniform control of the slow corrector and residual

Let c_i=bar w-w_i. Always |c_i|<=CX, B_i<=2x_i<=2X. For a queue move q'=q+/-e_j allowed by the generator, use
\[
h(q',i)-h(q,i)=c_i(q)[B_i(q')-B_i(q)]+B_i(q')[c_i(q')-c_i(q)].
\]
The second term is uniformly bounded in absolute value by
\[
C L^{a-1}X+C L^{2a}. \tag{3}
\]
To see this, away from a 0<->1 move, the numerator of bar w changes by at most C X |Delta x_j| and its denominator by |Delta x_j|; bar w changes by at most C |Delta x_j|. Likewise w_i when j=i away from that move. At a 0<->1 move the additional numerator change in bar w is <=C L^{2a}, hence bar w additional change <=C L^{2a}/(1+X). The w_i jump, only if i=j, is <=CL^a but then B_i(q')<=CL^a, giving the same O(L^{2a}) bound. Neighbouring X are uniformly comparable, justifying denominator substitutions. Equation (3) follows. Since total queue jump rates are bounded, its generator sum has the same bound.

We next control the first term plus the residual -c_i(r_i-1). When sigma=i, only movement of q_i matters to B_i. With u=q_i, x(u)=(u+L)^a and r(u)=((u+L)/(u+1))^a, x increases and r decreases.
For an arrival,
\[
B(u+1)-B(u)\le aL^{a-1}.
\]
For u>=1, a departure has
\[
B(u-1)-B(u)\le r(u-1)-r(u)
\le r(u)\left[\left(\frac{u+1}{u}\right)^a-1\right]\le (2^a-1)r(u).
\]
The rate of this departure is <=1; no departure occurs at u=0. Since a<1/2, 2^a-1<1/2. If r_i>=2, then u<=C_a L and w_i<=C_a L^a. For S sufficiently large depending on L, c_i>=0: by Cauchy, bar w>= (X^2-C L^{2a})/(1+X)>=X/2, hence bar w>w_i. We can then use r_i-1>=r_i/2 to absorb the entire positive departure contribution against the residual. The arrival term contributes at most C X L^{a-1}. This includes u=0. On the finite set of smaller S, the entire contribution is bounded by a constant C_L.

If r_i<2, then u>=c_a L for all sufficiently large L, directly from (u+L)/(u+1)<2^{1/a}. More explicitly u>(L-2^{1/a})/(2^{1/a}-1). Across allowed unit moves, |Delta x|<=C L^{a-1}, and
\[
|r'(v)|=a r(v)\frac{L-1}{(v+L)(v+1)}\le C_a/L
\]
on the neighbouring interval (r is bounded there). Thus |Delta B|<=C L^{a-1}. If c_i>=0, residual -c_i(r_i-1)<=0 and we simply discard it. If c_i<0, then w_i>bar w>=X/2 once S exceeds a constant depending on L, and hence x_i>=cX, u+L>=c' S. For sufficiently large S (relative to L), u>=c''S and r_i-1<=C L/S. Its unfavorable residual is therefore at most C L X/S<=C_L, since a<1 and X<=C_L(1+S)^a. This proves globally
\[
(w_i-\bar w)(r_i-1)+L_s h(q,i)\le C L^{a-1}X+C_L. \tag{4}
\]
All constants multiplying L^{a-1}X are independent of L. The finite-set contributions in C_L may depend arbitrarily on L; L will be fixed before epsilon tends to zero.

We have a much better bound near the stationary manifold. Set v_i=x_i/X. Pick a small fixed eta>0 such that max_i|v_i-lambda_i|<=eta implies every v_i>=lambda_i/2 and
\[
\sum_i\gamma_i v_i/\lambda_i\ge \Gamma/2.
\]
For S sufficiently large at fixed L, all q_i>=cS on this set, as follows from x_i>=cX and X>=(S/m)^a. No queue boundary is encountered in single moves. Then |Delta x_j|<=C S^{a-1}, |Delta bar w|+|Delta w_i|<=C S^{a-1}, |Delta B_i|<=C_L S^{a-1}, c_i=O(S^a), B_i=O(S^a). Therefore
\[
|L_s h(q,i)|\le C_L S^{2a-1}=O_L(1),\qquad
|(w_i-\bar w)(r_i-1)|\le C_L S^{a-1}=O_L(1). \tag{5}
\]
The exponent 2a-1<0 is important. The same bounds with a possibly enlarged constant handle the finite set of small S. In near-manifold configurations no loss proportional to L^{a-1}X is needed.

## 4. A stationary moment bound

Outside the eta-neighbourhood, D>=c_eta X², since D/X²= sum_i(v_i-lambda_i)²/lambda_i. Also D/(1+X)>=c'_eta X since X>=1. Apply (1),(2),(4). First choose L large enough that C L^{a-1}<=c'_eta/4. Then restrict epsilon sufficiently small so that epsilon |sum gamma_i v_i/lambda_i|<=c'_eta/4 uniformly on the simplex. The negative imbalance drift absorbs both possible terms and leaves a fixed negative multiple of D/(1+X). It also absorbs c epsilon X, for some positive c independent of epsilon (further shrinking epsilon if necessary). Inside the neighbourhood use (2),(5), the positive Gamma/2 bound, keeping the full negative imbalance term. For idle, (1),(2) suffice in both regions. Thus there exist c,C>0 independent of q and all sufficiently small epsilon such that
\[
LF(q,\sigma)\le C-c\epsilon X-c\, D/(1+X). \tag{6}
\]
Here and henceforth L is the same fixed shift. The potential V grows at least c S^{1+a} while |h|<=C X²=O_L((1+S)^{2a}); 2a<1+a. Hence F tends uniformly to infinity with S and is bounded below. Add a constant to arrange F>=0. For every fixed epsilon>0 sufficiently small the drift tends to -infinity outside a finite set. Irreducibility (all arrivals and schedule rates positive, any finite queue state can be emptied by active services and prescribed schedule changes) and bounded nonexplosive rates give positive recurrence by the standard countable-state Foster criterion, independently of the source's assertion.

No integrability of F is assumed in the stationary drift integration. For bounded F_R=min(F,R), concavity gives LF_R<=1_{F<R} LF, with the slope chosen zero at equality. Stationarity and bounded rates imply E LF_R=0. Thus by (6),
\[
c\mathbb E[1_{F<R}(\epsilon X+D/(1+X))]\le C.
\]
Monotone convergence as R increases gives the desired uniform moment and imbalance bounds. Since X is comparable to (1+S)^a (fixed L), this gives the upper moment estimate in Section 1.

## 5. Lower-scale bound and state-space collapse

Stationarity applied to bounded min(S,R), with increments bounded by 1 and rates bounded, allows dominated convergence in its generator as R tends to infinity. Thus the total arrival rate equals the total realized service rate:
\[
1-\epsilon\Gamma= \mathbb P(\sigma\ne0,\ Q_\sigma>0).
\]
In particular P(sigma=0)<=epsilon Gamma. Stationarity applied to the bounded schedule indicator 1_{sigma=i} gives
\[
\mathbb E[1_{\sigma=i}d_i(Q)]=\mathbb E[1_{\sigma=0}A_i(Q)] .
\]
Each d_i>=1/[1+(S+1)^a]>=c(1+S)^(-a). Sum over i and add the idle contribution, which is itself <=P(idle), to conclude E[(1+S)^(-a)]<=C epsilon.

Consequently the family S/N is tight above and has no mass accumulating at zero:
\[
\mathbb P(S/N>M)\le C M^{-a},\qquad
\mathbb P(S/N<\delta)\le C(\delta+1/N)^a.
\]
Every weak subsequential limit of Q/N is a finite vector with positive sum. On each event delta<=S/N<=M, X>=c_delta N^a and the drift moment bound gives
\[
\mathbb E\left[1_{\{\delta\le S/N\le M\}}\sum_i(v_i-\lambda_i)^2/\lambda_i\right]
\le C_\delta N^{-a}.
\]
Because on this region x_i/N^a=(Q_i/N+L/N)^a converges uniformly to (Q_i/N)^a as N grows, all subsequential weak limits are supported on the positive invariant manifold I of source (2.4), namely q_i^a=lambda_i sum_j q_j^a. In particular every coordinate in a limit point is positive.

## 6. The stationary interchange

Let a subsequential limit law be nu on I\{0}. For each fixed deterministic x in this set, source Theorem 2.2 applied to any initial queue sequence q_N/N->x (any initial schedule) proves that the scaled raw process Q(N^{1+a}t)/N tends, on finite time intervals, to the deterministic path \Phi_t(x). Its total s(t)=sum_i q_i(t) solves
\[
\dot s=\mu s^{-a}-\Gamma,\qquad
\mu=\Big(\sum_i\lambda_i^{1/a}\Big)^a,
\]
and its coordinates remain in I. The deterministic flow is continuous in x>0. For random stationary initial configurations tending weakly to nu, the same weak convergence at fixed t follows by conditioning on initial states: use Skorokhod representation of initial scaled vectors along the subsequence, and for almost every convergent initial sequence apply the deterministic source theorem, then dominated convergence for bounded continuous observables. There are finitely many schedule possibilities and the source theorem imposes no schedule restriction; equivalently pass further subsequences for those finitely many possibilities. This reasoning uses no new path theorem, and the lower-scale/imbalance controls have ensured all limiting initial points satisfy the actual theorem hypotheses.

Since each prelimit process is stationary, nu is invariant under the deterministic flow \Phi_t for every fixed t. The scalar ODE has unique equilibrium s_*=(mu/Gamma)^{1/a}; its derivative strictly positive below s_* and strictly negative above. Every positive trajectory tends to s_* monotonically as t->infinity, and its manifold coordinates tend to q_{*,i}=(lambda_i/Gamma)^{1/a}. For every bounded continuous test function f, invariance and bounded convergence yield
\[
\int f\,d\nu=\int f(\Phi_t(x))\,d\nu(x)\ \longrightarrow\ f(q_*).
\]
Therefore nu=delta_{q_*}. As all weak subsequential limits coincide, the full stationary vector converges in probability to this deterministic constant. This is the source's stationary law at its uncentered heavy-traffic scale. The possibility of a faster centered fluctuation time scale raised in §8.3 is compatible with this conclusion but neither changes it nor is analyzed here.

## 7. Boundaries and dependencies

Only finite populations with complete interference, a<1/2, all limiting arrival fractions positive and positive load slack Gamma are asserted, matching the positive invariant-manifold regime of source Theorem 2.2. The drift proof works on raw states including q_i=0 and any active empty queue. It does not replace the actual stochastic schedule by an instantaneous stationary mixture. No diffusion, finer-scale CLT, other interference graph or endpoint a=1/2 conclusion is claimed. The source's Theorem 2.2 is essential for deterministic identification of the stationary limit; our additional contribution is the stationary moment and imbalance controls and their interchange. Conventional prior gate is provisional; the source and later ordinary-fluid work must be credited.

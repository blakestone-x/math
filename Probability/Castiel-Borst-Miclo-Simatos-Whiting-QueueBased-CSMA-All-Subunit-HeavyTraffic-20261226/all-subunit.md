# Stationary deterministic heavy traffic for all 0<a<1: radially flattened Lyapunov and exact shifted schedule corrector

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [all-subunit-geometry-audit.md](all-subunit-geometry-audit.md), [all-subunit-prior-audit.md](all-subunit-prior-audit.md). Frozen pre-status SHA-256 129efc11b11b63cdaf3c5c5c7c26c8d817bc5e1f9da3e5f19a1466528ba013e4. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

Status: exact candidate for independent mathematical review. This extends the same complete-interference QB-CSMA program, not an independently counted named problem.

Primary source E. Castiel, S. Borst, L. Miclo, F. Simatos, P. Whiting, *Induced idleness leads to deterministic heavy traffic limits for queue-based random-access algorithms*, Annals of Applied Probability 31(2), 941–971 (2021), arXiv:1904.03980, https://arxiv.org/pdf/1904.03980. Section 8.1 asks trajectory theorem beyond a=1/2; Section 8.3 asks stationary interchange. The original Theorem 2.2 holds for a<1/2. Later Castiel arXiv:2011.06397, Queueing Systems 107 (2024), 109–157, addresses ordinary fluid limit including empty initial coordinates. Credit both. Author page https://sites.google.com/view/eyalcastiel/publications lists *Steady State Analysis of Queue-Based CSMA under homogenization Regime* as in preparation, without manuscript; no claim of novelty relative to that unavailable project. 2019 thesis Chapter5 concerns heavy traffic trajectories; full thesis inaccessible through direct search tool. Conventional searches no exact published matching stationary resolution identified, priority provisional.

The proof below also uses the deterministic all-0<a<1 trajectory theorem proved in a separate candidate (uniform ordinary-fluid block collapse with exact idle corrector). Its full statement and proof must be supplied alongside this note for independent verification, and this stationary conclusion for a>=1/2 is conditional on successful independent verification of that trajectory theorem. The moment and collapse estimates below do not depend on any trajectory theorem.

## 1. Model and statement

Same finite m>=1 queue network and source schedule as before. Fix 0<a<1, lambda_i>0 with sum lambda_i=1, real gamma_i with Gamma=sum gamma_i>0; epsilon=N^{-a}, arrival rates lambda_i^N=lambda_i-epsilon gamma_i positive for sufficiently large N. Active nonempty service at rate 1. Schedule sigma=0 activates i at A_i(q)=(q_i+1)^a/[1+(q_i+1)^a] and active i deactivates at d_i(q)=1/[1+(q_i+1)^a] even when empty. All rates bounded. Denote stationary raw queue vector Q.

**Theorem.** For every 0<a<1, the actual process is positive recurrent for all sufficiently small epsilon, and
\[
N^{-1}Q\longrightarrow_{\mathbb P} ((\lambda_i/\Gamma)^{1/a})_i.
\]
Uniformly in N, with S=sum Q_i,
\[
\mathbb E(1+S)^a\le C/\epsilon,\qquad
\mathbb E(1+S)^{-a}\le C\epsilon.
\]
Every scaled subsequential stationary limit is supported on the positive source invariant manifold. Thus the stationary limit identification follows from the trajectory theorem for all these exponents. For 0<a<1/2 it alternatively follows directly from source Theorem 2.2. No claim of centered stationary fluctuations, a>=1, or noncomplete interference.

The improvement over a direct power Lyapunov is to flatten it radially in a small fixed neighbourhood of the collapsed manifold. This prevents the large O(S^{2a-1}) variation of a shape corrector where its negative drift vanishes. Outside that neighbourhood, the same shifted schedule corrector handles all actual empty queues. The flattening may depend on any prescribed neighbourhood size; no shift or cutoff varies with N.

## 2. Shape and smoothly flattened radial potential

Choose integer r>=2 such that a(1+1/r)<=1, and theta=1-1/r. Put u_i=q_i+L, L>=2 fixed later, U=sum_i u_i, x_i=u_i^a, X=sum_i x_i. Throughout X is comparable to U^a with constants depending only on m,a. Define
\[
V_o(u)=\sum_i\frac{u_i^{1+a}}{(1+a)\lambda_i},\qquad
K=\min_{\sum_i v_i=1,\ v_i\ge0}V_o(v)>0,\quad
e(u)=\frac{V_o(u)}{U^{1+a}}-K\ge0.
\]
The unique minimizer on the simplex has v_i=c_i^*=(\lambda_i/\mu)^{1/a}, with mu=(sum lambda_i^{1/a})^a and all c_i^*>0: this follows from strict convexity and the equal positive gradient at that point. By homogeneity, e depends only on v=u/U. Its zero set is exactly this minimizer. On the compact simplex, for every fixed delta>0 the condition e>=delta implies
\[
D:=\sum_i(x_i-\lambda_i X)^2/\lambda_i\ge c_\delta U^{2a}, \tag{1}
\]
because D/U^{2a} continuous and zero only at the same point.

Construct a C² function chi with chi(e)=0 for e<=delta, chi(e)=e for e>=2delta, chi'>=0. Explicitly for t=(e-delta)/delta in (0,1) prescribe
\[
\chi'(e)=t^r[(r+1)-rt+B(1-t)^2],
\]
where B>0 chosen so that its integral in t from 0 to 1 is 2. The base part integrates to 2/(r+2)<2; the second part has strictly positive integral, so this B is unique positive. Define chi by integration with chi(delta)=0. Then chi(2delta)=2delta, derivative 1 and second derivative 0 there. At delta first and second derivatives both vanish. Thus chi is C², nondecreasing, with
\[
0\le\chi'\le C_r,\quad 0\le\chi(e)\le2\delta\ \ (e\le2\delta),\quad
|\chi''|\le C_{r,\delta}(\chi')^\theta.
\]
In the last inequality use chi' comparable to t^r and derivative of the polynomial O(t^{r-1}); outside the transition chi''=0. Its onset order also ensures the following useful local bound: for |e'-e|<=C/U, for U large,
\[
\sup_{|e'-e|\le C/U}\big(\chi'(e')+|\chi''(e')|\big)
\le C'[(\chi'(e))^\theta+U^{-(r-1)}]. \tag{2}
\]
To check (2), extend t_+=max(0,(e-delta)/delta), clamp it at 1. The expression chi' is comparable to this clamped t_+^r (exactly 1 for e>=2delta). The clamped t_+ is Lipschitz; the derivatives are bounded by C clamped t_+^{r-1}; applying (b+c)^{r-1}<=C_r(b^{r-1}+c^{r-1}) gives (2).

Define the modified potential
\[
V(q)=U^{1+a}[K+\chi(e)].
\]
It equals the original V_o for e>=2delta, and is purely radial for e<=delta. Its gradient W_i=partial_i V (derivative w.r.t. q or equivalently u) is
\[
W_i=c+\chi'(e)\,x_i/\lambda_i,\qquad
c=(1+a)U^a[K+\chi(e)-(K+e)\chi'(e)]. \tag{3}
\]
For e close to zero, u/U close to c^*, so all u_i>=c_0 U, and x_i/(\lambda_i U^a) close to (1+a)K (Euler's identity at minimizer). In particular choose delta sufficiently small, depending on lambda,gamma,a,r, that on e<=4delta
\[
u_i\ge c_0U,\qquad
\sum_i \gamma_i W_i\ge c_1 U^a. \tag{4}
\]
Indeed rewrite W_i/U^a=(1+a)(K+chi-e chi')+chi'[x_i/(\lambda_i U^a)-(1+a)K]. On e<=4delta, chi=O(delta), e chi'=O_r(delta), and the last term tends uniformly to zero as delta->0 since chi' bounded independently of delta. At delta=0 each W_i/U^a=(1+a)K and the gamma-weight sum is (1+a)K Gamma>0. The same conclusion holds for every sufficiently small fixed delta. This will let delta be arbitrarily small after proving stationary bounds at each fixed delta.

## 3. Exact schedule cancellation

Let w_i=W_i when q_i>0, and w_i=0 when q_i=0. Let
\[
\bar w=\sum_i x_i w_i/(1+X),\quad B_i=x_i/A_i=x_i+R_i,\quad
R_i=((q_i+L)/(q_i+1))^a,\quad
h(q,0)=0,\quad h(q,i)=(\bar w-w_i)B_i.
\]
For all q, schedule generator calculation gives
\[
L_fh(q,0)=-\bar w,\quad L_fh(q,i)=R_i(w_i-\bar w).
\]
The actual slow drift of V is
\[
L_s V(q,\sigma)=\sum_i\lambda_i^N W_i-\mathbf1_{\sigma=i\ge1}w_i+O(C_L). \tag{5}
\]
Here and below bounds uniform in q, epsilon for fixed parameters and L. More quantitatively, outside e>3delta with U sufficiently large the entire adjacent coordinate segment has e>=2delta (since e is Lipschitz on normalized simplex, and |Delta e|<=C/U), so V=V_o there and the finite difference approximation in (5) costs at most C L^{a-1} by its diagonal Hessian. In e<=3delta with U sufficiently large, all adjacent segments lie in e<=4delta and u_i>=cU; the homogeneous C² potential has Hessian O_delta(U^{a-1}), also bounded. For remaining finite q the stated C_L bound holds. This proves (5), including at q_i=0 because the departure term is then absent and arrival uses W_i, not w_i.

Combining gives for F=V+h,
\[
LF(q,\sigma)=\sum_i\lambda_i^N W_i-\bar w+
\mathbf1_{\sigma=i\ge1}\{(w_i-\bar w)(R_i-1)+L_s h(q,i)\}+O(C_L). \tag{6}
\]
When proving outer estimates below one can use the more precise error C L^{a-1} in place of O(C_L), but the bounded additive constant is sufficient.

## 4. Outer drift, including all small or empty actual queues

For e>3delta and U sufficiently large, all neighbouring states have e>2delta, so W_i=x_i/lambda_i and the entire construction is exactly that of the unflattened shifted-power proof (the derivative instead of the discrete increment was used in (5); its error bounded). We give the required uniform bounds here separately to avoid relying on its a<1/2 restriction.

The identity sum x_i²/lambda_i=X²+D and omission of the empty terms (numerator loss <=C L^{2a}) yield
\[
\sum_i\lambda_i^N W_i-\bar w
\le 1-\frac{D}{1+X}-\epsilon\sum_i\gamma_i x_i/\lambda_i+
\frac{C L^{2a}}{1+X}. \tag{7}
\]
For an allowed queue move q->q', write c'_i=bar w-w_i; the corrected difference splits as
\[
h(q',i)-h(q,i)=c'_i(q)(B_i(q')-B_i(q))+B_i(q')(c'_i(q')-c'_i(q)).
\]
The second term has absolute value <= C L^{a-1}X+C L^{2a}, with constants independent of L. In fact |Delta x_j|<=aL^{a-1} and the ordinary numerator/denominator derivative of bar w costs O(|Delta x_j|); the additional empty/nonempty crossing numerator jump is O(L^{2a}) yielding O(L^{2a}/(1+X)) in bar w. The w_i crossing jump occurs only for active coordinate i=j and then B_i=O(L^a), so the product is O(L^{2a}). All neighbouring X comparable. This proves the bound.

For the first term plus residual, B(u)=x(u)+R(u), x increasing, R decreasing in raw one-dimensional coordinate q_i. An arrival has Delta B<=aL^{a-1}. A departure when q_i>=1 has
\[
B(q_i-1)-B(q_i)\le R(q_i)((1+1/q_i)^a-1)
\le (2^a-1)R_i.
\]
Choose a finite constant R_0>1/(2-2^a), which is possible for every a<1. For R_i>=R_0, q_i<=C_a L; for U large enough depending on L, c'_i>=0 since bar w>=X/2 and w_i<=C_a L^a (bar lower bound follows from (7)'s numerator X²+D minus empty omission). Then R_i-1>=(2^a-1)R_i, so the negative residual -c'_i(R_i-1) absorbs the entire potential positive departure contribution (rate <=1). At q_i=0 there is no departure. Arrival contribution <=C XL^{a-1}. For R_i<R_0, q_i>=c_a L for sufficiently large L, directly from the ratio definition. On neighbouring intervals |Delta R|<=C_a/L, since |R'(v)|=a R(v)(L-1)/[(v+L)(v+1)]; also |Delta x|<=a L^{a-1}. Thus first term's absolute bound is C XL^{a-1}. If c'_i>=0 the residual is nonpositive; if c'_i<0 then w_i>bar w>=X/2 implies q_i>=c S for sufficiently large U at fixed L, so R_i-1<=C L/U and the positive residual is O_L(1) since X comparable to U^a and a<1. The remaining bounded U states are finite. Combining yields exactly
\[
(w_i-\bar w)(R_i-1)+L_s h(q,i)\le C L^{a-1}X+C_L \tag{8}
\]
for relevant outer states, uniform coefficient C independent of L, also valid for idle with the term absent. This is why the cutoff R_0 rather than 2 is needed for a up to 1.

Use (1) with e>3delta; D/(1+X)>=c_delta U^a comparable to X. First choose L large enough that C L^{a-1}X is at most one fourth of this negative term. Next choose epsilon small enough that the possibly unfavorable epsilon gamma term is at most one fourth, and a further small multiple of epsilon U^a is absorbed. Equations (6)-(8) prove on the outer region
\[
LF\le C_L-c_\delta U^a-c_\delta\epsilon U^a. \tag{9}
\]
Since chi'=1 here, this has precisely the required form. All parameters and L fixed independently of N.

## 5. Interior drift, including the flat-to-power transition

Suppose e<=3delta and U sufficiently large at fixed L. By (4), every q_i>=c U and all neighbouring states remain positive in e<=4delta. Write \(w_i^o=x_i/\lambda_i\), \(\bar w^o=\sum x_i w_i^o/(1+X)\). Directly from (3),
\[
\bar w-w_i=-c/(1+X)+\chi'(e)(\bar w^o-w_i^o). \tag{10}
\]
Using sum lambda_i=1 and (4), the averaged first term in (6) is exactly
\[
\begin{aligned}
\sum_i\lambda_i^N W_i-\bar w
&= c/(1+X)+\chi'(e)\left[X-\frac{X^2+D}{1+X}\right]-\epsilon\sum_i\gamma_i W_i\\
&\le C-c_1\epsilon U^a-\chi'(e)\frac{D}{1+X}.
\end{aligned} \tag{11}
\]
The common coefficient c may have either sign, but |c|<=C U^a and X comparable to U^a, so its quotient bounded. The same holds for chi'X/(1+X).

We now bound variations of h using the specific cancellation (10), rather than losing a full U^{2a-1} error even when chi'=0. In the interior adjacent coordinate segment:
- |Delta e|<=C/U (shape depends on u/U).
- |c/(1+X)|<=C and its derivative in any coordinate is O_delta(1/U), by (3), smooth chi with bounded derivatives, derivative of U^a and X of order U^{a-1}, and derivative of e of order 1/U.
- |\bar w^o-w_i^o|<=C U^a and its coordinate derivatives O(U^{a-1}).
- |Delta B_i|<=C_L U^{a-1} and B_i<=CU^a.
Thus from (10), using (2) and mean value along that coordinate segment,
\[
|\bar w-w_i|\le C(1+U^a\chi'(e)),\quad
|\Delta(\bar w-w_i)|\le C\left[U^{-1}+U^{a-1}\{(\chi'(e))^\theta+U^{-(r-1)}\}\right].
\]
The first estimate uses the actual value at q; the second bounds derivatives at all intermediate points, then applies (2). The uniform constants can depend on delta,r,L but not epsilon,q. Product differentiation (or exact discrete difference as in Section4) and bounded total queue transition rates now show
\[
|L_s h(q,i)|
\le C[U^{a-1}+U^{2a-1}\{(\chi'(e))^\theta+U^{-(r-1)}\}]. \tag{12}
\]
Here chi'<=C(chi')^\theta since it is bounded and theta<1. If chi'=0 the remaining factor from nearby onset really is of order U^{-(r-1)}, not merely a small fixed constant. Moreover R_i-1<=C_L/U, |\bar w-w_i|<=C U^a, hence the absolute residual in (6) is O_L(U^{a-1}).

All terms in (12) other than \(C U^{2a-1}(\chi')^\theta\) are bounded, since r>=2 and a<1. Let t=chi'(e). If t=0 the remaining term vanishes. If t>0 then e>delta, so by (1) the negative imbalance in (11) is at least c_delta U^a t. Since \(2a-1-a\theta=a(1+1/r)-1\le0\), one has, for U>=1,
\[
C U^{2a-1}t^\theta\le C(U^a t)^\theta
\le \tfrac12 c_\delta U^a t+C_\delta
\]
by the elementary Young/sublinear-power bound. Thus the transition error is absorbed while preserving half its negative drift. Together with (6),(11),(12), including idle trivially, we obtain
\[
LF\le C_L-c\,\epsilon U^a-c\, U^a\chi'(e). \tag{13}
\]
For bounded U at fixed L, enlarge C_L, uniformly for small epsilon. Combine with outer (9) to establish (13) globally for this fixed arbitrarily small delta.

## 6. Stationary estimates and manifold concentration

V grows at least K U^{1+a}; |h|<=C U^{2a}, since all W_i of order U^a by (3). Since a<1, 2a<1+a. Hence F=V+h tends uniformly to infinity, bounded below, and adding a constant makes it nonnegative. For each fixed sufficiently small epsilon, (13) tends to -infinity outside finite sets. Standard Foster-Lyapunov criterion for the irreducible countable bounded-rate chain gives positive recurrence. Irreducibility follows from positive arrivals, positive activation/deactivation and ability to serve any nonempty queue by choosing its schedule; prescribed finite transition sequences have positive probability.

With no unproved integrability assumption, apply stationarity to min(F,M). By concavity its generator <=1_{F<M} LF (slope zero at equality). Stationarity and bounded rates give zero expectation; monotone convergence as M increases in (13) proves
\[
\epsilon\mathbb E U^a+\mathbb E[U^a\chi'(e)]\le C_\delta. \tag{14}
\]
Take one fixed small delta for the upper S^a bound and hence tightness of S/N. The total-service balance and schedule indicator identity independent of potential give, as in the small-a proof,
\[
\mathbb P(\sigma=0)\le\epsilon\Gamma,\qquad
\mathbb E[1_{\sigma=i}d_i(Q)]=\mathbb E[1_{\sigma=0}A_i(Q)].
\]
The first follows by stationary drift of min(total queue,M) and dominated convergence (bounded differences/rates), since realized service rate <=1 minus idle. Summing the second and using d_i>=c(1+S)^{-a} proves E(1+S)^{-a}<=C epsilon. Thus all subsequential limits give positive total and are tight, with P(S/N<eta)<=C(eta+1/N)^a.

To prove exact collapse, let any fixed shape threshold kappa>0. Choose delta so small satisfying all earlier requirements and 2delta<kappa/2, and take its own L and constants (fixed independently of N). In (14) chi'=1 on e>=2delta. On S/N>=eta, U^a>=eta^a N^a, so P(e(q+L)>=2delta,S/N>=eta)<=C_delta eta^{-a}N^{-a}. On the same region the normalized difference between q/U_raw and (q+L)/U is O(L/S) uniform, and e is continuous uniformly on the simplex. Hence for all sufficiently large N, the event e(q)>=kappa forces e(q+L)>=2delta. (Define e(q) only for positive S.) It follows that every positive weak subsequential stationary limit has e=0. The critical point is that delta can be fixed arbitrarily small after choosing the target neighbourhood; no uniform constant as delta->0 is required. Therefore the limit lies in I\{0} exactly.

## 7. Stationary interchange

For completeness the identification is identical to the small-a proof, but now use the separately proved trajectory theorem for all 0<a<1. If a sequence of stationary scaled vectors converges weakly to nu supported in I\{0}, then the scaled process at each fixed heavy-time t converges to the deterministic flow pushforward of nu, by conditioning on starting states, Skorokhod representation of initial vectors, deterministic sequential trajectory convergence for every positive collapsed limit and averaging bounded test functions (finitely many initial schedules). Stationarity of each process implies nu invariant under the flow. The scalar flow solves \(\dot S=\mu S^{-a}-\Gamma\), with every positive solution monotonically tending to \(S_*=(\mu/\Gamma)^{1/a}\). Bounded convergence implies every invariant probability law on this manifold is the point mass at q_* with coordinates (lambda_i/Gamma)^{1/a}. Thus the full limiting stationary distribution is that point mass. No speed or scale of centered fluctuations is asserted.

The main theorem depends on prior trajectory theorem only for this final identification; all drift and collapse estimates above stand alone for 0<a<1. The source §8.3 asks the smaller a<1/2 case, while §8.1 extension supplies the full range. A future version may combine them into one paper, but both proof modules require independent review.

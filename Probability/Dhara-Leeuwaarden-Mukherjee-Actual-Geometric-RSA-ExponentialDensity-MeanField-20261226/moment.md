# Exact second moment of pruned ancestor size and a stronger exponential-density window

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [moment-prior-audit.md](moment-prior-audit.md), [moment-geometry-audit.md](moment-geometry-audit.md). Frozen pre-status SHA-256 67fd700781e6a92a1f5ed78284a5e59917490d7f2da50abf49ff7890043f9c57. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate addendum, same geometric finite-input random sequential adsorption program. Parent linear and pruned exponential manuscripts remain untouched; no separate solve count, no infinite-time saturation or simultaneous finite n,d claim. Source Dhara–van Leeuwaarden–Mukherjee arXiv:1611.05019. Prior Dall–Christensen random geometric graph clustering exact asymptotics (Phys Rev E 66, 016121 (2002), DOI10.1103/PhysRevE.66.016121), plus source's own sphere clustering calculation, BLL prior, and ideal local tree prior all credited. Probability cold reviewer suggested direct second moment collision bound and sharper sphere cap. The addendum derives exact pruned second moment and applies to actual mean-field accuracy.

Let N(t) be total generated ideal vertices (including unqueried children) in the pruned chronological root algorithm from previous manuscript, with c intensity/time parameter, root mark t∈[0,1]. Let A(t) be ideal root accepted indicator when only children with marks ≤t included. Define u=1+ct. We already know ideal mean a(t)=E A(t)=1/u and g(u)=E N(t)=1+u log u.

**Exact second moment.** For h(u)=E[N(t) A(t)] and M_2(u)=E[N(t)^2],
\[
h(u)=\frac{u}3\log u-\frac{u}9+\frac12+\frac{11}{18u^2},
\]
\[
M_2(u)=u\left[1+\int_1^u
\frac{2g(v)+2h(v)(g(v)-1)+1-v^{-1}}{v}\,dv\right].
\tag{1}
\]
In particular as u→∞,
\[
M_2(u)\sim \frac13 u^3(\log u)^2,
\qquad M_2(u)\le C u^3\log^2(2u)
\quad(u\ge1).
\tag{2}
\]
For c=0 this gives u=1 and N=1 deterministic.

**Proof.** Construct one ideal root list in time order on [0,1], each child mark s carrying an independent earlier-subtree of its correct law conditional s. To define N(t), include all root children with marks≤t, evaluating in increasing mark order until the first accepted child; all later children are nevertheless generated (one vertex each) but no descendants queried. Thus this temporal prefix process has exactly the earlier pruned law for a root of mark t (strict boundary/≤ immaterial probability zero). At a new child time t, conditional on past root list and evaluations, the child's paired bit B and generated count Z if evaluated have joint law (A(t),N(t)) from independent ideal tree rooted at that mark. If current A=1, actual increments N→N+Z, A→1−B. If A=0 already, add only 1 to N, keep A=0. No hypothetical unqueried subtree is counted. We may assign the complete independent child tree even then, it merely remains hidden.

These recursions are exact in law, and finite second moments needed for compensator calculations: the complete ideal tree, ignoring pruning, embedded in reverse chronological time is a rate-c Yule process started from one, observed at elapsed t. Indeed each existing vertex of creation reverse-time r has independent Poisson births at rate c during [r,t], exactly its earlier-mark children. Geometric population with parameter e^-ct (or direct moment ODE) gives finite moments of all fixed orders. Thus N bounded by full size and local expectation integrals legitimate by dominated convergence.

Use per-time rate c and change variable u=1+ct (c>0). Root accepted expectation a=1/u. First moment differential dg/du=E[(1−A)+AZ]=1+a(g−1), giving previous g. For h, increment NA contribution when A=1 is (N+Z)(1−B)−N. Conditional child law independent of parent past gives
\[
dh/du=-a h+a E[Z(1-B)]=a(g-2h).
\]
Here E[Z(1−B)]=g−h by definition of child law, and h(1)=1. Multiply the ODE h'+2h/u=g/u by u² and integrate:
u²h=1+∫_1^u v(1+v log v)dv
=11/18+u²/2−u³/9+(u³/3)log u.
This proves first formula in (1).

Second moment increments: write W=(1−A)+AZ. Then (N+W)^2−N²=2NW+W²; E[NW]=g+h(g−1), E W²=1−a+a M_2, because child second moment is M_2 at same mark. Hence
\[
dM_2/du=M_2/u+2g+2h(g−1)+1-u^{-1},\quad M_2(1)=1.
\]
Divide integrating factor u, yielding (1). For u large, g∼u logu, h∼(u/3)logu, integrand of (1) asymptotic (2/3)v(log v)². Its integral ∼(1/3)u²(log u)² by elementary integration, giving (2); bound follows from asymptotic plus continuity on compact u≥1. ∎

**Sharper geometry.** As in previous parent, arbitrary independent signed K increments over path length ≥2 have conflict probability at most q_d=P(V_1+V_2∈B_d), V_i uniform unit Euclidean ball, by BLL and radial convolution monotonicity. A direct elementary bound sharp in exponential order is
\[
q_d\le C d^{3/2}(3/4)^{(d-1)/2}.
\tag{3}
\]
Condition on |V_1|=r, density d r^{d−1} for 0≤r≤1. The overlap volume B_d∩(−V_1+B_d) is exactly two equal spherical caps cut at axial coordinate r/2, up to common boundary of zero volume. Thus conditional probability is 2 P(X_1≥r/2) for X uniform B_d. The marginal density of X_1 is (V_{d−1}/V_d)(1−x²)^{(d−1)/2}, with ratio O(√d) (also by central integral lower bound). Therefore the cap probability ≤C√d(1−r²/4)^{(d−1)/2}. Multiplying d r^{d−1} and integrating r∈[0,1] gives (3), since r²(1−r²/4) increasing there and at 1 equals3/4. Existing geometric clustering literature gives much sharper prefactor; not claimed new. This suffices without optimizing a numerical bound.

**Improved actual quantitative theorem.** The pruned coupling in previous proof gives any first failure as a non-parent conflict pair among generated ideal vertices. Conditional on abstract pruned tree, pair displacements are independent K increments along their tree path, because pruning uses marks and ideal subtree bits only and the ideal is continued after any failure. By union bound CONDITIONAL on abstract marked tree, then averaging, probability of any such conflict is at most q_d E[N(N−1)]/2. We do not condition on actual successful coupling. Thus for all t∈[0,1], u=1+ct,
\[
\left|a_{d,K,c}(t)-u^{-1}\right|
\le \tfrac12 q_d(M_2(u)-g(u))
\le C q_d u^3\log^2(2u),
\]
and relative error is at most C q_d u^4 log²(2u). This uniform shape bound holds for every finite c,d (with constants absolute, vacuous if RHS large). Integrate root mark to obtain same relative mean-field error with u replaced by 1+c. Combining with (3), for every fixed γ satisfying
\[
0<\gamma<\frac18\log(4/3)\approx0.0359603
\]
and every c≤exp(γ d), relative actual J_{d,K}(c) error decays exponentially in d uniformly over all symmetric convex K. In detail exponent −κ+4γ<0 with κ=(1/2)log(4/3), polynomial d^{7/2} absorbed, constants may depend on margin γ. c=0 trivial. This is stronger than parent pruned cutoff theorem c≤exp(d/200); it supplies exact exploratory second moment, geometry prior and explicit error expression, not only a revised constant. Order of limits and source scope unchanged.

If using the full unpruned tree (linear parent), geometric population gives E[N_full(N_full−1)]=2e^{ct}(e^{ct}−1), hence direct union probability≤q_d e^{ct}(e^{ct}−1); (3) permits all c≤(\log(4/3)/4−δ)d for fixed δ>0 with exponentially small relative error. This is subsumed by pruned theorem but verifies prior review suggestion; no independent result count. Await cold audit of exact moment identity and revised constants.

# Planar voter occupation-time process for inhomogeneous product initial data

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `a450d5b719e062300e1d442d96c7b003f93cffde6a78752abd8e434fba67d4f3`. No human peer review or settled priority.

Independently internally audited companion to the exact homogeneous Conjectures 2.2 and 7.2 proof, same research program, no separate named solve count. Parent frozen source 17118B SHA1dfe5c9a43070db630ac7d20a3577ea3cbdac37501a932a4f288eaa68373a5e9.

Direct source: X. Xue, *Inhomogeneous central limit theorems for the voter model occupation times*, arXiv:2603.07219, published March 2026 preprint, https://arxiv.org/pdf/2603.07219, §1 PDF index1 lines86–115, assumes uniformly continuous ρ:R^d→(0,1), independent spins with probabilities ρ(x/√N), and centers the occupation by its exact expectation. Main Theorems 2.1–2.2 cover d≥4 and d=3 respectively; no d=2. The original homogeneous d=2 conjecture is parent source arXiv:2412.05064. The extension below handles the missing planar regime for this full uniformly continuous class (even allowing 0,1 values), with arbitrary finitely many simultaneous macroscopic positions. It relies on the parent's independently reviewable mesoscopic coupling, not on a purported planar result in the 2026 inhomogeneous paper. Current conventional search found no direct planar inhomogeneous functional law; priority provisional.

## Theorem

Use the parent rate-one-directed-edge voter model on Z². Let ρ:R²→[0,1] be uniformly continuous. For every N, use independent initial η_0(x) with Bernoulli parameter ρ(x/√N). Write
\[
 \bar\rho(s,a)=\int_{\mathbb R^2}(4\pi s)^{-1}e^{-|a-z|^2/(4s)}\rho(z)\,dz,\quad
 \bar\rho(0,a)=\rho(a).
\]
Fix T>0, finitely many targets a_1,...,a_J∈R² and sequences x_{j,N}∈Z² with x_{j,N}/√N→a_j. Then the J processes
\[
 Z_N^{(j)}(t)=\frac{\sqrt{\log N}}N\int_0^{Nt}
   [\eta_l(x_{j,N})-\mathbf E\eta_l(x_{j,N})]\,dl
\]
converge jointly in C([0,T])^J to a centered Gaussian process (Z^{(j)}(t)) with covariance
\[
 \mathbf E Z^{(i)}(t) Z^{(j)}(u)
 =8\pi\int_0^{t\wedge u}\int_{\mathbb R^2}
 b_t(s,z-a_i)b_u(s,z-a_j)
 \bar\rho(s,z)(1-\bar\rho(s,z))\,dz\,ds,
\]
where \(b_t(s,z)=\mathbf1_{s<t}\int_0^{t-s}(4\pi v)^{-1}e^{-|z|^2/(4v)}dv\) is the parent's integrated Gaussian kernel, interpreted as an L² function. For ρ constant p and same target this is the explicit covariance of parent Conj 2.2. The noise statement in parent Conj 7.2 extends to variable intensity \(8\pi\bar\rho(1-\bar\rho)\).

## 1. The local disagreement expectation at a positive macroscopic time

Set q_N(s,x,y)=E[(η_{Ns}(x)−η_{Ns}(y))²] for nearest neighbors. Always
\[
 0\le q_N(s,x,y)\le Q(Ns),
\]
where Q is the neighboring pair survival tail (1) of parent: if the ancestors merge, disagreement is zero, otherwise it is at most one. We claim, uniformly for s∈[δ,T] and x/√N in any compact set (all four neighbors y),
\[
 \log N\,q_N(s,x,y)\longrightarrow
 2\pi\bar\rho(s,x/\sqrt N)(1-\bar\rho(s,x/\sqrt N)). \tag{A}
\]
Take the two independent raw backwards walks from x and y up to Ns; their meeting time is τ. Conditional on distinct terminal ancestors, their initial Bernoulli colors have parameters ρ(W_1(Ns)/√N),ρ(W_2(Ns)/√N). Denote d(a,b)=a+b−2ab∈[0,1]. Thus q_N=E[1_{τ>Ns}d(ρ(W_1(Ns)/√N),ρ(W_2(Ns)/√N))].

Take m=N/log^{14} N. Replace the indicator τ>Ns by τ>m, leaving both raw walks independent after m (even if they later meet). The absolute error is at most Q(m)−Q(Ns)=o(1/log N) uniformly in s∈[δ,T], by the known Q(t)~π/log t and log m/log N→1. There is no independence assumption between survival and positions in this replacement. Given the two positions at m and the event τ>m, raw increments afterwards are independent. Define
\[
 R_N(h,z)=\mathbf E\,\rho((z+X_h)/\sqrt N)
\]
for fresh L-walk X. The expectation of d for the two fresh terminal increments is exactly d(R_N(Ns−m,W_1(m)),R_N(Ns−m,W_2(m))) by linearity and their independence.

Let R=√m log²N. The raw walk displacement tail used in parent §2 gives P(max_i|W_i(m)−W_i(0)|>R)≤Ce^{-c log^4 N}; division by Q(m)~π/log N shows R/√N→0 in probability even conditional on survival. For every s_N→s∈[δ,T] and z_N/√N→z, the diffusive CLT (also for varying times h_N/N→s) and bounded continuity give R_N(Ns_N−m,z_N)→\bar\rho(s,z). This convergence is uniform on compact s,z by the sequential compactness criterion; \barρ is continuous there by bounded convergence and Gaussian scaling. The early endpoints thus have R_N values within o(1) of \barρ(s,x/√N) in conditional probability, uniformly as claimed. Since d is bounded Lipschitz on [0,1]², conditional expectations converge too. Multiply by log N Q(m)→π and add the negligible error. This proves (A), including its constant.

## 2. The parent's mesoscopic disagreement covariance holds unchanged

The proof of parent Eq(3) only used that distinct terminal ancestor colors are independent, and that all disagreement products are bounded by one. Conditional on raw trajectories, color each distinct ancestor with its site-specific Bernoulli parameter. The independent comparison systems may use separate independent color copies. On the event of no cross-pair collision, their terminal ancestor locations are disjoint, so the actual common field has exactly the same independent distributions and they can be coupled identically with the comparison systems. If a pair coalesced, disagreement is zero regardless of its color parameter. The two raw systems are independent, with correct separate product-field marginal. Thus the same unconditional early cross bound O(log^-6 N), then rare independent pair survivals through m, then conditional late cross O(loglog N/log N), yields uniformly
\[
 |\operatorname{Cov}(D_u(x,y),D_v(z,w))|=o(\log^{-2}N)
\]
whenever min(u,v), |u−v|≥N/log^4 N and u,v≤TN, without any homogeneity assumption on the independent initial probabilities. The covariance bound does not use (A).

## 3. Variable-intensity noise and occupation FDD

Use exactly parent noise definition (4) with the new law. Expected bracket (5), (A) and the trivial q_N≤Q(Ns) show, by compact support, bounded convergence for s≥δ>0 and cell Riemann sums,
\[
 \mathbf E B_N(H)\to 8\pi\int H(s,a)^2
      \bar\rho(s,a)(1-\bar\rho(s,a))\,ds\,da.
\]
For early 0≤s<δ, bound log N q_N≤log N Q(Ns); the interval below N^-1/2 contributes O(log N/√N), and the rest O(δ), uniformly. Let δ↓0. The variance bracket proof of parent §3 is unchanged, using §2 covariance, and martingale jumps still vanish. Thus compact continuous test noise converges jointly to white noise with the displayed variable control measure; its second moments converge by isometry.

The centered integrated voter equation is the same as the parent equation (7) with η_0(x)−ρ(x/√N) in the initial term and exact Eη_l(x_target) centering; this is because the mean solves the lattice heat equation. For target x_{j,N}, use translated kernel v(N(t−s),x−x_{j,N}). Initial term variance ≤(log N)/(4N²)Σ v²=O(log N/N), by independence and bounded initial variances. The parent's strong L² convergence for the step kernels is unaffected by translations: translated cellwise kernels are exactly shifts by x_{j,N}/√N, and translations are strongly continuous in L², giving limit b_t(s,z−a_j). The isometry bound for arbitrary deterministic kernel tests is at most
\[
 4\int_0^T \log N Q(Ns)\|F(s,\cdot)\|_{L^2}^2ds,
\]
because there are four neighbor clocks and q_N≤Q. Therefore the parent approximation by compact continuous tests in L², with early interval N^-1/2 handled by the uniform spatial norm bound, is valid for each shifted singular kernel. White noise with bounded variable intensity also has a bounded L² isometry. Cramér–Wold over finite times and targets gives the claimed joint Gaussian FDD and exact covariance.

## 4. Tightness for the centered inhomogeneous occupation process

For two space-time observations, compare the actual two backward coalescing trajectories with independent raw trajectories, and assign the initial product-field colors independently to the two comparison systems. On the no-meeting event, terminal ancestors differ and the colors may be coupled identically with the actual field just as in §2. Therefore the covariance of their spins (not necessarily nonnegative for an arbitrary profile, though that is irrelevant) is bounded in absolute value by meeting probability. Their separate expectations agree exactly with the true marginals by duality.

At one fixed target site x_{j,N}, the later-to-earlier start gap g gives the same initial relative walk p_g as in parent §5. The finite-horizon hitting inequality there applies uniformly, independently of target. Consequently the centered increments of each occupation process have variance ≤C_T |t−s|^{3/2}, exactly as in parent. Uniform Kolmogorov tightness for each of finitely many processes implies tightness in the product C topology. The Gaussian limits admit continuous modifications by this bound (or Gaussian moments). FDD plus tightness proves the functional theorem.

No quantitative convergence rates, non-product initial input, complete random-field spatial tightness over all targets, or model beyond nearest-neighbor planar voter asserted. The stronger finite-target spatial theorem follows already from common noise and translated kernels. 

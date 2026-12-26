# Dynamically decelerated cover times of discrete tori: exact all-\(\alpha>1\) limit and all moments

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 61e9f856cc20cdc7383afdf96f23fd0965bb221f5501d7d75fa631ab12b2f647. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Author prior-credit editorial preserves the 16146-byte previously audited proof; second audit checked final prior-credit version.

Candidate independent mathematical manuscript, 26 December 2026. No publication or final priority claim.

## Source and scope

Gcina Maziya, Luca Cocconi, Gunnar Pruessner, Nicholas R. Moloney, *Dynamically accelerated cover times*, Phys. Rev. Research 2, 023421 (2020), DOI 10.1103/PhysRevResearch.2.023421, arXiv:2004.12853, https://arxiv.org/pdf/2004.12853. Their Eq(13), physical PDF p2, chooses jump rates \(p_i^{\alpha-1}\) when i sites have been observed and \(p_i=1-i/N\). Eq(18), physical p4, conjectures a corresponding weighted independent exponential approximation on the actual d-dimensional torus, d≥3, including deceleration α>1. We prove the entire fixed α>1 regime with convergence of every moment and exact normalization. The ordinary α=1 Gumbel is already established in the source references; no acceleration α<1 claim, no solution of the d=3 anomalous central limit question.

The main deep input is David Belius, *Gumbel fluctuations for cover times in the discrete torus*, PTRF 157 (2013), 635–689, DOI 10.1007/s00440-012-0467-7, arXiv:1202.0190, https://arxiv.org/pdf/1202.0190, Corollaries 2.4–2.5 (physical PDF p10), particularly separation of the last fixed number of vertices hit. Belius ordinary cover law and spatial late point PPP are explicitly credited, not new. Classical Green-function hitting identities and spectral exponential approximation for reversible walks, e.g. Aldous–Fill and Berestycki–Hermon–Teyssier arXiv:2202.02255 Prop5.3, are also credited. The short proof of the separated finite-target law used here is given self-containedly. The distinctive step is summable control of all early gaps after the dynamic time change via a dyadic cover estimate, combined with the credited last-gap limit.

**Further exact prior scope:** Roberto Imbuzeiro Oliveira, *Late points for random walks, and the fluctuations of cover times*, public 3rd Workshop in Stochastic Modeling abstract, 29–31 August 2012, https://www.ime.unicamp.br/~wsm3/abs/Imbuzeiro.pdf, explicitly reports joint work with Alan Prata giving a time-evolving Poisson cloud of uncovered late sites, with independent departure rates. Jason Miller and Perla Sousi, *Uniformity of the late points of random walk on the torus for d≥3*, PTRF (2016), DOI 10.1007/s00440-016-0697-1, Introduction (physical PDF p2), https://www.statslab.cam.ac.uk/~ps422/rwunif2.pdf, cites Oliveira–Prata 2013 (in preparation) and Prata's 2012 IMPA PhD thesis for evolution of the near-cover vacant set as the centering parameter varies. The exact thesis text was not located through conventional search; nevertheless their prior mechanism/result substantially covers the late clock independence that underlies (3), and we credit it fully as prior. Belius Remark8.4(2) marks a space-time point-process question, but we do not claim its first solution, since the Oliveira–Prata evolution result essentially contains that mechanism. The independent derivation of (3) below is a self-contained ingredient, not an independent novelty count. The distinct claimed candidate contribution is the actual dynamic time change for every α>1 and all moments, with global dyadic early-tail control.

Live exact repository searches for 2004.12853 and 1202.0190 returned zero. Ordinary direct exact-topic searches for decelerated torus cover time α>1 proof found source and background, not a matching result. Direct Left to Solve URLs inaccessible via web tool; no bypass. Priority remains provisional. No claim about any unpublished proof.

## 1. Statement and exact model

Fix d≥3 and let \(V_\ell=(\mathbb Z/\ell\mathbb Z)^d\), \(N=\ell^d\), with usual nearest-neighbor simple random walk. The base continuous-time walk \(X_t\) has total jump rate one, generator \(P-I\) where P averages over 2d neighbors. Its infinite-lattice Green constant is
\[
g=g_d(0)=\int_0^\infty p_t^{\mathbb Z^d}(0,0)\,dt=\sum_{j\ge0}\Pr(S_j=0),
\]
the equality follows by Poissonization and \(\int_0^\infty e^{-t}t^j/j!\,dt=1\). At time zero the initial vertex is counted visited. Set \(\sigma_k=\inf\{t:\text{exactly k vertices remain unvisited}\}\), \(k=N-1,\ldots,0\), with \(\sigma_{N-1}=0\), and \(\Delta_k=\sigma_{k-1}-\sigma_k\) for \(k=1,\ldots,N-1\).

For fixed α>1, define the dynamically decelerated cover time \(C_N(\alpha)\) under the source convention of total jump rate \((k/N)^{\alpha-1}\) throughout the stage with k unseen vertices. This can be constructed exactly from the base walk path and independent unit exponentials by multiplying holding times in that stage by \((N/k)^{\alpha-1}\). Hence
\[
 \frac{C_N(\alpha)}{gN^\alpha}
 =\sum_{k=1}^{N-1} k^{1-\alpha}\frac{\Delta_k}{gN}.
                                                                            \tag{1}
\]
If the initial vertex is counted only after an independent holding time, the added \(O_{L^p}(1)\) term is irrelevant on this scale. No instantaneous jump or edge-rate factor is omitted; total wait rate one is the base source convention.

Then as \(\ell\to\infty\),
\[
 \frac{C_N(\alpha)}{gN^\alpha}\Rightarrow
 Z_\alpha=\sum_{k=1}^\infty \frac{E_k}{k^\alpha},                              \tag{2}
\]
where \(E_k\) are independent Exp(1), and convergence holds in all fixed positive moments. In fact for every fixed K,
\[
 \left(\Delta_k/(gN):1\le k\le K\right)
 \Rightarrow \left(E_k/k:1\le k\le K\right),                                   \tag{3}
\]
with all mixed moments. The same base walk gives joint convergence in (2) for any finite collection of exponents α>1, using the same E_k. All statements are independent of the initial vertex/law by translation invariance of cover gaps.

In particular the exact limiting Laplace transform and moments are
\[
 E e^{-sZ_\alpha}=\prod_{k\ge1}(1+s/k^\alpha)^{-1},\quad
 E C_N(\alpha)\sim g\zeta(\alpha)N^\alpha,\quad
 {\rm Var}(C_N(\alpha))\sim g^2\zeta(2\alpha)N^{2\alpha}.
\]
For every fixed positive integer j, scaled cumulants converge to \((j-1)!\zeta(j\alpha)\). The product at α=2 equals \(\pi\sqrt{s}/\sinh(\pi\sqrt{s})\), and at α=4 the elementary product gives
\[
 E e^{-sZ_4}=\frac{2\pi^2\sqrt{s}}{\cosh(\sqrt2\pi s^{1/4})-\cos(\sqrt2\pi s^{1/4})}.
\]
Indeed factor \(1+s/k^4=(1+i\sqrt{s}/k^2)(1-i\sqrt{s}/k^2)\), apply Euler's hyperbolic sine product to conjugate square roots and multiply, using \(|\sinh(x+ix)|^2=(\cosh(2x)-\cos(2x))/2\). **Printed Eq(25) has \(\sinh\) in place of \(\cosh\) in the denominator** (direct physical PDF p5 screenshot inspected); literally its right side tends to zero from below as s↓0 and is not a Laplace transform. The corrected expression above with \(s\) replaced by \(gN^4s\) agrees with the actual product conjecture Eq(18) and the source's moment formulas Eq(26). Thus this proves the deceleration part of Eq(18), including Eq(22) and the corrected Eq(25), with a proposed typographical correction, not an accepted erratum. It is convergence, not exact finite-N independence.

## 2. Elementary torus bounds

Write \(p_t(x,y)\) for the continuous-time rate-one kernel and \(\pi\) for uniform law. Torus Fourier diagonalization gives eigenvalues of \(I-P\)
\[
 \lambda(m)=1-\frac1d\sum_{j=1}^d\cos(2\pi m_j/\ell)
 \ge c_d |m|^2/\ell^2
\]
when frequencies m are represented in centered coordinate intervals \([-\ell/2,\ell/2]\). Thus nonzero spectral gap ≥c/ell², and the Fourier kernel sum in absolute value implies
\[
 \sup_{x,y}p_t(x,y)\le C(1+t)^{-d/2}\quad(0\le t\le\ell^2),\qquad
 \sup_{x,y}|p_t(x,y)-1/N|\le (C/N)e^{-ct/\ell^2}\quad(t\ge\ell^2).
                                                                            \tag{4}
\]
For the first inequality at t≥1 use \(\sum_{m\in\mathbb Z}e^{-ct m^2/\ell^2}\le 1+C\ell/\sqrt t\) in each dimension, divide by N, and use t≤ell²; bounded small times trivial. For the second, sum only nonzero m; factor out \(e^{-ct/(2\ell^2)}\), and remaining Gaussian sum uniformly bounded since t/ell²≥1. Constants depend only on d.

Define centered torus Green kernel
\[
 G_\ell(x,y)=\int_0^\infty[p_t(x,y)-1/N]\,dt.
\]
Then \(\sup_{x,y}|G_\ell(x,y)|\le C\), \(G_\ell(x,x)\to g\) and \(G_\ell(x,y)\to0\) uniformly when torus graph distance tends to infinity. Indeed tail after ell² is O(ell²/N)→0 by (4). Before ell², the heat bound is integrable in t for d>2, and subtracting uniform term costs at most ell²/N. On bounded time interval the torus diagonal converges to the infinite-lattice diagonal by coupling lifted walks: wraparound requires order ell Poisson jumps, negligible. For points at distance tending to infinity, on any bounded time interval the off-diagonal kernel is at most the probability that the Poisson jump count exceeds that distance, tending uniformly to zero, and then let the interval increase using the integrable bound. In particular for any deterministic \(R_\ell\to\infty\),
\[
 \sup_{d(x,y)\ge R_\ell}|G_\ell(x,y)|\to0.                                    \tag{5}
\]

Let \(m_\ell=\ell^2\log\ell=o(N)\). By (4), the law of \(X_{m_\ell}\) from any start is o(1) in total variation from uniform. If A is a set of bounded cardinality and \(d(x,A)\to\infty\), then
\[
 \Pr_x(H_A\le m_\ell)\to0                                                     \tag{6}
\]
uniformly. In fact the expected occupation of A up to \(m_\ell+1\) tends to zero from such a start, by the bounded-time off-diagonal argument above, then integrable tail through ell² and final O((m_\ell+1)/N) using (4). But after first hit by time \(m_\ell\), conditional expected occupation over the following one time unit is at least \(1-e^{-1}>0\) (remain at that vertex until first rate-one holding time or one unit). Strong Markov gives (6).

## 3. Worst-start hitting tails and separated finite-target exponential law

For any point y, the centered Green equation \((P-I)G_\ell(\cdot,y)=1/N-1_{\{y\}}\) follows by integrating the semigroup derivative. Since the finite connected torus has integrable hitting times (e.g. finite-state paths of bounded length hit any given point with positive probability uniformly at fixed ell), Dynkin's formula stopped on hitting y gives
\[
 E_x H_y=N[G_\ell(y,y)-G_\ell(x,y)]\le CN.                                    \tag{7}
\]
For rigor, stop at \(H_y\wedge t\) first, then dominated convergence for bounded Green and monotone convergence for stopped time. Uniform Markov inequality at time 2CN followed by iteration with the Markov property implies
\[
 \sup_{x,y}\Pr_x(H_y>uN)\le C'e^{-c'u}\quad(u\ge0).                            \tag{8}
\]
For any nonempty set A choose y∈A, then H_A≤H_y, so same bound. For cover of any prescribed j-point set A, union bound over points yields
\[
 \sup_x\Pr_x(C_A>uN)\le \min(1,C'j e^{-c'u}),\quad
 \sup_x\|C_A\|_{L^m}\le C_m N\log(j+1)\quad (m\ge1).                           \tag{9}
\]
Integrate tail split at const log(j+1); alternatively the excess above that cutoff has uniform exponential moment on N scale. Works for arbitrarily clustered A without separation.

Now fix j≥1, and consider deterministic sets A=A_ell with j points whose minimum pair distance tends to infinity. We claim
\[
 \frac{H_A}{gN}\Rightarrow {\rm Exp}(\text{rate }j)
 \quad\text{uniformly from starts at distance tending to infinity from A}.   \tag{10}
\]
First from stationarity: for each a∈A apply the same stopped Green identity, now to H_A. Before the hit no a is visited; initial uniform Green mean zero. Hence
\[
 E_\pi G_\ell(X_{H_A},a)=E_\pi H_A/N .
\]
Sum over a∈A. Because X_{H_A} belongs to A, (5) and the diagonal limit show the sum on left is \(g+o(1)\), uniformly. Therefore \(E_\pi H_A/(gN)\to1/j\).

To obtain the law from this mean, let K be the compression of positive generator \(I-P\) to \(B=A^c\) (Dirichlet killing at A), with uniform L² inner product. It is strictly positive, since zero-energy functions on connected torus are constant and zero on the nonempty A. Its eigenvalues \(0<\theta_1\le\theta_2\le\cdots\) satisfy \(\theta_2\ge c/\ell^2\) by min-max and the full spectral gap. For normalized vector \(v=1_B/\sqrt{\pi(B)}\), Rayleigh quotient is stationary cross-flux divided by \(\pi(B)\), at most \(\pi(A)/\pi(B)=j/(N-j)\) by reversibility. Hence \(\theta_1=O(1/N)\), simple for large ell, and squared coefficient of v on all secondary eigenspaces is \(O(\ell^2/N)=o(1)\), because their energy ≥c/ell². Let a_i denote these squared coefficients in eigenbasis. Stationary survival equals \(\pi(B)\sum_i a_i e^{-\theta_i t}\), and its integral equals \(E_\pi H_A\). Secondary contribution to the integral ≤\(\pi(B)/\theta_2=O(\ell^2)=o(N)\), principal coefficient \(\pi(B)a_1\to1\). Thus \(\theta_1 gN\to j\) from the mean, proving stationary Exp(j) convergence uniformly over separated sets. This is the familiar reversible exponential hitting mechanism, derived here explicitly.

For a start far from A, (6) makes probability of hit by \(m_\ell\) negligible, and law at \(m_\ell\) unconditionally is close in total variation to uniform. The probability of survival to \(m_\ell+t\) differs from stationary survival at t by at most that mixing error plus the early hit error, simply by omitting early-hit restriction then using Markov. Since \(m_\ell/(gN)\to0\), law (10) follows. Every approximation is uniform for fixed j and distances≥R_ell→∞; or equivalently any adverse sequence would contradict these uniform bounds. Higher moments converge as well by (8).

## 4. Final gaps, genuine independence and early tail

Belius Cor2.5 states that the last K+1 vertices to be hit are pairwise separated at distance of order ell, in the precise sense that for each fixed K, the limsup probability of pair distance≤δ ell tends to zero as δ↓0. In particular for deterministic R_ell→∞ with R_ell=o(ell), the probability that one pair is within R_ell tends to zero. This uses the source theorem as input, not a new claim.

At \(\sigma_k\) for fixed k≥1, the walk has just discovered the (k+1)st-last vertex, while the remaining k unvisited vertices are the last k. Thus on the high-probability separation event, both those k targets and the current location are mutually at distance ≥R_ell. The condition needed for (10) is measurable with respect to the actual history at \(\sigma_k\), because the set of unseen vertices and current location are known then; no conditioning on future discoveries is performed. The event of failure has probability o(1) by Belius. Strong Markov at \(\sigma_k\) and (10) show that the conditional law of \(\Delta_k/(gN)\) given the history there differs weakly from Exp(k) by o(1) uniformly on the good configurations. More explicitly, for each bounded continuous test function f, the conditional expected value converges in probability to its Exp(k) expectation. Boundedness makes the convergence L¹. For the chronological vector of gaps \(\Delta_K,\Delta_{K-1},...,\Delta_1\), preceding gaps are measurable at subsequent stage starts. Iterated conditioning on those starts proves factorization of limiting products of bounded continuous tests, which identifies independent exponential limits (3). Uniform higher moments via (8), conditioning stage by stage, give uniform integrability of any fixed product of powers by Hölder and establish mixed-moment convergence.

The difficult-looking early part of the source conjecture does not require a uniform estimate of order N/k for each individual gap; such an estimate for an arbitrary clustered unvisited set need not be true. Instead partition indices k>K into dyadic blocks
\[
 I_j=\{k:2^jK<k\le 2^{j+1}K,\ k\le N-1\},\quad j\ge0.
\]
For nonempty block, on arrival at the stage with its largest k, there are at most \(2^{j+1}K\) unvisited vertices. Time spent over the entire block is no larger than the time from that stopping time to visit all of this remaining set. By (9) and strong Markov, for every m≥1,
\[
 \left\|\sum_{k\in I_j}\Delta_k/N\right\|_{L^m}
 \le C_m \log(2^{j+1}K+1).
\]
The largest weight \(k^{1-\alpha}\) over block is ≤\((2^jK)^{1-\alpha}\) because α>1. Minkowski, including all finite nonempty blocks and bounding by the infinite sum, gives
\[
 \left\|\sum_{k>K} k^{1-\alpha}\Delta_k/(gN)\right\|_{L^m}
 \le C_{m,\alpha}\sum_{j\ge0}
 (2^jK)^{1-\alpha}\log(2^{j+1}K+1)
 \le C'_{m,\alpha}K^{1-\alpha}\log(K+1)\to0,                                  \tag{11}
\]
uniformly in N. This is the summable early-tail estimate, valid even when the unvisited set geometry is arbitrary. For smaller positive moments use Jensen. No spatial mixing assumption during early cover.

Finite-K convergence (3), tail (11), and convergence in every L^m of \(\sum E_k/k^\alpha\) by Minkowski prove (2). Standard truncation and uniform high moments establish convergence of all fixed moments; joint exponents use same finite vector and separately vanishing tails. Cumulants follow as polynomials in moments and the convergent independent exponential sum. This completes the deceleration theorem.

## Source scope and limits

The derivation rigorously gives all fixed α>1 in all d≥3 with actual source time change, not merely α=2,4 experiments. It does not establish the central limit or weighted centered limit for α<1, where early block weights do not sum by (11), nor replace the already-known α=1 result. Classical hitting identities, Belius fixed late point geometry, reversible exponential approximation, and exponential sum formulas are credited. No claim of lower dimension or new hardware/experiments. Candidate pending independent audit.

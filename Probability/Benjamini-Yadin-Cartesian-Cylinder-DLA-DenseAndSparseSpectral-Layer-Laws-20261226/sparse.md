# Sparse-to-dense layer-clock crossover for actual Cartesian-cylinder DLA: universal Rayleigh increments and sharp density

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [sparse-energy-audit.md](sparse-energy-audit.md), [probability-audit.md](probability-audit.md). Frozen pre-status SHA-256 cb04577cb01760e94e3ddec56b474f074ac578c511bef91261ee15f3606a36b5. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private candidate, 26 December 2026. Companion to complete/dense exact theorem (SHA256 b2e698e82e7e6d664465cc42e26b43da31ab6cca93605076673857c91a41b244). Same source, not another named-solve count. Benjamini–Yadin, *Diffusion Limited Aggregation on a Cylinder*, CMP279 (2008)187–223, arXiv:math/0701201v2, https://arxiv.org/pdf/math/0701201, §2.1 exact start at lowest empty layer and stop at external vertex boundary, Theorem4.2 density identity. The source's general fixed-degree Conjecture2.2 remains open. This result covers growing-degree spectrally homogeneous regular bases in a precise sublinear degree window, and removes the logarithmic loss in the dense leakage estimate. Exact source/model and ordinary current priority gate are in the parent; no independent first priority claim.

## 1. The theorem

Let G_n be connected finite simple d_n-regular graphs of size n→∞. Let λ be the combinatorial Laplacian eigenvalues on the orthogonal complement of constants. Suppose

\[
\gamma_n=d_n/n\to0,\qquad d_n/n^{3/5}\to\infty,\qquad
\epsilon_n=\max_{\lambda\ne0}|\lambda/d_n-1|\to0.
\tag{1}
\]

This is a sparse-dense crossover: degree diverges and is sublinear, but the nonconstant adjacency eigenvalues are o(d_n). The second assumption is a sufficient, not necessary or claimed optimal, threshold.

Set \(X_h=T_{h+1}-T_h\) for h≥1, and let \({\cal H}_h\) denote the full particle-index history through T_h. For any \(\gamma>0\), define ideal positive-integer layer clock \(Y_\gamma\) by

\[
\Pr(Y_\gamma\ge a)=\prod_{j=1}^{a-1}(1+\gamma j)^{-1}\quad(a=1,2,\ldots).
\tag{2}
\]
Define
\[
b_n=\epsilon_n+\frac1{d_n}+\frac{n^{3/2}}{d_n^{5/2}}\to0.
\]
Uniformly in all h and attainable histories through T_h, for every fixed integer r≥1,
\[
d_{\rm TV}(\mathcal L(X_h\mid{\cal H}_h),\mathcal L(Y_{\gamma_n}))
\le C b_n,
\quad
\left|E[(\sqrt{\gamma_n}X_h)^r\mid{\cal H}_h]
-E[(\sqrt{\gamma_n}Y_{\gamma_n})^r]\right|\le C_r b_n .
\tag{3}
\]
Consequently \(\sqrt{\gamma_n}X_h\) tends, uniformly conditionally, in distribution and all fixed moments to a Rayleigh variable R with
\[
\Pr(R>x)=e^{-x^2/2},\quad x\ge0,\qquad
E R=\sqrt{\pi/2},\quad \operatorname{Var}(R)=2-\pi/2.
\tag{4}
\]
Uniformly over deterministic starting layers h_n and for every fixed k, the k successive scaled increments converge jointly in law and moments to iid Rayleigh variables. TV convergence before scaling to k independent copies of the discrete ideal clock holds with error O_k(b_n). We make no TV convergence assertion from discrete variables to continuous Rayleigh.

Expectation and density:
\[
\sup_{m\ge2}\left|\frac{\sqrt{\gamma_n}(E T_m-1)}{m-1}
-\sqrt{\pi/2}\right|\to0,\qquad
\boxed{D(G_n)\sim\sqrt{\frac{\pi}{2 n d_n}}.}
\tag{5}
\]
The density is the source infinite cylinder density for each finite base, i.e. take m→∞ first at fixed n and then n→∞. These are particle-count first-arrival increments, not final individual layer populations on noncomplete bases.

For every m_n→∞,
\[
\frac{\sqrt{\gamma_n}\left(T_{m_n}-1-\sum_{h=1}^{m_n-1}
E[X_h\mid{\cal H}_h]\right)}
{\sqrt{m_n-1}}
\Rightarrow N(0,2-\pi/2).
\tag{6}
\]
This is an adaptive predictable-mean centered martingale CLT, not a claim of deterministic centering for arbitrary m_n.

## 2. Top trace, and sharper average leakage for all regular bases

Use the exact trace calculation from parent §2, briefly restated. At top occupied height h, A is the occupied coordinate set, a=|A|≥1. New particle starts uniformly at height h+1; only boundary there is A, none above. CT edges rate1 give the same jump chain as source discrete walk, with horizontal generator −L and independent vertical nearest-neighbor rate1 each direction until first descent into current top. Erasing upward excursions gives an effective trace Laplacian \(M=L+I-q(L)\), killed at independent rate1 downward, where \(q(s)=E e^{-s\tau}=(s+2-\sqrt{s^2+4s})/2\) and τ is the positive excursion return time. The chance \(u^0_G(A)\) of first descent before hitting A is
\[
u_G^0(A)=n^{-1}\mathbf1_{A^c}^T(I+M_{A^c,A^c})^{-1}\mathbf1_{A^c}.
\]
The zero complement case is interpreted as zero. On nonconstants all M eigenvalues belong to [s_-,s_+] with each equal to \(\lambda+1-q(\lambda)\) at corresponding L eigenvector. So principal inverse comparison gives
\[
\frac{1-a/n}{1+(s_+/n)a}\le u_G^0(A)\le
\frac{1-a/n}{1+(s_-/n)a}.
\tag{7}
\]
Under (1), for n large, \(s_\pm/d_n=1+O(\epsilon_n+1/d_n)\); in particular \(s_-\ge d_n/2\).

Important distinction: first descent may not immediately stick because of incomplete horizontal adjacency. We now prove sharper control for the unconditional single-particle update given any current cluster, rather than worst-case control given a particular landing coordinate. Let \(C=A\cup N_G(A)\), so \(|C|\ge d_n+1\). Every top site in C\A is a boundary; first descent cannot be into A because the site above it was already a boundary. From outside C, horizontal walk first reaches C at a site in C\A (outside C has no edge to A). Prior to that it may also stop at even earlier boundary due to occupied lower neighbors, which only helps. If no advance occurred before first descent, the chance of failing to add a top site before any subsequent vertical move is bounded, given landing x outside C, by
\[
P_x(E_2<\tau_C)\le2E_x\tau_C,\qquad E_2\sim{\rm Exp}(2)
\]
independent horizontal hitting time τ_C. If x∈C the actual update already stopped, contributing zero. Instead of taking sup_x, generate the full unrestricted walk until its first vertical descent from h+1 into h. This vertical time is a.s. finite and independent of free horizontal walk, whose initial distribution is uniform and which remains stationary. Hence its horizontal landing coordinate is uniform. The subset of paths whose actual particle has survived to first descent has landing subprobability dominated pointwise by uniform, regardless of current A or cluster. After descent strong Markov applies. Therefore actual update's discrepancy from the simpler first-stage advance / otherwise top-add rule is at most
\[
\delta_n \le 2E_{\mathrm{Unif}}\tau_C.
\tag{8}
\]
Here the probability is conditional only on the current cluster before launching the particle. We do not assert the same bound for arbitrary conditional landing coordinate; the stationary domination is essential.

Bound the uniform-start expectation using the L principal matrix on C^c. For every vector f on C^c extended by zero on C, normalized uniform inner product gives
\[
\langle f,Lf\rangle_\pi\ge\lambda_2 \operatorname{Var}_\pi(f)
\ge\lambda_2\frac{|C|}{n}\|f\|_{2,\pi}^2.
\]
The second inequality follows since \((\pi f)^2\le\pi(C^c)\|f\|_2^2\) by Cauchy–Schwarz. Thus \(L_{C^c,C^c}\succeq \lambda_2 |C| I/n\), and the mean hitting time vector from C^c equals \(L_{C^c,C^c}^{-1}\mathbf1\) (finite connected chain killed at nonempty C). Averaging yields
\[
E_{\mathrm{Unif}}\tau_C
=n^{-1}\mathbf1^T L_{C^c,C^c}^{-1}\mathbf1
\le\frac{n}{\lambda_2 |C|}\le\frac{n}{\lambda_2(d_n+1)}.
\tag{9}
\]
If C=V, hitting time is zero and result immediate. For h≥1 vertical rate2 at current top; h=0 initially full so no issue. Under (1), λ_2≥d_n/2 for all large n, thus a uniform error \(\delta_n=4n/d_n^2\) in (8) is valid (larger than1 for some small n is harmless but we use sufficiently large n). In particular \(\delta_n/\sqrt{\gamma_n}\le4n^{3/2}/d_n^{5/2}\to0\), exactly explaining sufficient threshold d_n≫n^{3/5}. This removes a log n that would result from naive worst-case mixing. It also sharpens the parent's dense graph leakage to O(1/n).

## 3. Uniform lower advancement and three-outcome approximation

For notational brevity write γ=d/n, ε=ε_n+1/d, δ=4n/d². Fix a current top count a (1≤a≤n), with full conditioning on all past particles. By (7) and s_-/n≥γ/2, the actual advance probability is at least
\[
v_a=\frac{(\gamma/2)a}{1+(\gamma/2)a}.
\tag{10}
\]
Indeed actual advance includes first-stage advance, whose probability is at least \(1-(1-a/n)/(1+(\gamma/2)a)\ge v_a\). A particle not advancing either adds one particle to the current top (growth), or adds to a deeper layer (stall). The stall probability is at most δ since first-stage hit above is advance and first descent would otherwise stop in the top except on event (8).

The ideal transition at load a has growth probability \(1/(1+\gamma a)\), advance complementary, and no stall. The total variation error between actual conditional three-category law and ideal is bounded by
\[
e_a\le C(\epsilon\gamma a +a/n +\delta).
\tag{11}
\]
To see this, compare first-stage failure probability to 1/(1+γa) via (7). Both bounds differ by at most \(a/n+C\epsilon\gamma a\), since s_\pm/n=γ(1+O(ε)) and denominators≥1. Turning a first-stage failure into a top-add is correct except with probability≤δ by §2, regardless of the eventual outcome after leakage. This proves (11). All estimates are conditional on any attainable cluster with occupied top size a, and no stochastic stationarity assumption on the cluster is used.

## 4. A uniform conditional tail for raw actual increments

We need bounds over arbitrarily many particle launches, since (11) by itself does not control moments of the full inter-arrival duration. Let J be the duration until the next advance from any currently occupied top (not necessarily count1), with full history conditioning and true particle choices.

For a fixed top count a, before any growth or advance, a stall preserves count but may change deeper cluster. At each step let probabilities be p_adv≥v_a, p_stall≤δ, and p_growth=1−p_adv−p_stall. Then
\[
p_{\rm growth}\le(1-v_a)(1-p_{\rm stall}).
\]
Thus probability that the first non-stall at that count is growth rather than advance is at most 1−v_a. To formalize, sum over possible number of preceding stalls: condition every time on the exact history, bound the probability of growth at its first nonstall by (1−v_a) times probability the first nonstall occurs there, and sum the disjoint events. There is no need for actual stall probabilities independent or constant. Uniform positive v_a for fixed n makes infinite stalls probability zero. At successive growth times, multiply these conditional upper bounds to see that the probability of achieving g≥1 top additions before advance, starting from any initial count≥1, is at most
\[
\prod_{a=1}^{g}(1+\gamma a/2)^{-1}.
\tag{12}
\]
If the requested count exceeds n, actual probability zero, which still satisfies this upper bound.

At a deterministic j trial horizon, introduce indicators of stall before advance and set them zero after advance. Each conditional success probability≤δ. By iterated conditioning, the chance that any given subset of s trial indices are all stalls is at most δ^s, so union bound over subsets gives probability of ≥j/2 stalls at most \(2^j\delta^{j/2}\le2^{-j}\) for δ sufficiently small (ceilings only improve). If J>j and fewer than j/2 stalls, at least floor(j/2) growths must have occurred. Use (12) to conclude that
\[
\Pr(J>j\mid\text{current history})\le
2^{-j}+\prod_{a=1}^{\lfloor j/2\rfloor}(1+\gamma a/2)^{-1}
\le C\exp[-c\min\{\gamma j^2,j\}]
\tag{13}
\]
for all j≥0, with absolute constants once n large, γ∈(0,1], δ≤1/16. The final inequality follows by keeping the last constant fraction of factors (for j≥8 they have a≥j/8 and there are ≥j/8), and \(\log(1+y)\ge c'\min(y,1)\). Bounded j can be absorbed into C. This proves a conditional tail estimate uniform even in arbitrary initial top count and deeper history. In particular for x≥1,
\[
\Pr(\sqrt\gamma J>x\mid\text{history})\le C'e^{-c' x}
\tag{14}
\]
because \(j=\lfloor x/\sqrt\gamma\rfloor\ge x/(2\sqrt\gamma)\) for x/√γ≥2, and the exponent in (13) ≥c x for x≥1, γ≤1; remaining bounded range can be absorbed into constants. Thus every scaled fixed moment of J is uniformly bounded. The ideal duration starting at any load≥1 has the same bound (set stall0, advancement at least v_a). For fixed n every layer eventually advances and T_h finite almost surely; this also follows already from (10) at a=1.

## 5. Full conditional coupling with ideal clock, quantitative total variation and moments

At T_h, actual top count=1. Couple its successive three-category outcomes to the ideal two-category process of (2) by maximal coupling at each matched trial as in parent. Use fresh seeds and sample actual labels consistently with conditional category. Stop coupled evolution at first discrepancy or simultaneous advance. Before discrepancy, if trial j is reached, the shared top count is a=j (all earlier matched outcomes must have been growths, since ideal has no stalls). Probability of reaching trial j with no earlier discrepancy and no advance is at most the ideal survival \(\Pr(Y_\gamma\ge j)\); this is bounded by \(C\exp[-c\min(\gamma j^2,j)]\) by the same product estimate, also for short j. At that trial, conditional discrepancy chance ≤C(\epsilonγj+j/n+δ) by (11). The estimate applies only while actual load j≤n; if ideal proceeds past n without discrepancy impossible because actual full top must advance. Extending nonnegative sums past n causes no problem.

Summing the first-discrepancy probabilities gives
\[
\Pr(\text{duration mismatch}\mid{\cal H}_h)
\le C \sum_{j\ge1}e^{-c\min(\gamma j^2,j)}
(\epsilon\gamma j+j/n+\delta)
\le C\left(\epsilon+\frac1{n\gamma}+\frac\delta{\sqrt\gamma}\right).
\tag{15}
\]
For clarity, for x=√γ j≥1, \(\min(\gamma j^2,j)\ge x\), so comparison with geometric or integral sums yields sums of the exponential bounded by C/√γ and sums with factor j bounded by C/γ; for x≤1 trivial finite counts yield the same. This gives the last inequality. Exactly \(n\gamma=d\), \(\epsilon=\epsilon_n+1/d\), \(\delta/\sqrt\gamma=4n^{3/2}/d^{5/2}\), proving first claim (3). This is a global hazard sum estimate over all trials, not just fixed scaled time windows.

For moment comparison fix integer r≥1. On matched no-discrepancy durations equal. After a discrepancy at trial j, run both processes forward with fresh independent correct transition seeds except that an already-advanced duration is finished. Conditional on the enlarged history through the discrepancy, remaining durations satisfy (14) uniformly since current top counts≥1 in either nonterminated process. Therefore the conditional expected sum of their scaled r-th powers is bounded by \(C_r(1+(\sqrt\gamma j)^r)\), using \((x+y)^r\le2^{r-1}(x^r+y^r)\). Multiply by first discrepancy probabilities as in (15). In the sum the extra polynomial factor in x=√γ j still gives bounds C_r/√γ and C_r/γ for the sums without/with j, since exponential in x dominates fixed polynomial. This proves second assertion (3). Conditional coupling is valid under arbitrary histories; no common comparison waiting time is incorrectly assumed independent of the actual history.

## 6. Rayleigh limit, scaled density, and martingale fluctuations

Ideal tail from (2) is
\[
\Pr(\sqrt\gamma Y_\gamma>x)=
\prod_{j=1}^{\lfloor x/\sqrt\gamma\rfloor}(1+\gamma j)^{-1}.
\]
For each fixed x≥0, as γ→0 and k=⌊x/√γ⌋,
\[
\sum_{j=1}^k\log(1+\gamma j)
=\gamma k(k+1)/2+O(\gamma^2 k^3)\to x^2/2 .
\]
At x=0 empty product1. This gives the continuous Rayleigh tail in (4). Factorial-like product bounds (13)–(14) for ideal process dominate every fixed scaled moment and allow DCT in tail-integral formula for real nonnegative variables. Rayleigh mean √(π/2) by Gaussian integral, second moment2 by substitution u=x²/2, variance 2−π/2>0.

By (3) conditional scaled distribution and fixed moments converge uniformly over attainable histories. For joint fixed windows, couple each successive actual increment conditionally to a fresh independent ideal variable by this same construction, restarting at its arrival stopping time; uniform conditional TV error O(b_n) gives joint error O_k(b_n) by union bound. Scaled independent ideal variables converge jointly to iid Rayleigh; joint moment convergence follows by Hölder/uniform bounds of higher moments from (14) and uniform integrability, or direct conditional expectation iteration. There is no claim of actual increment independence for fixed n.

Since T_1=1 and T_m=1+Σ_{h=1}^{m-1}X_h, conditional mean convergence yields first claim of (5) uniformly in m. **Credited Benjamini–Yadin Theorem4.2** for each fixed regular finite base says \(nD(G_n)=\lim_{m\to\infty}E T_m/m\). Therefore \(\sqrt\gamma nD(G_n)\to\sqrt{\pi/2}\), with \(\sqrt\gamma n=\sqrt{nd}\), exactly (5). No individual terminal load identification needed, nor an exchange of fixed-n long-cylinder and n→∞ limits. Initial layer zero excluded in definition just as source.

For m_n→∞, scaled martingale differences
\(Z_{n,h}=\sqrt{\gamma_n}(X_h-E[X_h\mid{\cal H}_h])\)
are adapted to next-layer filtration, with conditional variances tending uniformly to \(2-\pi/2\) by first and second moment convergence, and conditional third absolute moments uniformly bounded by (14). Thus normalized conditional quadratic variation converges to that constant and Lindeberg condition holds by Markov third-moment bound O(1/√m). Standard martingale triangular-array CLT gives (6). If one separately controls the predictable mean bias on the √m scale it could be replaced by deterministic Rayleigh mean centering, but no such all-m claim made.

## 7. Scope

This resolves a distinct growing-degree regime of actual DLA cylinder first-arrival scaling, with a genuine crossover from fixed dense degree proportion p (discrete universal law of parent) to vanishing proportion γ (Rayleigh continuous law and density ∼(nd)^−1/2). Sufficient d≫n^{3/5} assumption is explicit; no sharp degree threshold claim, no fixed-degree conjecture resolution, no complete geometric monotonicity under adding edges, and no equality with individual terminal layers. Classical source density, CT trace and probability inequalities credited. Ordinary current prior checks exact source as in parent; priority provisional.
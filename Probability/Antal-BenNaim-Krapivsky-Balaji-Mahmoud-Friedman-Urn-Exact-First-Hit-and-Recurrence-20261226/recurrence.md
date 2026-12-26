# Independent-coordinate Friedman-driven walks: rigorous recurrence and infinite expected first return in dimension two

**Review status:** Internally audited mathematics; original frozen source SHA256 `011a37f1d40ad81732ec31b5da80041fc0736fe498ebb13c6820c50b3cb9196e`. No external peer review or settled priority.

Internally audited companion to the one-dimensional Friedman manuscript (SHA d0c1914fb8851be3e180351c872e95f43de0fba4cdb46cfb30633a4b6b905a9a), 26 December 2026. Primary source S. Balaji, H. Mahmoud, *Urn-driven random walks*, Discrete Math. Theor. Comput. Sci. 28:2 #24 (2026), https://dmtcs.episciences.org/articles/18015/download, Thm4.1 and §5 pp9–10. They define a d-dimensional walk by d independent one-dimensional Friedman urn-driven walks at common discrete times, conjecture finite expected first return in d=1, and leave the kind of recurrence in d=2 inconclusive. Their proof of recurrence in d=1,2 invokes divergence of the sum of one-time return probabilities; that criterion for homogeneous Markov chains does not alone prove almost-sure recurrence in this time-inhomogeneous walk. We give an independent correct proof of the stated dimension classification and prove that the first return is almost surely finite but has infinite mean in d=2, indeed every strictly positive moment infinite. Use these literal recurrence/return-time statements, not a homogeneous-chain stationary positive/null recurrence classification. No accepted correction or priority claim.

Model is exactly the source: each coordinate begins with one white ball and draws white deterministically at the first step; adding the opposite color after each draw. At total urn size N=1+t, the urn differences \(D_N^{(i)}\) satisfy transitions (1) of the main manuscript, independent across coordinates at common time. Draw-count walk positions are \(X_t^{(i)}=1-D_{1+t}^{(i)}\), so return to origin means the vector D hits the fixed target \(\mathbf1\), not the vector 0. Each coordinate is balanced at total N=2. Only odd total count N can hit target because every coordinate difference has parity N. We prove the statements for this target without changing the initialization.

## 1. Uniform conditional local estimates

We use the exact independent-Bernoulli one-time count representation from main §3 (real nonpositive roots of the count polynomial) for any positive initial black/white composition at initial total M≥2. The representation is valid for arbitrary M, not just fixed M, because the root induction is algebraic at each step. If a coordinate starts D_M=e, let \(\mu_N=ED_N\), \(v_N=\operatorname{Var}(D_N)\), for N≥M. From the same exact moment recurrences,
\[
 \mu_N=(M-1)e/(N-1),\qquad
 v_{N+1}=(1-2/N)v_N+1-\mu_N^2/N^2,\quad v_M=0.
 \tag{1}
\]
To verify the variance recurrence, subtract the squared new mean \((1-1/N)^2\mu_N^2\) from the second-moment recursion; the difference of its coefficient and \(1-2/N\) is exactly −1/N². The Bernoulli sum representation has variance v_N/4.

Uniformly from |e|≤R√M with fixed R and M sufficiently large, \(1-\mu_N^2/N^2\ge1-R^2/M\ge1/2\) for all N≥M. By the exact product estimate of main §4 applied to (1), it follows that
\[
 c(N-M)\le v_N\le N-M,\quad N\ge M,
 \tag{2}
\]
with absolute c>0 (and v_M=0). The upper follows directly since 0≤1−2/N≤1; the lower follows summing last min(N−M, floor(N/2)) terms, whose accumulated homogeneous multipliers are uniformly bounded below, as in the main proof. In particular for N∈[2M,3M], the conditional variance is Θ(M), and the conditional mean is O_R(√M).

The characteristic-function proof of the Bernoulli local CLT from main §3 is uniform over all independent Bernoulli arrays whose total variance V→∞: each remainder is bounded by constant times the summand variance, and the modulus bound exp(−cVt²) is uniform. More explicitly it gives
\[
 \sup_{r\in\mathbb Z}\left|
 \sqrt V\,\Pr(B=r)-(2\pi)^{-1/2}
 e^{-(r-EB)^2/(2V)}\right|\to0
 \tag{3}
\]
uniformly as V→∞, by L¹ convergence of the scaled centered characteristic function and Fourier inversion. Here any shift of the Bernoulli sum is allowed. Also the exact upper \(\sup_r\Pr(B=r)\le C/\sqrt{1+V}\) holds at all variances, by its modulus integral. Hence for odd N∈[2M,3M] and |D_M|≤R√M,
\[
 \Pr(D_N=1\mid D_M)\ge c_R/\sqrt M
 \tag{4}
\]
uniformly for large M. The target B=(N+1)/2 is an integer and its standardized distance from the mean remains in a fixed compact set by (1),(2); the Gaussian minimum there is positive. Similarly starting from D_L=1 at odd L≥3, \(\mu_N≤1\) and the same variance lower for elapsed t=N−L≥0 gives
\[
 \Pr(D_{L+t}=1\mid D_L=1)\le C/\sqrt{1+t}.
 \tag{5}
\]
The same estimates hold componentwise given any vector start, since coordinate evolutions are conditionally independent. For fixed initial balanced total2 the main moments also yield \(\Pr(D_N=1)\le C/\sqrt N\) and \(E|D_N|^4\le CN^2\): the fourth central moment of an independent centered Bernoulli sum is ≤V+3V² by expanding independence (all terms with a singleton centered factor vanish), and each variance is O(N), mean of D initially zero. These fixed-start bounds require no uniformity in initial total.

## 2. Almost-sure recurrence in dimension two

Use disjoint time blocks M_j=4^j (starting at j≥1), and \(\mathcal F_j\) the full history through total M_j. For clarity begin in dimension two, writing vector D_N=(D_N^{(1)},D_N^{(2)}). Let E_j be the event of hitting target \(\mathbf1=(1,1)\) at one of the odd totals between 2M_j and 3M_j, entirely within the block (M_j,M_{j+1}). We show
\[
 \Pr(E_j\mid\mathcal F_j)\ge \frac{c_R}{\log M_j}
 \quad\text{if }|D_{M_j}|\le R\sqrt{M_j},
 \tag{6}
\]
for fixed R and all large j. On the indicated starting event, by independence and (4) the expected number of target visits at these odd times is at least a positive constant (there are order M_j possible times, each probability ≥c_R/M_j). On the other hand, after the first hit in the indicated interval, the conditional expected remaining count including that hit is at most
\[
 \sum_{t=0}^{M_j}C^2/(1+t)\le C'\log M_j,
\]
by (5) and the strong time-augmented Markov property. Multiplying by probability of at least one hit upper bounds the expected count. This proves (6).

Next, sufficiently typically scaled starts occur on positive asymptotic density of blocks almost surely. Write \(V_j=|D_{M_j}|^2/M_j\). The exact conditional second-moment recursion from main Eq9, at times M_j and 4M_j, gives
\[
 E(V_{j+1}\mid\mathcal F_j)\le a V_j+C,\quad a<1.
 \tag{7}
\]
Indeed each coordinate's second moment at N=4M equals \(N/3+(D_M^2-M/3)(M-2)(M-1)/[(N-2)(N-1)]\); division by N gives coefficient at most 1/4 times D_M²/M, as the fraction is ≤1. Thus a=1/4 suffices and C=2/3. Uniform \(E V_j^2\le C'\) follows from the fixed-start fourth moment in §1. The martingale differences
\[
 Z_{j+1}=V_{j+1}-E(V_{j+1}\mid\mathcal F_j)
\]
therefore have uniformly bounded second moments. The series \(\sum_{j\ge1}Z_{j+1}/j\) converges almost surely by square-summable variances and the martingale convergence theorem; Kronecker's lemma gives \(J^{-1}\sum_{j=1}^J Z_{j+1}\to0\) a.s. Sum (7) with the differences, telescoping V_{j+1}−V_j, to obtain
\[
 \limsup_{J\to\infty}J^{-1}\sum_{j=1}^J V_j\le C/(1-a)\quad\text{a.s.}
\]
Choose R so large that \(R^2>2C/(1-a)\). The set of j with V_j≤R² then has lower asymptotic density at least 1/2 almost surely, by counting the bad j in the empirical average. On every such path \(\sum_j j^{-1}{\bf1}_{V_j≤R²}=\infty\) by summation by parts for a positive-lower-density set. Since \(\log M_j=j\log4\), (6) implies \(\sum_j\Pr(E_j\mid\mathcal F_j)=\infty\) a.s. The conditional Borel–Cantelli lemma (E_j∈\(\mathcal F_{j+1}\)) now gives infinitely many E_j almost surely. Thus D visits target \(\mathbf1\) infinitely often, proving recurrence in the actual time-inhomogeneous source model, without the homogeneous Markov return-sum criterion.

The same reasoning proves the d=1 recurrence assertion: from good starts expected visits within the block are at least c_R√M by (4), after first hit expected remainder at most C√M by (5), so conditional hit probability is at least a positive constant, and empirical good-start density follows (7) with C=1/3. For d≥3 the fixed-start bound in §1 gives \(\sum_N\Pr(D_N=\mathbf1)<\infty\) by independence, so only finitely many returns almost surely by the first Borel–Cantelli lemma. This establishes the return-to-origin classification for the source's independent-coordinate model, and does not concern other multidimensional elephant walks with coupled coordinate choices.

## 3. Infinite expected first return in dimension two

We give a survival lower bound much stronger than needed: if T is the first positive-time return of the source's two-dimensional draw-count walk to the origin, then for every \(\alpha>0\) there exists \(c_\alpha>0\) with
\[
 \Pr(T>n)\ge c_\alpha n^{-\alpha}
 \quad\text{for all sufficiently large }n.
 \tag{8}
\]
Together with §2 this implies T is finite a.s. but all positive moments are infinite. The exact persistence asymptotic is not claimed.

First show a uniform block diffusion limit. Let M→∞ and consider a deterministic start at total M with \(D_M/\sqrt M\to x\in\mathbb R^2\). For t∈[1,4], the process \(D_{\lfloor Mt\rfloor}/\sqrt M\) converges weakly in Skorokhod space to
\[
 Y(t)=\frac{x+W((t^3-1)/3)}{t},
 \tag{9}
\]
where W is standard planar Brownian motion. To prove this, the vector \(L_N=(N-1)D_N\) is a martingale by (1). If a coordinate's next sign is ε∈{−1,1}, the martingale increment equals \(D_N+N\epsilon\), conditional mean zero and conditional variance \(N²-D_N²\). Cross-coordinate conditional covariances vanish by independence. Scale increments by \(M^{-3/2}\); each jump has magnitude at most C/\sqrt M over the block since |D_N|≤N. The diagonal predictable brackets converge uniformly in probability to \((t³-1)/3\): the deterministic sum \(M^{-3}\sum_{N=M}^{\lfloor Mt\rfloor-1}N²\) is a uniform Riemann sum, and the subtractive nonnegative sum \(M^{-3}\sum D_N²\) tends to zero in expectation uniformly in t, because from second moment recursion \(ED_N²\le D_M²+N-M=O(M)\) for these starts. The maximal jump bound supplies the conditional Lindeberg condition. The martingale functional CLT (continuous deterministic limiting bracket, no cross covariances) therefore gives the Brownian path with this clock for the scaled L martingale starting at \(x+o(1)\). Dividing by \((\lfloor Mt\rfloor-1)/M\) gives (9). Since its limit has continuous paths, convergence also holds for continuous-path functionals such as minimal norm and endpoint (e.g. via uniform convergence on a Skorokhod representation).

Choose any ε∈(0,1). We claim there are \(0<\delta<R<\infty\) and an M_0 such that uniformly over all allowed starts with
\[
 \delta\le|D_M|/\sqrt M\le R
\]
and M≥M_0, the event of no hit of target \(\mathbf1\) in the whole block (M,4M] and of ending again in the annulus
\[
 \delta\le|D_{4M}|/\sqrt{4M}\le R
\]
has conditional probability at least 1−ε. To see this, for the limit (9) with any |x|≥δ>0, planar Brownian motion does not hit the fixed point −x during any finite time interval. This standard fact follows from the logarithmic annulus harmonic function for planar Brownian motion: the probability of entering the disk of radius r about −x before leaving a fixed outer disk tends to zero as r↓0; letting the outer radius increase bounds every finite-time hitting probability. Thus the continuous norm of Y has positive minimum on [1,4] a.s. The endpoint normalized by √(4M) has limiting law \(Y(4)/2=(x+W(21))/8\). Its mean has norm ≤R/8; its covariance is (21/64)I. Choose R large so the probability of norm>R for this Gaussian is uniformly <ε/4 by the triangle inequality and Gaussian tail. Choose δ small so the probability of norm<δ is uniformly <ε/4 across all means (uniform Gaussian density bound times disk area). The endpoint annulus boundaries have zero probability. For any sequence of starts in that fixed annulus as M grows, extract a subsequence with normalized start converging to x in the same annulus. By (9) and the positive minimum, the probability of hitting the fixed unscaled target tends to zero: if a hit occurs then the minimum scaled norm is ≤√2/√M, and the limiting minimum is positive a.s. The endpoint annulus probability has liminf at least 1−ε/2. Sequential compactness therefore proves the claimed uniform bound 1−ε for all sufficiently large M (otherwise a violating sequence would contradict the limit). No claim that a discrete walk cannot hit an individual site based solely on finite-dimensional convergence; path tightness and continuous-limit point polarity are used explicitly.

Fix such M_0 and increase it to a sufficiently large even integer M_* so the annulus contains a feasible final lattice state with both coordinates' parity equal to M_*. There exists a finite trajectory of positive probability from the original initialization at total2 balancing every coordinate, avoiding target through total M_* and ending in the annulus. For example keep the first coordinate alternating 0,−1 thereafter, so it never equals 1, and choose the second coordinate to end at any feasible even integer in [δ√M_*,R√M_*] while making ±1 steps; since both urn colors remain positive, every prescribed finite ±1 sequence from the balanced initial state has positive probability unless an extreme with absent color is reached, which is impossible after the initial total2 balanced composition (counts never decrease). To construct the sequence simply take alternating steps for unused elapsed steps and then a run of positive increments to the desired value, with parity even and total steps enough. Hence a fixed such trajectory event has probability p_*>0.

Iterate the uniform block bound over M_*,4M_*,4²M_*,... using conditional time-augmented Markov property. On the fixed starting event, the walk avoids target through total 4^j M_* with probability at least p_*(1−ε)^j. Monotonicity of survival and the bounded ratio of successive endpoints yield \(\Pr(T>n)\ge c_\epsilon n^{-\beta}\) for all large n, where \(\beta=-\log(1-\epsilon)/\log4>0\); total-count time and elapsed draws differ by one only. For every α>0 choose ε so β<α, proving (8). In particular for any q>0 choose α<q and use \(E T^q\ge n^q\Pr(T>n)\to\infty\). This proves infinite mean and every positive moment despite almost-sure return.

## Scope

The source's d=2 recurrence type is now decided precisely in the stated independent-coordinate urn dynamics: a.s. return but infinite mean (and stronger infinite positive moments). The d=1 finite mean was proved in the main companion; the d≥3 origin is visited only finitely often a.s. These are statements about the actual time-dependent draw-count walk initialized with a single white ball per coordinate. They do not assert an invariant law or use homogeneous-chain terminology. Bertoin's ERW zero-count/tail results and other multidimensional ERW work involve either tie counts or different coordinate dynamics, and we credit them as adjacent; this two-dimensional proof directly treats the independent-coordinate shifted target in the Balaji–Mahmoud source. No exact two-dimensional first-return asymptotic, external acceptance or settled priority.

# All parameter windows of the weighted staircase-tableau diagonal profile: Gaussian, rare Gaussian, and Poisson limits

**Verification update (26 December 2026):** two independent internal mathematical audits passed. Original audited source SHA256 `d4cccb6e06fc6ef1112ed2db21e53ffde2c98b0a99a66bfe3cf3034a9caf26f8`; editorial status/credit only, proof unchanged. External validation and comprehensive priority provisional.

December 26 2026. Candidate, not externally reviewed or priority-settled. Primary P. Hitczenko and S. Janson, Weighted random staircase tableaux, CPC 23 (2014), 1114–1147, arXiv:1212.5498v1, https://arxiv.org/pdf/1212.5498. Their Theorem7.6 gives exact diagonal joint all-alpha probabilities, Cor7.7 pair covariance, Remark7.8 asks extending Barbour–Janson's alpha=beta=1 Gaussian process to general weights. Section11 identifies the alpha/beta tableau diagonal with stationary open symmetric exclusion (SSEP) at q=u=1, injection alpha and extraction beta, reverse column order; Corteel–Williams theorem credited. Fixed-weight stationary SSEP fluctuations are known in the exclusion literature, so we do not claim first resolution of that fixed-parameter Gaussian problem. The genuinely broader target is a full triangular-array phase diagram, including unequal arbitrary slow boundary rates, rare Brownian and rare Poisson spatial profiles, with an exact uniformly low-Hamming-error coupling to an injection of random permutation. Hitczenko–Lohss RSA2017 DOI10.1002/rsa.20665 proves independent Poisson counts on each fixed nonmain diagonal; different diagonals and growing distance from main are separate questions, not addressed here.

Direct source p27 (PDF index26) Theorem7.6, p28 Remark7.8 and Cor7.7, Section11 pp32–33 checked. Conventional exact source, weighted staircase tableau profile Gaussian, integer reciprocal weight permutation coupling, rare stationary SSEP Poisson profile searches found original papers and related SSEP stationary fluctuation literature, including A. Barbour and S. Janson EJP14 (2009), 2352–2370; classical open SSEP stationary fluctuation results and the slow symmetric boundary treatment SPA130(2020)4326–4357 DOI10.1016/j.spa.2019.12.006 (including various boundary regimes with fixed reservoir densities and common rate scaling) must be credited. No matching explicit all-asymmetric-array-and-rare spatial phase diagram found in these conventional searches. Exact source-ID repo search 1212.5498 zero. External specialized archives incomplete: priority provisional, no claim novelty of standard CLT, attraction or fixed SSEP fluctuation theorem.

## 1. Definitions and theorem

Let $\alpha_n,\beta_n\in(0,\infty]$ be arbitrary sequences and set $a_n=1/\alpha_n,b_n=1/\beta_n$, so $a_n,b_n\in[0,\infty)$, allowing the limits at infinity in HJ. For $n\ge3$, let $X_{n,j}$ indicate alpha in main diagonal column j, $j=1,\ldots,n$. Set
\[
 D_n=n-1+a_n+b_n,\quad p_{n,j}=(j-1+b_n)/D_n,\quad
 S_n(t)=\sum_{j\le\lfloor nt\rfloor}X_{n,j},\quad
 m_n(t)=\sum_{j\le\lfloor nt\rfloor}p_{n,j}.
\]
Use linear interpolation of both cumulative functions when convergence on $C[0,1]$ is stated. Exact centering avoids restrictions on rates of parameter convergence. A centered Gaussian process with kernel below is defined as the continuous law identified by tightness. The case of an exactly zero weight alpha or beta (not an infinity weight) is deterministic on the main diagonal unless both are zero, and is outside this finite-reciprocal family.

**A (finite reciprocal windows).** If $a_n/n\to A$, $b_n/n\to B$, with $A,B<\infty$, set $D=1+A+B$ and $p(x)=(x+B)/D$. Then $(S_n-m_n)/\sqrt n$ converges on $C[0,1]$ to a mean-zero Gaussian process with covariance
\[
 K(s,t)=\int_0^{s\wedge t}p(x)(1-p(x))\,dx
 -D^{-1}\int_0^s\int_0^t p(x\wedge y)(1-p(x\vee y))\,dx\,dy.
\tag{1}
\]
All fixed positive/infinite alpha,beta correspond to A=B=0 and yield a single universal Gaussian profile.

**B (very slow reciprocal windows, balanced).** If $(a_n+b_n)/n\to\infty$ and $b_n/(a_n+b_n)\to p_*\in(0,1)$ then $(S_n-m_n)/\sqrt n$ converges on $C[0,1]$ to $\sqrt{p_*(1-p_*)}$ times standard Brownian motion.

**C (very slow reciprocal windows, rare alpha).** Suppose $(a_n+b_n)/n\to\infty$ and $b_n/(a_n+b_n)\to0$. Put
\[
 r_n=m_n(1)=\frac{nb_n+n(n-1)/2}{D_n},\quad
 \theta_n=\frac{b_n}{b_n+(n-1)/2}.
\]
On any subsequence with $\theta_n\to\theta\in[0,1]$, set $G(t)=\theta t+(1-\theta)t^2$.
- If $r_n\to\infty$, $(S_n-m_n)/\sqrt{r_n}$ converges on $C[0,1]$ to $W(G(t))$ for standard Brownian motion $W$.
- If $r_n\to r<\infty$, the finite point measure $\sum_j X_{n,j}\delta_{j/n}$ converges weakly in law to a Poisson random measure on [0,1] with intensity $r(\theta+2(1-\theta)x)\,dx$. This includes the zero measure at $r=0$.

**D (rare beta).** If ratio tends1 instead, apply C to beta indicators in reversed column order, interchanging a and b (the reflection symmetry of staircase tableaux). This gives the same time-change/intensity in reversed coordinate.

These exhaust subsequential parameter limits, including oscillatory parameters via subsequences: either $(a_n+b_n)/n$ has a finite limit (refine to limits of each ratio), or diverges (refine the ratio to p_*); in rare case refine theta and r. No convergence asserted without convergence of relevant profile parameters.

## 2. Exact finite coupling to a random permutation

For fixed n omit subscripts on a,b,D,p. HJ Theorem7.6:
\[
 E\prod_{i=1}^k X_{j_i}=\prod_{i=1}^k\frac{j_i-i+b}{D-i+1},\quad
 1\le j_1<\cdots<j_k\le n.
\tag{2}
\]
At a=b=0 a vanishing numerator may coexist with denominator zero only at k=n; use the source limiting convention. We use k<n or direct coupling there. In particular Cor7.7 yields
\[
 \operatorname{Cov}(X_j,X_\ell)=-\frac{p_j(1-p_\ell)}{D-1},\qquad j<\ell.
\tag{3}
\]
If a,b are nonnegative integers with a+b≥1, D is an integer at least n. Take a uniform permutation π of [D], and set
\[
 X'_j=1\{\pi(j)\le j-1+b\},\quad1\le j\le n.
\tag{4}
\]
All thresholds are in [0,D]. For fixed selected rows sorted increasingly, their allowed value sets are nested. Reveal their images in increasing order; each of the previous i−1 successful images lies inside the next allowed set, so conditional success probability is (j_i−1+b−(i−1))/(D−(i−1)). Thus (4) has all joint success probabilities (2), and hence the same whole binary-vector distribution by finite inclusion–exclusion. This is an exact equality in law, not an independence model.

Now for arbitrary real a,b≥0 choose integer $\bar a=\max(1,\lceil a\rceil)$, $\bar b=\lfloor b\rfloor$, so $a\le\bar a\le a+1$, $b-1\le\bar b\le b$ and $\bar a+\bar b\ge1$. The lower-parameter-profile vector $\bar X$ at reciprocal weights $\bar a,\bar b$ is stochastically coordinatewise below the true X. Proof: reverse the column direction to use source SSEP, where alpha represents particle. Increasing reciprocal injection a weakens injection rate; decreasing reciprocal extraction b increases extraction rate. Standard monotone coupling: each edge-clock swaps the two endpoint states (symmetric rate1), an order-preserving operation; the injection clock sets edge site to1, extraction sets opposite site to0. Use common rates for both chains and extra injection only for upper chain, extra extraction only for lower. Starting ordered preserves order for all events. Finite positive boundary rates yield irreducible finite chains; taking long-time limits gives ordered stationary coupling. Zero reciprocal (infinite rate) is included by approximating positive reciprocals and taking finite-state distribution limits; HJ defines these profile limits, Section8 verifies uniqueness of profile limit if both reciprocals tend zero (top-left symbol ambiguity is not main diagonal for n≥2). To handle a coincident zero bound simply approximate both ordered reciprocals by same positive perturbation before passing to limit. Source SSEP mapping credited, not rediscovered.

Since the difference is coordinatewise nonnegative,
\[
 E\|X-\bar X\|_1=\sum_{j=1}^n(p_j-\bar p_j)\le\frac{C n}{n-2+a+b}.
\tag{5}
\]
Indeed along straight segment between parameters the denominator is at least $D-1$ and derivatives magnitudes are $(j-1+b)/D^2=p_j/D$ and $(1-p_j)/D$, each ≤1/D; total parameter adjustment ≤2. Consequently the sum is $O(1)$ uniformly in all a,b and n≥3, and tends to zero whenever $(a+b)/n\to\infty$. In particular the original and rounded profiles, centered by their own exact means, differ in sup norm by $O_P(1)$ uniformly (and in expected norm likewise). When the right side tends zero, even the uncentered binary vectors coincide with probability $1-o(1)$. Thus Gaussian limit proofs can be carried out for integer rounded parameters; exact covariance computations also apply to original, since rounding leaves all stated asymptotic parameters unchanged, and centering error ≤(5). Rare finite point-process limit is likewise unchanged.

## 3. Gaussian finite-dimensional distributions

For integer parameters, weighted sums of the form $\sum_{j=1}^n c_j X_j$ with bounded deterministic coefficients c_j are random permutation sums in (4): use the D×D array $a_{jv}=c_j1\{v\le j-1+b\}$ on j≤n, zero rows after n. Center row and column means and add grand mean, obtaining $\widetilde a_{jv}$ with zero row/column sums. These changes subtract exactly the expected sum along a permutation, because each row and column is used exactly once. Entries bounded by $4\max|c_j|$. Its variance is $\sigma^2=(D-1)^{-1}\sum\widetilde a_{jv}^2$ (classical direct permutation covariance formula). Bolthausen's combinatorial CLT with Berry–Esseen bound
\[
 \sup_x\left|\Pr\{\sigma^{-1}\sum_j\widetilde a_{j,\pi(j)}\le x\}-\Phi(x)\right|
 \le C(D\sigma^3)^{-1}\sum_{j,v}|\widetilde a_{jv}|^3
 \le C'\max|c_j|/\sigma
\tag{6}
\]
for $\sigma>0$ (Z. Wahrscheinlichkeitstheorie verw. Gebiete 66 (1984), 379–386, DOI10.1007/BF00533704, standard theorem, primary https://link.springer.com/content/pdf/10.1007/BF00533704.pdf). Thus any fixed linear combination with variance asymptotically positive times the divergent normalization squared tends to the indicated normal, and if its normalized variance vanishes it tends to zero by Chebyshev. Cramér–Wold gives Gaussian finite-dimensional laws. We now evaluate covariance limits with exact formula (3).

In A, $p_{n,j}$ converges uniformly to $p(j/n)$; diagonal terms divided by n converge to first integral in (1). Distinct-pair terms from (3), divided by n, are Riemann sum over rectangle without diagonal of $-n/(D_n-1)$ times $p(\min)(1-p(\max))$, giving second term. Interpolation changes centered values at a fixed point by at most 1, negligible. In B, $p_{n,j}$ tends uniformly to p_*, and distinct-pair contribution divided by n vanishes since $n/(D_n-1)\to0$, yielding Brownian covariance p_*(1-p_*) min(s,t).

In C, $\sup_j p_{n,j}\to0$, and cumulative mean exactly
\[
 m_n(t)=\frac{\lfloor nt\rfloor b_n+\lfloor nt\rfloor(\lfloor nt\rfloor-1)/2}{D_n},\quad
 m_n(t)/r_n\to G(t)
\tag{7}
\]
uniformly because floor errors divided by n tend0. Also $\max_j p_{n,j}\le2r_n/n$ (the average of a nonnegative arithmetic progression is at least half its largest value). Diagonal covariance contribution normalized by r_n tends G(min(s,t)), since sum p_j²≤(max p_j)r_n=o(r_n). Off-diagonal rectangle contribution in absolute value≤$2 n r_n/(D_n-1)=o(r_n)$ by summing (3) over ordered j<ℓ and ℓ>j. Thus exact time-changed Brownian covariance. In this rare divergent case use $\sqrt{r_n}$ in (6); in A/B use $\sqrt n$. Rounding changes means by $O(1)$ or less by (5), and the relevant asymptotic covariance formulas unchanged. Finite-dimensional convergence of original follows.

## 4. Uniform tightness, including sparse divergent regime

For any subset of indices I, let $Y=\sum_{j\in I}X_j$, $v=\sum_{j\in I}p_j(1-p_j)$. For the rounded integer law (4), nested allowed sets give by (2) the all-success intersection bound $\Pr(X_j=1,\ j\in J)\le\prod_{j\in J}p_j$: each factor $(A_i-(i-1))/(D-(i-1))\le A_i/D$. If fewer than i−1 values available, event zero. All-failure intersections obey corresponding product bound by revealing selected rows in decreasing order, so complementary allowed sets nested. Thus for every $t\ge0$, expand nonnegative products of $1+(e^t-1)X_j$ and of $1+(e^t-1)(1-X_j)$ to get both mgf bounds by independent Bernoulli variables with probabilities p_j and 1−p_j, respectively. For a centered independent Bernoulli B with probability p, and $|t|\le1$, Taylor and $|B-p|\le1$ give $E e^{t(B-p)}\le 1+(e/2)t^2p(1-p)\le e^{Ct^2p(1-p)}$. Therefore
\[
 E\cosh(t(Y-EY))\le e^{Ct^2v},\quad 0\le t\le1.
\]
Using $\cosh z-1\ge z^4/24$, choose $t=1$ for $v\le1$, $t=v^{-1/2}$ for $v\ge1$ to conclude
\[
 E|Y-EY|^4\le C(v+v^2).
\tag{8}
\]
This proof does not assume full negative association, only exact conjunction inequalities.

For A/B let time-grid n and scaling L_n=n. For C with r_n→∞ let L_n=r_n. In either case, for an interval containing m columns, $v\le C m L_n/n$ (dense trivial, rare by arithmetic-progression bound). Take K_n=floor L_n, for large n at least1 and ≤n (r_n≤n). Coarse grid column indices $j_i=\lfloor in/K_n\rfloor$, i=0,...,K_n. For i<k, length $m=j_k-j_i\le(n/K_n)(k-i)+1\le2(n/K_n)(k-i)$. By (8), fourth moment of normalized centered increment between coarse positions ≤$C((k-i)/K_n)^2$; indeed v≤C(k-i) and $L_n\asymp K_n$. Put linear interpolation of these coarse values at uniform times i/K_n. Fourth moment bound extends to arbitrary real s,t: on same grid interval use linear interpolation factor and $(K_n|s-t|)^4 K_n^{-2}\le |s-t|^2$; across intervals split into first partial, full-grid interior and last partial, apply Minkowski in L4 and the sum of up to three square-root lengths ≤√(3(t-s)). Kolmogorov tightness for continuous interpolants starting0 follows.

It remains to recover actual fine-grid cumulative path. In each coarse block the uncentered number of successes bounds any within-block variation since the cumulative process is monotone; its expected value ≤C (dense by block length bounded, rare by $\max p_j\le2r_n/n$). By (8) the uncentered block count fourth moment is bounded by C. The expected centering variation within the block is also ≤C. A union/Markov bound over K_n blocks shows their maximum divided by $\sqrt{L_n}$ tends0 (bound C K_n/L_n²→0 for any fixed tolerance). The fine-grid and coarse-grid interpolants therefore differ in sup norm by o_P(1); floor $|j_i/n-i/K_n|\le1/n$ only creates a possible neighboring fine-grid column at a coarse boundary, contributing ≤1 plus its mean, negligible after normalization. Thus all original rounded profiles tight in C[0,1]. Transfer (5) and finite-dimensional convergence finish A/B/C Gaussian proofs. The limiting continuous processes are uniquely determined by the displayed covariance; no assumption of independent increments in A. In B or C the covariance is that of the specified Brownian process.

## 5. Finite rare population: spatial Poisson limit

Under C, let $r_n\to r<\infty$; by (5) we can use rounded or original law, as their whole vectors differ with probability o(1). Below directly use (2) with all n-dependent parameters. For fixed k and sorted distinct j_i let $a_i=p_{j_i}$, $b_i=(j_i-i+b)/(D-i+1)$ (nonnegative because j_i≥i, b≥0; D≫n). Then $0\le b_i\le a_i$, and
\[
 0\le a_i-b_i=\frac{(i-1)(1-a_i)}{D-i+1}\le C_k/D.
\]
Telescoping $\prod a_i-\prod b_i$ gives upper bound $(C_k/D)\sum_\ell\prod_{i\ne\ell}a_i$. Summed over all sorted distinct k-tuples this is at most $C_k(n/D)(1+r_n)^{k-1}=o(1)$. For any continuous nonnegative f on [0,1], put $g_j=1-e^{-f(j/n)}$. The Laplace functional expands as
\[
 E e^{-\sum_j f(j/n)X_j}
 =\sum_{k=0}^n(-1)^k\sum_{j_1<\cdots<j_k}\prod_i g_{j_i}\,E\prod_i X_{j_i}.
\]
All terms of order k in absolute value bounded by $r_n^k/k!$ (success product bound, valid here a+b≫n). Thus dominated convergence over k. At fixed k replace expectations by $\prod a_i$ with o(1) error as just shown. Repeated-index contribution to the corresponding kth power of $\sum_j g_j p_j$ is ≤$C_k(\max p_j)(1+r_n)^{k-1}=o(1)$, since max p_j≤2r_n/n. By (7) weak mean measures converge to $r\,dG$, so kth term tends $(\int g(x)r\,dG(x))^k/k!$. Sum gives
\[
 \exp\{-r\int_0^1(1-e^{-f(x)})\,dG(x)\}.
\]
This is the Laplace functional of the claimed Poisson random measure, and on compact [0,1] tightness follows from bounded expected total count. Laplace uniqueness for finite point measures yields convergence. The reflected beta case exact symmetry. No condition on a_n,b_n growth beyond stated ratios.

## Scope and prior

Complete phase diagram for main diagonal binary profiles with arbitrary finite nonnegative reciprocal weights along subsequences, exact centering, positive/infinite original weights. Standard SSEP stationary Gaussian theorem and known fixed-weight case / common slow-boundary scalings are explicitly prior. The exact nested-permutation representation follows directly from HJ formula and uniform strong coupling from monotone SSEP; no novelty claimed for these general ingredients. Potential new contribution is the uniform rounding/coupling mechanism giving all unequal arrays, the explicit rare Gaussian time change and finite rare spatial Poisson limit (and their unified proof), not the fixed-parameter fluctuation theorem itself. Source nonmain-diagonal conjectures not addressed. No external originality, Lean, or peer-review claim; two independent cold mathematical audits passed.
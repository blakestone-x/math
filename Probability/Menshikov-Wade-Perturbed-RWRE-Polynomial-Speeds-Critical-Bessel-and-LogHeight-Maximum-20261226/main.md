# Quenched Bessel limits and exact power speed for the weakly perturbed simple random walk in random environment

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `80a6301b9bd8a93db10e3161c4ec9cc9188fac9a9ae485013159e12b36a61257`. No external peer review or settled priority. 

Independently internally audited mathematics; priority remains provisional, Dec 26 2026. Direct source M. V. Menshikov, A. R. Wade, *Logarithmic speeds for one-dimensional perturbed random walks in random environments*, Stochastic Processes and their Applications 118 (2008), 389–416, DOI10.1016/j.spa.2007.04.011, arXiv:math/0608697v2. Exact model §2.2 Eq(12)–(13), PDF index6, and open questions §2.3 last paragraph, index9 lines548–557: symmetric perturbation α>1/2 should be SRW-like; α>1 nonzero mean should be SRW-like; transient α<1 mean negative expected power t^{1/(1+α)}; α=1 behavior explicitly open. We establish quenched functional diffusive limits in the first two ranges, an exact almost-sure constant for the third, and precise recurrence/diffusion/maximal-speed classification at α=1. In non-diffusive α=1 positive-recurrent cases we also identify the stationary weights; at the null-recurrent critical boundary we give collapse at the diffusive scale, exact mean hitting order, and maximal log-speed, not a nondegenerate finer one-time law.

Prior related Menshikov–Wade *Random walk in random environment with asymptotically zero perturbation*, JEMS 8 (2006) 491–513, arXiv:math/0608696, Theorem3 already gives recurrence/transience of noncritical ranges and notes analogous higher odd moments. We credit that qualitative work and classical birth-death formulas, Lamperti theory and Alexander *Excursions and local limit theorems for Bessel-like random walks*, EJP16 (2011), pointwise deterministic inverse-linear drift framework. The present random drift coefficient does not converge pointwise after multiplying by n, so a direct deterministic Lamperti drift theorem does not yield our Bessel FCLT. The source itself uses hitting-time Lyapunov functions; we do not claim the hitting-time recursion as new. Exact internal repository ID math/0608697 searches found no result; conventional title/authors/critical scaling and exact power-constant queries found source and related recurrence paper, no exact later theorem. Current specialist priority remains provisional.

## The theorem

Use the exact source discrete-time Markov chain X_t on Z_+ with X_0=0 (any fixed starting site equally possible), probabilities p_n for a move left, q_n=1−p_n for a move right at n≥1, reflection by holding at 0 with p_0=q_0=1/2. Environment Y_n iid bounded [-1,1] with positive variance, mean μ. For all sufficiently large n,
\[
 p_n=1/2+Y_n n^{-\alpha},\quad q_n=1/2-Y_n n^{-\alpha},
\]
with the source's finite initial truncation for uniform ellipticity. All results are for almost every environment, then under its quenched path law.

1. If α>1, arbitrary μ, or if α>1/2 and μ=0 (in particular symmetric Y), then
\[
 (X_{\lfloor Nt\rfloor}/\sqrt N)_{t\ge0}\Longrightarrow (|B_t|)_{t\ge0}
\]
in local Skorohod topology, standard reflected Brownian motion from zero. This is stronger than the two source SRW-like predictions.
2. If μ<0 and 0<α<1, then quenched almost surely
\[
 \lim_{t\to\infty}\frac{X_t}{t^{1/(1+\alpha)}}=
 [-2\mu(1+\alpha)]^{1/(1+\alpha)}.
\]
This is the exact source power-speed conjecture with constant.
3. If α=1 let κ=4μ. The chain is transient iff κ<−1, positive recurrent iff κ>1, and null recurrent iff −1≤κ≤1. For κ<1 the same quenched functional limit is the standard Bessel process of dimension 1−κ>0 from zero. For κ≥1 and each fixed T,
\[
 \sup_{0\le t\le T}X_{\lfloor Nt\rfloor}/\sqrt N\longrightarrow0
\]
in quenched probability. If T_n is the first hit of n from zero, its exact expectation satisfies
\[
 E_\omega T_n\sim
 \begin{cases}
 n^2/(1-\kappa),&\kappa<1,\\
 n^2\log n,&\kappa=1,\\
 C_\omega n^{1+\kappa},&\kappa>1,
 \end{cases}
\]
where C_ω>0 is an explicit environment-dependent constant below. Moreover for all κ, quenched almost surely
\[
 \lim_{t\to\infty}\frac{\log(1+\max_{0\le j\le t}X_j)}{\log t}
 =\frac1{\max(2,1+\kappa)}.
\]
In positive recurrent case normalized invariant measure obeys π_n∼c_ω n^−κ. For κ=1 the chain is null recurrent with vanishing diffusive scale; this theorem does not identify its finer nondegenerate logarithmic height law. For κ>1 stationarity gives the ordinary unscaled limiting marginal distribution. No claim about symmetric critical α=1/2, or all asymptotic regimes in the parent Sinai-perturbation model (§2.1), which are different questions.

## 1. Exact scale and hitting-time corrector

Write V_0=0, \(V_n=\sum_{j=1}^n\log(p_j/q_j)\). Define reversible weights \(w_n=e^{-V_n}/q_n\) for n≥0 (so w_0=1/q_0) and conductance \(c_n=w_n q_n=e^{-V_n}\) across n,n+1. Indeed \(w_{n+1}p_{n+1}=e^{-V_{n+1}}p_{n+1}/q_{n+1}=e^{-V_n}\). Irreducible reflected birth-death chain is recurrent iff \(\sum_n 1/c_n=\sum_n e^{V_n}=\infty\), and positive recurrent iff \(\sum_n w_n<\infty\) (standard one-dimensional scale/gambler's ruin and detailed balance; the latter implies the former here).

Let e_n be the expected time from n to first hit n+1, finite because until then the chain is irreducible on a finite set with absorbing n+1 and uniform positive path probability. First-step equation gives e_0=1/q_0 and, for n≥1,
\[
 e_n=1/q_n+(p_n/q_n)e_{n-1}
 =e^{V_n}\sum_{j=0}^n e^{-V_j}/q_j. \tag{1}
\]
The equation uses strong Markov after a left step: it must hit n again before n+1, with expected time e_{n-1}+e_n. Define F(0)=0 and \(F(n)=\sum_{j=0}^{n-1} e_j=E_\omega T_n\) for n≥1 by successive hitting and strong Markov. It is strictly increasing, positive. The discrete generator \(\mathcal L=P-I\) satisfies at n≥1
\[
 \mathcal L F(n)=q_n e_n-p_n e_{n-1}=1,
\]
and at zero q_0 e_0=1. Consequently F(X_t)−t is an exact martingale, integrable at every finite time since |X_t|≤X_0+t. F(X_t) is a nonnegative submartingale. This corrector absorbs the random pointwise drift while preserving the needed scale.

## 2. Potential asymptotics and expected hit scales

For large n, Taylor expansion uniformly in bounded Y gives
\[
 \log(p_n/q_n)=4Y_n n^{-\alpha}+O(n^{-3\alpha}). \tag{2}
\]
For α>1 the series absolutely converges. For α>1/2, μ=0, the independent centered terms ΣY_n n^-α converge almost surely by summable variances and Kolmogorov convergence; the remainder absolutely converges since 3α>1. Thus \(V_n\to V_\infty\) finite in both first-range cases, and (1) with q_n→1/2 shows \(e_n\sim2n\), \(F(n)\sim n²\).

For α=1, centered series again converges and the deterministic harmonic sum minus log n tends a constant. Hence \(V_n=\kappa\log n+v_\omega+o(1)\) a.s. Let \(A_\omega=e^{v_\omega}>0\). The scale and weights in §1 give recurrence iff κ≥−1 and finite total invariant weight iff κ>1, since w_n∼2A_ω^{-1} n^-κ. This proves the exact recurrence classification, including both equality cases. For κ>1 normalization yields stationary π_n∼(2A_ω^{-1}/Σw_j)n^-κ and holding at 0 ensures aperiodic convergence to π.

For κ<1, (1) and the elementary power sum asymptotic give
\[
 \sum_{j=0}^n e^{-V_j}/q_j\sim\frac{2 A_\omega^{-1}}{1-\kappa}n^{1-\kappa},
 \quad e_n\sim\frac{2 n}{1-\kappa},\quad F(n)\sim\frac{n²}{1-\kappa}.
\]
For κ=1, \(e_n\sim2n\log n\) and \(F(n)\sim n²\log n\). For κ>1, write \(W_\omega=\sum_{j\ge0}w_j<\infty\); \(e_n\sim A_\omega W_\omega n^\kappa\) and \(F(n)\sim A_\omega W_\omega n^{1+\kappa}/(1+\kappa)\). These prove the exact hit-expectation statements.

For κ≥1, F(n)/n²→∞. Doob's nonnegative submartingale maximal inequality gives for fixed ε,T>0
\[
 P_\omega(\max_{j\le NT} X_j\ge\varepsilon\sqrt N)
 \le [F(X_0)+NT]/F(\lceil\varepsilon\sqrt N\rceil)\to0.
\]
This proves collapse at diffusive scale. At κ=1 a more explicit upper tightness scale for the maximum is √(N/log N), since F(K√(N/log N))~(K²/2)N for fixed K, giving limsup probability ≤2T/K². No matching distribution claim.

For all α=1 cases let d=max(2,1+κ), so F(n)=n^{d+o(1)}. At dyadic times t=2^l, for any ε>0 the probability \(\max_{j\le t}X_j\ge t^{1/d+\epsilon}\) is summable in l by Doob and F asymptotics. This gives the a.s. upper maximum log exponent. For dyadic target n=2^l, Markov and E T_n=F(n) (or ≤F(n) for any fixed start eventually below n) show \(\Pr(T_n>n^{d+\epsilon})\) summable, hence all sufficiently large dyadic n attained by that time. Monotonicity and interpolation between consecutive dyadic targets gives the lower maximum log exponent at all large t, since max at \(t\) is ≥the largest dyadic n with \(n^{d+\epsilon}\le t\). Intersect over rational ε↓0 to conclude.

## 3. A deterministic Bessel invariance principle from (1)

This step applies to any fixed uniformly elliptic environment with p_n,q_n→1/2 and e_n∼2n/δ where δ>0. Set \(G(n)=\delta F(n)\), so G(n)∼n², increments \(G(n+1)-G(n)=\delta e_n\sim2n\) and generator \(\mathcal L G=\delta\) everywhere. At n≥1 the conditional variance of one step ΔG is
\[
 a(n)=q_n(\delta e_n)^2+p_n(\delta e_{n-1})^2-\delta²\sim4 n²\sim4G(n).
\]
At zero use finite actual variance, and all finite sites are harmless. There are environment-specific constants \(C<\infty\) with ∀n,
\[
 a(n)\le C(1+G(n)),\qquad |\Delta G|\le C(1+\sqrt{G(n)}).
\]
These follow from the asymptotic bounds and finitely many exceptions. Define \(Z_N(t)=G(X_{\lfloor Nt\rfloor})/N\). It decomposes into deterministic drift δ floor(Nt)/N plus a square-integrable martingale with predictable bracket
\[
 \langle M_N\rangle_t=N^{-2}\sum_{j<\lfloor Nt\rfloor}a(X_j).
\]
Initial limit zero holds for fixed start.

Compact containment follows for each T via the nonnegative submartingale G(X_j), expectation G(X_0)+δ floor(NT), so P(sup_{t≤T}Z_N(t)>K)≤(G(X_0)/N+δ T)/K. On stopping at first Z_N>K, its overshoot and all its previous jumps are bounded by C_K(N^-1/2+N^-1). The stopped predictable bracket accrues at rate at most C_K per unit rescaled time (plus one lattice interval), because before crossing a(X_j)≤C(1+KN). The martingale conditional increment bound in squared mean, via optional bracket and bounded stopping horizon, gives Aldous tightness of the stopped processes, adding deterministic drift. With compact containment this proves full tightness; vanishing jumps on compacts give continuous subsequential limits.

For completeness identify the limit by martingale problem. Let φ be smooth compactly supported on R, restrict to [0,∞). On G(n)/N≤K, Taylor expansion of the one-step increment gives
\[
 N\,\mathbf E_\omega[\phi(G(X_{j+1})/N)-\phi(G(n)/N)\mid X_j=n]
 =\delta\phi'(G(n)/N)+\frac{a(n)+\delta²}{2N}\phi''(G(n)/N)+o(1),
\]
uniformly on this compact since third absolute scaled increment times N is O_K(N^-1/2). Also uniformly G(n)/N≤K,
\[
 a(n)/N-4 G(n)/N\longrightarrow0.
\]
To see uniformity, for n beyond any fixed n0 the relative error to G(n) is at most a prescribed ε by asymptotics, hence absolute ≤ε K; the finitely many smaller n give O(1/N). Send ε↓0. The discrete test-process martingales, stopped on compact range and with uniformly bounded rescaled generators, pass to any continuous subsequential limit in the usual compact-localized martingale problem (equivalently use bounded test functions supported in a compact: jump changes only within a vanishing enlargement, and expectation identities pass by weak convergence). Thus limit generator is
\[
 \delta\phi'(z)+2z\phi''(z),\quad z\ge0.
\]
The unique nonnegative diffusion from zero with this generator is squared Bessel of dimension δ, solving \(dZ_t=\delta dt+2\sqrt{Z_t}\,dB_t\). Existence and weak uniqueness are standard squared-Bessel diffusion theorem (or pathwise uniqueness by square-root Yamada–Watanabe condition and weak existence). No extra boundary condition is chosen: the same generator identity at n=0 enforces drift δ at 0, rather than artificially absorbing, and the martingale problem on nonnegative state space with these test functions has the stated unique solution.

Hence \(Z_N\Rightarrow BESQ^\delta\). Uniform on compact range, \(|X_{\lfloor Nt\rfloor}^2/N-Z_N(t)|\to0\) in probability, by G(n)∼n² and compact containment (finite n contribute O(1/N), large n relative error times bounded Z_N). Continuous square root and continuous limit give \(X_{\lfloor Nt\rfloor}/\sqrt N\Rightarrow BES^\delta\). For δ=1 standard BES is reflected |B|. For first theorem ranges use δ=1 via §2; for α=1, κ<1 use δ=1−κ. This proves the claimed quenched functional limits, including α=1 with κ=−1 where the discrete chain is recurrent but the Bessel dimension is exactly two. No contradiction arises because recurrence is not preserved by this scaling.

## 4. Exact hitting corrector in the outward polynomial regime

Now μ<0, 0<α<1. Put c=−4μ>0. We prove the deterministic environment asymptotic
\[
 e_n\sim \frac2c n^\alpha. \tag{3}
\]
Write the sum in (1) reversed:
\[
 e_n=\sum_{k=0}^n \frac1{q_{n-k}}\exp(V_n-V_{n-k}).
\]

**Local window.** For every fixed M<∞,
\[
 \max_{0\le k\le M n^\alpha}
 |V_n-V_{n-k}+c k n^{-\alpha}|\longrightarrow0\quad\text{a.s.} \tag{4}
\]
Indeed on these windows j/n→1 uniformly; deterministic mean of linear part differs from 4μ k n^-α by o(1), and total Taylor remainders are O_M(n^{-2α})→0. Centered linear part Σ_{j=n-k+1}^n4(Y_j−μ)j^-α consists independent bounded summands with total squared bound O_M(n^-α). Hoeffding gives probability at most 2exp(−c_{M,\epsilon} n^\alpha) for deviation ≥ε at any k in the window, and at most O(n) times this by union bound. These probabilities are summable for every α>0; Borel–Cantelli over integer M and rational ε proves (4).

**Uniform remote control.** For n large and \(n^\alpha\le k\le n/2\), the mean linear part is \(-c\sum_{j=n-k+1}^n j^{-\alpha}\le-c k n^{-\alpha}\), and remainders ≤C k n^-3α=o(k n^-α). Hoeffding bounds the probability that centered fluctuation exceeds (c/4)k n^-α by exp(−c' k) because all j≥n/2 and variance-bound sum O(k n^-2α). Union over these k gives a summable bound O(n exp(−c' n^\alpha)); so eventually almost surely
\[
 V_n-V_{n-k}\le-(c/2)k n^{-\alpha}\quad(n^\alpha\le k\le n/2). \tag{5}
\]
Also the global expansion
\[
 V_n=-c n^{1-\alpha}/(1-\alpha)+o(n^{1-\alpha})
\]
holds almost surely. The deterministic remainder Σj^-3α is o(n^{1−α}) (including harmonic and summable cases), and weighted centered linear sum has squared-bound total O(1+n^{1−2α}+log n), so Hoeffding at threshold ε n^{1−α} gives summable exp(−c_\epsilon n^b) for some b>0, for every fixed α<1 (log factors harmless). Thus for k>n/2 we have uniformly \(V_n-V_{n-k}\le-c'' n^{1-\alpha}\) for some c''>0. Indeed the global asymptotic error is uniform for indices m between a fixed threshold and n/2 when measured relative n^{1−α}; choose its relative error smaller than the strict deterministic gap between n and n/2, and absorb finitely many smaller m.

By uniform ellipticity, (5) bounds the tail of e_n/n^α from k≥M n^α up to n/2 by \(C n^{-\alpha}\sum_{k\ge M n^\alpha}e^{-(c/2)k/n^\alpha}\le C'e^{-cM/2}\) for M≥1. The remaining n/2 terms are negligible by the global bound. On k≤M n^α, (4) and q_{n-k}→1/2 uniformly turn the scaled sum into \(2\int_0^M e^{-cx}dx\). Let M→∞, proving (3).

Summing (3), with 2/c=1/(−2μ), gives
\[
 F(n)\sim \frac{n^{1+\alpha}}{-2\mu(1+\alpha)}. \tag{6}
\]
In particular the scale sum Σ e^{V_n} is finite, so this regime is transient as known prior.

## 5. Exact quenched strong speed

We have the exact martingale \(M_t=F(X_t)-F(X_0)-t\); its conditional step variance is bounded by \(C(1+X_t)^{2\alpha}\) using (3), including finitely many states. First, by Doob and (6), along dyadic t_l=2^l, for any ε>0
\[
 P_\omega\big(\max_{j\le t_l}X_j> t_l^{(1+\epsilon)/(1+\alpha)}\big)\le C_\omega t_l^{-\epsilon}
\]
for sufficiently large l. This is summable; thus such upper bounds hold eventually a.s. Choose ε>0 so that \(2\alpha(1+\epsilon)/(1+\alpha)<1\), possible precisely because α<1.

For each l stop the martingale upon first X_j exceeding \(R_l=t_l^{(1+\epsilon)/(1+\alpha)}\). Its bracket up to t_l is deterministically ≤C_\omega t_l(1+R_l)^{2α}. By L² martingale maximal inequality, for every fixed η>0,
\[
 P_\omega\left(\max_{j\le t_l}|M_{j\wedge\sigma_l}|>\eta t_l\right)
 \le C_{\omega,\eta} t_l^{\,2\alpha(1+\epsilon)/(1+\alpha)-1},
\]
summable geometrically. Together with the previous eventual non-crossing, Borel–Cantelli and countable η↓0 give max_{j≤t_l}|M_j|/t_l→0 a.s. Dyadic interpolation yields M_t/t→0 for all integer t. Thus \(F(X_t)/t\to1\) a.s.; strict increasing diverging F and (6) give X_t→∞ and invert the asymptotic to obtain the exact constant of theorem 2. No quenched-to-annealed interchange is used.

This completes all the specific weak-perturbation speed predictions and α=1 recurrence/diffusive-scale/maximal log-speed behavior described in the statement, with finer critical marginal law explicitly not claimed. No solver or numerical fit needed, proof uses elementary one-dimensional environment concentration and a standard diffusion martingale problem.

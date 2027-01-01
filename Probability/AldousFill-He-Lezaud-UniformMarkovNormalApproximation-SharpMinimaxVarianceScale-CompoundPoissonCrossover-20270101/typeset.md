# The sharp missing scale in uniform normal approximation for reversible Markov chains

## A minimax refinement of the negative answer to Aldous–Fill Open Problem 4.30

Blake Stone — January 1, 2027

### Abstract

Aldous and Fill asked whether bounded standardized observables on finite reversible continuous-time chains admit a uniform normal approximation controlled only by the relaxation time and observation time. He (December 2026) has already answered negatively, even for a balanced sign observable on four states. We determine the sharp minimax order after adding the missing asymptotic variance parameter: if \(h=\gamma\sigma\sqrt t/\|g\|_\infty\), where \(\gamma\) is the spectral gap and \(\sigma^2\) the additive asymptotic variance rate, the worst-case Kolmogorov error over \(h\ge H\) is exactly of order \(\min(1,H^{-1})\). The upper bound is the classical continuous-time Berry–Esseen theorem of Lezaud; our new lower bound already holds for balanced signs on three states. More generally, this three-state family has an exact two-parameter rare-window limit: the standardized integral converges to the independent sum of a scaled centered compound Poisson variable with exponential marks and a Gaussian, with explicit variance weights. At the small-window boundary the rare component collapses while retaining positive asymptotic variance; at large observation windows the law becomes Gaussian. This gives precise quantitative and distributional information beyond the known negative solution, not a new first resolution of the original question.

## 1. Historical question and the corrected minimax theorem

Let \(X\) be a stationary irreducible finite continuous-time Markov chain with generator \(Q\), reversible under \(\pi\). Its relaxation time is \(\tau=1/\gamma\), where \(\gamma>0\) is the smallest positive eigenvalue of \(-Q\) in \(L^2(\pi)\). Let \(g\) be a real observable with \(\pi g=0,\ \pi(g^2)=1\), and let
\[
b=\|g\|_\infty,\qquad S_t=\int_0^t g(X_u)\,du,\qquad
\sigma^2=\lim_{T\to\infty}\frac{\operatorname{Var}_\pi(S_T)}T
=2\langle g,(-Q)^{-1}g\rangle_\pi>0 .
\tag{1}
\]
The inverse in (1) acts on centered functions. The last identity follows by integrating the stationary covariance and applying the spectral theorem on the finite state space. All limits defining \(\sigma^2\) are taken with the particular chain and observable fixed. Define \(Z_t=S_t/(\sigma\sqrt t)\) and write \(\Phi\) for the standard normal distribution function.

The 1994 chapter of Aldous and Fill [AF, §4.4.1, printed p.137] explicitly asks in Open Problem 4.30 whether
\[
d_K(Z_t,\Phi)=\sup_x|\mathbb P(Z_t\le x)-\Phi(x)|
   \le\psi(b,\gamma t),\qquad \lim_{s\to\infty}\psi(b,s)=0
\tag{2}
\]
for every fixed \(b\), uniformly over such chains and observables. He [H, Theorem 1 and Corollary 2] already disproved (2) in December 2026 using a four-state product process with a rapidly refreshed sign and a rarely occupied state that carries most of the asymptotic variance. In fact He proves error tending to \(1/2\) at arbitrary fixed observation ratio when \(b=1\) and also along growing observation ratios. We explicitly credit this exact prior result and do not claim the first counterexample to (2).

Our new theorem identifies the minimax rate with the missing variance dependence, which is the scale present in Lezaud's earlier bound [L, Theorem 3.1]. Put
\[
h=\frac{\gamma\sigma\sqrt t}{b}
  =\sqrt{\frac{\gamma\sigma^2}{b^2}\,\gamma t}.
\tag{3}
\]
For \(H>0\), let \(D(H)\) be the supremum of \(d_K(Z_t,\Phi)\) over all chains and observables above and all positive times with \(h\ge H\). Define \(D_3(H)\) by restricting to three-state chains, \(\gamma=1\), and balanced sign observables \(g\in\{-1,1\}\) (\(b=1\) exactly).

**Theorem 1 (sharp minimax corrected scale).** There are absolute constants \(0<c<C<\infty\) such that for every \(H>0\),
\[
c\min(1,H^{-1})\le D_3(H)\le D(H)\le C\min(1,H^{-1}).
\tag{4}
\]
In particular \(h\to\infty\) is a sufficient universal uniform normal-approximation condition, and its rate \(h^{-1}\) is optimal in the precise minimax sense (4). This does not assert that \(h\to\infty\) is necessary for every individual sequence of chains (irrelevant slow modes may make \(\gamma\) very small while the observable is fast and Gaussian). The claim is uniform worst-case necessity and rate.

Quantitatively the prior upper theorem gives
\[
d_K(Z_t,\Phi)\le \min\left(1,\frac{26}{h}+\frac{e^{-h^2/2}}{\pi}\right).
\tag{5}
\]
The new lower bound will be proved below with a fixed balanced sign, so no growth of \(b\), state-space size, or reciprocal gap is needed.

## 2. The prior upper estimate

Lezaud [L, Theorem 3.1, Eq. (3.1), pp.192–194] gives for a finite irreducible reversible continuous-time process, a bounded centered observable, and an initial distribution with \(L^2(\pi)\)-density norm \(N_q\), the bound
\[
d_K(Z_t,\Phi)\le
   N_q\frac{26\,\|g\|_\infty}{\gamma\sigma\sqrt t}
  +\frac{N_q}{\pi}e^{-\gamma t}.
\tag{6}
\]
Here \(\sigma\) means the asymptotic standard deviation; the normalization is exactly that of (1)–(2), not a discrete-time spectral gap or finite-time variance. Since our start is stationary, \(N_q=1\). By (1) and \(\pi(g^2)=1\),
\[
\gamma\sigma^2\le2,\qquad b\ge1,\qquad h^2\le2\gamma t.
\]
Insert this in (6) and cap by one to obtain (5), and then the upper estimate of (4). This upper bound is not claimed as new.

## 3. A reversible three-state family with an exactly balanced sign

For \(0<p<1/2\) and \(M\ge1\), take states \(r,+,-\) with stationary probabilities
\[
\pi_r=p,\qquad \pi_+=\tfrac12-p,\qquad \pi_-=\tfrac12.
\tag{7}
\]
Write
\[
\alpha_+=\frac{1/2-p}{1-p},\quad
\alpha_-=\frac{1/2}{1-p},\quad
\mu=\alpha_+-\alpha_-=-\frac{p}{1-p}.
\]
The generator has the following transitions:
\[
q(r,\pm)=(1-p)\alpha_\pm,\qquad q(\pm,r)=p,\qquad
q(+,-)=M\alpha_-,\quad q(-,+)=M\alpha_+ .
\tag{8}
\]
The diagonal entries make row sums zero. All off-diagonal entries are positive. Detailed balance follows directly from \(\pi_\pm=(1-p)\alpha_\pm\); hence the chain is reversible and irreducible.

Use the observable \(g(r)=g(+)=1,\ g(-)=-1\). By (7) it is exactly balanced: \(\pi g=0,\ \pi(g^2)=b=1\). Let \(B=\mathbf1_{\{r\}}\), which evolves by itself as the two-state rare indicator with transition rates \(0\to1\) equal to \(p\) and \(1\to0\) equal to \(1-p\). The orthogonal centered decomposition is
\[
g=f+k,\qquad f=\frac{B-p}{1-p},\quad
k(r)=0,\quad k(\pm)=\pm1-\mu.
\tag{9}
\]
The function \(f\) is an eigenfunction of \(-Q\) at rate one, and \(k\) is an eigenfunction at rate \(M+p\). Indeed the conditional sign mean of \(k\) on the common class is zero, so the rate-\(M\) refresh and rate-\(p\) removal kill \(k\) at their combined rate; its derivative at \(r\) is zero by the same mean. Their squared norms are
\[
v_s=\|f\|_\pi^2=\frac{p}{1-p},\qquad
v_f=\|k\|_\pi^2=\frac{1-2p}{1-p}.
\]
They are nonzero when \(0<p<1/2\); together with constants they span the three-dimensional function space. Thus
\[
\gamma=1,\qquad
\sigma^2=2\left(\frac p{1-p}+\frac{1-2p}{(1-p)(M+p)}\right).
\tag{10}
\]
This exact identity will allow the rare and Gaussian parts to be weighted correctly.

## 4. The exact two-parameter triangular-array phase

For each member of this family take the stationary start. Consider a sequence \(p\downarrow0,\ t\to\infty,\ M\ge1\) with
\[
pt\longrightarrow\lambda\in[0,\infty],\qquad
pM\longrightarrow\beta\in[0,\infty].
\tag{11}
\]
For \(0<\lambda<\infty\), define the centered, standardized compound Poisson variable
\[
C_\lambda=\frac{\sum_{j=1}^{N_\lambda}E_j-\lambda}{\sqrt{2\lambda}},
\tag{12}
\]
where \(N_\lambda\) is Poisson with mean \(\lambda\), and the \(E_j\) are independent mean-one exponential variables, independent also of \(N_\lambda\). Its mean is zero and variance one, because the compound Poisson mean and variance are \(\lambda\) and \(2\lambda\). Define \(C_0=0\), meaning a point mass at zero (it no longer retains variance one), and let \(C_\infty\) denote an independent standard normal. Let \(G\) be a standard normal independent of \(C_\lambda\). Define
\[
w_s(\beta)=\sqrt{\frac{\beta}{1+\beta}},\qquad
w_f(\beta)=\sqrt{\frac1{1+\beta}},
\]
with continuous endpoint interpretations at \(\beta=\infty\).

**Theorem 2 (complete rare-window limiting distribution).** Under (11),
\[
Z_t\ \Rightarrow\ w_s(\beta)C_\lambda+w_f(\beta)G.
\tag{13}
\]
In the regime \(\lambda=\infty\), the right side is standard normal. For \(\lambda=0\) the law is Gaussian with variance \(1/(1+\beta)\), interpreted as a point mass at zero when \(\beta=\infty\). For \(0<\lambda<\infty,\ \beta>0\), it is non-Gaussian; at \(\beta=\infty\) it has an atom of mass \(e^{-\lambda}\). When \(\beta=0\), it is standard normal regardless of \(\lambda\). These are distributional statements for the explicit three-state family, not a classification of all sequences of reversible chains.

For every limiting law in (13), the Kolmogorov error converges to its Kolmogorov distance from the standard normal. This remains true even at the atomic limiting laws: the target normal CDF is fixed and uniformly continuous. Explicitly, weak convergence implies convergence to zero in Lévy distance, so for any \(\eta>0\) and all late indices the CDFs \(F_j,F\) satisfy \(F(x-\eta)-\eta\le F_j(x)\le F(x+\eta)+\eta\), and the reverse inequalities with \(F,F_j\) interchanged. Taking the supremum of their differences from \(\Phi(x)\) and using uniform continuity of \(\Phi\) proves \(|d_K(F_j,\Phi)-d_K(F,\Phi)|\le\eta+\sup_x|\Phi(x+\eta)-\Phi(x)|\to0\). In particular at a pure compound Poisson limit the limiting error is at least \(e^{-\lambda}/2\), and at point-mass collapse it equals \(1/2\).

### 4.1. Rare occupancy integral

Set \(U_t=\int_0^t B_s\,ds\). For \(pt\to\lambda<\infty\), the stationary probability of initially being rare is \(p\to0\). Start in the common class for the following coupling; removing the initial-rare event changes probabilities by at most \(p\).

Propose arrivals at the points of a Poisson process of rate \(p\) on \([0,t]\), attaching independent exponential marks of rate \(1-p\). Accept an arrival exactly if the rare indicator is currently zero, occupy the rare class for its marked duration, then return to zero. While a rare interval lasts, further proposals are ignored. This realizes the two-state indicator with the rates in (8), because while in class zero the next proposal arrives at rate \(p\), and the accepted duration has independent exponential law with rate \(1-p\).

The probability that an arrival lies inside the mark-length interval of any earlier proposal is at most the expected number of such ordered pairs. Campbell's formula, or conditioning on the earlier location and duration, bounds it by
\[
p^2\int_0^t\int_s^t e^{-(1-p)(u-s)}\,du\,ds
 \le p^2t/(1-p).
\tag{14}
\]
Similarly the expected number of proposals whose marks extend past \(t\) is at most
\[
p\int_0^t e^{-(1-p)(t-s)}\,ds\le p/(1-p).
\tag{15}
\]
Both bounds tend to zero when \(pt\) is bounded. Except on these events, every proposal is accepted, finishes before \(t\), and the occupation integral is the sum of all its marks. For \(pt\to\lambda\in(0,\infty)\), the number of proposals converges to \(\mathrm{Pois}(\lambda)\) and the independent marks converge to mean-one exponentials (for example scale each by \(1-p\) to have the same exponential law). Hence
\[
U_t\Rightarrow \sum_{j=1}^{N_\lambda}E_j,\qquad
C_{p,t}:=\frac{U_t-pt}{\sqrt{2p(1-p)t}}\Rightarrow C_\lambda .
\tag{16}
\]
For \(pt\to0\), the probability of any rare visit is at most \(p+pt\). On no visit \(U_t=0\), so \(C_{p,t}=-\sqrt{pt/[2(1-p)]}\to0\). Thus \(C_{p,t}\to0\) in probability, proving (16) also for \(\lambda=0\) with the declared meaning of \(C_0\). For future use \(U_t=O_{\mathbb P}(1)\) whenever \(pt\) stays bounded (alternatively \(E U_t=pt\) under stationarity).

### 4.2. Common sign fluctuations and independence

We now rigorously decouple the fast contribution in (9). Use the same realized rare-indicator process \(B\), independent of a stationary sign-refresh process \(Y\in\{+1,-1\}\) resampled at rate \(M\) from \((\alpha_+,\alpha_-)\). Drive the common-class sign of the actual chain with the same Poisson refresh times and marks as \(Y\). When a rare interval ends, draw the actual common sign independently from \((\alpha_+,\alpha_-)\), as stipulated by (8). If the chain starts common, take its sign equal to \(Y_0\); if it starts rare, no initial sign is needed. This construction is stationary for the actual chain: \(B_0\sim\mathrm{Bernoulli}(p)\), and conditional on starting common the initial sign has law \(\alpha\), exactly (7). The sign draws, common clocks and rare-indicator clocks are independent except for the specified coupling with \(Y\).

Let
\[
A_t=\int_0^t (Y_s-\mu)\,ds,\qquad
K_t=\int_0^t k(X_s)\,ds.
\]
We estimate \(K_t-A_t\) as the sum of two errors. First, \(k\) vanishes on rare intervals, so remove \(\int_{\{B_s=1\}}(Y_s-\mu)\,ds\). Conditional on \(B\), this has mean zero and variance at most \(2(1-\mu^2)U_t/M\). Indeed the stationary covariance of \(Y-\mu\) is \((1-\mu^2)e^{-M|u-v|}\), and its double integral over any measurable time set of length \(U_t\) is at most \(2U_t/M\). The bound after expectation is \(2pt/M=O(1/M)\) when \(pt\) is bounded.

Second, during a common interval after each rare-to-common return, the actual sign and \(Y\) may differ until the next shared refresh clock, after which they agree until a new rare interruption. The total absolute integral of the discrepancy is bounded by twice the sum over returns of time from the return to the next refresh (we may ignore truncation at a new rare interval or at \(t\)). The number of returns is bounded by one plus the number of rate-\(p\) proposals up to \(t\), a random bound independent of the sign-refresh process. Conditional on the rare path each waiting time to the next sign refresh has expectation \(1/M\); no independence between overlapping waits is needed. Their summed expected contribution is at most \(2(1+pt)/M\). This gives
\[
K_t-A_t=O_{L^2}(M^{-1/2})+O_{L^1}(M^{-1})
\quad\text{when }pt\text{ stays bounded},
\tag{17}
\]
meaning a sum of two terms with those norm bounds. In particular, by (10),
\[
\frac{K_t-A_t}{\sigma\sqrt t}\longrightarrow0
\quad\text{in probability}.
\tag{18}
\]
For the first norm divide by \(\sigma\sqrt t\), using \(\sigma^2 \ge c/M\) for sufficiently small \(p\) and \(M\ge1\), so the squared bound is \(C/t\). For the second the ratio is at most \(C/\sqrt{Mt}\). This works also when \(M\) stays bounded; it does not assume the limiting ratio \(\beta>0\).

The process \(Y\) is independent of \(B\). Its centered additive integral has asymptotic variance rate \(2(1-\mu^2)/M\), because the nonzero eigenvalue of the sign-refresh generator is \(M\). By time rescaling to rate one, the normalized integral
\[
G_{p,M,t}=\frac{A_t}{\sqrt{2(1-\mu^2)t/M}}
\Rightarrow G
\tag{19}
\]
as \(Mt\to\infty\). One may apply the prior Lezaud bound (6) directly: the centered sign has bounded supremum norm, variance tending to one, gap \(M\), and its asymptotic standard deviation is the square root of the displayed rate. The bound tends to zero as \(Mt\to\infty\); neither the changing Bernoulli bias nor a fixed-chain CLT suffices by itself, so the uniform bound is useful. The observable need not have exactly unit variance for [L], or can equivalently be divided by its norm.

By (9),
\[
S_t=\frac{U_t-pt}{1-p}+K_t.
\]
Using (18)–(19), for \(pt\) bounded,
\[
Z_t
=\frac{\sqrt{2pt/(1-p)}}{\sigma\sqrt t}\, C_{p,t}
 +\frac{\sqrt{2(1-\mu^2)t/M}}{\sigma\sqrt t}\,G_{p,M,t}
 +o_{\mathbb P}(1).
\tag{20}
\]
The two displayed normalized variables are independent for every parameter choice, not just asymptotically, as they are functions of \(B\) and \(Y\) respectively. Their marginal convergence from (16),(19) implies joint convergence to independent limits. Substitution in (10) gives the limiting squared coefficients
\[
\frac{p/(1-p)}{p/(1-p)+(1-2p)/[(1-p)(M+p)]}
 \to\frac{\beta}{1+\beta},
\]
\[
\frac{(1-\mu^2)/M}{p/(1-p)+(1-2p)/[(1-p)(M+p)]}
 \to\frac1{1+\beta}.
\tag{21}
\]
For the second, the ratio of its numerator to \((1-2p)/[(1-p)(M+p)]\) is exactly \((M+p)/(M(1-p))\to1\). This proves (13) when \(\lambda<\infty\), including all endpoints \(\beta=0,\infty\).

If \(pt\to\infty\), then by (10), \(h^2=\sigma^2t\ge2pt/(1-p)\to\infty\), so (5) directly gives a standard Gaussian limit. This is (13) for \(\lambda=\infty\). Non-Gaussianity at \(0<\lambda<\infty,\ \beta>0\) follows from the third cumulant of (12), \(6\lambda/(2\lambda)^{3/2}>0\): the independent Gaussian contributes zero, and the scaling \(w_s(\beta)>0\) preserves a nonzero third cumulant of the limiting law. The claim concerns cumulants of the explicit limit; no convergence of third moments of the original chains is needed.

### 4.3. The small-window Kolmogorov error

If random variables \(W_j\) converge in probability to zero, then \(d_K(W_j,\Phi)\to1/2\). For any fixed \(\eta>0\), \(F_j(\eta)\to1\), giving lower limit at least \(1-\Phi(\eta)\). On \([-\eta,\eta]\), both \(F_j\in[0,1]\) and \(\Phi\in[1-\Phi(\eta),\Phi(\eta)]\), so the distance there is at most \(\Phi(\eta)\). Outside the interval the CDF of \(W_j\) is at most \(\mathbb P(|W_j|\ge\eta)\) on the left or at least \(1-\mathbb P(|W_j|\ge\eta)\) on the right; the error is at most \(\max(1/2,\mathbb P(|W_j|\ge\eta))\). Let \(j\to\infty\) then \(\eta\downarrow0\). Apply this when \(\lambda=0,\beta=\infty\): convergence in distribution to a constant also is convergence in probability. The same reasoning with \(t=s>0\) fixed, \(p\to0,\ M p\to\infty\), gives collapse on the no-rare-visit event, using (17) or directly conditioning on no visit and the fast variance estimate. Thus the family gives the known obstruction with only three states, for arbitrary fixed observation ratio as well as for growing ratios. The four-state exact negative answer itself is prior [H].

## 5. The sharp minimax lower bound

We first obtain a quantitative lower bound for the compound Poisson limit (12). Let \(\varphi_\lambda(u)=E e^{iu C_\lambda}\). By conditioning on its Poisson count,
\[
\varphi_\lambda(u)=
\exp\left(\lambda\left[\frac1{1-iu/\sqrt{2\lambda}}-1-
                         \frac{iu}{\sqrt{2\lambda}}\right]\right).
\tag{22}
\]
Writing \(z=u/\sqrt{2\lambda}\), rationalization in (22) gives the exact exponent
\[
\log\varphi_\lambda(u)
 =-\frac{\lambda z^2}{1+z^2}
  -i\frac{\lambda z^3}{1+z^2}.
\tag{23}
\]
Here the logarithm denotes the explicit exponent, so no branch choice is relevant. For \(1\le u\le2\) and \(\lambda\ge16\), its real part is at least \(-2\), and the absolute imaginary part is between \(c/\sqrt\lambda\) and \(2\sqrt2/\sqrt\lambda<\pi/2\), with an absolute \(c>0\). Since \(\sin y\ge2y/\pi\) on \([0,\pi/2]\), it follows that \(\operatorname{Im}\varphi_\lambda(u)\le-c_0/\sqrt\lambda\) uniformly on this interval, for an absolute \(c_0>0\). To turn this into a Kolmogorov lower bound we cannot simply use a Fourier test of unbounded variation on the real line. Instead fix a nonnegative nonzero smooth function \(\chi\) supported in \((1,2)\), and set
\[
F(x)=\int_1^2\chi(u)\sin(ux)\,du.
\tag{24}
\]
This is a bounded smooth odd function with integrable derivative: repeated integration by parts in \(u\) bounds both \(F\) and \(F'\) by a constant times \((1+|x|)^{-2}\), because \(\chi\) and its derivatives vanish at the endpoints. Thus its total variation \(V_F=\int|F'|\) is finite and positive. For any real random variable \(W\), integration of its distribution function against \(F'\) (or Fubini applied to the primitive) gives
\[
|E F(W)-E F(G)|\le V_F d_K(W,\Phi).
\tag{25}
\]
The Gaussian expectation is zero by oddness. By (22)–(24),
\[
|E F(C_\lambda)|=\left|\int_1^2\chi(u)\operatorname{Im}\varphi_\lambda(u)\,du\right|
\ge c_0\lambda^{-1/2}\int_1^2\chi(u)\,du .
\tag{26}
\]
Hence \(d_K(C_\lambda,\Phi)\ge c_1/\sqrt\lambda\) for all sufficiently large \(\lambda\). All constants are absolute since the test \(\chi\) is fixed once and for all. This avoids any Edgeworth-expansion theorem or unjustified passage of an unbounded cubic test through a Kolmogorov distance.

For finite positive \(\lambda\) an additional lower bound is available from the atom of mass \(e^{-\lambda}\) at \(x=-\sqrt{\lambda/2}\) (no arrivals). If a law has an atom of mass \(a\) and the other distribution function is continuous, their maximal CDF difference is at least \(a/2\), since the jump of size \(a\) separates the left and right limits while the other has a single value. For approximating laws \(W_j\Rightarrow C_\lambda\), choose continuity points on either side of that atom decreasing in separation to zero. The weak limit at those continuity points and continuity of \(\Phi\) give
\[
\liminf_j d_K(W_j,\Phi)\ge e^{-\lambda}/2.
\tag{27}
\]
This argument does not require uniform CDF convergence to a discontinuous distribution.

For the minimax lower in (4), fix \(H\ge1\) and take \(\lambda=H^2\), \(p_j\downarrow0,\ t_j=\lambda/p_j,\ M_j=p_j^{-2}\), in (7)–(8). Then \(\beta=\infty,\ \gamma=1,\ b=1\). By (10),
\[
h_j^2=\sigma_j^2 t_j\longrightarrow2\lambda=2H^2>H^2.
\tag{28}
\]
Thus all sufficiently late chains belong to the class defining \(D_3(H)\). By Theorem 2, \(Z_{t_j}\Rightarrow C_\lambda\). For large \(H\), the bounded continuous witness (24) converges in expectation along these chains. Applying (25) first to the approximants and then taking limits yields the lower bound \(c_1/H\) by (26), without assuming uniform convergence of their CDFs. For \(1\le H\le H_0\), where \(H_0\) is any fixed threshold above which (26) holds, (27) gives a positive universal lower bound \(e^{-H_0^2}/2\). For \(0<H<1\), use the same construction with \(\lambda=1\), which has limiting effective scale \(\sqrt2>H\) and gives the lower bound \(e^{-1}/2\). Reducing the universal constant c if necessary proves (4).

This establishes not just that a variance term appears in an available upper bound, but its correct minimax scale and optimal decay order under the exact standardization and stationary continuous-time convention of [AF]. Notice that lower examples have \(h\) of the same order as \(H\); they do not exploit arbitrarily smaller effective scales forbidden by the minimax definition. At the critical variance-window scale \(pt=O(1)\) they identify the non-Gaussian law explicitly.

## 6. Minimal number of states and scope

For a balanced sign observable on a two-state irreducible continuous-time chain, both states have stationary mass \(1/2\), and the two transition rates agree, say \(r>0\). The observable is the unique (up to sign) centered normalized eigenfunction, with \(\gamma=2r\) and \(\sigma^2=2/\gamma\). Hence \(h^2=2\gamma t\), and the prior bound (5) tends to zero uniformly when \(\gamma t\to\infty\). No one-state chain supports a standardized centered observable. Our three-state construction is therefore minimal in the exact balanced-sign obstruction class. It need not be minimal if other normalization conditions are changed.

The negative answer to [AF] is due to [H]; the upper corrected Berry–Esseen estimate is due to [L]. Our distinct conclusions are (4), the exact two-parameter compound Poisson/Gaussian crossover (13), and the three-state minimal balanced-sign implementation. They refine rather than rediscover the historical disproof. We do not claim an exact universal constant in (4), a classification of all extremizing chains, or a necessary condition for Gaussian convergence of every fixed chosen observable sequence.

The accompanying standalone Python diagnostic checks the stationary detailed balance, exact eigenvectors, variance decomposition and Poisson-equation formula using rational arithmetic for 4,960 choices of p and M (109,120 exact grouped checks). It is supplemental, not a numerical verification of the stochastic limiting laws.

### References

[AF] D. Aldous and J. A. Fill, *Reversible Markov Chains and Random Walks on Graphs*, 2014 compilation, Chapter 4, §4.4.1, Open Problem 4.30 (printed p.137), https://www.stat.berkeley.edu/users/aldous/RWG/book.pdf and [literal HTML](https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch4.S4.html).

[H] Zixuan He, *No uniform normal approximation from relaxation time: Aldous–Fill Open Problem 4.30*, WRS-P008104 v1, December 2026, [actual four-page paper](https://worldresearchstate.com/research/papers/WRS-P008104/v/1/paper.pdf), Theorem 1 and Corollary 2. This is the exact prior negative answer with four states; its §4 explicitly describes its result as a lower bound on the uniform error and does not state the missing-scale minimax rate or compound Poisson/Gaussian crossover.

[L] Pascal Lezaud, *Chernoff and Berry–Esséen inequalities for Markov processes*, ESAIM: Probability and Statistics 5 (2001), 183–201, [actual paper](https://www.numdam.org/item/PS_2001__5__183_0.pdf), Theorem 3.1, Eq. (3.1), pp.192–194. The rare two-point Example 2.7 and upper Berry–Esseen bound are prior. In the rare two-point example the unit-variance observable does not have uniformly bounded supremum norm as stationary mass vanishes; the balanced-sign construction here uses a separate fast common mode.

[K] Benoît R. Kloeckner, *Effective Berry–Esseen and concentration bounds for Markov chains with a spectral gap*, Ann. Appl. Probab. 29 (2019), 1778–1807, DOI 10.1214/18-AAP1438. This is a related discrete-time perturbation theory, not a new ingredient in the present continuous-time minimax argument.

Broad own-repository and current searches for the exact source and uniform normal approximation identified [H] in the raw WRS14,045-record index; its entire four-page actual PDF was read and explicitly credited. The AIRR5,189-record index gave no corresponding result. Direct current/historical queries for optimal asymptotic-variance dependence in continuous-time Markov-chain normal approximation located [L], [K] and fixed-chain Berry–Esseen results but no matching worst-case lower rate or two-parameter critical law. This is a scoped prior review, not a claim of exhaustive priority certainty.

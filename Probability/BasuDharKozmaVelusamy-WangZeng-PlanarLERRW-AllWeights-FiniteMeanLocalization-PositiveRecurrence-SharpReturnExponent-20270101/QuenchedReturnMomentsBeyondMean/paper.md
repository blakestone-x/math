# Quenched return-time moments beyond the mean for exponentially localized reinforced walks

Blake Stone — January 1, 2027

## Abstract

For every initial weight of the planar linearly edge-reinforced random walk, its localized reversible mixing environment has finite quenched return-time moments of order \(1+\delta\), for some deterministic \(\delta>0\) depending only on the initial weight. This contrasts with its annealed return law, whose moments of order \(1/2\) and above diverge. The same quenched conclusion applies to the jump skeleton of the random-weight vertex-reinforced jump process when the iid positive couplings have finite mean and a finite negative moment. We derive it from a general stationary hitting-time lemma: exponential invariant tails and uniformly exponential-cost short paths to the root imply a polynomial tail for the stationary forward hitting time. Counting visits outside a ball, rather than taking a union bound over them, is the key to retaining a positive exponent. We do not claim the optimal quenched moment threshold.

## 1. A general stationary hitting lemma

Let \(X_n\) be an irreducible positive recurrent discrete-time Markov chain on a countable state space, with invariant probability \(\mu\), a root \(o\), and an increasing sequence of finite sets \(B_R\) indexed by integers \(R\ge1\), containing \(o\) and exhausting the space. No aperiodicity is assumed. Suppose there are deterministic-in-this-chain positive constants \(C,c,b,B\) such that
\[
 \mu(B_R^c)\le C e^{-cR},\qquad
 \inf_{x\in B_R}\Pr_x(H_o\le R)\ge b e^{-BR},\qquad
 H_o=\inf\{j\ge0:X_j=o\}.
 \tag{1}
\]
We may replace \(b\) by \(\min(b,1)\), and assume \(B>0\).

**Lemma.** For every \(0<\kappa<c/B\),
\[
 \Pr_\mu(H_o>n)=O(n^{-\kappa}).
 \tag{2}
\]
Consequently for every \(0<\delta<c/B\),
\(\mathbf E_o(T_o^+)^{1+\delta}<\infty\), where \(T_o^+=\inf\{j\ge1:X_j=o\}\).

**Proof.** Choose a radius \(R\) with \(1\le R\le n/2\) and put \(m=n-R\). Under a stationary start the expected number of indices \(0,\ldots,m\) spent outside \(B_R\) is exactly \((m+1)\mu(B_R^c)\), whether or not the observations are independent. Therefore
\[
 \Pr_\mu\!\left(\#\{0\le j\le m:X_j\notin B_R\}>(m+1)/2\right)
 \le 2\mu(B_R^c).
 \tag{3}
\]
On the complementary event at least \((m+1)/2\) indices up to \(m\) lie inside \(B_R\).

Define greedy stopping times \(\theta_1=\inf\{j\ge0:X_j\in B_R\}\), and \(\theta_{\ell+1}=\inf\{j\ge\theta_\ell+R:X_j\in B_R\}\), with infinity allowed and the convention that infinity remains infinity. These are stopping times. Every inside index up to \(m\) belongs to one of the intervals \([\theta_\ell,\theta_\ell+R-1]\) starting at a selected time \(\theta_\ell\le m\): this follows directly from choosing the next inside time after the current interval. Each such interval covers at most \(R\) of the indices. Thus on the event of at least \((m+1)/2\) inside visits, at least \(k=\lfloor(m+1)/(2R)\rfloor\) selected times are at most \(m\).

At each finite selected time the Markov property and (1) imply conditional probability at least \(q_R=b e^{-BR}\) of hitting the root during \([\theta_\ell,\theta_\ell+R]\), including both endpoints. Consecutive trials may share an endpoint but their interiors are disjoint, and the event of no hit in an earlier completed trial is measurable at the next stopping time. More precisely, let \(E_\ell\) require \(\theta_\ell\le m\) and no hit during each of the first \(\ell\) trial intervals. The event \(E_{\ell-1}\cap\{\theta_\ell\le m\}\) is measurable at \(\theta_\ell\), since \(\theta_\ell\ge\theta_{\ell-1}+R\), and the strong Markov property gives
\[
 \Pr_\mu(E_\ell)\le(1-q_R)\Pr_\mu(E_{\ell-1}).
\]
Here \(E_0\) is the whole probability space. Consequently \(\Pr_\mu(E_k)\le(1-q_R)^k\). All trials whose selected time is at most \(m=n-R\) finish by time \(n\); thus if \(H_o>n\) and the good occupation-count event holds, then \(E_k\) occurs. Combining this with (3) gives
\[
 \Pr_\mu(H_o>n)\le 2 C e^{-cR}+
       \exp\!\left(-b e^{-BR}\left\lfloor\frac{n-R+1}{2R}\right\rfloor\right).
 \tag{4}
\]
There is no factor \(n\) multiplying the stationary spatial tail, which would arise from a union bound over outside visits and would not generally suffice.

For \(0<\kappa<c/B\), choose a constant \(u\) strictly between \(\kappa/c\) and \(1/B\). For large \(n\) let \(R=\lfloor u\log n\rfloor\). Then \(R\le n/2\), the first term is \(O(n^{-cu})=O(n^{-\kappa})\), and the second term is at most \(\exp(-C' n^{1-Bu}/\log n)\) for some \(C'>0\), hence decays faster than every inverse power. This proves (2).

For the implication to the return law, write \(\tau=T_o^+\). The occupation formula for a root-to-root cycle says
\[
 \mu(x)=\frac{1}{\mathbf E_o\tau}
         \mathbf E_o\sum_{j=0}^{\tau-1}{\bf1}_{\{X_j=x\}}.
\]
It follows by summing transitions within a cycle to obtain an invariant measure and normalizing, or by the regenerative form of Kac's theorem. Applying it to \(x\mapsto\Pr_x(H_o>n)\) and using the Markov property at each deterministic \(j\), on the event \(j<\tau\), gives the exact identity for every integer \(n\ge0\)
\[
 \Pr_\mu(H_o>n)
  =\frac{\mathbf E_o(\tau-n-1)_+}{\mathbf E_o\tau}.
 \tag{5}
\]
Indeed the term at \(j=0\) vanishes since \(X_0=o\); for \(1\le j<\tau\), the condition of no root at \(j,j+1,\ldots,j+n\) is exactly \(j+n<\tau\), giving \((\tau-n-1)_+\) counted indices on that cycle. The conditioning is valid because \(\{j<\tau\}\) is measurable at time \(j\). This formula does not depend on the period.

Fix \(\delta<\kappa<c/B\). Formula (2) and the tail moment summation criterion yield \(\mathbf E_\mu H_o^\delta<\infty\). The same cycle formula applied to \(x\mapsto \mathbf E_x H_o^\delta\), first for bounded nonnegative truncations and then by monotone convergence, gives
\[
 \mathbf E_\mu H_o^\delta
   =\frac{\mathbf E_o\sum_{j=1}^{\tau-1}j^\delta}{\mathbf E_o\tau}.
 \tag{6}
\]
In fact the forward hitting distance from cycle position \(j\ge1\) is \(\tau-j\), and relabeling gives the sum shown. The sum is bounded below by a positive constant times \(\tau^{1+\delta}\) for \(\tau\ge2\) (retain the last half of its terms). Since \(\mathbf E_o\tau\) is finite, (6) proves the moment assertion. \(\square\)

The same argument also gives a quenched first-return tail bound: (5) with \(m=\lfloor n/2\rfloor\) and \(n\) sufficiently large gives \((\tau-m-1)_+\ge (n/3){\bf1}_{\{\tau>n\}}\), so \(\Pr_o(\tau>n)=O(n^{-1-\kappa})\) for every \(0<\kappa<c/B\). This is consistent with the moment implication and provides its direct tail version.

## 2. All-weight planar LERRW and random-weight VRJP

Let the nearest-neighbor square-lattice edge weights \(W_e\) be iid, positive, with \(\mathbf E W_e<\infty\) and \(\mathbf E W_e^{-\eta}<\infty\) for some \(\eta>0\). The all-weight planar localization result [1], and the joint pinned-field and potential construction [2, §§2–3], give a random environment \(\omega=(W,U,\beta)\) in which the discrete jump sequence of the VRJP is a Markov chain with reversible positive conductances
\[
 c_{xy}=W_{xy}U_xU_y,\qquad
 \pi(x)=\sum_{y\sim x}c_{xy},\qquad
 p(x,y)=c_{xy}/\pi(x).
\]
Almost surely \(P=\sum_x\pi(x)\in(0,\infty)\), and \(\mu(x)=\pi(x)/P\) is the invariant probability. The mixing representation, including its conditioning on \(W\), is the one proved in [1] and retained in [2]. For the Gamma law \(W_e\sim\operatorname{Gamma}(a,1)\), this is exactly the annealed LERRW with initial edge weight \(a>0\) by the Sabot–Tarrès theorem [4, Theorem 1].

We use two estimates established in [2], with deterministic exponents depending only on the weight law:
\[
 \pi(x)\le A_\omega e^{-d_0|x|_1},
 \qquad
 q_x:=\prod_{(i,j)\in \gamma_x}p(i,j)
 \ge C_\omega e^{-A_0|x|_1},
 \tag{7}
\]
where \(\gamma_x\) is a fixed outward monotone shortest path from \(o\) to \(x\), \(d_0,A_0>0\), \(A_\omega<\infty\), and \(C_\omega>0\). The first is the almost-sure exponential numerator bound from [1, Eq. (25a)] used in [2, §5]. The second is exactly [2, Eq. (11)], proved by the positive full-field inequality, a small negative moment of \(W_e\), one-dependence of the potential on each parity class, Hölder and the summable canonical-path union bound. The estimates hold simultaneously for all sites. We choose this joint mixing law once and condition on it.

On the ball \(B_R=\{x:|x|_1\le R\}\), the first estimate and the fact that shells of radius \(r\ge1\) have size \(4r\) give
\[
 \mu(B_R^c)\le C'_\omega e^{-cR}
\]
for any fixed deterministic \(0<c<d_0\), after absorbing the polynomial shell factor. The second estimate, by reversibility along the path, also gives a reverse path probability
\[
 \prod_{(i,j)\in\gamma_x\ {\rm reversed}}p(i,j)
   =q_x\frac{\pi(o)}{\pi(x)}
   \ge C_\omega\frac{\pi(o)}P e^{-A_0|x|_1}.
 \tag{8}
\]
The equality telescopes detailed-balance ratios along the path. In the inequality we use only \(\pi(x)\le P\), not a lower bound on its numerator. Thus from any \(x\in B_R\) one can hit \(o\) in at most \(R\) steps with probability at least \(b_\omega e^{-A_0R}\), where \(b_\omega>0\) can be decreased to at most one to include \(x=o\). This verifies (1) with random prefactors and deterministic \(c,B=A_0\).

**Theorem.** For each such weight law there exists a deterministic \(\delta_*>0\) such that in almost every mixing environment,
\[
 \mathbf E^\omega_o(T_o^+)^{1+\delta_*}<\infty,\qquad
 \Pr^\omega_o(T_o^+>n)\le C''_\omega n^{-1-\delta_*}.
 \tag{9}
\]
For instance fix \(c=d_0/2\) and \(\delta_*=c/(2A_0)\); apply §1 with \(\kappa=\delta_*\) for the tail and with any \(\delta_*\!<\kappa<c/A_0\) for the moment. The exponent depends only on the law of the iid input conductances. The random constants in (9) need not have finite annealed moments. The general VRJP statement refers to its discrete jump sequence in the mixture, not to physical local time. Since (9) holds for the joint law of environments, it also holds for its remaining mixing field conditional on almost every original coupling configuration \(W\). It does not assert that the reinforced path law itself conditional on \(W\) has the same moments, because that law still averages over the field.

In particular (9) applies for every fixed \(a>0\) to the Gamma mixing law for planar LERRW. Its contrast with the annealed law is sharp in a different sense. The all-weight return exponent from [1] and the critical endpoint result [3] show that the annealed return moments are finite exactly for powers strictly below \(1/2\), and infinite at \(1/2\) and above. Thus in the same model almost every mixing chain has return moments above order one, despite the averaged return law failing even order one-half. There is no contradiction: averaging a finite, unbounded random quantity can give infinity, and we make no integrability assertion for \(C''_\omega\) or the quenched moments in (9).

## 3. Scope and sources

The proof of the stationary hitting lemma is elementary and does not depend on reinforced-walk structure. Kac's formula, stationary occupation means, and the path reversal identity are classical. In particular the argument is not a claim of a new general renewal identity. The reinforced-process consequence uses the exact uniform canonical-path lower bound from the prior range paper and the all-weight localization input; it neither reproves those nor claims an optimal quenched exponent. It is a distinct quenched quantitative conclusion beyond positive recurrence, whose usual implication only gives a finite mean. The known annealed exponent and critical endpoint are fully credited.

[1] B. Stone, *Planar LERRW: all weights, finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027, immutable source https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md . In particular Eqs. (25a), (28), §7.

[2] B. Stone, *Logarithmic growth of the entire planar edge-reinforced random walk range at every initial weight*, January 1, 2027, immutable source https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactLogarithmicRange-AroundOriginBallSandwich/paper.md . In particular Eq. (11), §§2–5.

[3] B. Stone, *Critical half-moment divergence for localized linearly edge-reinforced random walks*, January 1, 2027, immutable source https://github.com/blakestone-x/math/blob/990ab8e991937472a42c8ec7bb6d31bc89eae97e/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/CriticalHalfMomentDivergence/paper.md . Annealed endpoint and logarithmically growing truncated half moment.

[4] C. Sabot and P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. 17 (2015), 2353–2378, https://arxiv.org/abs/1111.3991 . Theorems 1–2 give the Gamma coupling and mixing representations, fully credited.

[5] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1, https://arxiv.org/abs/2612.47168v1 . This is the recent annealed return-tail work motivating [1].

[6] F. Merkl and S. W. W. Rolles, *Asymptotic behavior of edge-reinforced random walks*, Ann. Probab. 35 (2007), 115–140, DOI 10.1214/009117906000000674. Their ladder localization and logarithmic upper range result is a direct antecedent to the spatial bound, rather than a claim of an all-a planar quenched moment theorem.


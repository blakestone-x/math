# The global spectral saddle of concurrent entropic games without irreducibility

## Exact full-support-initial-law value and stationary strategies, with conditional polynomial-bit approximation

Blake Stone — January 1, 2027

### Abstract

For finite two-player simultaneous-move risk-sensitive stochastic games, we remove every irreducibility and communication assumption for a precise global growth objective. The stationary mixed-policy matrix spectral-radius game has an exact saddle, equal to the growth rate of the nonlinear multiplicative Bellman operator. This saddle also solves the infinite-horizon entropic game against arbitrary history-dependent opponents for every full-support initial distribution, when the payoff is the logarithm of the exponential-cost expectation over that distribution. The same policies work for all such initial laws. This is not a fixed-initial-state value theorem: individual states may have different growth rates, and an expectation of statewise entropic values is a different criterion. Conditional on the maximum-norm contraction theorem reported by OpenAI, we compute an arbitrary prescribed bit accuracy for the global value and ordinary rational stationary approximate-saddle policies, with no small-risk restriction and with binary rational costs of unrestricted numerical magnitude. The key quantitative extension of our irreducible companion is a strictly positive spectral regularization whose logarithm has polynomial encoding length, and a uniform determinant estimate transferring its spectral saddle to the original sparse matrices. Both finite-horizon guarantees have explicit corrections, using the computable log-bias span for Min and just the smallest initial mass for Max.

## 1. Model and exact objective

Let $E=\{1,\ldots,n\}$ be a finite state space, $A_i,B_i$ nonempty finite action sets for Min and Max, and $p_{ij}^{ab}$ stochastic transition rows. The players randomize their simultaneous actions independently given the public history, including the current state. Let $c_{ij}^{ab}$ be the stage cost, $\theta>0$ the risk parameter, and write $u_{ij}^{ab}=\theta c_{ij}^{ab}$. The coefficients $p,c,\theta$ are explicit binary rationals for the computational statements. Signed costs and costs depending on the next state are allowed. The existence statements apply to arbitrary finite real costs and stochastic rows. No deterministic or randomized stationary policy is assumed to induce an irreducible chain.

For stationary mixed row policies $\mu=(\mu_i)_{i\in E}$ and $\nu=(\nu_i)_{i\in E}$, define their nonnegative matrix
$$
 K^{\mu,\nu}_{ij}=\sum_{a,b}
     \mu_i(a)\nu_i(b)\,p_{ij}^{ab}e^{u_{ij}^{ab}} .
\tag{1}
$$
Let $\rho(K)$ denote the ordinary matrix spectral radius. Define the multiplicative operator
$$
 F_i(Y)=\operatorname{val}_{a\ {\rm Min},\,b\ {\rm Max}}
          \left[\sum_j p_{ij}^{ab} e^{u_{ij}^{ab}}Y_j\right]_{a,b},
 \qquad Y\in\mathbb R_{\ge0}^n ,
\tag{2}
$$
where the matrix game value uses mixed actions. It is continuous, monotone, and positively homogeneous.

The global entropic payoff we solve is the following. Let the initial state have a fixed distribution $\zeta$ with **full support**, $\zeta_i>0$ for all $i$, and reveal the state to both players. For arbitrary behavioral policies $\pi,\sigma$ (they may depend on that revealed state and all subsequent history), put
$$
 J_\zeta(\pi,\sigma)=\limsup_{T\to\infty}\frac1{\theta T}
       \log\mathbb E_\zeta^{\pi,\sigma}
           \exp\!\left(\sum_{t=0}^{T-1}u_{X_t X_{t+1}}^{A_tB_t}\right).
\tag{3}
$$
The expectation in (3) is over the initial state as well as the subsequent trajectory; crucially it is taken BEFORE the logarithm. We also discuss the version with liminf. A full-support initial distribution is fixed independently of $T$. It may have arbitrary positive real masses for the qualitative existence assertion.

The direct antecedent Chen–Guo–Guo–Zhang [CGGZ] (2025) studies (3) at each individually fixed initial state, under Assumption 3.1 that every deterministic stationary pair induces an irreducible chain. Its Proposition 3.1 uses the positive Shapley eigenvector to give stationary saddle existence and a common initial-state value. The preceding companion [S1] supplies a conditional polynomial-bit algorithm under exactly that irreducibility assumption, without a small risk-parameter restriction. The present work instead treats the global spectral payoff and the full-support-initial-law objective (3), removing irreducibility at the price of NOT claiming a common value from individually fixed starting states. This distinction is essential, not just a difference in notation.

**Theorem A (exact global spectral and entropic saddle, unconditional).** There exist stationary mixed policies $\mu^*,\nu^*$ and a number $r>0$ such that
$$
 r=\min_\mu\max_\nu \rho(K^{\mu,\nu})
   =\max_\nu\min_\mu \rho(K^{\mu,\nu})
   =\lim_{T\to\infty}\|F^T(\mathbf1)\|_\infty^{1/T}.
\tag{4}
$$
The same pair is an optimal stationary saddle against arbitrary history-dependent opponents for (3), simultaneously for every full-support initial distribution $\zeta$. Its value is $\theta^{-1}\log r$. The liminf version has the same value and the same saddle. The operator (2) has a nonnegative nonzero eigenvector at eigenvalue $r$, though a strictly positive eigenvector need not exist.

**Theorem B (conditional polynomial-bit approximation).** Assume Theorem 8 of OpenAI, *Strongly polynomial linear programming*, November 24, 2026 [OAI]. Given the explicit rational data above and an integer $k\ge1$, put $\varepsilon=2^{-k}$. A deterministic algorithm polynomial in the input bit length and $k$ computes an additive $\varepsilon$-approximation to $\theta^{-1}\log r$ and ordinary binary rational stationary policies $\mu_\varepsilon,\nu_\varepsilon$ with the following properties:

1. They form a logarithmic spectral approximate saddle for all stationary mixed opponent policies, with error at most $\varepsilon$ in the scaled log payoff $\theta^{-1}\log\rho(K^{\mu,\nu})$.
2. They form simultaneously an $\varepsilon$-saddle for (3) for every full-support initial distribution and all history-dependent opponents, and also in the liminf version.
3. The algorithm returns a rational log-vector $z$ of polynomial bit length such that for every horizon $T\ge1$ and every opposing history-dependent policy, the minimizing guarantee is at most
$$
 \theta^{-1}\log r+\varepsilon+\operatorname{span}(z)/(\theta T)
\tag{5}
$$
for every initial law (even one without full support), and the maximizing guarantee is at least
$$
 \theta^{-1}\log r-\varepsilon+
                \log(\min_i\zeta_i)/(\theta T)
\tag{6}
$$
for every full-support initial law $\zeta$. These bound the finite-$T$ normalized log expectation in (3). They are separate strategy guarantees against their respective opponents.

The algorithm does not materialize huge exponentials, assume communication, or impose a numerical magnitude bound on the binary risk parameter or costs. No exact algebraic representation of a possibly transcendental $r$ is claimed.

## 2. Exact stationary spectral minimax by positive regularization

Let $U=\max(1,\max_{i,j,a,b}|u_{ij}^{ab}|)$. Row sums of every matrix (1) belong to $[e^{-U},e^U]$. Consequently each such matrix has spectral radius in the same interval, including reducible matrices. For the lower bound use $K\mathbf1\ge e^{-U}\mathbf1$ and iterate; the upper bound follows from the maximum row sum.

Let $\mathbf J=\mathbf1\mathbf1^{\mathsf T}$ be the all-one matrix. For $\kappa>0$ regularize the operator and all stationary matrices by
$$
 F^\kappa(Y)=F(Y)+\kappa(\sum_jY_j)\mathbf1,
 \qquad K_\kappa^{\mu,\nu}=K^{\mu,\nu}+\kappa\mathbf J .
\tag{7}
$$
Adding this common term to every score entry preserves its local saddle mixtures at each $Y$. Every $K_\kappa$ is strictly positive.

**Lemma 1 (positive spectral saddle).** For each $\kappa>0$, $F^\kappa$ has an eigenpair $(r_\kappa,Y^\kappa)$ with $Y^\kappa>0$, and there are stationary mixed policies $\mu_\kappa,\nu_\kappa$ such that for every stationary mixed $\mu,\nu$,
$$
 \rho(K_\kappa^{\mu_\kappa,\nu})\le r_\kappa
       \le \rho(K_\kappa^{\mu,\nu_\kappa}).
\tag{8}
$$

**Proof.** Normalize $F^\kappa$ by its positive coordinate sum on the simplex $\{Y\ge0:\sum Y_i=1\}$. This is a continuous self-map of a compact simplex with strictly positive image, so Brouwer gives a positive fixed vector $Y^\kappa$ and an eigenvalue $r_\kappa>0$. At that positive vector select saddle mixtures in each finite local matrix game. Then for every stationary policy of the corresponding opponent,
$$
 K_\kappa^{\mu_\kappa,\nu}Y^\kappa\le r_\kappa Y^\kappa,\qquad
 K_\kappa^{\mu,\nu_\kappa}Y^\kappa\ge r_\kappa Y^\kappa.
$$
For a nonnegative matrix $A$ and vector $Y>0$, $AY\le sY$ implies $\rho(A)\le s$ by conjugation with the diagonal matrix of $Y$ or iteration; the reverse inequality gives $\rho(A)\ge s$ by iteration. This proves (8). At the chosen pair both inequalities are equalities. $\square$

For any $0<\kappa\le1$ the eigenvalue in Lemma 1 satisfies
$$
 e^{-U}\le r_\kappa\le e^U+n\kappa,
\tag{9}
$$
by the row-sum bounds. Consider a sequence $\kappa\downarrow0$, normalize every $Y^\kappa$ to have maximum coordinate one, and take a common convergent subsequence of the eigenvalues, vectors, and pairs of policies. This is possible by (9), compactness of the normalized box (with max one), and compactness of the finite products of probability simplices. Denote the respective limits by $r_0,Y^0,\mu^*,\nu^*$. Then $Y^0\ge0$ has maximum one, and by continuity
$$
 F(Y^0)=r_0Y^0 .
\tag{10}
$$
Ordinary matrix spectral radius is continuous in the matrix entries (a quantitative proof in our nonnegative perturbation setting appears in §4). Passing to the limit in (8), for EACH fixed pair of opponent policies, gives
$$
 \rho(K^{\mu^*,\nu})\le r_0\le\rho(K^{\mu,\nu^*})
       \quad\text{for all }\mu,\nu .
\tag{11}
$$
The subsequence was chosen for the policies and eigenpair alone, not for a particular opponent; therefore the inequalities hold for every opponent. They imply that the two stationary spectral extrema coincide at $r_0$, with a saddle at $\mu^*,\nu^*$. In particular any subsequential limit of $r_\kappa$ must equal that unique stationary spectral game value.

We identify the nonlinear growth rate without assuming a positive eigenvector of $F$. From $0\le Y^0\le\mathbf1$ and monotone homogeneity,
$$
 F^T(\mathbf1)\ge r_0^T Y^0.
$$
Every coordinate of $Y^\kappa$ is positive. For each FIXED positive $\kappa$, there is a finite constant $C_\kappa$ with $\mathbf1\le C_\kappa Y^\kappa$. Since $F\le F^\kappa$ on the nonnegative cone,
$$
 F^T(\mathbf1)\le (F^\kappa)^T(\mathbf1)
         \le C_\kappa r_\kappa^T Y^\kappa .
$$
Taking maximum norms and $T$th roots sandwiches the limit inferior below by $r_0$ and the limit superior above by any $r_\kappa$ in the convergent subsequence. Let $\kappa\downarrow0$ along that subsequence. Both limits equal $r_0$, proving (4) with $r=r_0$, and (10) is the asserted nonnegative eigenvector. This establishes the exact spectral part of Theorem A.

The same proof applies to either one-player restriction: fix a particular stationary randomized policy of Min or Max and consider the remaining local extrema. Although the fixed policy may have arbitrary real probabilities, it still defines a continuous homogeneous map with finite row-action sets and the same row-sum bounds. In particular define
$$
 F^{\bar\mu}_i(Y)=\max_{\nu_i}\sum_{a,b,j}
  \bar\mu_i(a)\nu_i(b)p_{ij}^{ab}e^{u_{ij}^{ab}}Y_j ,
 \quad
 F^{\bar\nu}_i(Y)=\min_{\mu_i}\sum_{a,b,j}
  \mu_i(a)\bar\nu_i(b)p_{ij}^{ab}e^{u_{ij}^{ab}}Y_j .
\tag{12}
$$
Their global growth rates and nonnegative eigenvectors exist by the preceding argument, giving in particular
$$
 r(F^{\bar\mu})=\max_\nu\rho(K^{\bar\mu,\nu}),
 \qquad r(F^{\bar\nu})=\min_\mu\rho(K^{\mu,\bar\nu}).
\tag{13}
$$
We use (13) for one-player restrictions, not an unproved interchange of spectral optimization and infinite time. The argument is elementary positive regularization plus compactness, and is compatible with the earlier independent-row matrix spectral-radius theory; the scope here is simultaneous mixed-action row games.

## 3. Why the full-support initial law has exactly this value

Fix a stationary Min policy $\bar\mu$ and any arbitrary history-dependent Max policy. By finite-horizon dynamic programming with nonnegative multiplicative costs, for every initial state $i$ and horizon $T$,
$$
 \mathbb E_i^{\bar\mu,\sigma}e^{\sum_{t<T}u}
       \le ((F^{\bar\mu})^T\mathbf1)_i .
\tag{14}
$$
The induction is valid even with full history dependence: condition at the current state and public history; the accumulated positive exponential factor is fixed at that point, and the remaining finite-horizon expectation is bounded by the corresponding dynamic-programming score. The local maximization in (12) includes every possible conditional action distribution. Similarly for a fixed stationary Max policy,
$$
 \mathbb E_i^{\pi,\bar\nu}e^{\sum_{t<T}u}
       \ge ((F^{\bar\nu})^T\mathbf1)_i
\tag{15}
$$
for arbitrary Min histories. The public revelation of the initial state causes no issue; these inequalities hold separately for all initial states and all policies permitted to depend on that state.

At the exact stationary spectral saddle of (11), (13) gives
$r(F^{\mu^*})=r(F^{\nu^*})=r$. By (14) and the maximum-norm growth characterization in the one-player case, Min's limsup normalized log expectation for ANY initial law is at most $\log r$. For Max, let $Y^{\nu^*}\ge0$ be a nonzero eigenvector of $F^{\nu^*}$ at $r$, normalized by maximum coordinate one. Such a vector exists by the one-player version of (10). Then by monotone homogeneity,
$$
 (F^{\nu^*})^T\mathbf1\ge r^T Y^{\nu^*}.
$$
Multiply (15) by the initial probabilities $\zeta_i$ and sum. Since $\max_iY_i^{\nu^*}=1$ and $\zeta$ has full support,
$$
 \mathbb E_\zeta^{\pi,\nu^*}e^{\sum_{t<T}u}
   \ge r^T \sum_i\zeta_iY^{\nu^*}_i
   \ge r^T \min_i\zeta_i>0.
\tag{16}
$$
Taking logarithms and normalized limits proves Max's liminf guarantee at least $\theta^{-1}\log r$, for every history-dependent Min policy, not merely a stationary one. Together with Min's upper guarantee, the limsup and liminf objectives both have that value and the same stationary saddle, independent of the full-support law. This completes the proof of Theorem A.

The full-support hypothesis cannot be removed from the lower guarantee. For example, on two absorbing states with no strategic choices, the first with constant cost zero and the second with constant cost one, the fixed-state entropic values are respectively 0 and 1. The global spectral value and the value of (3) for every fixed full-support law are 1, whereas an initial law concentrated at the first state gives 0. The average of the two statewise values for a full-support law need not be 1 either. This is the distinction between taking $\log$ after averaging exponential expectations and averaging separate logarithmic values.

## 4. A uniform determinant perturbation bound in log scale

We next give the quantitative device for computing the global saddle conditionally on the contraction theorem, despite potentially reducible original matrices. The perturbation bound applies uniformly to ALL stationary mixed policies, including policies with arbitrarily small action probabilities.

**Lemma 2.** Let $A$ be an $n\times n$ nonnegative matrix with entries bounded above by $M$, and let $B=A+\kappa\mathbf J$ with $0<\kappa\le1$. Then
$$
 0\le \rho(B)-\rho(A)
 \le\left[n!n\kappa\bigl((n+1)(M+1)\bigr)^{n-1}\right]^{1/n}.
\tag{17}
$$

**Proof.** Entrywise monotonicity gives $\rho(B)\ge\rho(A)$. Write $\lambda=\rho(B)\le n(M+1)$; a nonnegative matrix has its spectral radius as a real eigenvalue. Thus $\det(\lambda I-B)=0$. Compare the two determinant expansions at $\lambda$. Corresponding entries of $\lambda I-A$ and $\lambda I-B$ differ by at most $\kappa$ in absolute value, and all these entries have absolute value at most $(n+1)(M+1)$. A telescoping difference of the products in each permutation term gives
$$
 |\det(\lambda I-A)|\le n!n\kappa
                    \bigl((n+1)(M+1)\bigr)^{n-1}.
$$
Every complex eigenvalue $\xi$ of $A$ has $|\xi|\le\rho(A)$, so
$|\lambda-\xi|\ge\lambda-\rho(A)$. Factor the characteristic polynomial at $\lambda$ and multiply these $n$ inequalities. This proves (17), including repeated eigenvalues and rank-deficient matrices. $\square$

This is a simple determinant form of classical spectral perturbation bounds; no new general matrix perturbation theorem is claimed. It is useful here because the lower bound on the original spectral radius is positive and uniform in all policies.

Now take $M=e^U$. A stationary $K=K^{\mu,\nu}$ satisfies the hypotheses of Lemma 2 and $\rho(K)\ge e^{-U}$. Let $0<\eta=2^{-s}\le1/64$ be dyadic, and choose an integer
$$
 D=n\left(4\lceil U\rceil+
         8\lceil\log_2(n+1)\rceil+4s+10\right),\qquad
 \kappa=e^{-D}.
\tag{18}
$$
Only the integer $D$ is stored, never $\kappa$ as a huge-denominator dyadic approximation. Since $\log(M+1)\le U+\log2$ and $\log(n!n)\le(n+1)\log n$, the logarithm of the right-hand side of (17) is at most
$$
 \frac{\log(n!n)-D+(n-1)(U+\log(2(n+1)))}{n}
       \le -U-s\log2.
$$
The generous coefficients in (18) give this inequality for every $n\ge1$. Hence
$$
 0\le\rho(K+\kappa\mathbf J)-\rho(K)\le e^{-U}\eta .
$$
Since the original radius is at least $e^{-U}$, this yields the desired relative-log form,
$$
 0\le\log\rho(K+\kappa\mathbf J)-\log\rho(K)\le\eta
       \qquad\text{uniformly over all }\mu,\nu .
\tag{19}
$$
Taking the stationary spectral minmax of both sides and using (4),(8) gives
$$
 0\le \log r_\kappa-\log r\le\eta .
\tag{20}
$$
The bit length of $D$ is polynomial in the input and $s$ even if the numerical magnitude of $U$ is exponentially large. Thus it is possible to regularize the simultaneous sparse games at the precision required without an enormous coefficient representation.

## 5. Conditional algorithm for the positive regularized operator

The preceding companion [S1] develops two numerical tools; we use them with explicit regularized scores and bounds here. First, its positive-matrix-game log oracle takes entry logarithms of arbitrary polynomial binary length, clips the scaled entries at a threshold of moderate numeric magnitude, and solves an ordinary rational matrix game. A certified lower rounding of clipped entries gives a maximizing lower guarantee; on the minimizing side it deletes rows with possible huge entries, whose total mass is bounded by the trial value divided by the cap, and renormalizes. Its Lemma in §3 yields the log-value of any strictly positive local matrix game to log-error $\delta>0$ and ordinary rational stationary action mixtures with log-guarantees within $2\delta$ of that value. Its bit complexity is polynomial in the input/query lengths and $\log(1/\delta)$, not the numerical exponential range. Second, the preceding companion applies the tiny-discount contraction to an additively homogeneous log operator having a positive eigenvector with an explicit bound on its log span. This produces both a scalar growth estimate and suitable log-local-ratio inequalities. We show how each hypothesis is met here without (IR).

For a log state vector $x$, the regularized local score entries of (7) at $Y=e^x$ are
$$
 M^\kappa_{ab}(x)=
   \sum_{j:p_{ij}^{ab}>0}p_{ij}^{ab}e^{u_{ij}^{ab}+x_j}
         +\sum_{j=1}^n e^{-D+x_j}.
\tag{21}
$$
They are strictly positive. Their logarithms have polynomial-bit evaluation algorithms, just as in [S1, §4.1]: subtract the largest exponent in the two displayed sums, which is an exact rational number at a dyadic point $x$. The normalized sum is between $p_*$ and $n+1$, where $p_*$ is the least positive input transition probability (a denominator of at most polynomial bit length). One of the largest-exponent terms has coefficient either $p_{ij}^{ab}\ge p_*$ or 1. All remaining exponent differences are nonpositive and may be evaluated with the standard log-sum-exp truncation at the required dyadic precision. Add the subtracted exponent back after taking the logarithm. The magnitude $D$ enters only through compact addition and comparison of rational exponent arguments, not through a written coefficient $e^{-D}$. Apply the positive-matrix-game oracle of [S1] to these entry logs. This provides polynomial-bit approximate evaluations of
$$
 f^\kappa(x)=\log F^\kappa(e^x)
\tag{22}
$$
and rational local policies with small prescribed relative-log error.

The map (22) is monotone and additively homogeneous, hence maximum-norm nonexpansive. Let $h^\kappa=\log Y^\kappa$ normalized by subtracting its minimum. It has an explicit span bound from Lemma 1: every entry of a regularized stationary saddle matrix is at least $\kappa$, and its radius is at most $e^U+n$. From the eigenrelation at a coordinate of minimum $Y^\kappa$ and a coordinate of maximum $Y^\kappa$,
$$
 r_\kappa\min_iY^\kappa_i\ge\kappa\max_jY^\kappa_j,
 \qquad
 0\le h^\kappa_i\le H_\kappa=U+D+n+1 .
\tag{23}
$$
Here we used $\log(e^U+n)\le U+\log(n+1)\le U+n+1$. Similarly $\|f^\kappa(0)\|_\infty\le U+n+1$. These numbers have polynomial binary length.

To make the conditional bit complexity explicit, let $\epsilon=2^{-k}$ be the requested cost accuracy, and choose dyadic $\eta\le\min(1/64,\theta\epsilon/64)$ with $s=O(k+L+1)$, where $L$ is input length. Use this $\eta$ in (18). Choose dyadic $0<\alpha\le\eta/(16(H_\kappa+1))$ with maximal dyadic power under that bound. On a binary-sized box with radius $B\ge (U+n+1)/\alpha+H_\kappa+1$ use the contraction
$$
 x\longmapsto f^\kappa((1-\alpha)x).
\tag{24}
$$
Its modulus and output precision exponents have polynomial length. The preceding log-matrix oracle evaluates the affine-normalized version at polynomial-bit dyadic queries, as required by [OAI, Theorem 8]. Thus conditionally compute an approximation $\widehat x$ to its fixed point, with unscaled error at most $\eta/16$.

Exactly as in [S1, §4.2], compare the fixed point with $h^\kappa+(\log r_\kappa)/\alpha\,\mathbf1$ using (23). Its residual in (24) is at most $\alpha H_\kappa$, so its distance from the true discounted fixed point is at most $H_\kappa$. Consequently
$$
 |\alpha\widehat x_i-\log r_\kappa|\le3\eta/16,\qquad
 \|f^\kappa((1-\alpha)\widehat x)-\widehat x\|_\infty\le\eta/8 .
\tag{25}
$$
Return the scalar $\alpha\widehat x_1/\theta$ to the desired rational rounding accuracy. By (20),(25), its absolute error before optional rounding is at most $2\eta/\theta\le\epsilon/32$.

Put $z=(1-\alpha)\widehat x$ (a common coordinate shift may be subtracted for convenience). Equations (25) imply
$$
 |f^\kappa_i(z)-z_i-\log r_\kappa|<\eta/2 .
$$
At each state obtain the local rational row policy $\mu_\epsilon$ and column policy $\nu_\epsilon$ from the log matrix oracle with relative log error at most $\eta/2$, using (21) at this $z$. With the conceptual positive vector $Y=e^z$, their uniform local guarantees are the following vector inequalities against all stationary opponent mixtures:
$$
 (K^{\mu_\epsilon,\nu}+\kappa\mathbf J)Y
       \le e^{\log r_\kappa+\eta}Y
       \quad\text{for all }\nu,\qquad
 (K^{\mu,\nu_\epsilon}+\kappa\mathbf J)Y
       \ge e^{\log r_\kappa-\eta}Y
       \quad\text{for all }\mu .
\tag{26}
$$
They are simultaneously one-step bounds at every individual state. Ordinary rational policy representations follow from the rational capped LP output and row renormalization of [S1, §3]. In particular neither $e^{-D}$ nor the huge entries of $Y$ are returned as uncompressed rational probabilities or coefficients.

## 6. Transferring policies and certifying the full-support payoff

The minimizing side transfers directly because all added entries are nonnegative. For every stationary opponent $\nu$, the first inequality of (26) and positivity of $Y$ give
$$
 \log\rho(K^{\mu_\epsilon,\nu})
   \le\log r_\kappa+\eta\le\log r+2\eta .
\tag{27}
$$
For the maximizing side the added terms cannot just be deleted from its lower local inequality. Instead use the uniform spectral perturbation estimate (19) together with the second inequality of (26):
$$
 \log\rho(K^{\mu,\nu_\epsilon})
 \ge\log\rho(K^{\mu,\nu_\epsilon}+\kappa\mathbf J)-\eta
 \ge\log r_\kappa-2\eta\ge\log r-2\eta
       \quad\text{for all }\mu .
\tag{28}
$$
This is the precise transfer that makes the maximizing certificate valid even if the original transition has no positive eigenvector. Equations (27)–(28) and $\eta/\theta\le\epsilon/64$ prove the spectral approximate saddle for the scaled log objective.

To get the all-history upper bound, the first inequality of (26) implies the same one-step inequality with the original unregularized matrix and against each conditional action distribution. Iterating conditional expectations of
$$
 e^{\sum_{t<T}u}Y_{X_T}
$$
as in [S1, §5] gives for every initial state and every opposing history-dependent policy
$$
 \mathbb E_i^{\mu_\epsilon,\sigma}e^{\sum_{t<T}u}
 \le e^{T(\log r_\kappa+\eta)}Y_i/\min_jY_j
 \le e^{T(\log r+2\eta)+\operatorname{span}(z)} .
\tag{29}
$$
The upper bound is independent of $i$, so it also holds after averaging over any initial state law. Normalized division after the logarithm gives (5).

For the lower bound FIX the computed stationary maximizing policy $\nu_\epsilon$. Equation (13) applies to its unregularized one-player minimizing operator $F^{\nu_\epsilon}$, and (28) gives
$$
 r_{\rm low}:=r(F^{\nu_\epsilon})
     =\min_\mu\rho(K^{\mu,\nu_\epsilon})
     \ge e^{\log r-2\eta}.
$$
By the unconditional existence result (10) applied to this one-player operator, it has a nonnegative eigenvector $Y_{\rm low}$ with eigenvalue $r_{\rm low}$ and maximum coordinate one. We need not compute its support or its entries. Monotonicity and homogeneity give
$(F^{\nu_\epsilon})^T\mathbf1\ge r_{\rm low}^T Y_{\rm low}$.
As in (15)–(16), finite-horizon dynamic programming then implies against ANY history-dependent Min,
$$
 \mathbb E_\zeta^{\pi,\nu_\epsilon}e^{\sum_{t<T}u}
 \ge r_{\rm low}^T\zeta^{\mathsf T}Y_{\rm low}
 \ge e^{T(\log r-2\eta)}\min_i\zeta_i .
\tag{30}
$$
This holds for any full-support initial law and no lower-bound computation of a possibly nearly zero eigenvector coordinate enters the certificate. The normalized log yields (6). Both estimates (29)–(30) apply for every $T\ge1$, and by taking the appropriate limits prove the asserted approximate saddle for (3) and its liminf version. This completes Theorem B.

Every coefficient or log scale in (18),(21),(23)–(25) has polynomial binary length. The parent log matrix evaluation and policies are certified at polynomial-bit precisions using ordinary rational LP. There is only ONE regularized global log contraction to solve, not a sequence of increasing communication classes or a numerical limit requiring unbounded precision. These facts prove the stated bit complexity under [OAI].

## 7. Source and attribution

[CGGZ] F. Chen, X. Guo, X. Guo, J. Zhang, *Algorithms for zero-sum stochastic games with the risk-sensitive average criterion*, arXiv:2505.04546v1, May 7, 2025, https://arxiv.org/pdf/2505.04546v1 . Exact fixed-state entropic model, Assumption 3.1, positive eigenvalue/eigenfunction and fixed-state saddle in Proposition 3.1, value/near-policy approximation algorithms in Theorems 3.1 and 4.1. The full-support initial-law objective here is deliberately different from their individually fixed-state objective without irreducibility.

[S1] B. Stone, *Polynomial-bit value approximation and stationary near-optimal play in concurrent risk-sensitive stochastic games: All positive risk parameters under the standard every-policy irreducibility condition*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/2bb1bddf6b90e76c65f569c5191a65d9f16e8638/Theoretical-Computer-Science/ChenGuoGuoZhang-EntropicConcurrentGames-AllRiskParameters-PolynomialBitValueStationarySaddle-20270101 . The positive log-matrix-game oracle using a moderate cap, rational LP and deletion of risky minimizing rows, and the discounted logarithmic eigenpair approximation with policy extraction are imported from that exact theorem. No novelty is asserted for these steps again.

[SA] B. Stone, *Polyhedral multiplicative games and independent-row matrix products: exact polynomial-time algorithms conditional on the maximum-norm contraction theorem*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/9264cbc0d1a717953c3ebd8d4a18a74ac77e454a/Theoretical-Computer-Science/AsarinAkian-PolyhedralMultiplicativeGames-ExactPolynomialTime-IndependentRowMatrixProducts-20270101 . Independent-row and turn-based model, with exact algebraic strategy/value recovery for ordinary rational coefficients, not the general simultaneous-move log-cost model.

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, Section 8, Theorem 8, actual PDF p.38. https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . Conditional maximum-norm contraction approximation input used only for the algorithmic conclusions.

[P] X. Peng, *Polynomial-time value approximation and near-optimal play in concurrent stochastic games*, Hexagon 2612.02437v1, https://hexagonmath.org/pdf/2612.02437v1 . Adjacent simultaneous-move additive games with very small discounts and matrix game rescaling, different payoff.

Classical independent-row spectral saddle results, positive-cone Perron–Frobenius and Brouwer methods, matrix spectral continuity and determinant perturbation, and one-player finite-horizon dynamic programming are standard antecedents. The contribution is the exact global full-support-initial-law formulation and its stationary mixed spectral saddle for concurrent multiplicative scores, together with the uniform log-regularization transfer enabling a conditional polynomial-bit no-irreducibility algorithm. The fixed-initial-state risk-sensitive game without irreducibility is not solved here; no claim is made that the individual statewise values coincide or that the average of the individual logarithmic values equals (3).

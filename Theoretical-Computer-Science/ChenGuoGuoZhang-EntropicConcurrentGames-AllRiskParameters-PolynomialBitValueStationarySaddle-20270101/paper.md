# Polynomial-bit value approximation and stationary near-optimal play in concurrent risk-sensitive stochastic games

## All positive risk parameters under the standard every-policy irreducibility condition

Blake Stone — January 1, 2027

### Abstract

Conditional on the maximum-norm contraction oracle theorem reported in OpenAI's November 24, 2026 manuscript, we give deterministic polynomial-bit algorithms for the value and stationary approximate saddle strategies of finite two-player simultaneous-move zero-sum stochastic games with the risk-sensitive average criterion. Under the exact irreducibility assumption of Chen, Guo, Guo and Zhang (2025), the algorithm works for every positive binary rational risk parameter, with binary rational costs of arbitrary magnitude, including costs depending on the following state. The precision cost is polynomial in the logarithm of the inverse desired additive error. The earlier value iteration and policy approximation results are explicitly credited; their approximate-saddle algorithm has a small-risk-parameter condition. The new proof combines a polynomial-bit nonlinear eigenvector span bound, a tiny-discount maximum-norm contraction in logarithmic coordinates, and a capped positive-matrix-game oracle with certified policy transfer. The latter avoids materializing any huge exponential coefficients, using exact rational linear programming and removing the tiny mass of risky minimizing rows. The returned stationary rational policies guarantee the approximate value against arbitrary history-dependent strategies from every state, with an explicit finite-horizon correction. No exact algebraic value claim is made for transcendental exponential data, and no irreducibility-free concurrent mean-payoff claim is made.

## 1. Model, source, and conditional computational input

Let $E=\{1,\ldots,n\}$ be a finite state space and let $A_i,B_i$ be nonempty finite action sets at state $i$. Min (player 1) and Max (player 2) independently randomize their actions at each stage given the public history. Given state $i$ and actions $a,b$, the next state $j$ has probability $p_{ij}^{ab}$, where each row is stochastic. Let $c_{ij}^{ab}$ be the stage cost, and let $\theta>0$ be the risk-sensitivity parameter. All transition probabilities, costs, and $\theta$ are binary rationals in an explicit table; costs may have either sign. The zero-sum payoff to Min is
$$
 J_i(\pi,\sigma)=\limsup_{T\to\infty}\frac1{\theta T}
 \log\mathbb E_i^{\pi,\sigma}
     \exp\!\left(\theta\sum_{t=0}^{T-1}c_{X_t X_{t+1}}^{A_t B_t}\right).
\tag{1}
$$
The policies $\pi,\sigma$ can be arbitrary randomized history-dependent policies. The associated upper value is $\inf_\pi\sup_\sigma J_i(\pi,\sigma)$, the lower value is $\sup_\sigma\inf_\pi J_i(\pi,\sigma)$.

We impose the following assumption, exactly the finite-state irreducibility condition used in Chen, Guo, Guo and Zhang [CGGZ], arXiv:2505.04546v1.

**(IR).** For every choice of one deterministic stationary Min action and one deterministic stationary Max action at each state, the resulting $n\times n$ stochastic transition matrix is irreducible.

This permits periodic chains and arbitrary missing transitions, as long as every such pair of pure stationary policies has strongly connected support. It is stronger than existence of some irreducible policy. The source [CGGZ], §2 Eq. (2.3), uses (1) with cost depending only on state and actions, and nonnegative costs; dependence on the next state and signed costs are harmless extensions included in our proof. The source's Assumption 3.1 is exactly (IR). Its Proposition 3.1 establishes a positive nonlinear eigenvector, an initial-state-independent value and a stationary saddle point. Its Proposition 3.2 gives the irreducibility coefficient and a verification criterion. Its Theorem 3.1 gives a convergent value approximation by iterated multiplicative Bellman scores. Theorem 4.1 supplies approximate stationary saddle strategies using a further condition
$$
 \theta<-\log(1-\gamma)/(nM_c)
$$
in their notation ($\gamma$ the irreducibility coefficient and $M_c$ the cost range). These are direct antecedents; we do not claim the first existence theorem for stationary saddle points or the first risk-sensitive iteration algorithm.

The computational input used here is Theorem 8 of OpenAI, *Strongly polynomial linear programming*, November 24, 2026 [OAI], Section 8, actual PDF p.38. A maximum-norm contraction on $[-1,1]^n$ with factor at most $1-2^{-b}$ can be approximated to distance $2^{-k}$ from its fixed point in deterministic bit time polynomial in $n,b,k$, counting all dyadic evaluation-oracle query and answer bits. The oracle receives dyadic points in the cube and a requested precision $m$, and returns dyadic points in the cube with $m$ fractional bits and error at most $2^{-m}$. We use ordinary rational linear programming for the local capped games. All our polynomial-time assertions using this fixed-point algorithm are conditional on the reported [OAI] theorem, not an independent validation of it.

**Theorem A.** Assume [OAI, Theorem 8]. For the model above satisfying (IR), let $L$ be the total input bit length, let $k\ge1$ be an accuracy parameter, and put $\varepsilon=2^{-k}$. There is a deterministic algorithm with bit complexity polynomial in $L+k$ which computes:

1. a rational estimate $\widehat\rho$ with $|\widehat\rho-\rho|\le\varepsilon$, where $\rho$ is the value of (1), independent of the initial state;
2. ordinary binary rational stationary randomized policies $\pi_\varepsilon,\sigma_\varepsilon$, polynomial in representation length, satisfying
$$
 J_i(\pi_\varepsilon,\sigma)\le\rho+\varepsilon
       \quad\text{for all }\sigma,\qquad
 J_i(\pi,\sigma_\varepsilon)\ge\rho-\varepsilon
       \quad\text{for all }\pi
\tag{2}
$$
from every initial state $i$ simultaneously;
3. a rational log-vector $z\in\mathbb Q^n$ of polynomial bit length yielding a finite-horizon certificate: replacing $J$ in (2) by the finite-$T$ quantity in (1), the same upper/lower inequalities hold with an additional error $\operatorname{span}(z)/(\theta T)$, where $\operatorname{span}(z)=\max_i z_i-\min_i z_i$.

The theorem puts **no smallness condition on $\theta$ or the cost range**. These may be exponentially large in ordinary magnitude relative to their binary input lengths; the algorithm does not write the associated exponential utility coefficients explicitly. It also decides whether (IR) holds using polynomial graph operations. Our approximation theorem does not assert exact equality decisions for arbitrary real, potentially transcendental values. It is not a simultaneous-move additive average-payoff theorem and does not require stationary optimality for those different objectives.

## 2. Nonlinear eigenvector existence and quantitative span

Write $u_{ij}^{ab}=\theta c_{ij}^{ab}$, and set $U=\max(1,\max_{i,j,a,b}|u_{ij}^{ab}|)$. This is a rational number of polynomial bit length, not necessarily of polynomial numerical magnitude. For $Y\in\mathbb R_{\ge0}^n$ define
$$
 F_i(Y)=\operatorname{val}_{a\ {\rm Min},\, b\ {\rm Max}}
       \left[\sum_j p_{ij}^{ab}e^{u_{ij}^{ab}}Y_j\right]_{a,b}.
\tag{3}
$$
Here $\operatorname{val}$ is the ordinary finite matrix-game value: the minimum over row mixtures of the maximum over column mixtures (with equality to the reversed extrema). The map is continuous, monotone, positively homogeneous, and sends every strictly positive vector to a strictly positive vector. In each local game the maximum and minimum of the entries bound the value. In particular,
$$
 e^{-U}\min_jY_j\le F_i(Y)\le e^U\max_jY_j .
\tag{4}
$$

### 2.1. The positive eigenpair

For completeness, the following elementary argument extends the source existence result to signed outcome-dependent costs with no additional assumption. For $\xi>0$ consider
$$
 F_\xi(Y)=F(Y)+\xi(\sum_jY_j)\mathbf1.
$$
Normalize this map on the nonnegative simplex to have coordinate sum 1. It is a continuous self-map of the simplex because its coordinate sum is positive there. Brouwer's theorem gives a positive normalized fixed vector $Y^\xi$ and $\lambda_\xi>0$ with $\lambda_\xi Y^\xi=F_\xi(Y^\xi)$. At its smallest and largest coordinates, (4), positivity, and $\max_iY^\xi_i\ge1/n$ show
$$
 e^{-U}\le\lambda_\xi\le e^U+n\xi .
$$
By compactness along some sequence $\xi\downarrow0$ we get a nonzero nonnegative vector $Y^*$ of sum 1, and $\lambda\in[e^{-U},e^U]$ with $F(Y^*)=\lambda Y^*$.

At every state choose a pair of saddle mixtures for the finite matrix game (3) with parameter $Y^*$. Let $K$ be the corresponding nonnegative matrix, i.e.
$$
 K_{ij}=\sum_{a,b}\mu_i^*(a)\nu_i^*(b)
                  p_{ij}^{ab}e^{u_{ij}^{ab}},
 \qquad K Y^*=\lambda Y^*.
$$
For each state choose a Min and a Max pure action individually of maximal probability under those mixtures. Their chosen deterministic pair's transition support is contained in the support of $K$, since their probabilities are positive. It is irreducible by (IR). Thus $K$ is irreducible. The nonzero nonnegative eigenvector $Y^*$ is strictly positive: for any state $i$, pick a directed positive-entry path in $K$ to some state $j$ where $Y^*_j>0$, and use $\lambda^tY^*=K^tY^*$ along that length-$t$ path.

Put $\chi=\log\lambda$ and $h=\log Y^*$, then subtract a common constant from $h$ so that $\min_i h_i=0$. Define the logarithmic operator
$$
 f_i(x)=\log F_i(e^x),\qquad x\in\mathbb R^n
\tag{5}
$$
with coordinatewise exponentiation and logs. It is monotone and additively homogeneous: $f(x+a\mathbf1)=f(x)+a\mathbf1$. Therefore it is nonexpansive in maximum norm, by comparing inputs shifted by the norm of their difference. The eigenpair equation becomes
$$
 f(h)=h+\chi\mathbf1.
\tag{6}
$$

The exact local saddle mixtures at $Y^*$ give both players uniform stationary guarantees on the long-run objective against arbitrary history-dependent opponents. The proof is the same conditional-expectation argument used for the approximate policies in §5 below, with error zero: applying the local row/column saddle inequalities at $Y^*$ multiplies its weighted conditional expectation at each step by at most or at least $\lambda$. Since $Y^*$ is strictly positive and finite, its terminal ratio contributes only $O(1/T)$ to (1). Thus $\rho=\chi/\theta$ is the common value and these exact policies are a saddle. This also identifies the value if the limsup in (1) is instead liminf. The proof is an existence argument; computing a rational exact representation of this eigenpair or saddle is not required.

### 2.2. A polynomial-BIT bound on the span of $h$

Let $D=\max_i\max(|A_i|,|B_i|)$, and let $p_*>0$ be the least positive transition-table entry. With the explicit rational encoding of length $L$ we have $D\le2^L$ and $p_*\ge2^{-L}$, after harmlessly increasing $L$ to at least 1. In the existence proof above the chosen maximal-probability actions have probabilities at least $1/|A_i|$ and $1/|B_i|$, respectively. Along every arc of their irreducible pure-pair support,
$$
 K_{ij}\ge D^{-2}p_*e^{-U}\ge e^{-U-3L}
\tag{7}
$$
using $\log 2<1$. For any states $i,j$ choose a simple directed path from $i$ to $j$ in this graph of length at most $n-1$. If $i=j$ use the length-zero path. For a path of length $t$,
$$
 \lambda^tY_i^*=(K^tY^*)_i\ge e^{-t(U+3L)}Y_j^* .
$$
Using $\lambda\le e^U$ yields
$$
 0\le h_i\le H,\qquad H=n(2U+3L+1).
\tag{8}
$$
The last displayed formula uses our normalization and a path from a minimum to a maximum coordinate. Hence $H$ has polynomial binary length in the input even when $U$ is numerically huge. No exponential utility coefficient or very small probability of an unknown exact saddle strategy must be explicitly computed to obtain this bound. The majority-action path is the device eliminating dependence on the patience of the exact saddle mixtures.

### 2.3. Verification of (IR)

There is a direct polynomial graph test. For each target state $j$, start with $S_0=\{j\}$ and repeatedly add state $i$ when EVERY action pair $(a,b)$ at $i$ has at least one possible successor in the current set. If the closure is all states, then any deterministic stationary pair admits a path from every state to $j$, by induction on the addition rank. If the closure is proper, for each state outside choose one action pair whose entire support stays outside; these choices define a pure stationary pair having a proper nonempty closed set avoiding $j$, violating irreducibility. Thus (IR) holds exactly when every such closure is all of $E$. Each closure takes at most $n$ additions, with explicit transition-support checks. This is a support-level form of the irreducibility test in [CGGZ, Proposition 3.2], not a new irreducibility characterization claim.

## 3. A positive-matrix-game oracle on an exponentially wide log scale

The crucial numerical issue is that $e^{u_{ij}^{ab}+x_j}$ may be impossible even to WRITE as an ordinary dyadic number in polynomial bit length. The proof uses a log-domain matrix game oracle with controlled capping. This exploits positivity of the entries; it is not a general algorithm for exponentially scaled signed matrix games.

**Lemma.** Fix a finite $a\times b$ strictly positive matrix $M$, specified by real logarithms $\ell_{ij}=\log M_{ij}$ which can be evaluated to requested dyadic absolute precision in polynomial bit time. Assume a bound on $\max|\ell_{ij}|$ of polynomial binary length. For any dyadic $0<\delta\le1/16$ there is a deterministic algorithm, of bit complexity polynomial in $a+b$, the representation/query lengths of the logarithms, and $\log(1/\delta)$, returning a rational log-value estimate $t$ and rational row and column mixtures $p,q$ satisfying
$$
 |\log\operatorname{val}M-t|\le\delta,\qquad
 \max_j\sum_i p_i M_{ij}\le e^{2\delta}\operatorname{val}M,\qquad
 \min_i\sum_j M_{ij}q_j\ge e^{-2\delta}\operatorname{val}M.
\tag{9}
$$
In particular the estimate and policy probabilities have ordinary polynomial binary length. No dependence polynomial in the NUMERICAL exponential range is required.

Proof. For a rational test threshold $\tau$ consider the conceptual scaled matrix $N=e^{-\tau}M$. Choose dyadic $0<\zeta\le\delta/64$ and a positive integer power of two $C\ge64(a+1)/\delta$ with $\log C=O(\log(a+1)+\log(1/\delta))$. Construct an explicit nonnegative rational matrix $\widehat N$ with
$$
 0\le \widehat N_{ij}\le \min(C,N_{ij}),\qquad
 0\le \min(C,N_{ij})-\widehat N_{ij}\le\zeta .
\tag{10}
$$
This can be done entrywise with only polynomial bits. Indeed the scalar map $v\mapsto\min(C,e^v)$ is globally $C$-Lipschitz, and evaluating it to absolute error $\zeta/4$ requires precision $O(\log C+\log(1/\zeta))$ in $v$. With that precision approximate $v=\ell_{ij}-\tau$. If it is very negative, the correct value is below the requested precision, and if it exceeds $\log C$ by a certified margin the value is $C$; in the remaining region ordinary exponential evaluation is on an interval of size $O(\log C+\log(1/\zeta))$. Taking a lower validated dyadic approximation (or subtracting the error bound, clipping to the nonnegative range and rounding down) gives (10). Standard elementary dyadic exp/log approximation algorithms on polynomial-size intervals suffice. No huge unscaled $N_{ij}$ needs to be formed or compared exactly with $C$.

Solve the explicit rational matrix game $\widehat N$ by polynomial-bit primal and dual LP, obtaining its value $v$ and saddle mixtures $\widehat p,\widehat q$. Since $\widehat N\le N$ entrywise,
$$
 \operatorname{val} N\ge v,\qquad
 \min_i\sum_j N_{ij}\widehat q_j\ge v.
\tag{11}
$$

We prove the complementary upper estimate whenever $v\le2$. Call a row risky if some entry $\widehat N_{ij}$ is at least $C-\zeta$. In that case $\widehat p_i(C-\zeta)\le v$ by the minimizing guarantee of $\widehat p$ at that single column and nonnegativity of all entries. Hence the total mass $\beta$ of risky rows obeys
$$
 \beta\le av/(C-\zeta)\le\delta/16 .
\tag{12}
$$
Delete these rows from the row mixture and renormalize; the remaining mass is positive by (12). For every retained row and every column the original scaled entry satisfies $N_{ij}<C$, because otherwise (10) would make that row risky. Thus $N_{ij}\le\widehat N_{ij}+\zeta$ there. For the new minimizing mixture $p$,
$$
 \max_j\sum_i p_iN_{ij}\le\frac{v+\zeta}{1-\beta}
       \le v+\delta/4 \qquad(v\le2).
\tag{13}
$$
The last numeric inequality follows from
$(\zeta+v\beta)/(1-\beta)
 \le(\delta/64+2\delta/16)/(1-\delta/16)<\delta/4$.
All deletion and renormalization operations are on the rational LP output, take polynomial bit time, and need no exact giant-entry calculation.

For a test threshold $\tau$, if $v>1$, (11) proves $\log\operatorname{val}M>\tau$. If $v\le1$, (13) gives $\operatorname{val}N\le1+\delta/4$, hence $\log\operatorname{val}M\le\tau+\delta/4$. These are valid one-sided bounds with no uncertain equality branch. Start with rational bounds $l\le\log\operatorname{val}M\le h$ from the minimum and maximum entry logarithms enlarged by 1 (using approximations of precision at most 1/2). At the midpoint $\tau=(l+h)/2$, update $l$ to $\tau$ in the first case and $h$ to $\min(h,\tau+\delta/4)$ in the second. The interval width at each step is at most half its previous width plus $\delta/4$. It becomes at most $\delta$ after a number of steps polynomial in the binary length of the initial range and $\log(1/\delta)$. The rational threshold and interval numbers have polynomial binary length throughout.

Now take $t=h$ at termination and repeat (10)–(13) at threshold $t$. The conceptual scaled value satisfies
$$
 e^{-\delta}\le\operatorname{val}N\le1,\qquad v\le1.
$$
The row mixture (13) has guarantee at most $1+\delta/4$, hence at most $e^{2\delta}\operatorname{val}N$. By (13), $v\ge\operatorname{val}N-\delta/4\ge1-5\delta/4\ge e^{-2\delta}$ for $0<\delta\le1/16$. Thus (11) gives Max a lower bound at least $e^{-2\delta}\operatorname{val}N$ (since $\operatorname{val}N\le1$). Rescaling by the conceptual factor $e^t$ proves (9). This completes the lemma.

The positivity in (12) is essential. One cannot naively cap arbitrary signed large payoff entries or transfer an unmodified minimizing policy from a capped game. The two policies in the lemma are obtained differently: Max keeps the clipped-game column policy, whereas Min discards risky rows and renormalizes.

## 4. Solving the logarithmic eigenvalue problem by a tiny discount

### 4.1. Evaluating $f$ without forming exponentials

For the local matrix in (3) with $Y=e^x$, its entry logs are
$$
 \ell_{ab}(x)=\log\sum_{j:p_{ij}^{ab}>0}
              p_{ij}^{ab}e^{u_{ij}^{ab}+x_j}.
\tag{14}
$$
They are computable to arbitrary dyadic absolute precision in polynomial bit time in the table length, query length and precision exponent. To verify, subtract
$$
 m_{ab}=\max_{j:p_{ij}^{ab}>0}(u_{ij}^{ab}+x_j)
$$
before exponentiating. It is an exact rational maximum at a dyadic input $x$. The normalized sum then lies in $[p_*,1]$, because at least one normalized exponent is zero and all others are nonpositive. To approximate its logarithm to error $2^{-s}$ it suffices to approximate the sum to suitably smaller error of order $p_*2^{-s}$; this uses only $O(L+s+\log n)$ fractional bits. Very negative exponents can be omitted with an explicitly bounded absolute error, while the remaining arguments are of polynomial numerical size in that precision length. Finally add $m_{ab}$ to the result. The log itself has polynomial binary length even if $m_{ab}$ has huge numerical magnitude.

Apply the lemma of §3 to the positive local matrix with entry logs (14). It supplies the log-value $f_i(x)$ to arbitrary required dyadic precision in polynomial-bit time and, when desired, ordinary rational local policies whose multiplicative guarantees have prescribed small logarithmic errors. The local LP matrices are capped and dyadic, so the polynomial bound does not hide an exponential cost for writing the true matrices in (3).

### 4.2. Discount and the eigenfunction comparison

Choose a positive dyadic $\eta$ satisfying
$$
 \eta\le\min(1/64,\theta\varepsilon/64),
 \qquad \log_2(1/\eta)=O(k+L+1).
\tag{15}
$$
Take a positive dyadic $\alpha\le\eta/(16(H+1))$, with the largest dyadic power satisfying this inequality, so $\log(1/\alpha)$ has polynomial bit length in the stated parameters. Let
$$
 G(x)=f((1-\alpha)x),\qquad x\in\mathbb R^n .
\tag{16}
$$
It is a maximum-norm contraction with factor at most $1-\alpha$, and $\|f(0)\|_\infty\le U$ by (4). Therefore it maps a box $[-B,B]^n$ into itself whenever $\alpha B\ge U$. Choose integer $B\ge U/\alpha+H+1$ of polynomial binary length. The map can be affinely normalized to the cube in [OAI, Theorem 8], and §4.1 is a polynomial precision evaluation oracle: dyadic input in the normalized cube gives a polynomial-length dyadic unscaled point, and requesting the required additional value bits before exact affine scaling costs only $O(\log B)$ extra bits. Oracle answers can be clipped to the cube and rounded to the requested dyadic grid without worsening beyond a permitted error bound if one evaluates to a few extra bits. Thus the conditional theorem computes a dyadic approximation $\widehat x$ to the unique fixed point $x^\alpha$ of (16), with unscaled error at most $\eta/16$, using polynomial bit time.

The magnitude of the discounted logarithmic vector itself can be huge. The following comparison makes its value information uniform without computing an exact eigenvector. Let $h$ be the normalized eigenfunction from (6)–(8). Put
$$
 x^{\rm ref}=h+(\chi/\alpha)\mathbf1 .
$$
By additive homogeneity,
$$
 G(x^{\rm ref})-x^{\rm ref}=f((1-\alpha)h)-h-\chi\mathbf1 .
$$
This has norm at most $\alpha H$ by (6) and nonexpansiveness of $f$. The contraction inequality gives
$$
 \|x^\alpha-x^{\rm ref}\|_\infty
 \le\frac{\|G(x^{\rm ref})-x^{\rm ref}\|_\infty}{\alpha}
 \le H .
\tag{17}
$$
Here $x^{\rm ref}$ lies in the chosen box, since $|\chi|\le U$. Consequently,
$$
 |\alpha\widehat x_i-\chi|
 \le 2\alpha H+\alpha\eta/16
 \le3\eta/16 .
\tag{18}
$$
Also the approximate fixed-point residual is at most $\eta/8$, since
$$
 \|f((1-\alpha)\widehat x)-\widehat x\|_\infty
 \le(2-\alpha)\|\widehat x-x^\alpha\|_\infty\le\eta/8 .
\tag{19}
$$
This is why we compute the fixed point in UNscaled log coordinates to small absolute accuracy, not merely its scalar growth rate.

Return, for example, a rational approximation to $\alpha\widehat x_1/\theta$ rounded finely enough to give total error at most $\varepsilon$. By (15) and (18) its error before optional rounding is at most $3\eta/(16\theta)\le\varepsilon/64$. The output has polynomial bit length and the same estimate applies to the common value at any initial state.

## 5. Ordinary rational stationary policies with all-history guarantees

Set $z=(1-\alpha)\widehat x$, and optionally subtract its minimum coordinate from the whole vector to make its smallest coordinate zero. Additive homogeneity implies that this common shift leaves every local ratio $F_i(e^z)/e^{z_i}$ unchanged. By (18)–(19),
$$
 \left|f_i(z)-z_i-\chi\right|
 \le 3\eta/16+\eta/8<\eta/2,\qquad i\in E .
\tag{20}
$$
This is the approximate nonlinear eigenrelation used to extract a saddle. Its exponentiated form is considered only as a mathematical inequality, not as a matrix written by the algorithm.

At each state apply the log-matrix-game lemma to (14) with parameter at most $\eta/4$. Use its returned rational minimizing row mixture $\pi_\varepsilon(\cdot\mid i)$ and maximizing column mixture $\sigma_\varepsilon(\cdot\mid i)$. Their respective guarantees on the positive matrix in (3) at $Y=e^z$ are at most $e^{\eta/2}F_i(Y)$ and at least $e^{-\eta/2}F_i(Y)$. By (20), for EVERY alternative action mixture of the opponent at state $i$,
$$
 \begin{split}
 \sum_{a,b,j}\pi_\varepsilon(a\mid i)\nu(b)
              p_{ij}^{ab}e^{u_{ij}^{ab}}Y_j
 &\le e^{\chi+\eta}Y_i,\\
 \sum_{a,b,j}\mu(a)\sigma_\varepsilon(b\mid i)
              p_{ij}^{ab}e^{u_{ij}^{ab}}Y_j
 &\ge e^{\chi-\eta}Y_i .
 \end{split}
\tag{21}
$$
This holds without a stationary assumption on $\mu$ or $\nu$.

To turn (21) into dynamic guarantees, apply the stationary minimizing policy against an arbitrary history-dependent opponent. Conditional on the history through time $t$, with current state $X_t=i$, its local independent action distribution fits the first inequality (21). Define the nonnegative random variable
$$
 Z_t=Y_{X_t}\exp\!\left(\sum_{s=0}^{t-1}
                          u_{X_sX_{s+1}}^{A_s B_s}\right).
$$
Equation (21) gives
$$
 \mathbb E[Z_{t+1}\mid\text{history through }t]\le e^{\chi+\eta} Z_t.
$$
Taking expectations and iterating yields $\mathbb E_i Z_T\le e^{T(\chi+\eta)}Y_i$. Since $Y_{X_T}\ge\min_jY_j>0$,
$$
 \mathbb E_i^{\pi_\varepsilon,\sigma}
       e^{\sum_{t<T}u_{X_t X_{t+1}}^{A_t B_t}}
 \le e^{T(\chi+\eta)}\,Y_i/\min_jY_j .
$$
The stationary maximizing policy has the analogous lower bound $e^{T(\chi-\eta)}Y_i/\max_jY_j$ against every minimizing policy. Taking $\log/(\theta T)$ proves
$$
 \frac{\chi-\eta}{\theta}-\frac{\operatorname{span}(z)}{\theta T}
 \ \le\ \frac1{\theta T}\log\mathbb E_i^{\pi,\sigma_\varepsilon}e^{\sum_{t<T}u},
 \qquad
 \frac1{\theta T}\log\mathbb E_i^{\pi_\varepsilon,\sigma}e^{\sum_{t<T}u}
 \ \le\ \frac{\chi+\eta}{\theta}+
             \frac{\operatorname{span}(z)}{\theta T}.
\tag{22}
$$
These are separate opponent-uniform inequalities, not an assertion that one policy pair creates both inequalities against a different profile simultaneously. Both hold for every horizon and every initial state. Since $\eta/\theta\le\varepsilon/64$ by (15), they imply all assertions of (2) and the finite-horizon version of Theorem A, with room to spare. In particular the proof does not require $\theta$ small or an opponent's strategy to be stationary. If a finite-horizon target of additive error $\varepsilon$ is desired, a horizon of order $(1+\operatorname{span}(z))/(\theta\varepsilon)$ suffices up to a universal constant. Its binary length is polynomial, although its numerical size need not be.

All computations of policies in this section use capped rational local matrix games from §3 applied to exact dyadic log inputs. Thus the returned ordinary rational probability vectors (including exact zeros) and the log-vector have polynomial bit descriptions. The potential vector $Y=e^z$ may have enormous entries or tiny ratios; it is not returned as an uncompressed finite rational vector, and no such computation is needed. The dependence on $\varepsilon$ is polynomial in its requested bit precision $k$, on $\theta$ in its binary input length, and on the costs in their binary input lengths, as stated. This proves Theorem A.

## 6. Discussion and source attribution

The source [CGGZ] introduced a direct iterative algorithm for approximating both values and saddle points under irreducibility, with a small-risk-parameter requirement in the saddle-point convergence theorem. The present result conditionally changes the complexity and removes that additional smallness restriction: the value and both ordinary rational stationary approximate policies are obtainable in deterministic polynomial BIT time for the complete positive binary rational $\theta$ range under the same every-pure-pair irreducibility hypothesis. Signed costs, and costs of the next state conditional on current actions, require no different argument. The positive eigenpair and stationary saddle existence in general are earlier results; our direct Brouwer construction here explicates the weighted outcome extension for this finite setting. The new quantitative span estimate, compact log-domain local oracle, and tiny-discount computation are the mechanisms providing the complexity improvement.

For risk-neutral simultaneous-move average reward games the relevant criterion is entirely different: even stationary optimal play need not exist. Xuyang Peng's recent result [P] treats concurrent additive mean-payoff and reachability using sparse binary discount scales and local matrix-game rescaling. We explicitly credit that broad adjacent computational method; our conclusion concerns the multiplicative exponential criterion and the positive-matrix capping and minimizing-row deletion that preserve relative guarantees. It is not a new solution of ordinary additive concurrent stochastic games. Our earlier [SA] result concerns turn-based multiplicative games with succinct independent polyhedral rows and binary rational multipliers, allowing exact algebraic strategy/value recovery in that different model. It does not subsume the simultaneous mixed-action games here, where the arbitrary binary rational log-cost format may produce transcendental exponential coefficients. The present theorem assumes (IR), whose removal may affect both existence of a common eigenvector and the form of approximate stationary policies; we do not claim that removal.

### References

[CGGZ] F. Chen, X. Guo, X. Guo, J. Zhang, *Algorithms for zero-sum stochastic games with the risk-sensitive average criterion*, arXiv:2505.04546v1, May 7, 2025, https://arxiv.org/pdf/2505.04546v1 . Actual §2 Eq. (2.3), Definition 2.2, Assumption 3.1, Proposition 3.1, Proposition 3.2, Theorem 3.1, and Theorem 4.1 (PDF pp.3–15). Direct source model, irreducibility, existence, value iteration and small-risk saddle algorithm.

[OAI] OpenAI, *Strongly polynomial linear programming*, November 24, 2026, Section 8, Theorem 8, PDF p.38. Immutable manuscript directory https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . Conditional maximum-norm approximation input.

[P] X. Peng, *Polynomial-time value approximation and near-optimal play in concurrent stochastic games*, Hexagon 2612.02437v1, https://hexagonmath.org/pdf/2612.02437v1 . Actual Theorems 1.1–1.2 and introduction describe polynomial-bit concurrent additive/reachability strategies with very small discounts and local game rescaling. Distinct payoff and policy guarantees; credited as adjacent computational antecedent.

[SA] B. Stone, *Polyhedral multiplicative games and independent-row matrix products: exact polynomial-time algorithms conditional on the maximum-norm contraction theorem*, January 1, 2027, immutable preceding companion https://github.com/blakestone-x/math/tree/9264cbc0d1a717953c3ebd8d4a18a74ac77e454a/Theoretical-Computer-Science/AsarinAkian-PolyhedralMultiplicativeGames-ExactPolynomialTime-IndependentRowMatrixProducts-20270101 . Distinct turn-based/independent-row setting, binary rational scores, no simultaneous mixed-action claim.

Classical matrix-game minimax and rational linear programming; Brouwer fixed-point theorem; elementary log-sum-exp evaluation, conditional expectations, and positive-cone homogeneous nonexpansiveness. No priority is asserted for the general nonlinear Perron–Frobenius or stationary optimality mechanism. The result is conditional on the reported contraction theorem, with exact algorithmic scope specified in Theorem A.

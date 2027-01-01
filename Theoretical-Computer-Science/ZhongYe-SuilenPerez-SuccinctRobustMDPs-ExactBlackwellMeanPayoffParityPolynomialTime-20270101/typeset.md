# Polynomial-time Blackwell, mean-payoff, and parity optimization for succinct rational robust Markov decision processes

Blake Stone — January 1, 2027

## Abstract

Conditional on the maximum-norm contraction algorithm of OpenAI's November 24, 2026 manuscript, we obtain deterministic polynomial **bit** complexity for exact Blackwell and mean-payoff optimization of arbitrary finite state-action rectangular robust Markov decision processes with compact rational polyhedral reward-transition sets given by extended linear formulations. No enumeration of vertices, irreducibility, communicating assumption, or positive lower bound on nonzero transition probabilities is required. We compute stationary saddle strategies simultaneously from all starting states, an explicit polynomial-bit Blackwell threshold, rational discounted value functions on the whole final discount interval, and exact mean-payoff values. The same method handles succinct turn-based stochastic games with rational polyhedral choices, state-dependent vanishing stopping probabilities and weighted priority mean payoff; it gives exact quantitative reachability and parity values and stationary saddle strategies for robust MDPs. The key is a uniform polynomial-bit **local** determinant comparison, involving only the rows of one stationary policy pair and at most two challenger rows at a time. It does not use a common denominator for all vertices of the input polytopes. We distinguish these conclusions from the already reported variable-discount polynomial-time theorem of Suilen and Pérez (December 14, 2026) for fixed rewards and halfspace-described state-action rectangular uncertainty. We do not claim a strongly polynomial algorithm for arbitrary variable discount.

## 1. Model and exact statements

Let $S=\{1,\ldots,n\}$ be finite. At state $i$, Max chooses one of finitely many explicitly listed actions $a\in A_i$. Min then chooses an expected reward and transition row $(r,p)$ from
$$
U_{ia}=\{(r,p):\exists u,\ D_{ia}(r,p,u)\le b_{ia},\ E_{ia}(r,p,u)=f_{ia}\}.
$$
Each $U_{ia}$ is a nonempty compact subset of $\mathbb R\times\Delta(S)$; all displayed data are binary rational. The auxiliary $u$ is unrestricted and can be unbounded. Choices of Min can vary arbitrarily with the past and with the current action (post-action dynamic semantics). Reward means the expected one-step amount, and we may take that amount as the stage payoff. The stationary/static special case of Min uses one fixed row for every $(i,a)$. This is exactly the polyhedral uncertainty model of Zhong–Ye, arXiv:2610.02131, Section 2.1, except that our objective is not restricted to discount.

For the ordinary discounted problem with $\gamma<1$, the Bellman operator is
$$
T_i^\gamma(v)=\max_{a\in A_i}\min_{(r,p)\in U_{ia}}\{r+\gamma p\cdot v\}.
\tag{1}
$$
A stationary saddle pair consists of one action at each state and one row in every local uncertainty set (including those for actions not selected by Max). Call a pair Blackwell optimal if it is a discounted saddle simultaneously from every initial state for every $\gamma$ in some interval ending at $1$.

**Theorem A (exact robust Blackwell optimization).** Assume the algorithm of OpenAI, *Strongly polynomial linear programming*, November 24, 2026, Theorem 8. For the above input, one can compute in deterministic polynomial bit time:

1. a positive integer $K$, polynomially bounded in the input bit length, and a rational stationary pair which is a discounted saddle for every $1-2^{-K}\le\gamma<1$;
2. rational functions $v_i(\gamma)$, of degree at most $n$ in numerator and denominator, equal to the exact optimal discounted values throughout this interval;
3. the complete sets of actions that can have positive probability in a robust Blackwell-optimal stationary randomized Max policy.

In particular these quantities are obtained without listing the vertices of any uncertainty polytope.

**Theorem B (mean payoff).** Under the same dependency, one can compute the exact robust vector of expected limit-average rewards and a stationary saddle pair attaining it from every initial state in deterministic polynomial bit time. The guarantees hold against history-dependent randomized strategies, and the same value and stationary optimizers apply to static nature. In fact the Max strategy guarantees the value for the expectation of the pathwise $\liminf$ average, and the Min strategy bounds the expectation of the pathwise $\limsup$ average from above by that value. No unichain assumption is imposed.

Here and below a stationary strategy for nature is specified separately for every action in each state. The value of maximizing against a known static pair is not the only objective: nature's single computed assignment upper-bounds *every* controller strategy.

For a general succinct turn-based game, each state belongs to Max or Min and the owner chooses a point of a compact rational polytope (or one of a finite list of such polytopes), specified by an extended formulation as above. The local row consists of reward and transition probabilities. The next theorem concerns state rewards, which are prescribed rational numbers $r_i$, and priorities. Attach positive rational weights $w_i$ and integer priority labels to the states. On an infinite sequence of states let the least priority visited infinitely often be $\pi_*$; the weighted priority payoff is the upper limit of the weighted averages of $r_i$ on visits to states of priority $\pi_*$, ignoring visits of all other priorities. This is the priority mean-payoff objective in Gimbert–Zielonka, arXiv:1006.1402, Section 5.

**Theorem C (priority, parity, reachability).** Under the same dependency, the exact vector of weighted priority mean-payoff values and stationary saddle strategies (for both the upper- and lower-limit payoff conventions) for succinct rational turn-based games with state rewards are computable in deterministic polynomial bit time. In particular, for state-action rectangular rational polyhedral robust MDPs, quantitative parity and reachability values and stationary saddle strategies are exactly computable in deterministic polynomial bit time, both for dynamic post-action nature and for static nature. The threshold decision problems for expected ordinary limit-average reward, quantitative parity, and quantitative reachability are P-complete under deterministic logspace many-one reductions (conditional on the stated algorithm for the upper bound). The priority claim includes arbitrary binary integer priority labels after compression of their relative order.

The proofs below supply the relevant exact complexity bounds and show why the potentially exponentially large set of extreme transition rows causes no exponential overhead.

## 2. Polynomial-bit representatives for projected polytopes

In a rational extended formulation, replace free variables by differences of nonnegative variables, introduce slack variables, and clear denominators in each equation. This produces a standard-form polyhedron
$$
\{z\ge 0: Az=b\}
$$
with rational linear projection to the reward and transition coordinates. Redundant equations may be removed. Let $V_{ia}$ be the finite set of projected basic feasible solutions (duplicates allowed to be discarded). The original projection equals $\operatorname{conv}V_{ia}$.

Indeed the projected polytope is compact; every linear functional has finite attained minimum on it and therefore on the extended system. A standard-form nonempty feasible set is pointed, and every attained finite linear optimum admits a basic feasible solution. Thus both the projection and the convex hull of projected basic points have the same extrema for every linear functional, implying equality by separation. No boundedness of the auxiliary variables is needed.

Every such basic solution has rational coordinates of uniformly polynomial bit length, with a bound computable from the dimension and coefficient encoding of the input, *not* the number of basic solutions. To see this explicitly, after clearing denominators in the original equations the integer entries have bit length bounded by a polynomial in the original input length. Each nonzero basic coordinate is a quotient of determinants of square submatrices of this system, with one column possibly replaced by the right-hand side. The determinant bound $m!(\max |a_{ij}|)^m$ for an $m$-square matrix gives the asserted bit bound, as does summing and subtracting the two coordinates of a split free variable. Throughout what follows it is enough to compute such a coarse bound.

For a rational objective with finite attained optimum we can also compute an optimizing projected basic row in polynomial bit time. One may use a rational LP algorithm returning a basic optimizer; alternatively, take an exact rational optimum and repeatedly eliminate a linearly dependent set of positive-support columns of $A$ by moving in a null direction supported on that support. The objective is constant in that direction because both signs of a sufficiently short step are feasible and the starting point is optimal. A maximal feasible step in a direction with a negative coordinate deletes at least one positive variable. Null directions can be chosen by minors of the input matrix and scaled to integer vectors of polynomial bit length. Each step increases a common denominator of the current point by at most a factor of polynomial bit length; the number of steps is bounded by the variable count. The resulting independent positive support extends to a basic feasible solution and all arithmetic has polynomial bit length. Hence all later calls for basic optimizers are implementable by ordinary rational LP, even for unbounded extended formulations.

Importantly, $V_{ia}$ is only an object in the correctness proof. The algorithm never constructs it.

## 3. An exact parametric Bellman lemma

We state the finite envelope mechanism slightly more generally to cover all the objectives. Suppose each local row $z$ lies in a compact rational projected polytope (or a finite union of such polytopes), and its state score is
$$
\ell_i(t,z,x)=a_i(t,z)+B_i(t,z)\cdot x.
\tag{2}
$$
The entries $a_i,B_i$ are polynomials in $t$ of explicitly bounded degree $d$, polynomial in the input size, with binary rational coefficients affine in $z$. Assume for $0<t\le t_{\rm adm}$ that every row $B_i$ is entrywise nonnegative and has sum at most $1-\eta(t)$, where $\eta(t)>0$. Assume the explicit rational $t_{\rm adm}>0$ has polynomial bit length, and that for dyadic $t=2^{-k}\le t_{\rm adm}$ the value of $\log_2(1/\eta(t))$ admits a polynomial bound in $k$ and the input size. The applications below will satisfy these requirements with known bounds and bounded degrees. Every state score operator is either a minimum, a maximum, or a maximum over finitely many listed actions of a minimum over its local polytope; these are the only nesting operations needed.

The associated map $F_t(x)$ is a contraction in max norm, since every affine score is Lipschitz with constant at most $1-\eta(t)$ and minima and maxima preserve that bound. Its unique fixed point is denoted by $x(t)$.

**Lemma 1 (exact solution at rational parameter).** For a dyadic $t=2^{-k}$ of polynomial bit length in the admissible range, the fixed point $x(t)$ and optimizing basic rows for each local choice can be computed in deterministic polynomial bit time using Theorem 8.

**Proof.** A known rational bound $R\ge1$ for $|a_i(t,z)|$ over all scores is computed by LPs, or from the basic-row bit bound in Section 2. Choose a positive rational scale $C\ge R/\eta(t)$ of polynomial bit length using the assumed gap lower bound. Then $f(y)=F_t(Cy)/C$ maps $[-1,1]^n$ into itself and is $(1-\eta(t))$-Lipschitz. For a query dyadic $y$ and precision $m$, evaluate all the required LP objectives exactly and take their extrema, then round each coordinate of $f(y)$ down to the nearest multiple of $2^{-m}$. The answer is in $[-1,1]^n$, has the required error, and is computable in bit time polynomial in input length, query length, and $m$. Take the integer $b$ with $2^{-b}\le\eta(t)$ supplied by the gap bound. OpenAI Theorem 8 applies with the actual oracle convention of Section 8: the query points and replies are dyadic, and its polynomial bound in $n,b,k'$ counts all communicated bits when target accuracy is $2^{-k'}$. In particular, $b=O(kd)$ in the applications, although $\eta(t)$ itself can be exponentially small.

At the true fixed point select optimizing basic rows, and where there is an outer maximum select a maximizing action. Existence follows from Section 2. With the resulting one affine row at each state, the fixed point satisfies
$$
x(t)=a(t)+B(t)x(t),\qquad x(t)=(I-B(t))^{-1}a(t).
\tag{3}
$$
All selected rational coefficients at the fixed parameter have uniformly polynomial bit length independently of which rows were selected. The matrix is invertible because $\|B(t)\|_\infty<1$. Clearing denominators across the $n$ selected rows and applying the determinant bound gives a known polynomial-bit bound $2^H$ on the reduced denominator of each coordinate of $x(t)$, uniformly over all row choices.

Use the contraction algorithm for accuracy $2^{-(2H+\lceil\log_2 C\rceil+3)}$ on the unit cube. After multiplying by $C$ the approximation is within $2^{-2H-3}$ of $x(t)$, so each coordinate is the unique rational in that interval with reduced denominator at most $2^H$: two distinct such rationals differ by at least $2^{-2H}$. Continued fractions reconstruct it in polynomial time, since the error is strictly less than $1/(2q^2)$ for its denominator $q$. This exact recovery argument is also isolated explicitly in Suilen–Pérez, arXiv:2612.22698, Lemma 11. Thus it is a credited tool, not a new approximation theorem.

Having reconstructed $x(t)$, evaluate every local extremum by rational LP and return an optimizing basic row for each, and the maximizing action where applicable. All required bit lengths, including the accuracy and the actual oracle computation, are polynomial. QED.

**Lemma 2 (uniform small-parameter stability).** There is a positive integer $k_0$, polynomially bounded and computable from the input encoding, such that the basic row choices selected by Lemma 1 at $t_0=2^{-k_0}$ remain valid optimizing choices for all $0<t\le t_0$. In the max-min case every chosen inner minimizer remains one, and every maximizing action at $t_0$ remains maximizing. The full set of maximizing actions is constant on this interval. For every such $t$, (3) with these selected rows gives $x(t)$ as a rational function of $t$, degree at most $nd$ in numerator and denominator.

**Proof.** Fix, for the moment, any selection of one projected basic row at each state, whether optimal or not. For this selection let
$$
D(t)=\det(I-B(t)),\quad N_j(t)=\det(I-B(t)\text{ with column }j\text{ replaced by }a(t)).
$$
For admissible $t$ we have $D(t)>0$: the determinant is continuous along $I-\theta B(t)$, $0\le\theta\le1$, and is never zero because $\|\theta B(t)\|_\infty<1$. Cramer's rule gives $x_j=N_j/D$.

For any two challenger local scores $\ell_i(t,z,\cdot)$, $\ell_i(t,z',\cdot)$ at state $i$ (possibly for different outer actions), their values at this selected vector differ by a rational function with denominator $D$ and numerator
$$
(a_i(t,z)-a_i(t,z'))D(t)+\sum_j(B_{ij}(t,z)-B_{ij}(t,z'))N_j(t).
\tag{4}
$$
Here $z,z'$ range over the appropriate projected basic points. It suffices to preserve the signs of these comparisons, together with comparisons between a local score and $x_i$, the latter having numerator
$$
a_i(t,z)D(t)+\sum_j B_{ij}(t,z)N_j(t)-N_i(t).
\tag{5}
$$

There is a uniform integer coefficient bound after clearing denominators in each of these individual polynomials. The crucial fact is that only the rows of one selection and **at most two** challenger basic rows appear. Each row's coefficient bit lengths are bounded polynomially in the input by Section 2 and the given affine polynomial formulas. There are polynomially many coefficients in the selected rows and challengers together, so the product of their denominators is at most $2^{\operatorname{poly}(L)}$ for input length $L$. Denote any such product by $M\ge1$. Replacing the rows of $I-B$ and $a$ by their multiples by $M$ gives integer polynomial entries. Their coefficient $\ell_1$ norms are bounded by $W=2^{\operatorname{poly}(L)}$ uniformly; here $\|q\|_1$ for a polynomial is the sum of the absolute values of its coefficients. One explicit bound is the product of $2^{h+2}$ for all coefficient slots (if each coefficient has numerator and denominator at most $2^h$), further multiplied by $d+1$ to bound the coefficient sum. This also bounds the cleared challenger coefficients after increasing $W$ by a factor $2$ if needed.

The determinant numerators and denominators from these scaled rows, denoted $\widetilde N_j,\widetilde D$, are integer polynomials, and the product and sum inequalities for coefficient $\ell_1$ norms give
$$
\|\widetilde D\|_1,\ \|\widetilde N_j\|_1 \le n!W^n.
$$
Multiplying (4) or (5) by the remaining challenger denominator gives integer polynomials of degree at most $(n+1)d$ and coefficient norm at most a computable
$$
Q=2(n+2)n!W^{n+1}
$$
after using the same bound $W\ge1$ also for the clearing factors. These numerator polynomials have the signs of (4) and (5), because all clearing factors are positive. The bound is uniform over the conceptual finite set of all such polynomials. Its binary length is polynomial in the input, even though that set need not be explicitly listed.

For any nonzero integer polynomial $P(t)=t^j(c_j+c_{j+1}t+\cdots)$ with $\|P\|_1\le Q$, one has $|c_j|\ge1$ and the absolute sum of remaining terms in parentheses is at most $tQ$ for $0<t<1$. Hence its sign equals $\operatorname{sign}c_j$ throughout $0<t\le1/(2Q)$. Zero polynomials remain zero. Choose a dyadic $t_0\le\min(t_{\rm adm},1/(2Q),1/2)$; its exponent $k_0$ is polynomially bounded and computable by the displayed estimates, without examining the actual polynomials.

Run Lemma 1 at this $t_0$. For every state and every local minimum or maximum, the chosen optimizing basic row remains optimizing on the entire interval by (4). The signs against *all* other basic rows are preserved, and the full projected polytope is their convex hull. In the max-min case take the inner minimizer for every outer action, not solely the selected action; all comparisons between their scores are covered by (4), and the outer maximizing set is unchanged. The originally selected one row per state therefore still satisfies the complete Bellman fixed-point equation at its rational vector (3). Uniqueness of the fixed point proves that it is the actual optimal vector for all these $t$. The positivity and invertibility of its denominator are already proved. QED.

The local coefficient argument is a uniform version of the familiar determinant-root approach to Blackwell optimality (Grand-Clément–Petrik, 2023, Theorems 4.4, 4.11). It avoids a single denominator across exponentially many vertices and applies to arbitrary rational extended formulations.

**Effective output.** After obtaining the rows at $t_0$, form $a(t),B(t)$ explicitly. The determinant polynomials $D,N_j$ can be computed in polynomial bit time, for example by evaluating the determinant at $nd+1$ distinct integer arguments and interpolating the degree-$nd$ polynomial. None of these evaluations needs the matrix to be invertible. Evaluation arguments, determinant sizes, and the rational interpolation system have polynomial bit length. This provides the exact rational functions and all required one-sided limits or leading Laurent coefficients. Bounded degree and polynomial coefficient lengths suffice for each of these operations.

## 4. Robust Blackwell optimization and the full saddle

For ordinary robust MDPs put $t=1-\gamma$ in (2) and use
$$
a_i(t,(r,p))=tr,\qquad B_i(t,(r,p))=(1-t)p.
$$
Then $F_t$ is the normalized robust Bellman operator: its fixed point is $x(t)=t v^{1-t}$. Its gap is exactly $t$ for $0<t<1$, so Lemmas 1 and 2 apply with $d=1$. They give the optimizing action set at every state, a stationary Max choice $\sigma(i)$, and one minimizing row $z_{ia}=(r_{ia},p_{ia})$ for every state-action pair simultaneously throughout $0<t\le t_0$. Divide the resulting rational functions by $t$ to recover the discounted values. In unnormalized form, the same selected rows give
$$
v(\gamma)=(I-\gamma P_\sigma)^{-1}r_\sigma,
$$
so the degree bound $n$ stated in Theorem A holds directly.

We recall the saddle verification, as it matters for the scope of the result. At the fixed point and with Max's selected action, every admissible row satisfies
$$
v_i\le r+\gamma p\cdot v.
$$
Conversely with Min's chosen row for each action, every action satisfies
$$
v_i\ge r_{ia}+\gamma p_{ia}\cdot v.
$$
Iteration using conditional expectations and letting the bounded discounted terminal value tend to zero gives lower and upper guarantees against arbitrary opposing strategies. In particular the fixed point is the robust value, the selected strategies form a simultaneous stationary saddle, and the same saddle works if nature is restricted to one fixed assignment over all $(i,a)$.

A stationary randomized Max policy is optimal from all starting states if and only if at each state its support lies in the maximizing action set of (1). For the forward implication its fixed-policy Bellman operator must fix the optimal vector; the weighted average of terms bounded by the state maximum can achieve equality only using maximizers. For the reverse implication every action used satisfies the lower guarantee just proved. Lemma 2 shows that these maximizing sets are constant throughout the final interval. Their product of probability simplexes is therefore precisely the set of stationary randomized Max policies that are optimal from every state for all sufficiently large discounts. This proves Theorem A. In particular the threshold is a bit-polynomial bound in the **succinct extended input**, not in the size of an explicit vertex list.

For context, the corresponding fixed-discount strongly polynomial conclusion is an immediate separate consequence of Zhong–Ye Theorem 3.1 and the reported OpenAI Theorem 1 (strongly polynomial LP). Zhong–Ye give a polynomial-dimensional LP with strongly polynomial construction for every fixed discount; no new LP representation is needed here. At variable discount their construction has a factor $T_\gamma$ of order $(1-\gamma)^{-1}\log(2/(1-\gamma))$, which need not be polynomial in the binary encoding. The discounted polynomial-time classification for fixed rewards and local halfspace transition polytopes is already Theorem 16 of Suilen–Pérez. Our Lemma 1 only extends the same credited method to the joint reward-transition extended formulations and polynomial parametric coefficients; the new application concerns stability and undiscounted objectives.

## 5. Exact multichain mean payoff

For the stationary Blackwell pair just obtained, write $v(t)=v^{1-t}$. Since the rewards are uniformly bounded by a finite $R$, $\|v(t)\|_\infty\le R/t$. The rational functions therefore have Laurent expansions
$$
v(t)=g/t+h+O(t)\quad(t\downarrow0)
\tag{6}
$$
with rational vectors $g,h$ and no pole of order greater than one. The determinant polynomials compute both exactly in polynomial time. The vector $g$ can vary with the initial state.

Fix Max's Blackwell action at each state. For every projected basic row accessible to nature at that action, the discounted inequality valid for all small $t$ is
$$
v_i(t)\le r+(1-t)p\cdot v(t).
$$
Compare coefficients in (6). It implies
$$
p\cdot g\ge g_i,\qquad
p\cdot g=g_i\ \Longrightarrow\ r\ge g_i+h_i-p\cdot h.
\tag{7}
$$
For the finitely many basic rows with strictly positive gap $p\cdot g-g_i$, choose a finite constant $C_-\ge0$ dominating all positive ratios
$$
\frac{g_i+h_i-p\cdot h-r}{p\cdot g-g_i}.
$$
Then for every basic row, and hence by convexity for every admissible row under the selected Max action,
$$
p\cdot g\ge g_i,\qquad
r\ge g_i+h_i-p\cdot h-C_-(p\cdot g-g_i).
\tag{8}
$$
The proof requires no enumeration or computation of this constant. Similarly, fix the Blackwell minimizing assignment for every $(i,a)$. For every controller action (including randomized choices by convexity) we obtain
$$
p\cdot g\le g_i,\qquad
r\le g_i+h_i-p\cdot h+C_+(g_i-p\cdot g).
\tag{9}
$$

Take the lower guarantee first. Let $S_j$ be the state at time $j$, under the fixed Max policy and any history-dependent nature. Conditional on the past one can use the conditional average admissible reward and transition row, since the inequalities are affine. Thus $G_j=g(S_j)$ is a bounded submartingale. Put $\delta_j=\mathbb E[G_{j+1}\mid\mathcal F_j]-G_j\ge0$. Summing expectations,
$$
\mathbb E\sum_{j<N}\delta_j=\mathbb E G_N-g(S_0)\le2\|g\|_\infty.
$$
Monotone convergence yields $\sum_j\delta_j<\infty$ almost surely. The bounded submartingale converges almost surely to a random variable $G_\infty$ with $\mathbb E G_\infty\ge g(S_0)$.

For any bounded reward sequence chosen by the players, let $r_j$ be realized stage reward in this model (the chosen expected amount), and let $\bar r_j$ be its conditional expectation given $\mathcal F_j$ prior to the current stage choice. In (8), $p\cdot h$ becomes $\mathbb E[h(S_{j+1})\mid\mathcal F_j]$. Consequently
$$
\bar r_j\ge G_j+h(S_j)-\mathbb E[h(S_{j+1})\mid\mathcal F_j]-C_-\delta_j.
$$
Bounded martingale differences have partial sums $o(N)$ almost surely, for instance by Azuma–Hoeffding and Borel–Cantelli. Apply this to $r_j-\bar r_j$ and to $h(S_{j+1})-\mathbb E[h(S_{j+1})\mid\mathcal F_j]$. Summing the last display, the $h$ terms telescope after this replacement, and the $\delta$ sum is almost surely finite. Cesàro convergence of $G_j$ gives
$$
\liminf_{N\to\infty}N^{-1}\sum_{j<N}r_j\ge G_\infty\quad\text{a.s.}
$$
Taking expectation proves the desired bound from below. For (9), use the bounded supermartingale $G_j$, its nonnegative reversed drift, and the reversed inequalities to obtain expectation of the pathwise $\limsup$ bounded above by $g(S_0)$. These are simultaneously valid at every start. With both stationary strategies used the lower and upper values coincide, proving Theorem B.

The same argument gives the usual expected-average criterion $\liminf_N N^{-1}\mathbb E\sum_{j<N}r_j$ and its upper counterpart. It applies directly to compact projected reward-transition uncertainty, where the reward variable denotes the bounded expected stage amount. If one separately models a bounded realized reward with that conditional expectation, its difference from the expected amount is another bounded martingale difference and the conclusions remain unchanged. We claim no such almost-sure result for unbounded realized rewards without additional moment hypotheses.

The existence of stationary Blackwell policies for broader definable uncertainty is already established by Grand-Clément, Petrik and Vieille, *Beyond discounted returns*, Operations Research 74(4):2088–2112 (2026), arXiv:2312.03618v3, Section 4.2.3, Theorems 4.25–4.26. The gain-first/bias-second structure is consistent with the vector Bellman theory of Wang and Atia (arXiv:2609.28792). Here our determinant bound and exact oracle algorithm provide the polynomial-bit construction of the relevant gain and bias for rational polytopes, without an ergodicity condition.

**Corollary (undiscounted nonnegative total reward).** Under the same dependency, if every admissible expected stage reward is nonnegative, the exact vector of optimal undiscounted total expected rewards, allowing $+\infty$, and a stationary saddle pair are computable in polynomial bit time. Indeed for any fixed pair of opposing (possibly history-dependent randomized) strategies, the expected nonnegative discounted series increases to the expected undiscounted total by monotone convergence as $\gamma\uparrow1$. The Blackwell saddle inequalities hold for every discount in the final interval and every fixed opposing strategy, so passing to this limit preserves both inequalities in the extended nonnegative reals. By Theorem A the pair is already computed and its rational discounted functions have an explicitly computable limit, finite rational or $+\infty$, at $1$. The conclusion also covers the static model and the intermediate timing described in Section 6. Total-reward robust MDPs as an objective class are studied in Meggendorfer–Weininger–Wienhöft, AAAI 2025, arXiv:2412.10185; this corollary gives exact polynomial binary complexity in our particular rational post-action rectangular model under the new oracle theorem, rather than a first solution method. No signed total reward claim is made.

## 6. Weighted priority games, parity and reachability

For a succinct turn-based game with fixed state rewards $r_i$, positive weights $w_i$, and priorities, replace the distinct ordered priority labels by consecutive positive integers $q_i\in\{1,\ldots,n\}$, preserving priority order. This does not change the desired weighted priority payoff. Choose
$$
a_i(t,p)=w_i t^{q_i}r_i,\qquad
B_i(t,p)=(1-w_i t^{q_i})p.
\tag{10}
$$
For $0<t\le t_{\rm adm}:=\min(1/2,1/(2\max_i w_i))$, these coefficients are nonnegative in the transition part, and each row sum is at most
$$
1-\eta(t),\qquad \eta(t)=(\min_i w_i)t^{q_{\max}}>0.
$$
At dyadic $t=2^{-k}$ the negative binary logarithm of the gap is at most $kq_{\max}+\max(0,\log_2(1/\min_i w_i))$, polynomial in the encoded data. Coefficient degrees are at most $n$. At Max states take maxima over local polytopes, at Min states minima; Lemmas 1 and 2 give stationary basic-row choices valid for all sufficiently small $t$ and the exact rational value functions there.

For correctness of the priority objective, replace each local projected polytope by its finite set of projected basic rows. This yields a *conceptual* finite-action turn-based game with the same state set, state rewards, and operator (10). No explicit construction of its action list is made. In that finite game (10) is the stopping interpretation of the multi-discounted payoff with state discount $1-w_i t^{q_i}$. At every positive admissible $t$, its optimizing choices are the ones just computed. Apply the classical Gimbert–Zielonka theorem, arXiv:1006.1402, Theorem 6, with their parameter approaching $1$ equal to $1-t$. Their induced priority exponents are exactly $q_i$ and weights $w_i$. It states that the Blackwell optimal stationary pair is optimal for the limiting weighted priority mean-payoff objective and that the value vector is the limit of the discounted vectors. The rational functions obtained above yield this finite limit exactly. Gimbert–Zielonka define the priority payoff using the upper limit (their Equation (19)). The same stationary pair is also optimal for the lower-limit convention: negate all rewards and interchange the players. Their stopping-game fixed point is then the negative of the original one and the same pair is Blackwell-optimal with the players interchanged. Apply their theorem to the upper-limit payoff of the negated rewards and negate the resulting saddle inequalities. The two value vectors thus coincide. The value bound $|x_i(t)|\le\max_j|r_j|$ also follows from the stopping-payoff interpretation.

The optimality transfers to the original polytopes, not just their discrete representative sets. To check a fixed stationary strategy against any opponent in the original game, condition the opponent's next choice on the finite past state sequence (and on any finite actual-action labels needed to locate the current local polytope). The chosen transition point, or its conditional average, belongs to the relevant convex polytope and is a convex combination of its finite projected basic rows. In the finite-action game the opponent can instead randomize over these rows using the same transition distribution. If several local polytopes are available, choose their label with its conditional probability and then use its convex combination. By induction on finite histories this realizes the same distribution on state paths when the other stationary strategy is fixed. If the original opponent observes extras besides the state sequence, passing to its conditional distribution given that sequence is enough to reproduce all path probabilities. Thus its payoff distribution, which depends only on the state path for the priority objective, is the same. The finite-game saddle bounds imply the original saddle bounds. This argument requires only existence of the mixture; not an efficient decomposition during play or an enumeration of all vertices.

For an ordinary robust MDP with a priority assigned to each original state, convert to a succinct turn-based game with the original states controlled by Max, each action leading deterministically to a distinct intermediate state $(i,a)$ controlled by Min, whose transition choices are the projected polytope of $p$ rows. This conversion has polynomial encoding size and is the structural ancestor of the explicit-vertex construction of Chatterjee et al., IJCAI 2024, Section 3. Projecting away $r$ is legitimate when the objective is a state-path property and $p$ ranges over exactly its allowed projection. Give all intermediate states a priority strictly larger than every original priority and arbitrary reward, say zero. Infinite plays alternate original and intermediate states, so the least priority infinitely recurring always belongs to original states and is unchanged by this conversion.

For parity let $r_i=1$ if the original priority is even and $r_i=0$ otherwise, and $w_i=1$. Keep these rewards when compressing the priorities; compression need not preserve parity labels numerically, since the rewards remember their original parity. The weighted priority payoff is exactly the indicator of the parity condition (least infinitely recurring original priority even). Thus the computed limit is the exact worst-case probability of satisfying parity. The stationary pair transfers to the original robust MDP. For reachability make target states absorbing and use priority even on targets and odd elsewhere; the parity indicator is precisely the reachability indicator. This change preserves all pre-hit path probabilities and maps policies in the obvious way.

Because the stationary nature strategy is one fixed admissible row for each $(i,a)$ and guarantees the upper bound even against arbitrary controllers, while the fixed Max policy guarantees the lower bound against any dynamic nature, the two values coincide also under static uncertainty. The same sandwich covers the intermediate semantics in which nature chooses independently available local rows after seeing the controller's distribution but before sampling its action.

Together these arguments prove the algorithmic assertions of Theorem C. No state-action vertex enumeration is hidden in the priority proof: the only numerical tasks are polynomial-size rational LPs, the contraction oracle algorithm, and computations with polynomial-size rational determinant polynomials.

**P-hardness.** Reduce binary monotone circuit value (P-complete under deterministic logspace reductions) to any of the three threshold problems. For each internal gate introduce a state. At an OR gate give Max two deterministic actions, one to each input gate. At an AND gate give Max one action and nature the convex hull of the two point-mass transitions to its input gates (specified by a constant-size extended formulation). Input gates absorb with fixed labels 0 or 1. The directed circuit is acyclic, so play reaches an input state in finitely many steps. For reachability the target consists of the input states labelled 1. Induction in circuit order gives value exactly 1 or 0 according to the gate's Boolean value, since the OR gate takes the maximum and the AND gate the minimum. The start is the output gate. Static nature attains the same values by choosing a worst-case successor at each AND gate; there is no need for time-varying uncertainty. Give label-1 input states mean reward 1 and all other states reward 0 to obtain the identical limit-average payoff; alternatively give those states even priority and all others odd. The reduction is deterministic logspace and uses only rational transition probabilities 0 or 1 in the basic rows and small extended polytopes. Comparing exact rational values with threshold 1 completes the claimed conditional P-completeness.

## 7. Source scope and significance

The exact input model in Zhong–Ye, arXiv:2610.02131v1, Section 2.1, includes coupled expected reward and transition and extended linear constraints. Their Theorem 3.1 establishes an exact LP for fixed discount, and Corollary 6.1 discusses the barrier when discount is part of the binary input. Theorem A here is about computing Blackwell policies and exact rational value functions, not a claim of a direct uniform-size LP reformulation obtained without first finding an optimal policy. At fixed discount the reported strongly polynomial LP theorem already gives the corresponding strongly polynomial algorithm by composition, which is a credited consequence.

Suilen and Pérez, arXiv:2612.22698v1, December 14, 2026, Theorem 16, have already used the same OpenAI contraction result to solve the variable-discount rational state-action rectangular robust MDP problem in polynomial bit time for fixed rewards and local transition halfspaces. Their conclusion, Section 6, distinguishes the undiscounted objectives from the strict-contraction technique and gives hardness transfers for more general coupled uncertainty. We do not claim a new discounted classification. We use their exact reconstruction and oracle strategy as antecedents, and add the polynomial-bit local sign bound yielding exact undiscounted algorithms for succinct state-action rectangular inputs.

Grand-Clément and Petrik, NeurIPS 2023, Theorem 4.11, give robust Blackwell thresholds for $\ell_1$ and $\ell_\infty$ transition uncertainty, and their discussion explicitly lacks a polynomial-bit algorithm for robust Blackwell optimization. Their determinant comparison is a classical antecedent of our Lemma 2. We replace global coefficient-size assumptions by the uniform local bit bound for each projected basic row; only a polynomial number of such rows enter any one comparison. In conjunction with the late-2026 contraction theorem this controls the binary precision of the required discount, not its reciprocal gap.

Chatterjee et al., IJCAI 2024, establish the finite-action game reduction and NP-intersection-coNP and randomized subexponential bounds for long-run average robust MDPs; the explicit game size depends on the number of uncertainty vertices. The present method works in the encoding length of a rational extended formulation regardless of that count. Gimbert and Zielonka's Theorem 6 is the exact finite-game priority-to-stopping limit we apply. The recent OpenAI result already handles finite **explicit-action** turn-based games (Section 9, Theorem 11); our parametric oracle and local comparison construction extend the algorithm to succinct polyhedral action sets. No novelty is claimed for the finite-game limit theorem or for explicit-action stochastic game solution as such.

All complexity claims here are conditional on the stated November 24, 2026 oracle theorem (and the fixed-discount strongly polynomial observation on its LP theorem), which is cited as the enabling result. The proofs do not cover simultaneous-move or state-rectangular coupled uncertainty, where irrational values and policies can occur. They do not assert a strongly polynomial, discount-independent arithmetic bound for arbitrary stochastic robust MDPs. The tight scope is polynomial **binary** complexity and exact rational output for the succinct rational state-action rectangular model.

## References

1. OpenAI, *Strongly polynomial linear programming*, November 24, 2026 manuscript, Theorem 8 and Sections 8–9. https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Strongly-polynomial-linear-programming-November-24-2026 . A public searchable copy of the PDF: https://mathcommunity.github.io/oai-math-revised/papers/Strongly-polynomial-linear-programming-November-24-2026/paper.pdf
2. Zhong and Ye, *Linear Programming Representations and Strongly Polynomial Algorithms for Robust Markov Decision Processes*, arXiv:2610.02131v1, 2026, (2.1)–(2.4), Theorem 3.1, Corollary 6.1. https://arxiv.org/pdf/2610.02131v1
3. M. Suilen and G. A. Pérez, *The Complete Computational Complexity of Discounted Robust Markov Decision Processes*, arXiv:2612.22698v1, December 14, 2026, Theorem 10, Lemma 11, Theorem 16, Section 6. https://arxiv.org/pdf/2612.22698v1
4. J. Grand-Clément and M. Petrik, *Reducing Blackwell and Average Optimality to Discounted MDPs via the Blackwell Discount Factor*, NeurIPS 2023, Theorems 4.4, 4.7, 4.11 and Appendix F. https://proceedings.neurips.cc/paper_files/paper/2023/file/a4e720ce31ccd8ba747d8863e1580fa8-Paper-Conference.pdf
5. K. Chatterjee, E. Kafshdar Goharshady, M. Karrabi, P. Novotný, and Đ. Žikelić, *Solving Long-run Average Reward Robust MDPs via Stochastic Games*, IJCAI 2024, 6707–6715, DOI:10.24963/ijcai.2024/741. https://www.ijcai.org/proceedings/2024/0741.pdf
6. H. Gimbert and W. Zielonka, *Blackwell-optimal Strategies in Priority Mean-payoff Games*, arXiv:1006.1402, 2010, Theorems 5–6. https://arxiv.org/pdf/1006.1402
7. Y. Wang and G. Atia, *Vector Bellman Theory for Multichain Robust Average-Reward Markov Decision Processes*, arXiv:2609.28792, 2026. https://arxiv.org/pdf/2609.28792

8. J. Grand-Clément, M. Petrik, and N. Vieille, *Beyond discounted returns: Robust Markov decision processes with average and Blackwell optimality*, Operations Research 74(4):2088–2112, 2026; arXiv:2312.03618v3. https://arxiv.org/pdf/2312.03618v3
9. T. Meggendorfer, M. Weininger, and P. Wienhöft, *Solving Robust Markov Decision Processes: Generic, Reliable, Efficient*, AAAI 2025; arXiv:2412.10185. https://arxiv.org/pdf/2412.10185

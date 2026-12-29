# Worst-case i.i.d. undercoverage has exact order $n^{-1/2}$

**Extension to the [bisection counterexample](bisection.md).** Does enlarging the calibration sample restore the claimed guarantee? With the inspected bracket and stopping tolerance, and a feasible upper endpoint, the worst **independent-sampling** coverage shortfall shrinks at precisely the inverse-square-root rate. It can remain strictly positive at every total sample size divisible by ten. The zero-coverage exchangeable family is a separate regime.

## Statement

Take the bisection and interval rules of the companion note in exact arithmetic with $n=N-1$ calibration observations, one independent test observation from the same law, and $k=\lceil .9N\rceil$. Use a fixed fitted predictor, bracket $[.001,.999]$, tolerance $10^{-6}$, returning the smallest feasible midpoint visited or the upper endpoint if no such midpoint was visited. Assume the upper endpoint covers the true label almost surely. This rules out a separate truncation failure. Let $D_N$ be the supremum of marginal miscoverage minus $.1$ over i.i.d. laws and fixed five-label predictors satisfying radial monotonicity and this endpoint condition. Then

$$
D_N=\Theta(N^{-1/2}),\qquad
\liminf_{N\to\infty}\sqrt N\,D_N\ge
\frac{10\Phi(-1/3)-1}{90}>0.029 ,
$$

where $\Phi$ is the standard normal CDF. In addition $D_{10h}\ge 1/(1200\sqrt{10h})$ for every positive integer $h$. These are worst-case statements. The lower construction changes the type probabilities with sample size. A fixed law has a different bound below.

## Upper bound

There are at most $M=2^{20}$ possible output thresholds, including the default, since a complete depth-20 binary search tree has $2^{20}-1$ internal nodes. Denote their population and calibration miscoverage rates by $R_t$ and $\widehat R_t$. At the returned threshold $T$, $\widehat R_T\le .1$ almost surely by the count requirement or endpoint assumption. Independence makes marginal miscoverage $\mathbb E R_T$.

For any $u>0$ the bounded-variable exponential moment bound gives
$\mathbb E\exp(u(R_t-\widehat R_t))\le\exp(u^2/(8n))$ at each fixed threshold. Indeed the log moment generating function of a centered variable of range one has value and derivative zero at zero, and second derivative at most $1/4$ by the variance bound under exponential tilting. Apply this to each independent summand. Bounding the exponential of the maximum by the sum and using Jensen gives

$$
\mathbb E R_T-.1\le\mathbb E\max_t(R_t-\widehat R_t)
\le \frac{\log M}{u}+\frac{u}{8n}.
$$

Optimization gives $\sqrt{\log M/(2n)}$. For a **fixed** law and predictor, if any output has risk above $.1$ let $\gamma$ be the smallest positive excess on this finite grid. The probability of selecting such an output is at most $M\exp(-2n\gamma^2)$ by the same bound and a union bound. If there is none, excess is impossible.

## Lower bound on all large sample sizes

Use the ten fixed predictor rows, first probes and miss intervals from [the table and proof](bisection.md). Independently draw each observation with type probabilities

$$
p_1=.1+\delta,\quad p_i=.1-\delta/9\ (2\le i\le10),\qquad
\delta=\frac{1}{10\lceil\sqrt N\rceil}.
$$

Write $h=\lfloor N/10\rfloor$ and $C_i$ for calibration type counts. For $h\ge1$ a threshold qualifies iff it misses at most $h-1$ calibration observations. Let $E=\{C_1<h\}$ and $G=\{\min_i C_i<h\}$.

On $G$ the returned threshold is no larger than $p_{10}^{\rm probe}$, where the superscript denotes the bisection probes in the companion note, distinct from type probabilities. Indeed either the first probe $.5$ qualifies, or $.7495$ succeeds and probes continue until the first low-count group. Thus at least one type is missed. On $E$ the returned threshold is at most $p_1^{\rm probe}$. Above $z_0$ in that range it misses type 1. At or below $z_0$ it misses types 6 through 10, whose total probability exceeds $p_1$. Independence of the test therefore gives

$$
\mathbb E R_T-.1\ \ge\
\frac{\delta}{9}(10\Pr(E)-1)-(.1-\delta/9)\Pr(G^c).
$$

Here $C_1$ is binomial with parameters $N-1,p_1$. The centered cutoff $(h-1-(N-1)p_1)/\sqrt{(N-1)p_1(1-p_1)}$ tends to $-1/3$. The bounded triangular-array central limit theorem applies since the summands are uniformly bounded and total variance diverges. Thus $\Pr(E)\to\Phi(-1/3)$.

For $N=10h$ the event $G$ is certain. Otherwise on $G^c$ all counts lie in $[h,h+8]$. In particular $C_1$ and $C_2$ have only nine possibilities each. The maximum point probability of $C_1$ is $O(N^{-1/2})$, as is that of $C_2$ conditional on any such $C_1$. Indeed the latter is binomial with $N-1-C_1$ trials and success probability $p_2/(1-p_1)$. Both trial counts are of order $N$ and the probabilities stay away from zero and one. The binomial bound follows by applying Stirling's formula at a mode $\lfloor(m+1)p\rfloor$ of a binomial with $m$ trials. Thus $\Pr(G^c)=O(1/N)$. Multiplying the display by $\sqrt N$ gives the claimed limit inferior.

## Explicit finite bound for every multiple of ten

It suffices to show $\Pr(E)\ge .115$ when $N=10h$. For $h=1,2,3$ the finite binomial sums are checked in [check_rate.py](check_rate.py). For $h\ge4$ first use success probability $.1$. Adding one trial can only increase the count. The binomial with $10h$ trials has median $h$ by [Kaas and Buhrman, Theorem 1](https://ir.cwi.nl/pub/8056/8056D.pdf). Its largest point mass is at most the largest mass with 40 trials because convolution cannot increase that maximum. The latter is $\binom{40}4(.1)^4(.9)^{36}<.21$. Hence under $.1$, $\Pr(E)\ge .5-.21=.29$.

For the $n$ independent Bernoulli indicators of type 1, let $W$ be the likelihood ratio of success probability $.1+\delta$ to $.1$. Under the latter law,

$$
\mathbb E W^2=(1+\delta^2/.09)^n\le e^{1/9}.
$$

The shift in event probability is at most $\frac12\mathbb E|W-1|\le\frac12\sqrt{e^{1/9}-1}<.175$. The last inequality follows for example from $e^x\le1+x+x^2/[2(1-x)]$ for $0<x<1$. This gives $\Pr(E)\ge.115$. Substitution and $\lceil\sqrt N\rceil\le2\sqrt N$ yield the stated finite bound.

**Scope.** This argument uses only synthetic observations, fixed predictors and exact comparisons. The numerical supplement checks the exceptional small cases, the finite inequalities and selected sample sizes. The proof supplies the asymptotics. Exact optimal constants are open in this audit.

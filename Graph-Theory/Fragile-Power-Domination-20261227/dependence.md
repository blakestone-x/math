# How much failure history is enough to choose sensors?

This note uses [Theorem 1](README.md). It treats two different models of dependent failures. In each model the joint law of the selected sensors is invariant under permutations. The objective is expected final coverage. A site failure means its sensor cannot initiate observation. A failed site can still be observed.

## 1. Arbitrary conditional preferences under exchangeable failures

**Theorem 3.** Let $k\ge2$ and $0\le b\le k-1$. Given any finite rational utility table $U_{if}$ indexed by choices $i$ and failure counts $b\le f\le k-1$, a single connected split graph realizes those utilities, up to a positive common scale and a shift depending only on $f$, as expected coverage conditional on $f$ failures. For every exchangeable law on the $k$ instruments, the intended choices therefore rank exactly as

$$
\sum_{f=b}^{k-1}\Pr(\text{exactly }f\text{ failures})\,U_{if}.
$$

Unintended placements never do better than an intended one. They do strictly worse than every intended placement if the law has positive probability of at least $\max(0,b-1)$ failures and at most $k-1$ failures. For $b\ge1$ all intended placements use the minimum number of sensors for deterministic protection against any $b-1$ failures.

**Proof.** Apply Theorem 1 to a common positive integer multiple of the polynomials

$$
f_i(q)=\sum_{f=b}^{k-1}\binom{k}{f}U_{if}q^{f-b}(1-q)^{k-1-f}.
$$

Divide the resulting difference identity by $1-q$. The $k$ basis functions $q^f(1-q)^{k-1-f}$ are independent by their distinct orders of vanishing at zero. Comparing coefficients and dividing by $\binom{k}{f}$ gives the assertion, because conditional on the number of failures, each subset of that size is equally likely. The same argument works for counterfactual failure counts with zero probability by using uniform subsets of the specified size directly.

For the outsider claim let $u_j$ denote the probability that $j$ specified instruments fail, $u_0=1$. Put $v_j=u_j-u_{j+1}$ for $0\le j<k$. This is the probability that $j$ specified instruments fail and a distinct specified instrument survives. The $v_j$ are nonincreasing by event inclusion and exchangeability. An independent vertex covered by $j$ instruments contributes $1-u_j$ to the expectation. In the notation of Theorem 1, a block of size $L$ with $l<t$ selected neighbors and $a$ sensors in its interior has deficit

$$
L(u_l-u_t)-a v_l\ge (L-k)v_{t-1}.
$$

Fully anchored blocks yield possible direct gains at most $k v_t$ in total. Each remaining vertex outside the clique can gain at most $u_b-u_k\le k v_b$. This proves the same strict dominance estimate when $v_{t-1}>0$. If all anchors are present, the reserve adds at least $K v_{t-1}$ with the designated alternative, while a sensor inside any block adds at most $v_{t-1}$. Here $t-1=\max(0,b-1)$. If $v_{t-1}=0$ the same estimates still give weak dominance.

In particular the region where a designated placement wins can be any rational polytope in the simplex of probabilities conditional on an informative failure count, meaning $b\le f<k$, provided this event has positive probability. Realize the zero utility vector for that placement and one competitor for each defining inequality, absorbing each affine constant into the vector because the probabilities sum to one.

## 2. Two common-cause environments with exactly opposite optima

Suppose a latent failure probability $Q$ is sampled independently for each operating period. Conditional on $Q$, every potential sensor fails independently with probability $Q$. This common environmental variation produces a model valid for any number of sites. Suppose the designer knows the exact joint probabilities for **every group of at most $k-1$ sensors** in one period. This determines the moments $\mathbb E Q^j$ through order $k-1$ by taking all-failed events. Conversely these moments determine all those probabilities by expanding $Q^f(1-Q)^{j-f}$.

**Theorem 4.** For any $k\ge 2$ and any rational $c,\rho$ with $0<c-\rho<c+\rho<1$, there is a connected split graph and a class of common-cause laws supported in $[c-\rho,c+\rho]$ with identical joint probabilities through order $k-1$, for which the following hold.

- Two laws in the class yield opposite unique globally optimal $k$-site deployments. For $k\ge3$ those two deployments are the only size-$k$ deployments meeting the guarantee $b=k-2$. This requires complete coverage even after any $k-3$ sensors fail. For $k=2$ the deterministic guarantee is vacuous.
- If a designer must decide from the shared probabilities, the exact worst-case regret of the best randomized decision is $\Delta/2$ observed vertices. The best deterministic decision has worst-case regret $\Delta$. Here $\Delta=(k+2)A\rho^k/2^{k-1}$ with the positive integer $A$ specified below.
- The two laws attain the **largest possible difference in the $k$th moment** between laws agreeing on the lower moments and supported in this interval.

### Extremal distributions

Put $x_j=c+\rho\cos(j\pi/k)$, $0\le j\le k$. Let $w_0=w_k=1/(2k)$ and $w_j=1/k$ otherwise. Let $\mu$ have weights $w_j$ at $x_j$. Let $\mu_+$ and $\mu_-$ have twice those weights on the even and odd indices respectively and zero elsewhere.

For $1\le l<2k$, the sum $\sum_j w_j\cos(lj\pi/k)$ is zero. Reflect the interior nodes to obtain the real part of the average over all $2k$th roots of unity raised to power $l$. In particular both split laws have total mass one. Write $T_l(\cos\theta)=\cos(l\theta)$ for the Chebyshev polynomials. For $l<k$, multiplying by $(-1)^j=\cos(kj\pi/k)$ gives the average of two cosine sums of frequencies $k-l$ and $k+l$, both zero. The split laws thus agree on all moments below $k$ because the scaled polynomials $T_l((x-c)/\rho)$ span these degrees.

The polynomial

$$
P(x)=\frac{\rho^k}{2^{k-1}}T_k((x-c)/\rho)
$$

is monic by the Chebyshev recurrence and has magnitude at most $R=\rho^k/2^{k-1}$ throughout the interval. It takes values $+R$ and $-R$ on the two supports. For any laws with the shared lower moments, the difference of their $k$th moments equals the difference of their expected values of $P$. This can never exceed $2R$ in absolute value, and the two split laws attain equality. This extremal moment argument is classical. Its use to construct opposite globally optimal deployments is the proposed application.

### Converting the uncertainty into an exact decision loss

Choose the rational threshold

$$
\frac{B}{A}=\frac{\mathbb E_\mu[(1-Q)Q^{k-1}]}{\mathbb E_\mu[(1-Q)Q^{k-2}]}
$$

in lowest terms. It is a weighted mean in the interior of the interval. Rationality follows by expanding powers of the cosine in exponentials. Up to order $k$ the only surviving term in the weighted mean is the constant term, equal to zero for odd powers and $2^{-2j}\binom{2j}{j}$ for power $2j$.

Use Theorem 1 with $b=k-2$ and two profiles $Aq-B$ and zero. Their expected-coverage difference conditional on $Q=q$ is

$$
D(q)=(k+2)(1-q)q^{k-2}(Aq-B).
$$

Its mean under $\mu$ is zero. Its leading coefficient is $-(k+2)A$. Since $D+(k+2)AP$ has degree below $k$ and the $\mu$ average of $P$ is zero, every compatible law $\nu$ satisfies

$$
\mathbb E_\nu D=-(k+2)A\mathbb E_\nu P\in[-\Delta,\Delta].
$$

The two extremes are attained. Every outsider loses to both choices for every conditional $q$ by Theorem 1. Thus the unique optimum reverses. A deterministic choice incurs worst-case regret $\Delta$. If it is randomized, outsiders can be replaced by an intended placement. Choosing the first with probability $r$ gives worst-case regret $\max(r,1-r)\Delta$, minimized at $r=1/2$.

The support interval may be arbitrarily narrow, but the assertion concerns identifiability of the optimizer. The bound need not represent a large practical cost relative to graph size. Independent sensor failures conditional on a common rate are an idealization.

### Concrete three-sensor example

Take $k=3$, $c=1/2$ and $\rho=1/4$. One law gives $Q=3/4$ with probability $1/3$ and $Q=3/8$ otherwise. The second gives $Q=1/4$ with probability $1/3$ and $Q=5/8$ otherwise. Both have mean $1/2$ and second moment $9/32$. No single-sensor or two-sensor failure experiment can distinguish the environments. The threshold is $1/2$. The construction has 158 vertices. The two intended deployments exchange first place, with a coverage gap of $5/128$ in each environment and exact randomized minimax regret $5/256$. The accompanying verification uses all 129 representatives under permutations of identical independent vertices, accounting for all 644,956 placements.

## 3. What if every smaller group is exactly independent?

A stronger identification failure is possible when we allow finitely exchangeable laws, without imposing a latent common rate. Choose any rational $0<q_0=B/A<1$ and again realize the two profiles $Aq-B$ and zero with $b=k-2$. On all $n$ potential sites let $X_i=1$ denote failure. Start with independent Bernoulli variables of mean $q_0$. Multiply the product probabilities by

$$
1\pm\varepsilon\sum_{|J|=k}\prod_{i\in J}(X_i-q_0),\qquad 0<\varepsilon<1/\binom nk.
$$

These are positive normalized exchangeable laws by centering. On any group of fewer than $k$ sites all added terms integrate to zero, so both laws induce the exact independent distribution on every such group. On a given $k$-site set only its own term survives. In the expected value of a multilinear function of those failure indicators, this changes only the contribution of the full product. The change is its coefficient times $\pm\varepsilon[q_0(1-q_0)]^k$, by independence and centering. That coefficient equals the leading coefficient of the ordinary failure polynomial, obtained by setting all failure probabilities equal.

The two profiles tie at $q_0$ but their degree-$k$ coefficient difference is $-(k+2)A$. Hence the two laws give opposite unique optima, with no change at all in any smaller group's distribution. Theorem 3 excludes outsiders by full support. The perturbation can be arbitrarily small. This is an exact limitation on determining a decision, without claiming a fixed positive loss as the perturbation tends to zero.

# A checkerboard crossover for random permutation patterns

Let $s$ be one-periodic, equal to $+1$ on the first half of each period and $-1$ on the second. For an integer $m\ge1$ and fixed $|\alpha|\le1$ sample $n$ independent points from
$$
 f_m(x,y)=1+\alpha s(mx)s(my),\qquad (x,y)\in[0,1]^2 .
$$
The two coordinate orders determine a permutation. Both marginals are uniform and $\int f_m^2=1+\alpha^2$, independently of $m$. Each of the $m^2$ coarse squares of side $1/m$ has mass $1/m^2$, so these measures converge weakly to uniform area if $m\to\infty$.

Let $P_{n,k}$ count distinct relative orders on $k$-subsets of the permutation, including one empty pattern. Write $L$ for either $P_{n,k}/\binom nk$ with $k/n\to p\in(0,1)$, or $\sum_{k=0}^n p^k(1-p)^{n-k}P_{n,k}$. Correspondingly sample a uniform $k$-subset or independent Bernoulli-$p$ subset, and let $M$ count masks realizing the sampled pattern, including the sampled mask.

## Theorem

Suppose $m=m(n)$ with $m/n\to c\in[0,\infty]$. For $a>0$ put
$$
 G(a,c)=
 \begin{cases}
 1,&c=0,\\
 1-\dfrac{4c}{a}\tanh\!\big(\dfrac{a}{4c}\big),&0<c<\infty,\\
 0,&c=\infty .
 \end{cases}
$$
Writing $q=1-p$, the mean limit is
$$
 \mathbb E L\longrightarrow e^{-A},\qquad
 A=\frac{2q}{p}\big[1+\alpha^2G(p,c)^2\big].                  \tag{1}
$$
In fact define $\rho_j$, $j\ge2$, by the generating function
$$
 \sum_{j\ge2}\rho_j z^{j-2}
    =\frac{2}{(1-z)^2}\big[1+\alpha^2G(1-z,c)^2\big],
       \qquad 0\le z<1.                                    \tag{2}
$$
These coefficients are nonnegative. For independent Poisson variables $Z_j$ with means $\rho_j$,
$$
 L\ \Longrightarrow\ \prod_{j\ge2}(1-pq^{j-1})^{Z_j},
 \qquad M\ \Longrightarrow\ 2^{\operatorname{Pois}(2A)}.     \tag{3}
$$
Score limits are joint for finite lists of parameters and either sampling rule, with the same $Z_j$. Their real joint moments converge, as do fixed real moments of $M$.

In particular, for $\alpha=1/2$ and $p=1/2$ the all-length count divided by $2^n$ has every limiting mean in $[e^{-5/2},e^{-2}]$ as the frequency scale varies, even imposing $m\to\infty$ and hence the same weak limit. This is a crossover in pattern statistics, not a total-variation upper bound for the entire permutation law.

## Proof

Use [the diffuse collision theorem, batch 1642](https://github.com/blakestone-x/math/blob/e52d4e34711f49d35345cfd91b4e8b6dfd5400e2/Random-Permutation-Patterns/diffuse-collision-spectrum-1642/theorem.md), Theorem 1. On the regular grid of side $1/n$ its weights $u=n\mu(\text{cell})$ are at most $2/n$, with $\sum u=n$ and hence $\sum u^2\le2$. Its hypotheses hold at every frequency.

Let $V(x,x')$ be the probability of the union of the two coordinate strips strictly between two points. Put $x'=x+h/n$, $r=|h_1|+|h_2|$. Uniform marginal laws and the bound $f_m\le2$ imply
$$
 nV\ge\|h\|_\infty,\qquad 0\le r-nV\le 2|h_1h_2|/n .         \tag{4}
$$
For a fixed support size $j$ the expected number of unordered pairs with precisely $j-2$ other points in this strip union is
$$
 \rho_{j,n}=\frac{\binom n2}{n^2}\int_{\mathbb R^2}\int_{D_h}
 f_m(x) f_m(x+h/n)\Pr\{\operatorname{Bin}(n-2,V)=j-2\}\,dx\,dh ,
$$
where $D_h$ requires both points to be in the unit square. On bounded $h$ the binomial factor converges uniformly on this domain to $e^{-r}r^{j-2}/(j-2)!$ by (4) and the binomial formula. For $n\ge4$ the factor is at most $\exp(j-2-(1-e^{-1})\|h\|_\infty/2)$ by applying Markov to the negative exponential of the binomial variable. Thus substitution of the Poisson kernel costs $o(1)$ by integrable domination. Extend $f_m$ periodically and integrate over the whole square instead of $D_h$: the missing area is at most $\min(1,r/n)$, so this also costs $o(1)$.

Let $C(t)=\int_0^1 s(x)s(x+t)\,dx=1-4\,\operatorname{dist}(t,\mathbb Z)$. The formula follows by counting the two intervals of sign disagreement per period for a shift of magnitude at most $1/2$. The integral of the periodic density product is exactly
$$
 1+\alpha^2 C((m/n)h_1)C((m/n)h_2),
$$
by expansion and integration over whole periods. For finite $c$, including zero, continuity and domination now give
$$
 \rho_j=\lim_n\rho_{j,n}
   =\frac{1}{2(j-2)!}\int_{\mathbb R^2}e^{-r}r^{j-2}
           [1+\alpha^2 C(ch_1)C(ch_2)]\,dh .                 \tag{5}
$$
For $c=\infty$ the product term is instead replaced by zero. Indeed $C$ is bounded periodic of mean zero, so its scaled integral over any bounded interval is $O(n/m)$ by cancellation of whole periods. Approximate the continuous integrable kernel by finite linear combinations of bounded rectangle indicators in $L^1$; on each rectangle the product integral tends to zero, and the approximation error is uniform. This is averaging, not pointwise convergence of the oscillations.

In (5) the integrand is nonnegative. Sum against $z^{j-2}$ to get the kernel $e^{-(1-z)r}/2$. The two coordinates separate. For finite $c$ the normalized one-dimensional Laplace factor is
$$
 a\int_0^\infty e^{-ay} C(cy)\,dy=G(a,c).
$$
At $c=0$ it is one. For $c>0$ integrate by parts: the boundary term is $C(0)=1$ and the derivative of $C(cy)$ alternates between $-4c$ and $+4c$ on successive half-periods of length $1/(2c)$. With $b=e^{-a/(2c)}$ the derivative integral equals
$$
 -\frac{4c}{a}(1-b)\sum_{\ell\ge0}(-b)^\ell
 =-\frac{4c}{a}\frac{1-b}{1+b}
 =-\frac{4c}{a}\tanh\!\big(\frac{a}{4c}\big).
$$
Both coordinates supply this factor in the oscillatory term. This proves (2) also at $c=\infty$ by the preceding averaging. The diffuse theorem gives (3) and moment convergence, with exponent $A=pq\sum_j\rho_j q^{j-2}$, yielding (1).

Finally $1-\tanh(t)/t$ increases strictly from zero to one on $t>0$, since $\sinh t\cosh t>t$. For $\alpha\ne0$ the mean therefore increases strictly with $c$ through the stated endpoints. Any finite positive $c$ is realized by $m\sim cn$; for the two ends use, for example, $m=\lfloor\sqrt n\rfloor$ and $m=n^2$. $\square$

## Scope

The separate batch 1659 coarse-bin coupling addresses the **entire rank law** by excluding labels tied in both coarse coordinates. Its sufficient condition $m/n^{3/2}\to\infty$ for that coupling is not asserted necessary. Here $m/n\to\infty$ already gives the uniform pattern-statistic limits, while every finite $c$ for nonzero $\alpha$ gives a different mean. In the latter case the full rank law stays separated from uniform in total variation by at least the limiting mean difference, because each score is a statistic in $[0,1]$. We do not conclude full rank convergence from matching pattern-statistic limits.

For fixed densities see [batch 1631](https://github.com/blakestone-x/math/blob/e4e42a244712a9f41db5b4a932e2e8751a9789c3/Random-Permutation-Patterns/permuton-energy-dichotomy-1631/theorem.md). [Bevan's multiscale permutation limits](https://doi.org/10.1016/j.jcta.2021.105557) concern densities of patterns with restricted width, a different statistic. Literature search on 2026-12-12 covered checkerboard permutons, permutation limits at multiple scales and rank-pattern sampling. No claim of priority.

Run python3 -I -B verify.py and compare replay.txt for finite rational checks of the correlation, period integral and coefficient identities.

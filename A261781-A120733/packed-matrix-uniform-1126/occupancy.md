# Local probability used in the occupancy ratio

This lemma is sufficient for the uniform relative matrix counts. It is also an explicit saddle expression for the occupancy factor in the range where that factor is needed.

Let $i\ge n/(8\log n)$ and $i\le t\le n$, let $\rho/(1-e^{-\rho})=t/i$, and let $Y_1,\ldots,Y_i$ be independent Poisson variables of parameter $\rho$ conditioned to be positive. At $\rho=0$ take $Y_j=1$. Write $\mu=t/i$, $V=\operatorname{Var}(Y_1)=\mu(1+\rho-\mu)$, and $d=t-i$. Then the mean-point probability satisfies
$$
\Pr\Big(\sum_{j=1}^iY_j=t\Big)\gg n^{-1/2}
$$
uniformly, and on subsequences where $d\to\infty$ it is $(2\pi i V)^{-1/2}(1+o(1))$. For fixed $d\ge1$ it tends to $e^{-d}d^d/d!$, and for $d=0$ it equals one. In particular the onto count is exactly
$$
f_i(t)=t!\,(e^\rho-1)^i\rho^{-t}
       \Pr\Big(\sum_jY_j=t\Big)
$$
for positive $\rho$, with the continuous interpretation at $\rho=0$.

## Proof

If $\rho\to0$, the probabilities of $Y_1=1,2$ are $1-O(\rho)$ and $\rho/2+O(\rho^2)$, respectively. The variance and the excess mean are both $\rho/2+O(\rho^2)$, and the third absolute centered moment is $O(\rho)$ by the power series. Keeping these two atoms in $1-|\phi(\theta)|^2$, for the characteristic function $\phi$, gives $|\phi(\theta)|\le e^{-c\rho\theta^2}$ for $|\theta|\le\pi$. If $d\to\infty$, the scale $\sqrt{iV}$ diverges, and the centered characteristic function of the sum converges under this rescaling to $e^{-y^2/2}$. The Taylor remainder $iO(\rho)/(i V)^{3/2}=O(d^{-1/2})$ tends to zero. The same Gaussian bound controls the whole integrand after rescaling, so Fourier inversion gives the claimed equivalent. If $d$ is bounded, pass to fixed $d$. Then $i\rho/2\to d$ and the probability that any $Y_j$ is at least three is $O(i\rho^2)=o(1)$. The number of values equal to two is binomial with parameters $i,\rho/2+O(\rho^2)$, hence converges at each fixed integer to the Poisson probability of mean $d$. This proves the fixed-deficit case.

Otherwise pass to a subsequence with $\rho$ bounded below and at most $8\log n$. The variance is comparable to $1+\rho$: it is a positive continuous function on compact subsets, and $V/\rho\to1$ at infinity. The third absolute centered moment is $O((1+\rho)^3)$ by the first three raw moments of Poisson and the uniformly bounded normalization. Two consecutive positive atoms near $\lfloor\rho\rfloor$ have probabilities bounded below by $c/\sqrt{1+\rho}$, using Stirling's formula as $\rho$ grows and the atoms 1,2 on compact intervals. Thus $|\phi(\theta)|\le\exp(-c\theta^2/(1+\rho))$. Outside $|\theta|\le(\log n)^3/\sqrt n$ the $i$th power has superpolynomially small integral. On the inner arc the centered logarithm has quadratic term $-V\theta^2/2$ and cubic remainder $O((1+\rho)^3|\theta|^3)$. The remainder is negligible relative to the quadratic term uniformly there, and tends to zero after multiplying by $i$ and taking $\theta=y/\sqrt{iV}$ with fixed $y$. Fourier inversion with Gaussian domination again gives the local equivalent. These subsequences exhaust the cases, and $iV\le t\le n$, so the required uniform lower bound follows.

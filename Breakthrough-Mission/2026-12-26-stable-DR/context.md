# The prediction and the scope of the argument

Pool the resources of $m$ independent groups, charge one unit, discard a negative balance and repeat. The survival probability after $n$ levels is the chance that the resulting group has a positive balance. At criticality the distribution of rare large initial balances can change the leading constant even when the decay exponent remains two.

Here is the central claim for the discrete recursion. Suppose $a=m-1$ and $a\mathbb E[X_0m^{X_0}]=\mathbb E[m^{X_0}]<\infty$. For $c>0$ and $2<\alpha\le4$, the proposed implication is

$$
 \Pr(X_0=k)\sim c\,m^{-k}k^{-\alpha}
 \quad\Longrightarrow\quad
 \Pr(X_n>0)\sim\frac{\alpha(\alpha-2)}{2(m-1)^2n^2}.
$$

For two inputs and exponent three the constant is $3/2$. We also address the entire tilted lattice profile, the exact growth of the critical product and the distinction between weak convergence and survival. Equivalents for an individual initial law require the hypotheses stated below.

## Prior results and credit

[Chen, Dagard, Derrida and Shi, (41)–(50)](https://arxiv.org/pdf/2001.00853#page=12) derived a Bessel profile for the continuum equation and predicted the binary survival constant. [Chen, Hu and Shi, (1.5)](https://arxiv.org/pdf/2108.05610#page=4) record this prediction for $2<\alpha\le4$. We use the normalization of those equations. See also [Derrida and Shi, §8.1](https://arxiv.org/pdf/2005.10208#page=11) for the related profile question. Our density is normalized by its total mass $\alpha-2$ and its value $\alpha(\alpha-2)/2$ at zero.

[Chen and Shi, Theorem 1.1](https://arxiv.org/pdf/2006.06140#page=3) obtained two-sided product bounds of order $n^{\alpha-2}$ for $2<\alpha<4$. [Shmalo, Theorems 1.1–1.3](https://github.com/yspennstate/derrida-retaux-survival-constant) gives a sparse obstruction under weak moment assumptions and brackets the predicted constant by the lower and upper limits for a power-law family. [Shmalo's moment paper](https://github.com/yspennstate/derrida-retaux-moment-conjecture) derives conditional geometric limits from power-law survival.

[Kortchemski, version 2](https://hexagonmath.org/2612.02330v2), already reports a critical-window local theorem for finite tilted third moment. The [earlier project draft](https://github.com/blakestone-x/math/tree/c11d98f5c6b60487b26b17c7f371c291cedf7a48/Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226) studies that case via inverse strings and meeting times. We credit the earlier approaches. Here the tilted third moment is infinite. We make no priority claim for the finite-moment case, the survival prediction, or the formula for the continuum profile.

## Strategy

The problem is to select the predicted profile from the discrete iteration. A scaling ansatz could miss different limits on different subsequences. We subtract two centered generating function responses before taking the limit. The difference is finite even when each boundary value diverges. A canonical system then determines the time-dependent scale from this entire response. Finally, following a pair of positive inputs back to its unique meeting time turns weak convergence into a statement about individual probabilities. The last section gives examples showing where that step can fail.

# Independent review of the variance due to input labels, 26 December 2026

I checked the proposed argument for arbitrary real inputs, including the concentration recursion on a deterministic tree. The proof yields a uniform lower bound even when the input has atoms arbitrarily close to zero. It needs independence of the inputs given the tree, the fixed positive chance of zero input, and the uniform second moment at $b=\lfloor K\rfloor$ from the bounded-window theorem. I found no gap.

## Existence and upper bound

Let $\mathcal T$ denote the full tree and $V_j=X_j-\mathbb E[X_j\mid\mathcal T]$. In the root recursion
$$
 V_j=\sum_{i=1}^{D}V_{j-1}^{(i)}-L_j+\mathbb E[L_j\mid\mathcal T]
$$
the conditional child means use only their respective subtrees. Conditional on $D$ the centered child variables are independent and have mean zero, and the last two terms together have norm at most one in $L^2$. Thus successive differences of $m^{-j/2}\|V_j\|_2$ are bounded in absolute value by $m^{-j/2}$. This gives existence, with a uniform error bound $C m^{-j/2}$ on the square-root scale. Since $Z_j$ is tree-measurable, total variance of $X_j-FZ_j$ gives $v_{\rm in}\le v$. In particular the upper bound near criticality follows from the bounded-window theorem.

## Conditional concentration on a deterministic tree

Choose $\epsilon>0$ so small that $p\le1-\epsilon$ with strict inequality for all parameters being considered and $-\log(1-4\epsilon)<(1-\epsilon)^2$. For width $\delta>0$ write $r_T$ for the rightmost lower endpoint $x\ge0$ of a closed interval $[x,x+\delta]$ with conditional probability at least $1-\epsilon$, using zero if there is no such interval. The set is bounded by tightness and closed by upper semicontinuity, including for atoms on the endpoints. At a leaf every interval with positive lower endpoint has probability at most $p$, so $r_T=0$.

Suppose the parent has $r_T>0$. The event of concentration is exactly that the untruncated sum of its independent child outputs $Y_i$ lies in $[1+r_T,1+r_T+\delta]$. Conditioning on the other children shows that every child admits a qualifying interval of width $\delta$, shifting its lower endpoint up to zero if necessary. In particular each child's interval with lower endpoint $r_i$ qualifies, even if $r_i=0$. For independent copies $Y_i'$ the differences $W_i=Y_i-Y_i'$ are independent and symmetric conditionally on the fixed tree. The sum differs from zero by more than $\delta$ with probability at most $2\epsilon$. Lévy's maximal inequality for partial sums therefore gives
$$
 \mathbb P\Big(\max_i |W_i|>2\delta\Big)
 \le \mathbb P\Big(\max_j\big|\sum_{i\le j}W_i\big|>\delta\Big)
 \le 4\epsilon .
$$
The first inclusion uses the difference of consecutive partial sums. For $p_i=\mathbb P(|W_i|>2\delta)$ independence yields $\prod(1-p_i)\ge1-4\epsilon$, hence $\sum p_i\le-\log(1-4\epsilon)$. The strict tail probability $\mathbb P(Y_i>r_i+3\delta)$ is at most $p_i/(1-\epsilon)$ by asking the independent copy to lie in its qualifying interval. The union of these tails has probability less than $1-\epsilon$. Consequently with positive probability the parent is in its qualifying interval and all children simultaneously satisfy $Y_i\le r_i+3\delta$. This proves
$$
 r_T\le\left(\sum_i(r_i+3\delta)-1\right)_+ .
$$
For $r_T=0$ the inequality is automatic, including for a parent with no children.

For the recursion with equality and leaf value zero let $R_j$ be its random value on a depth-$j$ Galton–Watson tree. It dominates $r_T$ pointwise. At any fixed $s>m$ put $H_j=\mathbb E s^{R_j}-1$. The pointwise inequality $s^{(x-1)_+}-1\le(s^x-1)/s$ for $x\ge0$ gives
$$
 H_{j+1}\le\frac{\phi(s^{3\delta}(1+H_j))-1}{s}.
$$
The right side at zero is $O(\delta)$, and its derivative in $H_j$ tends to $m/s<1$ at $(\delta,H_j)=(0,0)$. On a fixed sufficiently small neighborhood it is therefore at most $C\delta+\lambda H_j$ with $\lambda<1$. Iteration from zero closes for small $\delta$. Only values of $\phi$ near one are required. For any fixed $\alpha>0$ this gives
$$
 \sup_j\mathbb P(r_{\mathcal T_j}>\alpha)\le C\delta/(s^\alpha-1).
$$
The threshold $\alpha$ can be chosen small and fixed before decreasing $\delta$.

## Projection and the lower bound

Condition on the full tree and project onto the orthogonal sum of centered functions of the individual independent terminal outputs at height $b$. Write $d_i(x)$ for the conditional expected reduction in the final output from replacing terminal $i$ of value $x$ by zero, averaging over the other labels. The projection components are the centered $d_i$. Every $d_i$ is nonnegative, nondecreasing and convex, with $d_i(0)=0$, by iteration of the nondecreasing convex clipping function. Supermodularity gives $\sum_i\mathbb E d_i(X_{b,i})\ge\mathbb E X_n$ after averaging over the tree and labels.

For $x>0$ and any $y\ge0$, convexity gives
$$
 |d_i(y)-d_i(x)|\ge |y-x|\,d_i(x)/x .
$$
On a subtree with $r_i\le\alpha$, for $x>\alpha+\delta/2$ an independent copy has probability at least $\epsilon$ of lying outside $[x-\delta/2,x+\delta/2]$. The independent-copy variance formula gives a lower bound $\epsilon\delta^2/8$ times the conditional expectation of $d_i(X_{b,i})^2/X_{b,i}^2$ restricted to these good outcomes. No lower bound on the conditional variance for every deterministic real-input tree is used.

The total discarded expected reductions are at most
$$
 m^{n-b}\left(\alpha+\delta/2+
   (\mathbb E X_b^2)^{1/2}\mathbb P(r_{\mathcal T_b}>\alpha)^{1/2}\right)
$$
by $d_i(x)\le x$ and independence of the bottom subtrees from the upper tree. Choose $\alpha$ small then $\delta$ small, using the bounded second moment and $m^b F\ge1/m$. The retained reductions sum in expectation to at least $m^n F/2$. Cauchy–Schwarz over the full distribution including the random terminal index now gives
$$
 \mathbb E\operatorname{Var}(X_n\mid\mathcal T)
 \ge\frac{\epsilon\delta^2}{8}\,
 \frac{(m^n F/2)^2}{m^{n-b}\mathbb E X_b^2}.
$$
Divide by $m^n$ and use $m^bF\ge1/m$ to obtain $v_{\rm in}\ge cF$.

## Separate lattice cross-check

For lattice spacing $h$ dividing one, the conditional positive atom bound can be proved without the auxiliary recursion. Fix $\eta<\min(1-\sup p,e^{-2},1-e^{-1/2})$. At a leaf each positive atom has probability at most $1-\eta$. By induction the same is true at each parent if some child has all atom probabilities at most $1-\eta$, since convolution does not increase the largest atom and clipping preserves every positive atom's preimage. Otherwise each child has zero atom greater than $1-\eta$. Let $q_i$ be its conditional positive probability. If $\sum q_i\le1$ the all-zero event has probability at least $e^{-2}$. If $\sum q_i>1$, take a subset with total in $[1/2,1]$. Its sum has zero atom between $e^{-2}$ and $e^{-1/2}$, so all its atoms are at most $1-\eta$, and convolution with the remaining children preserves the bound. This proves the assertion for every deterministic tree. In the projection proof distinct lattice values are at least $h$ apart, so the independent-copy variance estimate applies at every positive value with factor $\eta h^2/2$ and no discarded outcomes.

## Check of the manuscript's transmission argument

The direct projection proof above gives a separate route to the conclusion. I also checked the transmission proof in [thermal.tex](thermal.tex). If $\mathbb E T_b^2\to0$, conditional Chebyshev and Markov give a set of trees of probability tending to one on which $A_b\le L_b+r/2$ for every fixed sufficiently small $r$, with the good sets allowed to depend on $r$. Indeed if $A_b>r/2$ the interval starting at $A_b-r/2$ qualifies. The estimate $\mathbb E L_b=O(r)$ and uniform integrability on the exceptional trees contradict $\mathbb E A_b\ge1/m$. Thus the block variance is bounded away from zero.

At each terminal the two copies obtained by resampling marks share the subtree. Conditional exchangeability, with everything outside that subtree held fixed, gives the half-product covariance identity. The contribution on the event that all successive sibling sums keep the path positive starting from zero is the squared difference of the terminal pair, and outside this event it is nonnegative. In the sum over terminals the size-biased law of the path leaves the marked subtree independent. The positive transmission probability from [boundedwindow.tex](boundedwindow.tex) applies uniformly since $m^{b-K}\in[1/m,1]$. That argument uses the unbounded support of every limiting block law to obtain an initial reserve with positive probability, then independent bounded-below increments of positive mean along the later path. Cauchy–Schwarz therefore gives $v_T\ge c m^{-b}\ge cF$ as claimed.

## Independent check for randomness of the tree

For nonconstant arity there is a direct test using the degree at each terminal at height $b$. Here are the details. Write $n=b+h$, $h\ge1$, and let $\Delta_w$ be the reduction of the root output on replacing the value at $w$ by zero. Let $R_h$ be their sum over depth $h$. Supermodularity gives $R_{h-1}\ge X_n$, and also $R_h\ge R_{h-1}$ pointwise, by grouping the removals within each parent. If a parent at depth $h-1$ has at least two children of value greater than one, removing any one child leaves the sum above one. If in addition the rest of its path transmits even from zero terminal value, the sum of the child reductions minus the parent reduction is exactly one. This event has uniformly positive probability in the sum over parents. Indeed transmission above the parent is independent of its subtree and bounded below under the size-biased path law at offset one. The probability $\mathbb P(X_b>1)$ has a positive uniform lower bound by unbounded support of each possible block limit. Thus
$$
 \mathbb E R_h\ge m^n F+c m^{h-1}.
$$

In the size-biased summation over terminals, average the reduction conditional on a fixed terminal arity $d$ and denote this quantity by $g(d)$. The terminal arity itself retains the original law. For fixed surroundings the reduction is an increasing convex function of the terminal input sum, vanishing at zero. Expectations of this function on sums of $d$ independent inputs are convex in $d$, since the expected increment due to one further summand is nondecreasing in the current sum. Therefore $g(0)=0$, $g(d)/d$ is nondecreasing for $d>0$ and $\mathbb E g(D)=m^{-h}\mathbb E R_h\ge m^b F+c/m$. Under size bias the covariance of $D$ and $g(D)/D$ is nonnegative. Equivalently
$$
 \operatorname{Cov}(D,g(D))\ge \operatorname{Var}(D)\frac{\mathbb E g(D)}m .
$$
Take the tree-measurable score $S=\sum_{|w|=h}(D_w-m)$. Conditional on the upper tree its summands are independent centered variables, so $\operatorname{Var}(S)=m^h\operatorname{Var}(D)$. The root with a terminal deleted is independent of that terminal degree, hence $\operatorname{Cov}(S,X_n)=m^h\operatorname{Cov}(D,g(D))$. Similarly $\operatorname{Cov}(S,Z_n)=m^h m^{b-1}\operatorname{Var}(D)$. The subtraction of $FZ_n$ thus leaves at least $c m^{h-2}\operatorname{Var}(D)$ in covariance with $S$. Cauchy–Schwarz gives the required lower estimate for $v_H$.

## Degree normalization and the conditional normal limit

In the manuscript's variant using $k=b+1$, the population contribution to the right side of (thermaldegree) must be $-m^{k-1}F\operatorname{Var}(D)$. The first version used $-m^k F\operatorname{Var}(D)$. The corrected expression is present in the manuscript I rechecked. This factor matters because the lower bound on the first covariance has divisor $m$. The exact factor follows from $\mathbb E[Z_k\mid D=d]=d m^{k-1}$. With that correction the argument above works unchanged at $k=b+1$. The expression for the threshold $R$ is also correct. Composing the additions and positive parts after the first deduction, then subtracting the output with zero marked input, gives the positive part above one plus the maximal cumulative path deficit, including the zero deficit.

For the final limit the two mark copies are conditionally independent given the entire tree. Both centered mark deviations are orthogonal to tree-measurable functions and to one another. The conditional means are orthogonal projections, so the block approximation errors pass through by contraction. The vector fourth-moment bound follows from the scalar estimate by conditional Jensen. Since all included variance scales are comparable to $F$, the fourth-order error bound tends to zero when $n-K\to+\infty$. The limiting coordinates are independent given $W$, including on $W=0$ where they vanish. Applying the difference characteristic function to the two copies gives the limiting squared norm of the conditional characteristic function. Joint convergence with $W$ gives its limiting inner product with $e^{-u^2 W/2}$. Both are $\mathbb E e^{-u^2 W}$, which verifies convergence in $L^2$.

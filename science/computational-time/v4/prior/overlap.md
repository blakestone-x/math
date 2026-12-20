# Estimating an extremely rare chain probability from one random order

**Companion to chainrigidity.md.** Directly waiting for a batch of $k$ independent points to form one chain is expensive. Overlapping subsets of one larger sample solve a different statistical problem. Here we obtain matching upper and lower relative-variance scales in every fixed dimension. The lower bound concerns this estimator, without a claim of optimality over all possible estimators.

## 1. The estimator and theorem

Use a proper convex cone $K$ in dimension $D\ge2$ and a uniform sample of $N$ independent points in $(0,x)$, with $x$ interior. For $k\le N$ let $U_{N,k}$ be the number of $k$-element subsets forming a chain, divided by $\binom Nk$. Its expectation is $P_k(x)$. One need not list subsets. For each sampled point $z$ put $a_1(z)=1$, and let
$$
a_{j+1}(z)=\sum_{w\prec z}a_j(w).
$$
Summing $a_k$ counts each chain once. Given the comparison matrix, at most $O(kN^2)$ additions of integers of $O(k\log N)$ bits suffice.

Define
$$
H_D(k)=
\begin{cases}
k^{5/2},&D=2,\\
k^3\log(ek),&D=3,\\
k^D,&D\ge4.
\end{cases}
$$

**Theorem.** There are positive constants $c_D,C_D$ depending only on $D$ such that for all sufficiently large $k$ and all $N\ge k$,
$$
\frac{\operatorname{Var}U_{N,k}}{P_k(x)^2}\ge c_D\frac{H_D(k)}{N}.
$$
For $N>C_D H_D(k)$,
$$
\frac{\operatorname{Var}U_{N,k}}{P_k(x)^2}
\le\frac{C_D H_D(k)/N}{1-C_D H_D(k)/N}.
$$
In particular, relative mean-square consistency of this chain frequency as $k\to\infty$ is equivalent to $N/H_D(k)\to\infty$. In four dimensions $N$ thus needs to grow faster than $k^4$. This is a sample scaling result with unspecified constants. Computing all pair comparisons can still be expensive.

## 2. A random walk conditioned on its endpoint

We use the notation and the uniform Fourier bounds proved in sections 2 and 3 of chainrigidity.md. Write $n=k+1$. Choose the tilt $g_s$ with mean $x$. Use the coordinates $(h,hZ)$ there so the section variable $Z$ has mean zero and covariance identity. The tilted mean is now $x=(D,0)$, the coordinate $h$ has gamma law of shape $D$ and rate one, and $s$ is the first coordinate functional. All volume ratios and conditional order probabilities are unchanged. The individual tilted covariance has bounded eigenvalues above and below by positive dimensional constants.

In these coordinates the volume $V=|(0,x)|$ is bounded above and below by positive dimensional constants. The section lies between two fixed concentric dimensional balls, so the cones over those balls give nested comparison intervals. Let $f_l=g_s^{*l}$ be the density of the sum of $l$ independent tilted draws. For every $l\ge1$ and all sufficiently large $n$ we have
$$
\|f_l\|_\infty\le C l^{-D/2},\qquad f_n(nx)\ge c n^{-D/2}. \tag{1}
$$
Here and below $c,C$ denote positive dimensional constants that may change. The second bound is the central local limit estimate of the companion paper. For the first, the same Fourier argument integrates the absolute value of the $l$th power of the characteristic function. Near zero it is bounded by a Gaussian of width $l^{-1/2}$, and the tail is exponentially small using the uniform strict bound below one and squared integrability. For $l=1$ use the uniform density bound.

Condition the $k$ points on forming a chain, place them in increasing order, and multiply their coordinates by $n$. The resulting points have the law of the first $k$ partial sums of the tilted random walk given that its endpoint after $n$ increments is $nx$. Indeed the product of the exponential factors is constant on this constraint. Integration over the partial sums normalizes the density by $f_n(nx)>0$. This statement refers to the conditional density given by convolution and avoids any ambiguity about conditioning on a null event.

For $j$ selected increasing ranks among the $k$ points, let $l=(l_1,\ldots,l_{j+1})$ be their positive integer gaps including the two endpoint gaps, with sum $n$. Write $y_0=0,y_{j+1}=x$. In the original unscaled coordinates the density of the selected points relative to $j$ independent uniform draws in the window is
$$
G_l(y_1,\ldots,y_j)
=\frac{(V n^D)^j}{f_n(nx)}
\prod_{a=1}^{j+1} f_{l_a}(n(y_a-y_{a-1})).
\tag{2}
$$
It vanishes off the sorted region.

## 3. Overlap estimates

For integers $l,m\ge1$ define $h_{lm}(z)=f_l(z)f_m(z)$. We need
$$
\begin{aligned}
\|h_{lm}\|_\infty &\le C (l+m)^{-D}\exp[-c(l-m)^2/(l+m)],\\
\|h_{lm}\|_1 &\le C (l+m)^{-D/2}\exp[-c(l-m)^2/(l+m)] .
\end{aligned}\tag{3}
$$
To prove these bounds let $f_l^{(t)}$ use tilt $ts$ instead of $s$. Scaling gives $f_l^{(t)}(z)=t^D f_l(tz)$, while exponential tilting gives $f_l(z)=t^{-Dl}e^{(t-1)\langle s,z\rangle}f_l^{(t)}(z)$. Use $t=2l/(l+m)$ for one factor and $u=2m/(l+m)$ for the other. The spatial exponentials cancel. The remaining scalar factor is
$$
\exp[-D(l\log t+m\log u)]\le\exp[-D(l-m)^2/(2(l+m))],
$$
by convexity or by twice differentiating the binary entropy deficit. By (1) each of the retilted densities has supremum at most $C(l+m)^{-D/2}$, since $t^D l^{-D/2}=2^D l^{D/2}/(l+m)^D$ and likewise for $m$. Their integrals are one. This proves (3).

With $\mu$ the uniform law on the window, multiplying (2) for two gap lists $l,m$ gives
$$
\int G_lG_m\,d\mu^j=
\frac{(V n^D)^j}{f_n(nx)^2}
(h_{l_1 m_1}*\cdots*h_{l_{j+1}m_{j+1}})(nx).
$$
The cone support ensures the convolution only uses the sorted region. At least one index $a$ has $l_a+m_a\ge2n/(j+1)$. Bound its factor by the supremum and the remaining factors by their integrals. The first factor costs at most $C(j+1)^D n^{-D}$, canceling the denominator bound in (1). For each choice of this index, the remaining $j$ pairs determine the omitted gaps since the sums are fixed. Sum over the other gap pairs freely, dropping the sum constraints for an upper bound. Since
$$
\sum_{l,m=1}^{n}(l+m)^{-D/2}\exp[-c(l-m)^2/(l+m)]
\le C\sum_{r=2}^{2n}r^{(1-D)/2}\le C A_D(k),
$$
where $A_2(k)=\sqrt k$, $A_3(k)=\log(ek)$ and $A_D(k)=1$ for $D\ge4$, we obtain
$$
\sum_{l,m}\int G_lG_m\,d\mu^j
\le [C k^D A_D(k)]^j . \tag{4}
$$
The first inequality uses the sum of a discrete Gaussian of width $\sqrt r$ at fixed $r=l+m$. The factor $(j+1)^{D+1}$ was absorbed into $C^j$ for $j\ge1$.

Let $G_j^*$ be the density of $j$ specified labelled points conditional on a $k$-chain, again relative to $\mu^j$. By exchangeability their sorted ranks are uniform over $\binom kj$ choices, and the $j!$ orders of their labels have disjoint supports up to null sets. Hence
$$
\int (G_j^*)^2\,d\mu^j
=\frac{\sum_{l,m}\int G_lG_m\,d\mu^j}{j!\binom kj^2}. \tag{5}
$$
The factorial is important, since otherwise large overlaps would be too costly.

Two independently chosen $k$-subsets of $N$ indices with overlap $j$ have conditional probability of both forming chains, given that overlap size, equal to $P_k(x)^2\int (G_j^*)^2 d\mu^j$. This follows by conditioning on their shared sample points. For $j=0$ the ratio equals one. The probability of overlap exactly $j\ge1$ is at most the expected number of shared $j$-subsets, which is $\binom kj^2/\binom Nj$. Thus (4) and (5) give
$$
\frac{\operatorname{Var}U_{N,k}}{P_k(x)^2}
\le\sum_{j=1}^k\frac{[C H_D(k)]^j}{j!\binom Nj}
\le\sum_{j=1}^k\left(\frac{2C H_D(k)}N\right)^j
$$
when $N\ge2k$. Increasing $C_D$ and summing the geometric series proves the upper bound.

## 4. Matching lower bound

The orthogonal projections of $U_{N,k}/P_k(x)-1$ onto the mean-zero functions of each individual sample point are $(k/N)(G_1^*-1)$ evaluated at that point. Indeed a uniformly selected subset includes that point with probability $k/N$, and the conditional chain probability divided by its unconditional value is $G_1^*$. Independence makes these projections mutually orthogonal. Consequently the relative variance is at least
$$
\frac{k^2}{N}\left(\int (G_1^*)^2\,d\mu-1\right). \tag{6}
$$

For $1\le l\le n/2$ the tilted walk at rank $l$, conditional on the endpoint, has density at $w$ bounded by $C f_l(w)$, using (1) on $f_{n-l}(nx-w)/f_n(nx)$. The ordinary walk has mean $lx$ and trace of covariance bounded by $Cl$. By the second moment bound at least half the conditional mass lies in the ball of radius $C_1\sqrt l$ about $lx$ with a fixed dimensional $C_1$.

Choose a sufficiently large fixed integer $L$ and put $r_i=L i^2$ for $1\le i\le\lfloor\sqrt{n/(4L)}\rfloor$. In the scaled coordinates $w=ny$, center balls at $r_ix$ of radii $C_2\sqrt{r_i}$. With $C_2$ large enough independently of $L$, each such ball captures at least half the rank-$l$ mass simultaneously for $r_i\le l<r_i+\lfloor\sqrt{r_i}\rfloor$. These ranks are at most $n/2$ for large $n$. The balls are disjoint for large fixed $L$, since consecutive center distances are $L(2i+1)\|x\|$ and the sums of radii are $C_2\sqrt L(2i+1)$. Intersect their rescalings by $1/n$ with the window to obtain sets $E_i$.

Since a specified labelled point has uniform rank, its conditional mass on $E_i$ is at least $c\sqrt{r_i}/k$. But $\mu(E_i)\le C r_i^{D/2}/n^D$. Applying Cauchy–Schwarz on these disjoint sets yields
$$
\int (G_1^*)^2\,d\mu
\ge c k^{D-2}\sum_{i=1}^{\lfloor\sqrt{n/(4L)}\rfloor}i^{2-D}
\ge c' k^{D-2} A_D(k).
$$
The last quantity diverges in every $D\ge2$. Substituting into (6) proves the lower bound.

## 5. Consequences for the geometric statistic

For fixed $D$ and $k$ tending to infinity, suppose $N/H_D(2k)\to\infty$. Then $U_{N,2k}/U_{N,k}^2$ divided by $B_k=P_{2k}/P_k^2$ converges in probability to one. Set the ratio to one when either count is zero, an event of vanishing probability in this regime. No independence between the two frequencies is needed. The dimension formula of the companion theorem can now be rounded to the nearest integer, with success probability tending to one. Substituting that estimate into the scaled ratio gives the same consistent limit. If $D$ is unknown, $k=\lfloor\log N\rfloor$ is a conservative schedule that works in every fixed finite dimension.

When $D$ is known, the probabilistic error in the scaled ratio relative to its limit is $O_{\mathbb P}(\sqrt{H_D(2k)/N}+k^{-1})$ in this regime, by Chebyshev's inequality and equation (6) of the companion paper. For $D=4$, taking $k$ on the scale $N^{1/6}$ balances the bounds at $N^{-1/6}$. The unknown constants may be substantial. This is a consistency and scaling result, not a guarantee of useful accuracy at a specific practical sample size.

This approach uses the standard overlap and projection ideas of [Hoeffding's theory of U-statistics](https://doi.org/10.1214/aoms/1177730196). In the two-dimensional orthant the statistic counts increasing subsequences of a random permutation, [a classical special case studied by Ross Pinsky](https://arxiv.org/abs/math/0407353) with a known $N^{2/5}$ critical length for relative variance. The contribution proposed here is the uniform argument on general cones including the dependence on dimension and the connection to the chain-ratio test. No publication priority is claimed.

## 6. Independent checks on small orders

In the $D$-dimensional orthant, coordinate ranks are independent random permutations. Given two labelled $k$-sets with $j$ common labels, the probability that both are chains is
$$
\frac{j!(k-j)!^2}{((2k-j)!)^D}
\sum_{a,b}\prod_{i=1}^{j+1}\binom{a_i+b_i}{a_i}^D,
$$
where $a,b$ are nonnegative integer lists separately summing to $k-j$. The common labels have $j!$ possible internal orders and each list of private labels has $(k-j)!$ orders. In each gap between shared labels, including the two end gaps, the private lists can be interleaved in the indicated number of ways independently in every coordinate. The script overlap_check.py compares the resulting finite variance formula to direct enumeration of all coordinate rankings after fixing the first ranking, for $(N,D)=(7,2),(5,3),(4,4)$. It also computes first-projection contributions for larger $k$. These finite controls are independent of the asymptotic probability estimates.

## 7. One order with 65,536 points

Run the following with a C++17 compiler.

~~~sh
g++ -std=c++17 -O3 overlap_sample.cpp -o overlap_sample
./overlap_sample
~~~

This example uses the same seed, raw qubit matrix sampler and strict comparison as midpoint_check.cpp in the companion experiments. It uses exact integer arithmetic for chain counts through length 16, with overflow checks. The order is generated using floating-point comparisons. Probabilities and ratios use floating-point division and log-gamma functions.

For the four-dimensional statistic, the table compares $4^{3k}U_{N,2k}/((\pi k)^{3/2}U_{N,k}^2)$ with its population counterpart computed from the exact finite Lorentz chain probabilities. All rows use the same order. The population ratios approach $2/\pi=0.636620$.

| $k$ | Observed ratio | Population ratio |
|---:|---:|---:|
| 1 | 1.165534 | 1.149358 |
| 2 | 0.904990 | 0.884592 |
| 3 | 0.828553 | 0.799967 |
| 4 | 0.807751 | 0.758372 |
| 5 | 0.819048 | 0.733651 |
| 6 | 0.867408 | 0.717271 |
| 7 | 0.966239 | 0.705621 |
| 8 | 1.144106 | 0.696911 |

The observed length-16 chain frequency was $3.86282\times10^{-42}$ versus a population probability of $1.69302\times10^{-42}$. The count is large but many subsets share the same points. At the final row $N=(2k)^4$, outside the regime $N/(2k)^4\to\infty$ used for relative mean-square consistency of the underlying frequencies. Larger $k$ reduces deterministic asymptotic error at the cost of sampling variability. One sample cannot establish a convergence rate, and the ratio of unbiased frequencies may itself be biased.

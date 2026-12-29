# How conservative can conformal risk control be?

**Further results.** [Sharp extrema given the starting losses](extrema.md) include an exact i.i.d. infimum with Bernoulli starts, even over smooth paths. [A downstream theorem](../ordinal/README.md) inherits the endpoint issue. [The dependence audit](../shift/README.md) studies the separate upper-bound question.

**Finding.** Theorem 2 of *Conformal Risk Control* fails under its printed hypotheses. Even with continuous loss paths and a target strictly inside the attainable population range, the expected test loss can fall below the claimed floor. Theorem 1's upper guarantee survives. The issue concerns efficiency and interpretation of conservative predictions.

A leave-one-out argument gives a two-sided correction. Its error is at most $B/(n+1)$ around an **empirically clipped target** when paths have no simultaneous jumps. At a population boundary, clipping itself can cost order $1/\sqrt n$. The distinction matters even for smooth losses.

## Source and scope

Angelopoulos, Bates, Fisch, Lei and Schuster, [ICLR 2024 proceedings](https://proceedings.iclr.cc/paper_files/paper/2024/file/f3549ef9b5ff520a7e41ff3cc306ab2b-Paper-Conference.pdf), §1.1 Eq. (4), §§2.1–2.2 Theorems 1–2 and proof on p. 17. [arXiv:2208.02814v4](https://arxiv.org/pdf/2208.02814v4), pp. 2–4, Appendix B p. 16, retains this lower bound. The authors separately credit Christopher Yeh and remove the original tightness proposition in v4, pp. 12–13. That change concerns optimality of the coefficient 2. The failure here concerns the inequality itself. The lower half of the total variation extension (§4.1, Proposition 4 in the proceedings and 3 in v4) inherits the failure even for i.i.d. observations, where its added penalty vanishes.

This is an independent audit, with no priority claim. Searches for prior corrections and improved constants did not establish novelty. In particular, [Aldirawi and Guo, arXiv:2611.10472](https://arxiv.org/abs/2611.10472) describes two-sided restricted-risk bounds. Only abstract-level information was available for that comparison. The claims below are proved internally and have not been peer reviewed.

## A counterexample with an interior target

Write $N=n+1$ for the number of calibration observations plus the test observation. The rule uses the first $n$ paths to choose

$$
\hat t=\inf\left\{t\in[a,b]:\sum_{i=1}^{n}L_i(t)+B\le N\alpha\right\},
$$

returning $b$ if the set is empty. A compact interval is sufficient for a counterexample. The theorem assumes i.i.d. nonnegative, nonincreasing, right-continuous paths bounded by $B$, with $L_i(b)\le\alpha$ almost surely and zero probability of a jump at each fixed location. It asserts $R=\mathbb E L_N(\hat t)\ge\alpha-2B/N$.

Take $[a,b]=[0,1]$, $B=1$, and $L_i(t)=X_i(1-t)$ for independent Bernoulli variables of mean $p$. These paths satisfy every listed assumption. In particular they are continuous, the upper bound is attained with positive probability, and all terminal losses are zero. At the left endpoint one can use the continuous constant extension to define the jump. The path distribution may have atoms because the stated condition concerns jumps of the paths.

* For $N=100$, $\alpha=0.10$, $p=0.01$, monotonicity gives $R\le0.01$ while the asserted floor is $0.08$. Even a nonatomic law works here, for instance $X_i=U_i^{99}$ for i.i.d. uniform $U_i$ on $[0,1]$.
* For $N=400$, $\alpha=0.49$, $p=0.50$, the population risk equals the target at the **interior point** $t=0.02$. Nevertheless $0.4841697669<R<0.4841697670$, below the asserted $0.485$.

For the second calculation let $K=\sum_{i=1}^{399}X_i$. The rule sets $\hat t=0$ for $K\le195$ and $\hat t=1-195/K$ otherwise. Independence gives the exact answer

$$
R=2^{-400}\left(\sum_{k=0}^{195}{399\choose k}
+\sum_{k=196}^{399}{399\choose k}\frac{195}{k}\right).
$$

**Where the proof fails.** It uses the jump lemma to bound the undershoot at the first point where the full-sample mean is at most $\alpha-B/N$. If that condition holds already at $a$, there need be no crossing or jump. The undershoot can be arbitrarily large relative to $B/N$. Both examples even have $L_i(b)=0$, so the terminal feasibility of this auxiliary threshold poses no issue.

## A deterministic bound with a correction for ties

Assume $N\ge2$, $0\le\alpha<B$ and the same path shape, boundedness and terminal conditions on $[a,b]$. Define

$$
S(u)=\sum_i L_i(u),\quad d=N\alpha-B,\quad
t_i=\inf\{u:S(u)-L_i(u)\le d\},\quad H=\sum_i L_i(t_i)
$$

with the same fallback $b$. Let $t=\max_i t_i$, $A=\{i:t_i=t\}$, and $J_i=L_i(t-)-L_i(t)$ if $t>a$, otherwise zero. Define $P=\sum_{i\in A}J_i-\max_{i\in A}J_i$. Then

$$
\max\{0,\min\{S(a),d-P\}\}\le H\le\min\{S(a),N\alpha\}.
$$

**Upper bound.** Every $t_i$ is at least the first $u$ with $S(u)\le N\alpha$, since the held-out loss is at most $B$. This full-sample threshold exists and is feasible by the terminal condition and right continuity. Evaluate all losses there and use monotonicity. The bound $H\le S(a)$ follows immediately.

**Lower bound.** If $t=a$, then $H=S(a)$. Otherwise for each $j\in A$ and $u<t$ we have $S(u)-L_j(u)>d$, including when a fallback occurred. Hence $\sum_{i\ne j}L_i(t-)\ge d$. Outside $A$, $L_i(t_i)\ge L_i(t-)$. Inside $A$, the loss at its chosen threshold is its left limit less $J_i$. Thus

$$
H\ge d+L_j(t-)-\sum_{i\in A}J_i.
$$

Choose $j$ with largest jump in $A$ and use $L_j(t-)\ge J_j$. Nonnegativity completes the proof. Choosing the largest left limit instead can sharpen this bound.

**Ties matter.** If all paths equal $\mathbf1\{u<1/2\}$ on $[0,1]$ then for $1/N<\alpha<1$, $B=1$, $H=0$ despite $S(0)=N$. These tied paths lie outside Theorem 2. The correction $P=N-1$ is approached in necessity as $\alpha$ increases to one for fixed $N$, since $d$ approaches $N-1$.

## Exchangeable losses and the best constant under a starting condition

For measurable exchangeable paths, relabeling gives $R=\mathbb E[H/N]$. If no two paths jump together almost surely, $P=0$. The i.i.d. fixed-location hypothesis implies this property by conditioning on one path's countable jump set and using independence. Write $M_N=S(a)/N$. We obtain

$$
\mathbb E\min\{M_N,(\alpha-B/N)_+\}\le R
\le \mathbb E\min\{M_N,\alpha\}.
$$

If $S(a)\ge N\alpha-B$ almost surely, then $R\ge\alpha-B/N$. This result applies for example when every initial loss is $B$. The coefficient one is optimal uniformly over levels. With $L_i(u)=B\mathbf1\{U_i>u\}$ and i.i.d. uniform scores on $[0,1]$, a test score incurs loss precisely when its descending rank is at most $\lfloor N\alpha/B\rfloor$. This follows by counting the strictly larger calibration scores. Thus $R=B\lfloor N\alpha/B\rfloor/N$, and the deficit approaches $B/N$ as $N\alpha/B$ approaches an integer from below.

This answers the constant question on the strengthened class. Under the printed assumptions alone no fixed multiple of $B/N$ suffices, even at an attainable target as shown below.

## Clipping and the scale of the deficit

The preceding bounds imply

$$
0\le\alpha-R-\mathbb E[(\alpha-M_N)_+]\le B/N.
$$

For i.i.d. initial losses with mean $\mu$ and variance $\sigma^2$, this separates three behaviors for fixed levels and a fixed law satisfying the hypotheses.

* If $\mu>\alpha$, Hoeffding's inequality bounds the clipping term by $\alpha\exp[-2N(\mu-\alpha)^2/B^2]$.
* If $\mu<\alpha$, $R\to\mu$ by the law of large numbers and bounded convergence.
* If $\mu=\alpha$ and $\sigma>0$, $\sqrt{N}(\alpha-R)\to\sigma/\sqrt{2\pi}$. Indeed the centered sample mean scaled by $\sqrt{N}$ has uniformly bounded second moment, so the central limit theorem also gives convergence of its expected negative part.

More generally, for $\alpha_N=\mu+c/\sqrt N$ with feasible terminal losses at all these levels, the scaled deficit tends to $\mathbb E[(c-\sigma Z)_+]$ for standard normal $Z$, by the same argument. Taking $c<0$ gives strictly interior population targets for the linear example.

At fixed mean $\mu$, a distribution-free upper bound on the clipping term is $\mathbb E[(\alpha-BK/N)_+]$ for $K\sim\mathrm{Binomial}(N,\mu/B)$. Conditional on each initial loss $x$, replace it independently by $B$ with probability $x/B$ and zero otherwise. The resulting values are independent and the conditional mean is preserved, so Jensen's inequality gives the bound. The Bernoulli linear paths attain this clipping term, locating the largest possible deficit for fixed $\mu$ to within $B/N$.

For $p=\alpha=1/2$ and even $N$, the clipping term equals $\binom{N}{N/2}/2^{N+2}$. To see it, sum $(N/2-k)\binom Nk$ over $k<N/2$ using $(N/2-k)\binom Nk=(N/2)[\binom{N-1}k-\binom{N-1}{k-1}]$. This yields the leading deficit $1/\sqrt{8\pi N}$, even though every path is linear.

## Reproduction

Run **python3 check.py** in this directory. Standard library only. It compares the exact rational binomial sums against rational endpoints before printing rounded decimals. It also checks the central binomial identity, 1,452 rank cases and 135,780 finite path cases. The latter enumerate multisets of two to five nonincreasing paths on four ordered times with values in $\{0,1,2\}$, $B=2$, and half-integer $N\alpha$ satisfying terminal feasibility and $\alpha<2$. Of these, 30,889 violate the lower bound when the tie correction is omitted. These finite checks supplement the proofs and do not estimate failure rates in applications.

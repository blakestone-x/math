# What can a retained family tree reveal?

**Internal audit and a proposed identification theorem.** Release 8 gives two models with identical observed histories below any specified capacity and different proposed asymptotic speeds. We separate the exact observation statement from the speed estimates, identify a boundary of the construction under independent jumps, and correct a local estimate in the width proof. The speed arguments remain research drafts.

## 1. Which ties are observable?

In [the original construction](../v8/indistinguishable.md) each family makes copies of one shared displacement. Parent order and then child order break ties. A parent producing at least $M$ copies can never contribute a child of index greater than $M$ to any top $m$ with $m\le M$. Thus even the within-family indices of surviving copies can be coupled. At every generation one can also choose the capacity from earlier retained histories, with common randomization. The argument requires the same observation ceiling throughout. Changing the ceiling can change the pair of laws being compared.

The restriction on tie breaking matters. Consider two equal-position parents and observe a single survivor, choosing uniformly from all children tied in first place. Give each parent a shared Bernoulli jump with success probability strictly between zero and one. On a tied jump, conditional on family sizes $j_1,j_2$, the chance the first parent wins is $j_1/(j_1+j_2)$. Replacing both numbers by the same cap can change that conditional probability. Exchangeability might still make the unconditional probability $1/2$ in this example. This explains why the original pathwise argument alone gives no general theorem for uniform random ties.

## 2. An independent-jump dichotomy

Now let $J\ge1$ have finite mean $m>1$, and let the children have conditionally independent identically distributed jumps with a fixed law $\nu$ independent of $J$. Families are independent over parents and generations. Keep up to the chosen capacity of rightmost children. Observe positions, parent identities and birth generations, with a fixed parent priority in ties. Do not reveal raw indices of children in the unselected list. Two laws have the same mean offspring measure precisely when both $m$ and $\nu$ agree.

**Claim.** With this convention the following statements are exact, without any speed theorem.

- If $\nu$ has finite support, then for every fixed ceiling $M\ge1$ a bounded family law has alternatives with identical observed histories through that ceiling, the same mean $m$ and any prescribed marked tail $F(t)\sim c t^{-\alpha}$, $c,\alpha>0$. The bounded comparison law can be fixed before choosing $c,\alpha$. The statement asserts existence of such a comparison law.
- If $\nu$ has infinite support and one of the family laws is bounded, agreement of the law of the leader after one generation from one parent forces equality of the family laws. This is identification from an exact probability law, without a claim about finite samples. It also holds from any known fixed number of equal-position parents by taking the corresponding root of the maximum distribution function.

### Finite support

For each family size $j$, form the probability vector $p_j$ of the counts at the different jump values, clipping each count at $M$. This is a finite vector regardless of $j$. Given all these clipped count vectors, the selected positions and parent identities are determined by the common sorting rule for every capacity at most $M$. Consequently equality of their mixtures gives equality of all observed histories by induction.

Put $z_j=(p_j,j)$. The last coordinate records the mean constraint, and total probability is the sum of the entries of $p_j$. Choose a finite basis from the $z_j$ for their linear span. Start with a probability distribution of mean $m$ positive at every basis index and supported on a finite set. To construct it, place sufficiently small positive masses at the basis indices and assign the residual mass to 1 and an integer strictly larger than $m$, matching the mean.

For $k\ge k_0$ add masses
$$
 j_k=\lceil e^k\rceil,\qquad a_k=\frac{mc}{j_k}
                 \big(k^{-\alpha}-(k+1)^{-\alpha}\big).
$$
Choose $k_0$ beyond the old support. The vector $\sum_{k\ge k_0}a_k z_{j_k}$ has norm $O(k_0^{-\alpha})$ because $\sum j_k a_k=mc\,k_0^{-\alpha}$. Express the vector in the fixed basis and subtract the corresponding signed coefficients from the old masses at the basis indices. These coefficients tend to zero by finite-dimensional continuity. All adjusted probabilities are nonnegative for sufficiently large $k_0$. This preserves the full mixture and mean. The distribution of family size for a tilted child is $j\Pr(J=j)/m$ by independence, so summation telescopes to $F(t)=ct^{-\alpha}+O(t^{-\alpha-1})$.

For $\nu$ Bernoulli with success probability $1/4$ and $m=2$, the critical-tilt assumptions in [the width paper](../v8/width.md) hold. Applying the proposed [leading-speed theorem](../v8/leading.md) with $\alpha=1$ gives the same contrast between inverse-logarithmic and inverse-squared-logarithmic deficits as for cloned siblings. This particular conclusion is conditional on the asymptotic proof.

### Infinite support

Let $H$ be the distribution function of a jump and $G(s)=\mathbb E s^J$. The maximum from one parent has distribution function $G(H(x))$. The range of $H$ is infinite if the support is infinite. If this range has a limit point in $[0,1)$, equality of the two analytic generating functions follows by the identity theorem. In this case neither law has to be bounded.

The remaining case gives a sequence $s_n=1-t_n$ of distinct sample points tending to 1 from below. An analytic continuation argument at 1 would require justification. Instead, for any $r\ge1$, Taylor's integral remainder gives
$$
 \frac{(-1)^r}{t^r}\left[G(1-t)-
       \sum_{i=0}^{r-1}\frac{(-t)^i}{i!}\mathbb E(J)_i\right]
 =\frac{1}{(r-1)!}\mathbb E\left[(J)_r
     \int_0^1 (1-u)^{r-1}(1-ut)^{J-r}\,du\right],
$$
where $(J)_i$ is the falling factorial and the right-hand contribution is zero for $J<r$. This requires only the moments through $r-1$. Along a subsequence $t_n\downarrow0$, monotone convergence recovers $\mathbb E(J)_r/r!$, allowing infinity. If one law is supported on $\{1,\ldots,B\}$, induction recovers identical finite moments through $B+1$. The last is zero, forcing the second law to be supported on the same finite set. Their polynomials therefore agree.

The observation restriction in the finite-support result is substantive. For independent Bernoulli jumps of success probability $p$, if the within-family index of the first surviving success is visible at capacity one with ties broken by earliest raw index, the probability of a success at index $k$ equals $p(1-p)^{k-1}\Pr(J\ge k)$. This reveals the entire tail when $0<p<1$, even on a two-point alphabet.

## 3. A small exact witness

For Bernoulli jumps with $p=1/4$ and $M=2$, use the following two laws. Entries are counts in units of $1/308$.

| $J$ | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| A | 210 | 9 | 0 | 73 | 0 | 16 |
| B | 210 | 0 | 42 | 0 | 56 | 0 |

Both have mean two. The difference of the probability generating functions is
$$
 G_A(s)-G_B(s)=s^2(s-1)^2(4s-3)^2/308 .
$$
For $J\ge2$ it suffices to know the number of successes clipped at two, since zeros fill any remaining places. Both laws have the same mass at 1 and the same values of $G(3/4)$ and $G'(3/4)$, giving the same probabilities of zero and one successes. Thus these two laws agree through capacity two. At capacity three the probabilities of at least three successes from one parent are $1643/78848$ and $1652/78848$ respectively. Both examples here are bounded and serve only to demonstrate the observation threshold.

## 4. Checks on the speed proofs

**A correction to the frequency comparison.** In [Section 2 of the width proof](../v8/width.md), the statement that the negative portions have bounded product needs modification for *different* widths. Write $\Delta=|w-w'|$. At the right end of the shorter strip a negative factor can be $O(1)$ and the other factor $O(1+\Delta)$. The affected interval has bounded length because each negative part lies in a fixed neighborhood of its own endpoint. Hence the total negative contribution is $O(1+\Delta)$, negligible against the positive central integral of order $w^3$ for $\Delta=O(\log w)$. This preserves the stated frequency estimate. At equal widths the original bound suffices.

**The shifted marks.** The density of $Q_a$ relative to $Q$ is uniformly $1+O(w^{-2})$ since $Y$ is bounded. This controls the probability of a rejected family even when rejection and displacement are dependent. The initial-value remainder in equation (5) is positive for nonnegative forcing in both jump directions because the negative sine and reversed integral orientation cancel. Integrating over the final return interval uses a uniform summable bound over all possible post-rejection locations. Translating these locations to the largest one and discarding the upper wall enlarges the event after enlarging the target by $1+2B$. This check concerns the ordinary walk used for the comparison. Translating the position-dependent pruned kernel itself would not justify that step.

**Block normalization and competition.** In [the leading law, Section 2](../v8/leading.md), a block beginning at $x$ has weighted return mass $p_x=P^m(x,LI)\ge1$. Thinning each returning child independently with probability $1/p_x$ makes the expected weighted return exactly one conditional on the starting position. A partial block costs at most $(1+C/L^2)^m=O(1)$, so the cost for any number of whole blocks between two partial blocks remains bounded. This step needs independent fresh thinning and the remembered block ancestor. For a split ancestor at $x$, candidate at $y$, competitor at $z$, the four exponential factors are
$$
 e^{\lambda(x-x_0)}e^{\eta L+x}e^{\lambda(y+z-2x)}
                          e^{-\lambda(y-x_0)}
       =e^{\eta L+(1-\lambda)x+\lambda z}.
$$
The exponent is at most $(\eta+\beta)L+o(L)$ uniformly. The distinct-seed contribution after dividing by the mean total weight and by capacity has exponent $(\eta+\tau+\beta-1)L+o(L)$. Both losses decay exponentially for fixed positive slack. This argument supports the fixed-parameter order of limits in that draft. With shrinking slack, uniformity would need a fresh proof.

I found no fatal gap in these three release 8 arguments. This is an internal AI audit, with neither external review nor a formal verification of the full asymptotics.

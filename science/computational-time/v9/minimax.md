# The exact error of extrapolating to a larger population

**Claim for review.** In the shared-jump example, two explicit endpoints determine the full range of long-run speeds compatible with perfect observations below a fixed ceiling. The proof uses elementary probability independently of the proposed speed expansions.

## 1. Setting

Fix integers $2\le M<B$, let $q=1/(B-1)$ and $p=1/4$. Every parent jumps by one with probability $p$, otherwise by zero. It makes $J$ children at that position. Independently of its jump, with probability $1-q$ take $J=1$ and otherwise draw $J\ge M$ from any integer distribution $\mu$ of mean $B$. Use independent draws across parents and generations. All admissible models have mean family size two and the same mean displacement measure. Start flat and retain the $N$ rightmost children, resolving ties by parent rank and child index. Write $v_N(\mu)$ for the speed and $v_N[b]$ for the case of constant large count $b$ with the same $q$. The comparison $b=M$ has smaller mean.

Up to capacity $M$ all admissible laws yield identical retained histories, including family links, by coupling jumps and large-family indicators. Only the counts of discarded siblings differ. This [observation argument](../v8/indistinguishable.md) allows adaptive choices based on the retained histories. For every target $N$ we propose
$$
       \overline{\{v_N(\mu):\mu([M,\infty))=1,\ \mathbb E_\mu J=B\}}
                =[v_N[M],v_N[B]].                                  \tag{1}
$$
Hence the smallest worst-case expected absolute error of any estimator of this speed from these observations is exactly half the interval length. The constant midpoint attains it. The reverse bound follows by the triangle inequality under the common observation law, approaching the two endpoints.

## 2. Diminishing returns and the upper endpoint

Order finite configurations by decreasing ranks, padding missing particles with $-\infty$. Write $X+z$ for adjoining one point with $X+(-\infty)=X$. Say a bounded increasing functional has diminishing upgrade returns if for $X\le Y$ and $a\le b$,
$$
 f(X+b)-f(X+a)\ge f(Y+b)-f(Y+a).
$$
The indicator that the leader reaches a given threshold has this property, since the upgrade can help only when the background falls short.

If $T_k$ keeps the largest $k$ entries, $f\circ T_k$ preserves this property. The left difference uses background $T_{k-1}X$ and additions $\max(a,x_k),\max(b,x_k)$. If $y_k\ge b$ the right difference vanishes. Otherwise replace the background by $T_{k-1}Y$, then raise the smaller addition to $\max(a,y_k)$ while the larger stays $b$. Neither step increases the difference.

Independent branching also preserves the property after taking expectation. Couple the two background populations by ordered ranks with identical lists of displacements on matched parents. Their descendant configurations are ordered. For the added parent use a common fresh list from starting positions $a,b$. Upgrade its children one at a time, in the same order in both systems. The backgrounds including all the other added children remain ordered. Sum the inequalities for these incremental upgrades and average. At $a=-\infty$ the lower children are simply absent. This step allows general finite lists including dependent displacements.

By induction any terminal leader threshold probability satisfies the property as a function of the current pre-selection configuration. Conditional on the other families and one parent's shared jump, this probability is therefore an increasing concave sequence in its number of identical children. Apply the inequality with $a=-\infty$ to backgrounds with $j$ and $j+1$ copies. Replacing $\mu$ by constant $B$ can only increase this probability by Jensen's inequality. Replace each parent's count law in turn in one generation, then proceed through the generations using the same continuation argument. Constant $M$ gives a lower bound by monotonicity. This proves both comparisons for every horizon and threshold, hence for expected leaders and limiting speeds.

## 3. Closure

Write $U_n,D_n$ for the expected maximum and minimum after $n$ steps from zero. The maximum from a flat start is subadditive in the independent arrays of family data indexed by time and parent rank, by monotonicity and translation. The subadditive ergodic theorem gives a deterministic limiting speed. At fixed $N$ put $r=\max(1,\lceil\log_2 N\rceil)$. With probability at least $\rho=q^{Nr}$ all parents through a block of $r$ steps have at least two children. At block end the spread is then at most $r$, since descendants of the starting leader or better replacements fill the population. Spread grows by at most one per step. Geometric waiting gives $U_n-D_n\le r(2+1/\rho)$ uniformly in $n,\mu$ and sublinear spread almost surely. Iterating blocks of length $n$ bounds $v_N$ between $D_n/n$ and $U_n/n$.

Only $J\wedge N$ affects retained positions. Each fixed-horizon expectation is continuous in this finite law and the preceding bounds give continuity of $v_N$. Take $\mu_H$ on $\{M,H\}$ with upper mass $(B-M)/(H-M)$ for integers $H>B$. Its clipped law converges to that of the comparison $M$. The mixtures between $\mu_H$ and constant $B$ attain every intermediate speed by continuity. This proves (1).

## 4. The size of the obstruction

For $1<m\le2$ let $s(m)$ be the unique $u\in(p,1)$ satisfying
$$
 I_p(u)=u\log(u/p)+(1-u)\log((1-u)/(1-p))=\log m .
$$
Indeed $I_p(1)=\log4$. Set $s(1)=p$. In the models here, speed tends to $s(\mathbb E J)$ as $N\to\infty$.

For the upper bound the unrestricted mean measure from one seed at generation $n$ equals $(\mathbb E J)^n$ times the binomial sum law. Exponential Markov bounds on paths from $N$ seeds give the stated upper bound for every $N$. Conversely fix $p<u<s(\mathbb E J)$ and truncate at $R$ large enough that $\log\mathbb E(J\wedge R)>I_p(u)$. For some fixed $h$ the mean number advancing at least $hu$ over $h$ steps exceeds one by Stirling's formula. Repeating that test gives a supercritical Galton–Watson process with positive survival probability.

Choose enough seeds for survival of at least one with probability above $1-\epsilon$. Sufficiently many fixed preparation steps starting at one leader produce that many seeds with probability above $1-\epsilon$, since a designated lineage has probability $q$ of adding a particle each step and none dies. These seeds all lie at or above the initial leader. Run $k$ successive tests. For $N$ at least $R$ raised to the full trial length the selected system dominates the entire truncated trial by rank matching. With probability at least $1-2\epsilon$ the gain is at least $kuh$, and otherwise nonnegative. Repeat from each new leader and take $k$ large before $N$ tends to infinity. This gives the lower bound $(1-2\epsilon)u$ and the result follows.

The limiting worst-case error for fixed $M,B$ is therefore
$$
            \tfrac12[s(2)-s(1+(M-1)/(B-1))].
$$
It is positive even though for every fixed admissible $\mu$ the speed tends to $s(2)$. With $B=M^2$ this error tends to $(s(2)-p)/2$ as $M$ increases, taking the target limit first.

## 5. One fixed law can defeat any prescribed convergence rate

For every positive $a_N\to0$ there is one admissible law with $v-v_N\ge a_N$ eventually, where $v=s(2)$. Write $\theta=I_p'(v)>0$. Since all siblings share one displacement, clipping each family at $N$ leaves selection unchanged. Applying the exponential first moment at $\theta$ and $\log(2(1-p+pe^\theta))=\theta v$ gives
$$
       \theta(v-v_N)\ge-\log(\mathbb E[J\wedge N]/2)
                   \ge\tfrac12\mathbb E[(J-N)_+].                 \tag{2}
$$
Let $\Delta=q(B-M)>0$ and choose increasing integers $n_k$ with $\theta a_N\le\Delta 2^{-k-1}$ for $N\ge n_k$, $k\ge1$. Keep mass $1-q$ at one. Assign unconditional probability $\Delta 2^{-k}/(H_k-M)$ to strictly increasing integers $H_k\ge2\max(n_{k+1},B)$ and put the rest of the large-event mass at $M$. The probabilities fit since $H_k\ge B$ and the excess mean over the comparison is $\Delta$. If $n_k\le N<n_{k+1}$, each atom indexed $j\ge k$ contributes at least $\Delta2^{-j}/2$ to the excess expectation in (2). Summation proves the claim.

In particular take $a_N=\sqrt{v-v_N[B]}+1/N$. This tends to zero by Section 4. At every fixed $N$ the reference deficit is strictly positive. To see this, take $r$ with $2^r>N$. With probability at least $q^{Nr}$ all selected parents through this block have large families. At least one descendant of the initial leader must then be lost relative to unrestricted branching and every such descendant at block end weighs at least $1/N$ times the initial total exponential mass, since all jumps are nonnegative. The expected retained multiplier is at most $e^{r\theta v}-q^{Nr}/N$. Iteration and taking logarithms give strict positivity. The single hidden law from (2) now has deficit divided by the bounded reference deficit tending to infinity.

This proves the divergent ratio without a spectral asymptotic. Assigning precise powers to particular tails requires further arguments.

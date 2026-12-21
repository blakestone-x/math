# Moving a layer in a finite ordered graph

**Main finding.** A single special arrival has an exact optimal position. A collection of them can have no ordering that maximizes every tail of the path length. Yet a sparse collection put first is approximately optimal, with an explicit one-sided bound that requires no branching-walk limit. Conditioning at a cut yields a second experiment on the [earlier quantitative discrepancies](../v6/evidence.md). The discrepancies grow far beyond sampling error, even after integrating every edge across the cut.

## 1. A rank law for inserting one vertex

Start with one root and $N$ ordered arrivals. Edges go forward independently with probability $p_i$ determined by arrival $i$ at their head. Write $H$ for the longest path from the root, counting edges. A profile consists of the depths of the reachable vertices in decreasing order, including zero for the root. An arrival with probability $x$ picks the best connected rank $i$ with probability $x(1-x)^{i-1}$ for each available rank. It inserts a new depth one greater than that entry. Ranks beyond the length of the profile have no effect.

Take $N$ ordinary arrivals with common probability $q$ and insert one new arrival of probability $p$, where $0<q,p<1$. Choose a cut after $m$ of the ordinary arrivals. For a bounded increasing statistic of the final profile, let $G_m(p)$ denote the increase in its expectation over deleting the inserted arrival. Here profiles compare coordinatewise with absent entries valued at minus infinity. Any fixed common continuation is allowed before evaluating the statistic. Write $G_0$ for front insertion.

**Proposition.** Whenever $G_0(p)>0$ there is a probability distribution on positive ranks, independent of $p$, such that
$$
     \frac{G_m(p)}{G_0(p)}
       = \mathbb E\left[\left(\frac{1-p}{1-q}\right)^{I-1}\right].
                                                               \tag{1}
$$
When the denominator vanishes, every $G_m(p)$ vanishes. Thus a stronger arrival goes best at the front. A weaker arrival goes worst there. For the statistic $\mathbf1_{\{H\ge h\}}$ without a continuation, all comparisons with $m>0$ are strict for $2\le h\le N$ if $p\ne q$.

**Proof.** All rank updates preserve the profile order by coupling the same rank and sorting. Let $b_i$ be the expected gain on forcing rank $i$ at the cut, with the future ranks shared with the graph without insertion. These coefficients are nonnegative, zero for unavailable ranks, and independent of $p$. Then
$$
  G_m(p)=p\sum_i (1-p)^{i-1}b_i,\qquad G_0(p)=pG_0(q)/q .
$$
The second equality holds since the root has only rank one. Also $G_0(q)=G_m(q)$ because the resulting words are identical. Normalize the weights $(1-q)^{i-1} b_i$ to get (1). If their sum vanishes, so do all the coefficients.

For strictness we need $b_2>0$. When $m\ge h$, arrange two prefix vertices at the top depth $h-1$ and keep the remaining vertices from making a longer path. If $0<m<h$, let the prefix form a complete chain so rank two has depth $m-1$. Arrange a chain of $h-m$ suffix vertices, entered from the inserted vertex. Suppress all direct prefix-to-suffix edges. Each specification is possible with positive probability and forces a strict improvement. In using this edge description one may couple the baseline and augmented graphs by preserving all old edges. They have the same respective laws as in the rank argument.

## 2. Why a universal optimal permutation can fail

Let $0<q<p<1$. Take $k\ge3$ arrivals of probability $p$ and $b\ge2$ of probability $q$. Now $N=k+b$. In the following words exponents denote repetition.

**Proposition.** The word $p^k q^b$ uniquely maximizes $\Pr(H\ge2)$. Moving its last strong arrival to the very end, giving $p^{k-1}q^b p$, raises $\Pr(H\ge N-1)$ by exactly
$$
                         p^k q^b(1-p)(p-q)>0 .
$$
Consequently **no permutation stochastically dominates all the others**.

**Proof.** Write $s_i=1-p_i$. The event $H<2$ requires every root neighbor to have no outgoing edges. The edge sets in these tests are disjoint across possible neighbors, so
$$
                     \Pr(H<2)=\prod_i\left(s_i+p_i\prod_{j>i}s_j\right).
$$
In an adjacent swap with $p$ followed by $q$, the two-factor product minus that for $q$ followed by $p$ is $-pq(p-q)S(1-S)$ where $S$ is the product of the $s_j$ strictly after the pair. All other factors agree. Sorting larger values first strictly improves the tail whenever the swap leaves at least one later entry. With two or more low values the sorted word ends in two of them, so no different word can reach it using only swaps of the last two entries.

For the other tail,
$$
 \Pr(H\ge N-1)=\left(\prod_i p_i\right)
   \left(1+\sum_i\frac{s_i}{p_i}
                 +\sum_{i=2}^{N-1}s_i s_{i+1}\right).            \tag{2}
$$
To verify this, inspect the consecutive edges along the full path. With one failure, at edge $i$, the conditional rescue probability is $p_2$ at $i=1$, one at $i=N$, and $1-s_i s_{i+1}$ inside. The interior case permits either adjacent vertex to be omitted. Two failures can be rescued only for the pair $i,i+1$, by a single shortcut of probability $p_{i+1}$. More failures are impossible to rescue. Dividing by $\prod p_i$ and collecting terms gives (2). The split word replaces one $(1-p)^2$ by $(1-p)(1-q)$ in its last sum.

Even the direction of the mean comparison can change. For $k=3,b=2$ the split minus front mean is exactly $0.013287346875$ at $p=0.9,q=0.5$, and $-0.00003750216704$ at $p=0.2,q=0.1$, by integer enumeration of all six-vertex graphs. This example splits a layer. It does not refute front optimality among translations of one intact layer. A local monotonicity proof would also require care. Among nine ordinary arrivals of probability $0.8$, moving one inserted $0.9$ arrival from position five to six increases the tail at seven but decreases it at two.

## 3. An explicit bound for arbitrary placements

Let $p>q$ as above, write $w=kp$, $s=1-q$, and let
$$
 r=\left\lceil\frac{\log(1-p)}{\log(1-q)}\right\rceil .
$$
For **any** arrangement $A$ of these $k+b$ arrivals, and the front arrangement $F=p^k q^b$, there is a coupling in which the entire terminal profile for $A$ is dominated by that for $F$ except with probability at most
$$
       \delta=\min\{1,(q/p)(e^w-1)+p(e^{2w}-1)\}.              \tag{3}
$$
In particular $\Pr(H_A\ge h)\le\Pr(H_F\ge h)+\delta$ simultaneously over all thresholds. This one-sided assertion allows the front to be much better.

**Common upper process.** Replace each strong head by a packet of $r$ ordinary heads. The result is a homogeneous graph with $b+kr$ arrivals regardless of placement. At a packet, each earlier reachable vertex connects into it with probability $1-s^r\ge p$, independently for distinct vertices. Couple the original incoming edges by thinning these events for a matched subset of earlier vertices. A new reachable vertex in the original process can be matched to a packet vertex reached from its best original predecessor. The extra depth from internal packet paths can only help. Continue with fresh edges and preserve the matching. This proves domination by the homogeneous process.

**Coupling the front with the upper process.** While the profiles agree, suppose they contain $M$ reachable vertices. For a packet the probability of zero births of reachable vertices is $s^{rM}$. The probability of exactly one such birth, from best old rank $i$, is
$$
 u_i=\sum_{j=0}^{r-1}s^{Mj}q s^{i-1}s^{(M+1)(r-1-j)}
     =(1-s^r)s^{i-1+M(r-1)}.
$$
In the front graph the probabilities are $(1-p)^M$ and $v_i=p(1-p)^{i-1}$. Match zero births with probability $s^{rM}$ and single births of common rank $i$ with probability $\min(u_i,v_i)$. Couple residual outcomes arbitrarily, declaring a failure. After all packets, the identical ordinary suffix preserves agreement. Combine the two couplings by conditioning on the common homogeneous profile.

At one step the unmatched mass of the original zero event is at most $Mq$ since $0\le1-s^r-p\le q$. Also $u_i\ge v_i s^{M(r-1)}$ and $1-s^{r-1}<p$. The total unmatched mass from the original single births is thus at most $M^2 p^2$. After $j$ strong heads the original count $M_j$ satisfies
$$
   \mathbb E M_j\le(1+p)^j,\qquad
   \mathbb E[M_j(M_j+1)]\le2(1+2p)^j ,
$$
by the conditional birth probability $1-(1-p)^{M_j}\le pM_j$. Sum the one-step bounds over first failures using these unconditional moments to get (3).

For a tighter finite upper bound start with unit matched mass at $M=1$. At each of $k$ steps propagate mass at $M$ to $M$ with weight $s^{rM}$ and to $M+1$ with weight $\sum_{i\le M}\min(u_i,v_i)$. One minus the surviving mass bounds the reversal probability. The [integer check](finite_check.py) rounds all positive products downward before taking the complement. It gives at most 0.187999 in the 875,341-vertex example, so this estimate by itself cannot resolve small finite differences.

In the [sparse layer scaling](../v6/layer.md), $w$ is bounded and both $p$ and $q/p$ decay exponentially in $\sqrt T$ for $T=kp+bq$. The upper bound on any advantage of another placement over the front therefore tends to zero uniformly over permutations, without hypotheses on the number or width of layers. The same holds for the mean. Sum the probability errors up to $\lceil4T\rceil$, then use the path-count bound $\Pr(H_A\ge h)\le T^h/h!\le(\mathrm e/4)^h$ for larger $h$. This proof gives no quantitative lower bound on the advantage of the front over the middle.

## 4. Integrating out the crossing edges

Split $b$ ordinary arrivals at the desired cut. The left side includes the root. Let $D_i$ be all reachable left depths in decreasing order. On the right let $Y_j$ be the longest path starting at each right vertex within that side, with both zero lengths and larger lengths retained. These independent profiles are readily sampled by rank. On the right, process in reverse and give an arrival with no connected parent depth zero. Homogeneity of the right side is essential here.

Write $B(t)=\#\{j:Y_j\ge t\}$. Given the profiles, a crossing edge produces depth at least $h$ if and only if its two endpoints have $D_i+1+Y_j\ge h$. A path crosses at most once. Consequently the exact conditional failure probability is
$$
 A_h=\mathbf1_{\{D_1<h\}}(1-q)^{\sum_i B(h-1-D_i)} .            \tag{4}
$$
To insert a strong block before the right side, first update the left profile with its $k$ arrivals and then use (4) again. The mean gain over deleting the block is the expected sum of decreases in $A_h$.

For one further arrival of probability $x$, all incoming and outgoing edges at that vertex can also be integrated out. The conditional increase in the $h$ tail, divided by $x$, equals
$$
 A_h\sum_i(1-x)^{i-1}
 \begin{cases}
   1,&D_i+1\ge h,\\
   1-(1-q)^{B(h-2-D_i)},&D_i+1<h .
 \end{cases}                                                   \tag{5}
$$
Indeed the last factor is the chance that the new vertex reaches the target, using only its own direct edges to the right side if necessary. This gives the coefficients of (1) at an arbitrary cut of a homogeneous background. It also gives the marginal gain from extending any inserted block.

## 5. What the finite discrepancy measures

The [second sampler](layers.cpp) uses a fresh seed, distinct conditional calculations for the two placements and the [same seven parameter choices](../v6/evidence.md) from the earlier tests at $T=30$ and in the four follow-up settings. We sample the left and reverse right profiles. The reverse simulation is extended to the full background to evaluate the front placement. At both cuts we average 12 paired draws of the packet ranks per background replicate. We integrate every crossing edge by (4) and the next arrival by (5). Standard errors use independent background replicates as the sample units. Common randomness between the two cuts reduces some of the variance. Equality of the two population means for the deleted graph is also checked numerically.

| $T$ | Vertices | Width | Front gain | Middle gain | Difference (SE) | Limit formula |
|---:|---:|---:|---:|---:|---:|---:|
| 30 | 14,806 | 0.40 | 0.956 | 0.499 | 0.457 (0.011) | 0.601 |
| 30 | 14,299 | 1.44 | 3.363 | 2.019 | 1.344 (0.019) | 1.103 |
| 30 | 13,519 | 3.04 | 6.706 | 4.683 | 2.023 (0.022) | 1.145 |
| 32 | 875 | 2 | 3.672 | 2.890 | 0.782 (0.012) | 0.564 |
| 72 | 10,803 | 2 | 4.303 | 3.252 | 1.050 (0.020) | 0.598 |
| 128 | 103,992 | 2 | 4.809 | 3.591 | 1.218 (0.034) | 0.602 |
| 200 | 875,341 | 2 | 4.961 | 3.874 | 1.087 (0.055) | 0.605 |

The large misses recur. The four fixed-parameter differences now peak at the third setting. The earlier monotone pattern of point estimates is not stable. At $T=30,w=3.04$ the miss exceeds 40 Monte Carlo standard errors. That statistic refers only to sampling error in estimating a finite mean.

**A diagnostic for saturation.** Hold the background count and probabilities fixed and add one more strong arrival to the end of the layer. At the preceding $T=30,w=3.04$ setting the increase in the placement difference divided by $p$ is $0.2830\pm0.0037$ from (5). Holding the excursion fraction $z$ fixed, the corresponding difference quotient of $-\log(z+(1-z)e^{-\mathrm e w})$ is 0.0013. At 875,341 vertices the comparison is $0.3784\pm0.0090$ against 0.0097. The finite effect still grows where the limiting curve is close to flat. The initial single-head gain ratio from (1) at the first of these settings is $0.4917\pm0.0032$, above the excursion fraction 0.3181. Simply replacing that fraction with the measured initial ratio would lower the predicted full-block loss and worsen this discrepancy.

This last comparison examines the shape of a proposed approximation. A limiting distribution at fixed widths does not justify taking difference quotients at a shrinking mesh. These experiments establish neither a rate of convergence nor a contradiction to the asymptotic law. The deterministic ordering results above are independent of that law.

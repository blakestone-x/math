# Full slack criterion for sufficiently large quotas

Let $A=[1,n]\setminus Z$ have $h$ holes and $m=n-h$ elements. Fix $c\ge2$ colors and integral cardinalities $q_i$, target sums $s_i$ satisfying $\sum_iq_i=m$ and $\sum_i s_i=\sum A$. Write $L(k)$ for the sum of the $k$ smallest entries of $A$ and $\delta(S)=s_S-L(q_S)$ for color groups. There is an explicit threshold $C(c,h)$ such that if $\min_iq_i\ge C(c,h)\sqrt n$, then the following conditions are necessary and sufficient:
1. $\delta(S)\ge0$ for every group $S$;
2. for every nonempty proper group with $0\le\delta(S)<M=2048\max(h,2)^2$, a $q_S$-subset of $A$ with sum $s_S$ exists.

When $h=0$, condition 2 is automatic, including exactly zero slack. For fixed $h$, the second condition uses only a bounded number of ranks near each cutoff and admits exact finite enumeration. No condition on how the quota proportions approach their limits is needed. The theorem works with unequal exact sums and arbitrarily shifted capacities $2t+2a-1$ for fixed $t$.

## Constants and separating a chain of near facets

Set $\ell=2048c^3$, $R=2\ell(c-1)$, $D_{\max}=R4^{2^c}$ and
\[
w=\max(2,M,\lceil\sqrt{D_{\max}n+M}\rceil).
\]
A sufficient explicit guard replacing the asymptotic one is
\[
q_{\min}\ge1024 c^2(h+2w+4\ell c+4).
\]
Necessity of conditions 1 and 2 is immediate. For sufficiency take a gap $[Dn,4Dn)$ among the successive intervals with $D=R4^j$, $0\le j\le2^c$, containing none of the at most $2^c-2$ nontrivial deficiencies. The endpoints $\varnothing,[c]$ have deficiency zero. Let $S_0=\varnothing\subset\cdots\subset S_r=[c]$ be the groups with deficiency strictly below $Dn$. These do form a chain: the unit-spacing four-set inequality of [4213](../arbitrary-quotas-linear-slack-4213/theorem.md) gives
\[
\delta(S)+\delta(T)\ge \delta(S\cap T)+\delta(S\cup T)+q_{S\setminus T}q_{T\setminus S}.
\]
If both differences were nonempty, the right side would exceed $2D n$, since $q_{\min}^2>2D_{\max}n$. Every group not on the chain has deficiency at least $4Dn$.

## Satisfy all near cuts independently

The base pool for block $S_j\setminus S_{j-1}$ is the original-rank interval $(q_{S_{j-1}},q_{S_j}]$. Around each nontrivial boundary $K=q_{S_j}$ use the $2w$ consecutive original ranks $(K-w,K+w]$. Such rank windows are disjoint and valid by the guard. Split its $2w$ entries into two $w$-subsets, giving the low half exactly its old sum plus $\delta(S_j)$.
- If $\delta(S_j)\ge M$, its window encompasses at most $h$ physical holes, and its $w$-subset sum range has extreme gap at least $w^2$. Thus the desired offset is at least $M$ from both extremes and the fixed-cardinality central theorem [4195](../central-restricted-sums-4195/theorem.md) supplies it.
- If $0\le\delta(S_j)<M$, use the attainable subset from condition 2. Every such subset differs from its first-$K$ baseline only inside the window. To see this, pair any removed baseline index $x$ with any added upper index $y$ and pair the other exchanged elements arbitrarily. Every contribution is positive; hence $y-x\le \delta(S_j)$. Original rank differences are no larger. If no exchange is made, the claim is trivial. For $h=0$ the subset exists because a monotone walk from the smallest to largest $w$-subset of $2w$ consecutive integers increases sums in unit steps, covers the whole integer interval, and this interval has length $w^2$. More generally bounded small defects can be tested by the nondecreasing offset tails of [4196](../variable-hole-binary-4196/theorem.md)/[4200](../laminar-shifted-packing-4200/theorem.md).

Give chosen window halves to their two adjacent blocks, retaining entries outside every window. Every chain prefix now has target cardinality and sum. In each block the left window modifies the lower end by decreasing its sorted vector componentwise (upper half of the original window is the maximum $w$-subset). The right window modifies the upper end by increasing its sorted vector componentwise with total increase exactly $\delta(S_j)$ (the lower half baseline is the minimum $w$-subset). Window order is preserved, since the two windows are separated. Hence every block prefix of length $k$ has sum at most
\[
 L(q_{S_{j-1}}+k)-L(q_{S_{j-1}})+\delta(S_j).
\]
For any proper nonempty group $U\subsetneq S_j\setminus S_{j-1}$, the group $S_{j-1}\cup U$ is strictly between consecutive chain groups and hence has deficiency at least $4Dn$. Its local slack is therefore at least
\[
\delta(S_{j-1}\cup U)-\delta(S_{j-1})-\delta(S_j)\ge 2Dn.
\]
This applies to all proper groups of a multicolor block; a single-color block is already solved by conservation. A block pool has cardinality fixed and original-rank span at most its cardinality plus $2w$, so its physical hull has at most $h+2w$ holes. Translate this hull to start at one; slacks are unchanged. Its length is at least $q_{\min}$ and at most $n$. The size and margin guarantees of [4213](../arbitrary-quotas-linear-slack-4213/theorem.md) therefore apply independently to every multicolor block: its number of colors is at most $c$, its margins at least $2Dn\ge Rn$, and its hole count is covered by the guard. This completes the exact partition.

## Consequences and limits

In the equal-sum case, checking all groups reduces to the usual nonnegative slack condition of [Hoory–Kotlar v2, Definition 1.6](https://arxiv.org/html/2605.06071v2): among groups of any fixed number of colors the one with smallest aggregate quota presents the strongest upper-extreme inequality; lower-extreme inequalities are complements. Their Theorem 1.11 treats strict positive limiting slack for fixed proportional quotas and equal targets. This result permits unequal sums, variable ratios, and vanishing limiting slack, including quotas on the order of $\sqrt n$ with the explicit parameter factor for unequal sums. At fixed $c$ the equal-target case itself necessarily has linear counts: every item is at most $n$, whereas each prescribed sum is of order $n^2$. The sublinear statement is not an answer to the growing-number-of-colors equal-sum question. For a boundary example let $n$ be divisible by 24, with quotas $(n/6,n/6,n/6+1,n/2-1)$ and common target $n(n+1)/8$. The strongest upper slacks at $j=1,2$ are positive quadratic for large $n$; at $j=3$ the slack equals the complementary largest-quota lower slack $3n/8$. The limiting $j=3$ normalized slack is zero. Counterexamples with many small quotas remain outside the theorem. With one physical hole directly between ranks $K,K+1$, a positive first deficit of one can be excluded, even for two proportional quotas; condition 2 retains this exact obstruction.

For the bit-time decision with fixed $n,h,c$ and variable hole positions/demands affine in marked variables, the guard is exact. Each $L(q_S)$ is an affine expression on the finite strict hole-count branches of 4196 when the quotas are fixed; the small offsets enumeration is bounded by $h$. Even if quota functions $q_i(q)$ share a single free integer quotient coordinate, the condition can be processed by the bounded-coefficient unary quadratic projection of 4196: prefix rank and offset value branches use rank expressions affine in $q$ alone, squared only in prefix sums, with all remaining variables linear and bounded-coefficient. The guard involves fixed $w$ and lower bounds on quotas. Because no large windows need be constructed for the decision, no enumeration of $\sqrt n$ indices is necessary. This does not handle many independent count coordinates with variable holes, or arbitrary small quotas. For fixed holes (including no holes), [the convex-integer corollary](independent-counts.md) admits independently variable counts. In explicit-pool algorithms the construction itself is polynomial in $n$ for fixed $c,h$.

Primary comparison: [Hoory–Kotlar arXiv v2](https://arxiv.org/html/2605.06071v2), fractional characterization and strict limiting-slack equal-sum result; [4195](../central-restricted-sums-4195/theorem.md) is binary central fill, [4200](../laminar-shifted-packing-4200/theorem.md) imposed parameter-bounded deficits recursively, [4213](../arbitrary-quotas-linear-slack-4213/theorem.md) imposed linear slack for every proper group. The new step is making actual linear-deficiency cuts compatible and converting their complement into robust residual instances. A fresh independent internal referee reconstructed the nested-chain and hole-localization proof, checking 42,975 window displacements, 14,500 localizations and 409,335 prefix inequalities. The repository checker separately tests 220 profiles, 3,900 tiny cuts, 37,242 geometry bounds and 51,090 depth inequalities. No external peer review or complete arbitrary graph-burning FPT.

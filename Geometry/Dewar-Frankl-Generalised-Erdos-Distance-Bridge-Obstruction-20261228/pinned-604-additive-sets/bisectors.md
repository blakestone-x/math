# A bisector criterion for the strong pin and every fixed graph

27 December 2026 · Research note

This is a direct application of the real Szemerédi–Trotter theorem. The bisector energy terminology and the use of rich lines are classical, see [Lund, Sheffer and de Zeeuw](https://arxiv.org/abs/1411.6868). We give the calculation to distinguish the relevant tail of the distribution from a bound on its maximum. It does not use the arithmetic or motion estimates in this directory.

## A sufficient condition on all ordered pairs

Write $L=\log(2n)$ for $n=|P|\ge3$. For each perpendicular bisector $\ell$ of two different points of $P$ let $w_\ell$ count the ordered pairs with this bisector, and put $h_\ell=|\ell\cap P|$. Then $w_\ell\le n$ by reflection and $\sum w_\ell=n(n-1)$. For $1\le T\le n$ suppose that for some fixed $\eta>0$ and $C$ we have

$$
       \sum_{w_\ell\ge t} w_\ell
       \le C n^2(T/t)^{1/2+\eta}\qquad(t\ge T).                   \tag{1}
$$

This measures the tail seen by a random ordered pair. We claim that

$$
   \sum_{x\in P}\sum_{r>0}|P\cap C(x,r)|^2
   = n(n-1)+\sum_\ell w_\ell h_\ell \ll_{C,\eta} n^2 T^{1/3},   \tag{2}
$$

where $C(x,r)$ is the circle of center $x$ and radius $r$. In particular taking $T=L^{3/2}$ gives the sharp pinned lower bound up to constants, even for the sum of pinned counts over any positive fraction of centers into any positive fraction of targets. A sufficient special case is the ordinary bisector energy bound $\sum w_\ell^2=O(n^2 L^{3/2})$, by (1) with $\eta=1/2$. The unweighted criterion $\max w_\ell=O(L^{3/2})$ is stronger still.

To prove (2), the identity counts the off-diagonal triples by the bisector of their two endpoints. At a dyadic level $t\le w_\ell<2t$ with $m_t$ lines the incidence bound costs

$$
                O\big(t(nm_t)^{2/3}+nt+t m_t\big).
$$

The last two terms sum to $O(n^2)$ since the $t$ are dyadic up to $n$ and the groups are disjoint. For $t<T$ use $m_t\le n^2/t$ in the first term, costing $O(n^2 t^{1/3})$ per level. Above the threshold use (1), costing $O_C(n^2 T^{1/3}(T/t)^{2\eta/3})$ per level. Both sums are geometric. The endpoint exponent $\eta=0$ would cost a logarithm in this argument.

For sets $X,Y\subseteq P$ of sizes at least $\delta n$, any family of at least $\delta' n^2$ directed positive-length arms in $X\times Y$ therefore determines $\gg_{C,\eta,\delta'}n^2/T^{1/3}$ distinct pin-radius pairs by Cauchy–Schwarz. For the full product take $\delta'=\delta^2/2$ at large $n$. Applying this to a bad set of pins proves the lower bound $\gg n/T^{1/3}$ per pin outside any prescribed fixed fraction of exceptions, with the allowed dependence on that fraction and target density.

For $T=L^{3/2}$ the assembly in [the graph extension](extensions.md) gives $\gg_G n^{v-1}/L^{b/2}$ injective records, also for branching trees of components. The constant depends on $C,\eta$. Only nonsingleton components require the separately proposed bridgeless theorem. No additive hypothesis is imposed.

## A necessary condition under sampling

Choose $x,y$ uniformly as an ordered distinct pair and then choose $y'$ uniformly from the circle about $x$ through $y$ in $P$. Put $\rho=\max_xD_x(P)/n$. The chance of $y'=y$ is $O(\rho)$. When $y'\ne y$ let $\ell$ be the bisector of $y,y'$. For any $U,V\ge1$,

$$
 \Pr\big(y'=y\ \text{or}\ h_\ell\le U\ \text{or}\ w_\ell\le V\big)
 \ll \sqrt{\rho(1+U+V^{1/3})}.                                 \tag{3}
$$

Indeed at most $n^2 U$ triples come from low $h_\ell$. Low $w_\ell$ cost $O(n^2 V^{1/3})$ by the part of (2) below the threshold, with no assumption on the upper tail. Add the diagonal. Each triple has mass $1/(n(n-1)k)$ where $k$ is the circle occupancy. The sum of squared masses over all triples is $\sum_xD_x(P)/(n(n-1))^2$ by grouping into the $k^2$ triples per circle. Cauchy–Schwarz gives (3).

Thus on a putative failing sequence with $\rho=o(1/\sqrt L)$, the two ratios $h_\ell/\sqrt L$ and $w_\ell/L^{3/2}$ must **both tend to infinity in probability**. The same is true on every fixed positive-density subset with the sampling law and multiplicities computed afresh. This concerns sampled same-pin comparisons. It need not hold for a uniformly chosen base pair.

One can quantify the diagnostic without a power tail. Set $\alpha_t=n^{-2}\sum_{t\le w_\ell<2t}w_\ell$ at dyadic $t$. Failure requires

$$
          \sum_{t\ge L^{3/2}} \alpha_t^{2/3}
                 (t/L^{3/2})^{1/3}\longrightarrow\infty .
$$

Otherwise a subsequence would satisfy (2) at the sharp scale by the same sum, using $m_t\le n^2\alpha_t/t$. Large bisector energy alone does not imply failure. For example square grids have many high-multiplicity reflections and satisfy the sharp lower bound.

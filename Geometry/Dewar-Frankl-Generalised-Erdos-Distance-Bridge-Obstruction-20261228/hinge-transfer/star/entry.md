# Reaching the first box for paths and subdivided three-arm stars

**Conditional synthesis with the [parallel proof](../../branching-and-pins/spider.md) at [7e6aa34](https://github.com/blakestone-x/math/commit/7e6aa340cb87e71d447869512ae36ef5c15b91d5).** This uses its intermediate estimates, the prerequisites of [the branching argument](branching.md) and the changed parameters in [longer paths](../next/longer.md), including the indicated proofs in [Price v1](https://hexagonmath.org/pdf/2612.03581v1). The role of this note is to supply **entrance** to the parallel proof in several regimes. The hypotheses below are alternatives.

## 1. Result

Let $G$ be a fixed connected simple graph on $v$ vertices with $k\ge3$ bridges. Deleting the bridges, contracting the remaining components and restoring the bridges gives a tree with **at most three leaves**. This includes paths and arbitrary subdivisions of the three-arm star. Write $P$ for a planar set of $n$ points and $L=\log(2n)$. We propose
$$
           |\mathcal D_G(P)|\gg n^{v-1}/L^{k/2}                  \tag{1}
$$
if some $Q\subseteq P$ with $|Q|\ge c n$ satisfies any one of the following, for fixed $c>0$. Graph records always use distinct points. The auxiliary graphs in tests B and C need not be subgraphs of $G$.

| Test | Sufficient upper bound on $Q$ |
|---|---|
| A. Number of distinct positive distances | $O(n/L^d)$ for fixed $d>1-\log 2$ |
| B. Records of any fixed connected graph on $u$ vertices with exactly two bridges | $O(n^{u-1}/L^g)$ for fixed $g>3/2-\log 2$ |
| C. Records of any fixed connected graph on $u$ vertices with three bridges in a path | $O(n^{u-1}/L^g)$ for fixed $g>4/3$ |

The constants may depend on all fixed data. Under any test, an upper bound on $|\mathcal D_G(P)|$ by a fixed multiple of the scale in (1) implies a bounded-parameter box on a positive fraction, in particular bounded additive doubling there. Hence on a sequence violating (1) by a factor tending to infinity, **every** fixed positive fraction must have $\gg n/L^{1-\log 2+\epsilon}$ distinct distances for each fixed $\epsilon>0$. In fact the ratio to this scale tends to infinity uniformly over those subsets. The direction of this necessary condition matters. A set with many distinct lengths may distribute them among many different centers.

## 2. Compression and first-sieve retention

Assume the upper bound on the target graph. For tests B and C reduce the auxiliary graph to its bridge path with minimal internal connectors by [root extension](../next/README.md) on $Q$, retaining a fixed positive fraction. The upper bound with $u$ replaced by the new vertex count persists. For the target also retain just the bridges and, in each component, the minimal connected union of blocks spanning the attachment vertices, using a singleton for one attachment. Call this graph $J$, of order $j$. Apply root extension again, keeping a positive fraction on which $|\mathcal D_J|\ll n^{j-1}/L^{k/2}$. All test bounds remain valid on restrictions. Relabel sizes by $n$ and apply incidence estimates to the current set.

For test A, put $I=(1-\log 2)/2$. On any directed family of nonloops of area $\alpha$ with length energy $q n^3$, Cauchy–Schwarz gives
$$
                     \alpha^2\ll q L^{-d}.
$$
Thus for $t\ge\max(1,q)$ we have $\alpha\ll(L^{-0.1}t)^{1/3.6036}$, using $d>2I>0.1$ and the trivial bound when $t\ge L^{0.1}$. This is (4) of [longer paths](../next/longer.md) at $\lambda=1$. Use its §§2–4, including the random-reference argument, for compression through (21.1). No graph count enters those steps after that area bound. At §25 the marks have $q\ll R^{0.09}$ before the test of avoided sides, so **all** marks have area $O(L^{-(d-0.09a)/2})$ for $R=L^a$. Choose $a$ sufficiently small that the saving is larger than $I$. This gives the large-discriminant deletion and the small-discriminant Hölder step of [start §2](start.md) directly. It explains the exponent in A.

For B use [branching §2](branching.md) on the auxiliary two-arm graph with $r=3/2-\min(g,1)$. For a shared terminal [start](start.md) suffices, using its equation (2) as input. These arguments require only the auxiliary graph bound through retention.

For C take $0<\lambda\le1$ with $4/3+\lambda/6\le g$. Apply [longer paths §§1–4](../next/longer.md) at **three** edges on the auxiliary graph. To check this use below the stated range of that note, its repeated connector estimate (3) is the three-edge calculation with rectangle loss $\lambda/1000$. Thus
$$
       \alpha^{6.006}\ll L^{-\lambda/6}\max(1,q)^{5/3}.
$$
This gives exactly its (4) with $S=L^\lambda$. Its reference, local-coordinate and height arguments use only (4) and the resulting budgets. At §25 take $a\le10^{-5}\lambda$. Large-discriminant marks have negligible area by (4). For small discriminant use the restricted marks of [path marks §2](../next/pathmarks.md), with $q\ll R^{0.09}$ and grouped norm $\le n L^{0.195+o(1)}$. By the repeated connector estimate their area is at most
$$
 L^{-(4/3-0.09a-2\cdot0.195)/6.006+o(1)}=o(L^{-0.156}).
$$
Here the target saving is $I<0.154$, so use the small positive Hölder parameter in [start §2](start.md), not the fixed $0.16$ saving used for longer paths. This yields retention also for C.

In all three tests choose $a$ additionally at most $\delta_0/1000$ with $\delta_0=10^{-14}/(k+1)$, $\eta=a/10^5$, and height exponent $0<\rho<\eta/10^4$, reducing it to satisfy the compression conditions. The coset check for generation uses $6a+\rho<0.05\lambda$, with $\lambda=1$ in A and B. All conclusions of [the first sieve §§1–3,5](../direct-sieve.md) needed for the first application of §22 now hold. In particular the full passing relation satisfies (22.2), and the full list and arbitrary-power error bound of [the construction §§1–3](../improve.md) are available.

## 3. Entering the box

We check the use of [the parallel argument §§1,2,5](../../branching-and-pins/spider.md) in §25 instead of §32.4. The ambient set may have no a priori box, so the terminal drawing estimate needs justification here.

* In each component of $J$ use [branching §3, case 1](branching.md), the two-terminal version, or the singleton drawing. The minimality of each connector is why off-route branches were removed before compression. On either domain $X$ of size $s\ge n/L^{D}$ from the rectangle selection, with $t$ distinct terminals, the multiplicity at one terminal is $O((n/s)^{t-1})$. There are at most $s^{t-1}n^{w-t}$ first drawings with that terminal prescribed in a component of size $w$. Hence each marginal of the paired component measure divided by $n^{w+1}$ is bounded by a constant times uniform probability on the **whole** current paired point space (in relabeled units). The improved marginal bound involving $s/n$ of the parallel argument is unnecessary here. We use only bounded marginals and an arbitrarily small fixed fractional loss in each prescribed product.
* Put $\omega=\omega_*$ and use $Z\setminus\mathcal E$ in [the first construction](../improve.md). For the comparison operator use the main list with $V=R^{0.21}$ and bounded product constant from (22.2), and the full list with $V=R^3$ and polynomial product constant by the second sieve. In both cases the all-sizes bound costs $R^{O(1)}=\exp(o(V))$. If a product estimate uses the threshold $ne^{-4V}$, this implies the one at $ne^{-V}$. Thus the paired operator and its transpose on each fixed $4/3<p<4$ have main cost $O_p(R^{0.21})$ and full cost $R^{O(1)}$, in the normalization by $n\omega$. The normalized error has mean $O_A(R^{-A})$ for every fixed $A$ by (6) of the construction. These are the precise inputs to the parallel §5 interpolation with $p=39/10$.

Write $\lambda_0=|Z\setminus\mathcal E|/(\omega n^2)$. For $\lambda_0\ge R^{-0.05}$ the rectangle selection and independent forest sampling of that §5 give $\gg n^j(\omega\lambda_0^{1.01})^k$ injective drawings. Indeed each terminal on a side of size $s$ has atoms $O(1/s)$ and distinct terminals of the same component occupy different trees of the forest of actual bridge edges, hence are independent before imposing the local drawing conditions. The rectangle sides have sizes $\gg n\lambda_0^{1.01}$, within the domain range above. The paired comparison count is $O_G(n^{j+1-k}(n\omega)^k R^{0.21 k})$. This uses bounded component marginals, propagation along paths and Hölder at the unique possible branching component. An error on a branch gives arbitrary inverse-power saving there by interpolation as in the cited proof. There are at most $R^{0.04k}$ color lifts. Consequently
$$
 |\mathcal D_J|\gg n^{j-1} L^{-k/2}
      \left(\lambda_0^{2.02} R^{0.15}\right)^k,
$$
contrary to the upper bound since $0.15-2.02\cdot0.05>0$. The loss $O(R^{-0.05})$ suffices in the first construction, which needs only positive retention. This yields a positive fraction in a box of parameter $R^{20}$. After changes by fixed factors for volume and size we can enlarge to $L^{\delta_0/2}$, and $200(\log L)^2$ fits the degree threshold eventually.

We now have the initial box required by [the parallel result](../../branching-and-pins/spider.md) for the **original graph on the original set**. Apply that argument, with its own fresh good-root deletions, scales and iteration, to obtain (1) and the inverse conclusion. Taking the upper multiple to be one rules out any sequence of smaller order.

## 4. A pin criterion for arbitrary subdivisions

For $k\ge4$ there is a path of three bridges in the contracted tree. Fix
$$
                \tfrac12\le r<\tfrac12+\frac{1}{6(k-3)} .
$$
Assume a supply of pins on positive-density subsets in the following precise sense. Along the family under consideration, for every fixed $\gamma>0$, every $V\subseteq P$ with $|V|\ge\gamma n$ has at least $c_\gamma n$ points of $V$ seeing at least $c_\gamma n/L^r$ positive radii into $V$, with $c_\gamma>0$ fixed independently of $P$. Then the same conclusion follows with no box hypothesis. Only finitely many applications are needed.

To verify this, build nested sets $V_0=P\supset V_1\supset\cdots\supset V_{2k}$, all of positive density, before any drawing. At each step apply the pin hypothesis in $V_{i-1}$, and keep good pins as $V_i$. Also require that at every retained pin each possible rooted component of $G$ on $h$ vertices has $\gg n^{h-1}$ records with free vertices in $V_{i-1}$, avoiding boundedly many points. The dense drawing theorem on $V_{i-1}$ gives this after removing an arbitrarily small fixed fraction by averaging, taken smaller than half the available pin fraction. The singleton case is automatic.

Let $G_3$ contain the three chosen bridges and all four incident components in full, of total order $u$. Draw one witness per record on $V_{2k}$. Extend outward one bridge at a time, fixing witnesses as we go. At stage $i$ all current points belong to $V_i$. A new length at its required pin into $V_{i-1}$ has $\gg n/L^r$ choices after avoiding occupied positions. For each choice fix the new endpoint, then draw its component with free vertices **in $V_{i-2}$** by the rooted property of $V_{i-1}$. Thus this description spends two levels per new bridge. The full record keeps every choice on distinct labeled edges. The assumed upper bound on $G$ therefore gives
$$
 |\mathcal D_{G_3}(V_{2k})|
 \ll n^{u-1}L^{-k/2+(k-3)r}.
$$
The denominator exponent exceeds $4/3$, exactly test C. For example four bridges need $r<2/3$ here. For three bridges use [the direct result](branching.md). These are sufficient conditions and do not establish the supply of pins on arbitrary sets.

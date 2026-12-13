# The prime factors of pattern multiplicity in a typical permutation: joint Gaussian and Poisson laws

## 1. Statement

Let $\pi$ be a uniform permutation of $n=k+m$ letters and sample a uniform mask of $k$ positions independently of $\pi$. Let $P$ be its pattern, the relative order on the sampled positions. Write $M$ for the number of masks with pattern $P$, including the sampled one, and $V_p=v_p(M)$ for the exponent of a prime $p$ in its factorization. Assume
$$
 k\longrightarrow\infty,\qquad k=o(m),\quad m=o(k^2).
$$
The mask is a sampled **occurrence**, not a uniformly sampled distinct pattern. We give a joint limit for any finite list of fixed primes, valid also conditionally in a typical host. In each fixed power-law regime below the quadratic scale, only finitely many possible primes are needed with high probability.

Use the finite marked-tree weights $w_{b,d}$ recalled below. Set
$$
 \rho=\frac m{k^2},\qquad \gamma_b=k\rho^b,\qquad
 B_p=\min\{b:w_{b,d}>0\text{ for some }d\text{ divisible by }p\}.
$$
Group the primes of the list by their common first index $b=B_p$. Assume for each such $b$ that $\gamma_b$ has a limit in $[0,\infty]$, or work along any subsequence with these limits. Put
$$
 X_p=
 \begin{cases}
 (V_p-\mathbb E V_p)/\sqrt{\gamma_b},&\gamma_b\to\infty,\\
 V_p,&\gamma_b\text{ has finite limit}.
 \end{cases}                                                   \tag{1}
$$
The center is the unconditional expectation. Write $X=(X_p)_p$.

**Theorem.** The limiting vector $X^\infty$ has independent blocks for distinct first indices $b$. Within one block use the following law.

* If $\gamma_b\to\infty$, take a centered Gaussian vector with covariance
$$
 K_{pq}=\sum_{d=2}^{2^b}v_p(d)v_q(d)w_{b,d}.
$$
* If $\gamma_b\to t<\infty$, take
$$
 \left(\sum_{d=2}^{2^b}v_p(d) Z_{b,d}\right)_{p:B_p=b},
 \qquad Z_{b,d}\ \text{independent Poisson with means }tw_{b,d}.
$$
The same $Z_{b,d}$ are used across the block. At $t=0$ this means the zero vector. There is at most one index with a positive finite limit.

Then $X$ converges weakly to $X^\infty$, with convergence of all first and second moments. The same limit holds in probability **conditional on the host** $\pi$. It also holds conditional on $P$, or on the selected labeled locations $\mathcal S$ in the square representation below, each separately. Precisely, with $\mathcal D$ any one of these conditioning data,
$$
\begin{aligned}
 \mathbb E[f(X)\mid\mathcal D]&\longrightarrow\mathbb E f(X^\infty)
      &&\text{in }L^2\quad\text{for every bounded continuous }f,\\
 \mathbb E[X\mid\mathcal D]&\longrightarrow\mathbb E X^\infty
      &&\text{in }L^2,\\
 \operatorname{Cov}(X\mid\mathcal D)&\longrightarrow\operatorname{Cov}(X^\infty)
      &&\text{in }L^1\text{ entrywise}.
\end{aligned}                                                    \tag{2}
$$
For the subvector with finite limits of $\gamma_b$, convergence of its conditional law holds in total variation in probability. We do not condition on $\pi$ and $P$ together: that would determine $M$.

**Whole-factorization corollary.** For fixed $J\ge1$ with $k\rho^{J+1}\to0$, the probability that **any** prime with $B_p>J$ occurs tends to zero, also conditionally in probability as in (2). Every other prime is at most $2^J$. This applies whenever $m=O(k^{2-\eta})$ for fixed $\eta>0$ by taking $J+1>1/\eta$. Thus a finite list captures the entire factorization with high probability, with the normalization in (1). We do not claim a local limit for the Gaussian coordinates here.

For example, at $m\sim c k^{5/3}$ with $c>0$, in a typical host
$$
 M=2^{V_2}3^{V_3}5^{V_5}
$$
with conditional probability tending to one in probability. The vector
$$
 \left(\frac{V_2-\mathbb EV_2}{\sqrt{\gamma_1}},
       \frac{V_3-\mathbb EV_3}{\sqrt{\gamma_2}}, V_5\right)
$$
has independent limiting coordinates $\mathcal N(0,4)$, $\mathcal N(0,42)$ and $\mathrm{Poisson}(320c^3)$. Here and throughout, the finite-index constants come from Hierarchy below. The example uses $J=3$: among the primes through 8, the first index of 7 is 4. The actual expectation cannot in general be replaced just by the leading mean term. At this example's scale one can use $4k\rho-68 k\rho^2$ for the center of $V_2$ and $42 k\rho^2$ for $V_3$ by the all-orders mean expansion cited in §7.

## 2. Planted statistics and precise inputs

Use independent uniform points with distinct labels in the unit square. Read the second ranks in first-coordinate order. A uniform $k$-set $S$ of labels, chosen independently of all points, then gives a uniform mask even given all locations. Write $\mathcal S$ for $S$ and its points. Positions of distinct omitted labels are independent uniforms given $\mathcal S$.

We use two companion results:

* *Prime divisors of permutation-pattern multiplicities: a hierarchy of thresholds* (Hierarchy), theorem SHA-256 6855bd447b3bfb3c49d345810b4cbf57e89e385c8cbfe8c7887c94784ccf5f48, §§2–5.
* *Gaussian prime exponents in the multiplicity of a growing permutation pattern* (Single), theorem SHA-256 c4b20163fb5b2a2a1c9974f67e19d7c049ae22ef4ebc55be2de8589862d2accf, §§2–7.

For a leading placement take nonempty $A\subset S$ and $Y\subset S^c$ of sizes $a,b$. In each order on $S\cup Y$, the occupied gaps of $S\setminus A$ on $A\cup Y$ are called runs. Join the runs of the two orders by one edge for each nonempty intersection, called a cell. Require this graph to be a tree with one selected label and at least one omitted label per cell. An allowable choice picks one slot per cell in the order of the selected slots at each run. Require every slot to be used by some allowable choice, and write $d$ for the number of choices. Thus $a\le b$ and $d\le2^b$. The shapes with $v,w$ runs in the two ordered lists, the two orders within runs on the same slots, and the selected slot marked in each cell are the leading templates. Index slots canonically by first order. Sum $1/(v!w!)$ over the templates with parameters $b,d$ to get $w_{b,d}$. A single cell with $p-1$ outside slots gives $d=p$, so $B_p$ is finite.

Fix $p$, put $b=B_p$, and let $T_{p,Y}$ be the sum of $v_p(d)$ over all leading placements with this **exact** $Y$, $|Y|=b$. Define
$$
 H_p=\sum_{|Y|=b}T_{p,Y},\qquad R_p=V_p-H_p .
$$
Do not require the placements to be isolated. The following bounds hold for every fixed $p$:
$$
 \mathbb E|R_p|+\operatorname{Var}R_p
       =O(\rho+k\rho^{b+1}).                                   \tag{3}
$$
The expectation bound is from Hierarchy (5) and its component argument: lower-cost regular components contribute zero, whole cost-$b$ regular components give the matching terms, and exceptional vertices and excess plantings absorb the rest. The variance bound is Single (4), using its uniform direct-reach and reversible deletion arguments. In particular for divergent $\gamma_b$ the centered remainder divided by $\sqrt{\gamma_b}$ tends to zero in $L^2$; for bounded $\gamma_b$ the uncentered remainder tends to zero in $L^2$.

More generally allow any fixed bounded nonnegative weight $h(d)$ at cost $b$ and write $H(h),T_Y(h)$ for the corresponding counts. We record three facts to specify exactly how joint moments are bounded.

1. For a fixed finite list of placements of bounded costs, take their union of moving sets $A$ and outside sets $Y$ and use the occupied runs relative to $S\setminus A$. A cluster is a connected component of this run graph. Each placement stays in one cluster: added points or removed fixed separators cannot split any retained run. Sharing an outside label places two plantings in one cluster. At fixed total distinct outside count $u$ and number $j$ of clusters, the expected weighted sum is
$$
 O(k^j\rho^u).                                                  \tag{4}
$$
This is Single (5) with its product bound. Indeed each placement can be recovered from the list of its connected local maps, at most $2^b-1$ per placement; insert all these lists as colors in the bound, allowing repetitions. A single cluster has factor $O(k\rho^{u_i})$ at its outside count $u_i$. All supports and color counts used here are bounded. Distinct placements of a common cost $b$ with the same outside set gain an additional $1/k$ in this single-cluster estimate: without two moving sources in some arrow component, each outside label has a unique source, and activity forces both selected sets and placements to coincide. This is the strict $a>c$ saving of Single (5), where $c$ counts arrow components.
2. For $D(h)=\sum_d h(d)w_{b,d}$,
$$
 \mathbb E H(h)=(m)_{\underline b} k^{1-2b}(D(h)+O(1/k)),\qquad
 \operatorname{Var}\big(\mathbb E[H(h)\mid\mathcal S]\big)
       =O(\gamma_b^2/k).                                      \tag{5}
$$
The falling factorial counts ordered distinct choices. This is the single and disjoint pair count from Single §6, which works also for bounded $\gamma_b$: it requires $m\to\infty$, not divergence of $\gamma_b$. Explicitly, summing over disjoint $Y,Y'$ gives $(m)_{\underline{2b}} k^{2-4b}(D(h)^2+O(1/k))$ by interleaving disjoint clusters; pairs merged into one cluster cost $O(k\rho^{2b})$. The disjoint sum equals $\binom mb\binom{m-b}b$ times the expected square of the common conditional kernel mean. Multiplication by $\binom mb/\binom{m-b}b=(m)_{\underline b}^2/(m)_{\underline{2b}}$ and subtraction of the squared mean prove (5).
3. For a specific outside point $y$ used in a leading placement at cost $b$, its cell's selected label is within the first $b$ selected neighbors on one side of $y$ in **both** orders. A fixed separator cannot lie between them; only the other $a-1$ active selected labels could. In particular given $\mathcal S$ and $Y$ with its locations there are at most $(2b)^b$ leading placements on $Y$: choose a source for each target in the first order, recovering $A$ as their union. Thus $T_Y(h)$ is deterministically bounded. This argument uses no estimates on actual spacings.

## 3. Mixed conditional cumulants for one sample

For each fixed list $p_1,\ldots,p_r$, allowing repetitions, put $b_i=B_{p_i}$ and $b_*=\max_i b_i$. We claim
$$
 \kappa(H_{p_1},\ldots,H_{p_r}\mid\mathcal S)
 =
 \begin{cases}
 \gamma_b\displaystyle\sum_d w_{b,d}\prod_i v_{p_i}(d)
                   +o_{L^1}(\gamma_b),&\text{all }b_i=b,\\
 O_{L^1}(\gamma_{b_*}),&\text{otherwise}.
 \end{cases}                                                  \tag{6}
$$
Here the notation for remainders bounds their expected absolute values. For $r=1$ use (5). For $r\ge2$, expand in the sets $Y_i$. Disjoint collections of outside labels are independent given $\mathcal S$, so the overlap graph on the indices must be connected for a nonzero joint cumulant. For each such tuple expand the conditional cumulant as a sum over partitions $\mathcal P$ of the indices with coefficients $(-1)^{|\mathcal P|-1}(|\mathcal P|-1)!$ times
$$
 \prod_{J\in\mathcal P}\mathbb E\left[\prod_{i\in J}T_{p_i,Y_i}\,\middle|\,\mathcal S\right].
$$
This follows from the formal logarithm of the joint moment generating function. The product can be integrated by splitting each outside label into independent copies, one per partition block using it, retaining all coincidences within a block. The selected points are shared.

For a fixed incidence pattern with $s$ extra copies and $u$ names after splitting, the sum over original names is bounded by a constant times $m^{-s}$ times the unrestricted sum with distinct names for the split labels: by exchangeability the name counts scale as $(m)_{\underline{u-s}}$ and $(m)_{\underline u}$. There are boundedly many incidence patterns and weights are nonnegative. Each split can increase the number of components of the incidence graph on indices and outside names by at most one. Hence after splitting the union has $j\le s+1$ clusters. One cluster contains a planting of cost $b_*$, and each other one contains at least one outside label. Thus $u\ge b_*+j-1$. By (4) the expected absolute contribution, apart from bounded coefficients, is at most
$$
 C m^{-s} k^j\rho^u
 \le C\gamma_{b_*}m^{-s}(k\rho)^{j-1}.
$$
If $s\ge1$ this is $O(\gamma_{b_*}/k)$ since $k\rho=m/k\ge1$ eventually. Every partition with multiple blocks splits a label by original overlap connectivity.

For the one-block term, the union has one cluster and at least $b_*$ outside labels. This gives the second line of (6). With common cost $b$, using more than $b$ outside labels costs $O(\gamma_b\rho)$. With exactly $b$, distinct placements cost $O(\gamma_b/k)$ by the same-source saving in §2. Identical placements give exactly the conditional mean of $H(h)$ with $h(d)=\prod_i v_{p_i}(d)$. Apply (5) to obtain the first line. The same-source saving applies also to a longer list because if every arrow component still had one source, all the placements on this same outside set would coincide.

Replace $V_p$ by $H_p$ in (1), also centering by $\mathbb E H_p$ for divergent scales. For the first centered cumulants use (5): the conditional fluctuation after scaling has second moment $O(\gamma_b/k)=O(\rho^b)$. In each divergent block the covariance in (6) survives and higher normalized cumulants vanish. In a bounded block all limits in (6) are the joint cumulants of the stated Poisson sums, by expanding their logarithmic moment generating function. For a mixed list with distinct indices, if the smallest scale $\gamma_{b_*}$ diverges then each scale is at least this large, and at least one is larger by a factor tending to infinity. Dividing by the product of square roots makes the normalized estimate tend to zero, also at order two. If $\gamma_{b_*}$ is bounded, either there is a divergent scale in the list or the smallest scale tends to zero. The mixed limit is again zero.

These conditional cumulant limits in probability give the claimed weak convergence in probability given $\mathcal S$. Explicitly, along any subsequence take a further subsequence with almost sure convergence of all mixed conditional moments, by the moment-cumulant identities and diagonal selection. The bounded second moments give tightness there, and the higher even moments give uniform integrability of every lower order. Every subsequential weak limit has the limiting moments, which determine the indicated vector: all its real linear combinations have finite exponential moments at every real parameter. For example Taylor remainder bounds for characteristic functions by the next even moment divided by its factorial tend to zero for those combinations. This proves the assertion by the subsequence criterion. Also the unconditional first and second moments converge, directly by (5)–(6) and Cauchy–Schwarz for products of conditional first moments. The $L^2$ error in (3) transfers these conclusions to $X$ by conditional Markov and ordinary Cauchy–Schwarz.

## 4. Decoupling two samples in one host

Take two independent uniform label sets $S,S'$ of size $k$, independent of all locations. These induce independent masks given the host. Write $r=|S\cap S'|$, with $\mathbb E(r/k)=k/(k+m)\to0$. Let $\mathcal F$ specify the sets and all locations in their union. Retain only the $m'=m-k+r$ common omitted points as targets for either sample. For each coordinate the expected omitted contribution to $H_p$ is
$$
 O\left(\gamma_b\,k/m\right)=O(\rho^{b-1}),
$$
by label symmetry conditional on the sets alone: at most an $O_b(k/m)$ fraction of target sets is lost. After scaling as in (1) the cost tends to zero even for $b=1$, because $\gamma_1\to\infty$. Given $\mathcal F$, each retained marginal uses independent uniform targets. Adding back $m-m'$ independent fresh targets to that marginal would give the original one-sample law conditional on its own selected locations. The same expectation estimate thus shows that the retained marginal characteristic functions given $\mathcal F$, using the original deterministic centers, converge in probability to the one-sample limits of §3.

The joint issue is that the two retained statistics use the **same** $m'$ independent points. We show that the conditional characteristic function factors up to $o(1)$ in $L^1$. The following argument avoids a requirement on cumulants of all orders across the two masks.

Given $\mathcal F$, denote the common target list by $U$, take a conditional independent copy $\widetilde U$, and write $U^{(i)}$ for the hybrid replacing the first $i$ targets by their copies. For two characteristic functions at fixed frequencies, write $f(U),g(U)$ for the exponentials of the respective retained vectors. Thus $|f|=|g|=1$. Let $U^{[i]}$ replace just target $i$. Conditional on $\mathcal F$, the difference
$$
 \mathbb E[f(U)g(U)]-\mathbb E f(U)\,\mathbb E g(U)
$$
is
$$
 \frac12\sum_{i=1}^{m'}\mathbb E\big[
   (f(U)-f(U^{[i]}))(g(U^{(i-1)})-g(U^{(i)}))\big] .           \tag{7}
$$
Indeed telescope the $g$ terms and exchange the two copies of the $i$th variable. This is a bilinear identity, with no complex conjugation needed.

Write $s_b=\sqrt{\gamma_b}$ in divergent blocks and $1$ otherwise. Using $|e^{ix}-e^{iy}|\le|x-y|$ and nonnegative kernels, the change in $f$ is bounded by a fixed frequency constant times a sum of
$$
 s_b^{-1}\sum_{Y\ni i,\ |Y|=b}
         \big(T_{p,Y}(U)+T_{p,Y}(U^{[i]})\big).
$$
Use the analogous bound for $g$ at its two hybrid inputs. Thus for each pair of coordinates of costs $b,c$ we need sums of products of two kernels of these costs with target sets $Y,Z$ containing $i$. A shared target name counts as a common variable only when its two arguments use the same copy. Let $h$ be the number of actual common variables, possibly zero. There are at most
$$
 C_{b,c}m^{b+c-\max(1,h)}                                     \tag{8}
$$
terms at this $h$, including the summation over $i$: there must be at least $\max(1,h)$ common names and $i$ is one of at most $\min(b,c)$ choices on a given pair. We record bounds for the expected products, first with $S,S'$ fixed but not their locations.

### Partial overlaps

For one mask and cost $b$, let $A_{b,h}$ be the expected product of two copies of the same kernel sharing exactly $h$ target variables, all other target variables independent, the selected points shared. At fixed $b$ we suppress the prime in this notation. We have
$$
 A_{b,0}=O(\gamma_b^2/m^{2b}),\qquad
 A_{b,h}=O\!\left(\frac{\gamma_b\rho^{b-h}}{m^{2b-h}}\right)
      \quad(1\le h\le b).                                    \tag{9}
$$
The first follows from (5) and the common conditional mean. For positive $h$, sum over all ordered pairs of outside sets with this overlap, numbering a constant times $m^{2b-h}$ up to bounded factors. Their plantings form a single cluster with $2b-h$ distinct outside labels, so (4) gives (9).

For two masks, condition on $\mathcal F$ and the $h$ shared target variables. All other kernel inputs are conditionally independent. Apply Cauchy–Schwarz to the conditional kernel means, integrating the selected locations and the $h$ shared points with just the label sets fixed. Each squared-mean expectation is of the form in (9), since it uses two copies with the same selected sample and shared $h$ targets. Therefore the expected product is at most $\sqrt{A_{b,h}A_{c,h}}$, regardless of $r$. Combined with (8), the normalized sum is
$$
 \begin{cases}
 O(\gamma_b\gamma_c/(m s_b s_c)),&h=0,\\
 O(\sqrt{\gamma_b\gamma_c}\,\rho^{(b+c-2h)/2}/(s_b s_c)),&h\ge1 .
 \end{cases}                                                  \tag{10}
$$
Here $\sqrt{\gamma_b}/s_b$ is bounded, and $\sqrt{\gamma_b\gamma_c}/m\le1/k$. All these bounds vanish except possibly $h=b=c$.

### Complete overlap: a rank lemma

Suppose $Y=Z$ and all $b$ points are shared as actual variables. For $r\le k/2$ we claim
$$
 \mathbb E[T_{p,Y} T'_{q,Y}\mid S,S']
 \le C_b\frac{1+r}{k}\,\mathbb E[T_{p,Y}\mid S].               \tag{11}
$$
This is a statement after averaging over the selected locations. It need not hold at arbitrary fixed spacings.

Fix one target $y\in Y$. A placement for the second mask requires an anchor, a selected label in $S'$ within $b$ neighbors of $y$ on one side in each order, by §2. Put $N=k-r$ and call the $N$ points of $S'\setminus S$ fresh for this argument. If the anchor is fresh, it has to be in the first $b$ fresh neighbors on one side of $y$ on both axes. Conditional on all locations of $S\cup Y$, each axis gives at most $2b$ candidates with exchangeable names, and the two lists are independent. The chance of any common name is at most $4b^2/N$.

If the anchor is shared, it suffices to test the first coordinate. Since $T_{p,Y}$ ignores which selected labels are shared, when integrating with $S,S'$ fixed we may uniformly permute the names of $S$ on its locations. Thus each of the $k$ selected points of $S$ has probability $r/k$ of being shared, independently of the geometry, though the shared indicators are not mutually independent. For such an anchor to qualify, fewer than $b$ fresh points can lie between it and $y$. We bound the expected number of possible old points with this property given the relative orders of $S\cup Y$ only, which already determine $T_{p,Y}$.

In one order, $K=k+b$ old labels are interleaved with $N$ fresh ones. The counts of fresh points in the $K+1$ old gaps form a uniform weak composition of $N$. Starting from $y$ and scanning to the right, the first $j$ gap counts have the same joint distribution as the first $j$ gaps from the beginning of the entire list, by exchangeability. Therefore the expected number of old labels strictly to the right with fewer than $b$ fresh points intervening is at most the expected number of old labels in the full list before the $b$th fresh point. This last expectation is $bK/(N+1)$ by the reverse weak composition of old labels into fresh gaps, for $N\ge b$. The left side has the same bound. Thus a shared qualifying anchor costs at most $2brK/(k(N+1))$ in probability. The estimate is uniform in the old orders; we never treat the spacings as independent after a placement has been specified. With the deterministic bound for the second kernel in §2 these two anchor estimates prove (11). For $r>k/2$ the same inequality with a larger constant follows from the deterministic bound alone.

The normalized complete-overlap sum in (7) is now $O((1+r)\gamma_b/(k s_b^2))$ by (5) and (8). Its expectation tends to zero. This proves the desired $L^1$ factorization of the conditional characteristic function. The retained marginal limits from the start of §4, followed by restoration of lost targets and the errors (3) for each sample, prove joint weak convergence of the two vectors in the same host to **independent** copies of $X^\infty$.

## 5. Conditional conclusions

Given $\pi$ the two original samples are independent and identically distributed. Thus for every bounded continuous real $f$ the first moment of $\mathbb E[f(X)\mid\pi]$ tends to the proposed limit, and its second moment to the square of that limit by the two-sample result. This proves the first line of (2) for hosts. For $\mathcal S$ it follows from §3 and boundedness, and for $P$ by conditional Jensen since $P$ is measurable from $\mathcal S$.

Unconditional weak and second-moment convergence imply uniform integrability of $\|X\|^2$: first truncate at a fixed level and then let the level increase. Approximate each coordinate by bounded continuous truncations and use conditional Jensen; the squared $L^2$ error is bounded by a second-moment tail. For products of coordinates the $L^1$ truncation error is also controlled by that tail. This gives the remaining lines in (2). For raw integer coordinates, point indicators on the lattice can be replaced by bounded continuous tests agreeing there. Summing over a finite box and bounding both tail masses proves total variation convergence in probability on those coordinates.

For the whole-factorization claim take the regularity cutoff $J$ of Hierarchy §§3–4. The expected number of vertices of the map-conflict graph in exceptional components is $O_J(\rho+k\rho^{J+1})$. Off this vanishing-probability event, $M$ is a product of factors $d$ of leading placements of costs at most $J$, so every prime divisor satisfies $B_p\le J$ and $p\le2^J$. Conditional probabilities of the exceptional event tend to zero in $L^1$ by averaging. This argument controls unlisted primes simultaneously and does not require a prime-by-prime uniform limit.

## 6. Why the lower scale restriction matters

The hypothesis $k=o(m)$ ensures that the common selected fraction of two masks vanishes and that removing their privately selected targets is harmless on the normalized scale. It cannot just be deleted from the host conclusion. In the proportional regime $k/(k+m)\to u\in(0,1)$, the conditional law of the exponent of 2 from a sampled occurrence instead has a random limiting law, by *How often does a random permutation pattern recur? Distributional error and three sampling laws* (theorem SHA-256 972ec29f8c8ec717aebdceb23f28612cf507217d96d3693de09bf1cd4d0fff9e, Theorem B). Given independent Poisson counts of means $2(j-1)$ for $j\ge2$, independently retain each of the objects at level $j$ with probability $2u(1-u)^{j-1}$. The conditional law of the total retained count is the random limit. It is nonconstant, for instance because the zero-retention probability has a strictly positive product over the other levels and still varies with the count at level two. Finiteness of the expected sum of retention probabilities makes that product positive. Thus the Poisson exponent law seen on averaging hosts in this regime does not imply a deterministic typical-host law.

## 7. Reproduction, scope and prior work

The optional centers in the example use *An all-orders sparse expansion for the entropy and prime exponents of sampled permutation patterns*, theorem SHA-256 459b85ba349a639291557d7f8dc961e34dd0e0f2a8c6896cea2d2bb2a8189eee, with truncation order two and error $O(\rho+k\rho^3)=O(1)$ there. The two-mask idea for single replacements is in *Gaussian fluctuations of pattern multiplicity in a typical permutation*, theorem SHA-256 4d6077ce24fb94734000d4aec47dda4b54200253b13aa51ff247f71172f04294; its independent-summand argument does not directly apply to varying overlapping target sets of size greater than one.

[Janson, Nakamura and Zeilberger](https://arxiv.org/abs/1312.3955) and [Even-Zohar](https://arxiv.org/abs/1811.07883) study occurrence counts of fixed patterns or fixed pattern sizes. Here the statistic concerns prime exponents of the multiplicity of a growing target selected by an occurrence. A 2026-12-13 search for joint pattern statistics, multiplicity, modular pattern counts and conditional random permutation limits did not identify an equivalent result; no priority claim is made. The theorem fixes the list of primes first and does not state uniform normal approximation for increasing primes.

Run `python3 -IB verify.py` and compare `replay.txt` (Python 3.10 or later). The checker enumerates active templates through cost three directly by cutting both total orders and testing all choices, then verifies the exact unexpanded planting count underlying (5) on all hosts up to size six and all masks with one to three omissions and positive selected size. It tests the shared-anchor rank argument by interleaving all old and fresh orders through nine old and eight fresh points with up to four required neighbors. For a pair of four-point samples sharing two selected labels it checks (7) on all pairs of six independent binary target switches, using the leading kernels at primes 2, 3 and 5 and Gaussian-integer phases. These finite checks do not prove the limit theorem.

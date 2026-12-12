# Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations

## 1. Results

Take a uniform permutation of length $n=k+m$ and, independently, a uniform $k$-subset of positions. Its pattern is the relative order of the entries at these positions. Let $M$ be the number of $k$-subsets realizing that same pattern, **including the sampled one**. Put
$$
 \lambda=\frac{4m}{k},\qquad E_0=\frac{m}{k^2}+\frac{m^2}{k^3}.
$$
Logarithms without subscripts are natural.

**Theorem.** For every fixed real $t$ there are $c_t,C_t>0$ and $k_t$ such that for $k\ge k_t$ and $0\le m\le c_t k^2$,
$$
 \left|\log\mathbb E M^t-\lambda(2^t-1)\right|\le C_t E_0 .       \tag{1}
$$
There is also an endpoint estimate, for some absolute $c,C>0$ and all sufficiently large $k$, $0\le m\le c k^2$:
$$
 \left|\log\Pr(M=1)+\lambda\right|\le C E_0 .                 \tag{2}
$$

For $k\ll m\ll k^2$ (here $\ll$ means little-oh), $X=\log_2 M$ satisfies a large-deviation principle: for any Borel set $D\subset\mathbb R$,
$$
 -\inf_{D^\circ} I\ \le\
 \liminf\frac1\lambda\log\Pr(X/\lambda\in D)
 \ \le\ \limsup\frac1\lambda\log\Pr(X/\lambda\in D)
 \ \le -\inf_{\overline D} I,
$$
where $I(x)=x\log x-x+1$ on $x>0$, $I(0)=1$ and $I(x)=+\infty$ on $x<0$.

Thus the log-moments have the Poisson form well beyond proportional masks, even though $M$ need not be a power of two. For $m=o(k^{3/2})$ the error is $o(1)$ in the exponent, so these are also ratio asymptotics. The estimates are unconditional over both host and sampled mask. They are not statements about an independently specified pattern, nor a pattern sampled uniformly from the distinct patterns of a host. At $t=-1$ the left moment is the expected number of distinct $k$-patterns divided by $\binom nk$: each realized pattern contributes one after summing reciprocal multiplicities over its occurrences.

The proof uses an exact independence polynomial, a counting estimate for connected tuples of occurrence maps, and a conditional spacing argument. We give the details, including the treatment of negative and nonintegral powers.

## 2. The independent-set representation

Represent the permutation by $n$ labels with independent uniform points of the unit square, reading the second-coordinate ranks in the first-coordinate order. Fix a set $S$ of $k$ labels. Its position set is uniform independently of the permutation. Each occurrence of its pattern corresponds to a unique injection from $S$ to the labels increasing in **both** orders: order in the first coordinate forces the matching.

Given a successful map other than the identity, remove the fixed members $F$ of $S$ and the unused labels outside $S$. The active vertices are its moving domain $A=S\setminus F$ and used outside set $B$. In each coordinate, a **run** is a nonempty gap of $F$ occupied by active vertices, exterior gaps included. Every arrow stays within one run in each order, by comparison with fixed points. Form the bipartite graph with the two lists of runs as vertices, joining two opposite runs if they have a common active vertex. Call a nonidentity map **connected** when this graph is connected. A map moving a single selected label to one outside label is called a single.

Make a graph on the connected maps. Two distinct maps are incompatible (adjacent in this graph) if their outside sets intersect, their moving domain sets intersect, or one moving domain point from each is consecutive in either order on $S$. All other pairs are compatible. Then
$$
 M=Z(1),\qquad Z(q)=\sum_{\mathcal I}q^{|\mathcal I|},             \tag{3}
$$
where the sum is over all independent sets of this graph, including the empty set.

Indeed each occupied run contains a moving domain point: each active outside point has an incoming arrow from one. The selected points in a run form a maximal consecutive block of moving selected points. Splitting a map by the connected components of its run graph and restoring discarded selected points to fixed points preserves every comparison. No retained run is split, since discarded vertices are in different runs in both orders. The resulting connected maps are pairwise compatible. Conversely, for a compatible collection, in each order every maximal consecutive block of their combined moving domain comes from a single map. Hence omitting all moving domain points from the fixed set leaves the runs of the individual maps intact and separate: the outside points of each belong to gaps already containing their own moving points. Combining the arrows preserves all comparisons within runs and between runs, and yields exactly the prescribed components. This proves (3).

An elementary inequality will also be useful:
$$
 Z(1)^\eta\le Z(2^\eta-1)\qquad(0<\eta\le 1).                  \tag{4}
$$
For a vertex of any finite graph let $a,b$ be the numbers of independent sets after deleting just that vertex and after deleting its closed neighborhood, respectively. Then $a\ge b\ge1$ and $(a+b)^\eta-a^\eta\le (2^\eta-1)b^\eta$ by concavity. Induct using the deletion recurrence for $Z$, starting with the empty graph.

## 3. A connected-tuple estimate

For an ordered $h$-tuple of successful maps, $h\ge1$ fixed, allow repetitions and identities. Use the above definitions with $F$ the **common** fixed points and $B$ the union of the outside sets; put $a=|A|$, $b=|B|$, $u=a+b$, $f=k-a$. Give arrows their colors $1,\ldots,h$. There are $v,w$ runs in the respective orders. The components of the bipartite run graph are called clusters. The tuple with no active vertices has no clusters. A cluster of just two active vertices, necessarily one selected and one outside, is a **free pair**.

**Counting lemma.** For any fixed $h$ and $D\ge1$, for all large $k$ and $0<m\le c_{h,D}k^2$:
* For every fixed $j\ge1$, the expected number of tuples having exactly $j$ clusters and no free pair, weighted by $D^u$, is $O_{h,D,j}(E_0^j)$.
* If $0<q\le1$ and a tuple is given weight $q^r$ where $r$ is the number of connected maps in the decomposition of its **last** map in (3), then the expected total weight over all tuples is at most
$$
 \exp\!\left\{\lambda[2^{h-1}(1+q)-1]+O_h(E_0)\right\}.        \tag{5}
$$

**Proof.** Index the active vertices by their order in the first coordinate. A template records which slots are selected, the second-coordinate order, the run cuts in both orders, and the $h$ maps on the active vertices. Require the selected slots to move in at least one map apiece, every outside slot to be used, and all maps increasing, with arrows staying in one run in each order. For a prescribed template, its expected number of placements is exactly
$$
 (k)_{\underline a}(m)_{\underline b}
 \left(\frac{f!}{(k+b)!}\right)^2
 \binom{f+1}{v}\binom{f+1}{w}.                               \tag{6}
$$
Here $(N)_{\underline r}$ is a falling factorial. Assign distinct labels to the slots; in each order permute $F$ freely and choose the occupied gaps. Ignore all unused labels. The first order indexes the active slots canonically, so no labeling divisor is needed. No restriction is imposed on other possible maps on the same sample.

For a feasible nonempty template, divide (6) by
$$
 (m/k)^b k^{v+w-u}/(v!w!).
$$
The ratio is
$$
 \frac{(m)_{\underline b}}{m^b}
 \left(\frac{k^b}{(k+b)_{\underline b}}\right)^2
 \frac{k^a}{(k)_{\underline a}}
 \frac{(f+1)_{\underline v}(f+1)_{\underline w}}{k^{v+w}}
 \ \le\ e^{(a-v-w)_+}.
$$
Indeed the first two factors are at most one. Cancel as many as possible of the smallest factors of $(k)_{\underline a}$ against numerator factors at most $f+1$; any excess such numerator factors are at most $k$. If $l=(a-v-w)_+>0$ the remaining bound is $k^l/(k)_{\underline l}\le e^l$, by the geometric mean of the largest $l$ factors of $k!$ and $k!\ge(k/e)^k$.

This estimate separates across clusters. For a single cluster give its local template the weight
$$
 W=\frac{(m/k)^b k^{v+w-u}}{v!w!}\, e^{(a-v-w)_+}              \tag{7}
$$
using its own parameters. For an ordered list of clusters, interleave their **runs** in each order, preserving local orders. The two shuffle counts $v!/\prod_i v_i!$ and $w!/\prod_i w_i!$ cancel the global factorial denominators in the bound for (6). The positive part in the exponent is subadditive. Counting all ordered lists and dividing by $j!$ for $j$ clusters is valid even with repeats: marking the clusters of any resulting template by distinct list indices has exactly $j!$ possibilities, recovered from their run positions. Thus the total for $j$ clusters is bounded by $1/j!$ times the $j$th power of the sum of (7) over allowed connected templates, with any multiplicative extra weights. We may discard the global feasibility restrictions in this upper bound while retaining individual $a\le k$. The last-map weight is multiplicative since it never joins different clusters: passing to one map can only discard vertices and restore fixed points, not merge runs containing retained vertices from different clusters.

To bound (7), let $c$ be the number of components of the colored **arrow** graph on the active vertices, ignoring direction and color for connectivity. Each has a domain vertex and also an outside vertex: otherwise every color on that component would be an increasing bijection onto itself, hence the identity. Consequently $c\le\min(a,b)$. Each component lies in one pair of opposite runs. For a connected template this gives $v+w\le c+1$.

For given parameters, the number of connected templates is at most $C_h^u c!$. In each order, a word with $h+1$ membership bits per slot, for the domain and the images in each color, determines all arrows in that order by rank. Choose the two words and two sets of run cuts, at exponential cost. A bijection identifying the two colored graphs is then needed to specify the relative permutation. There are at most $c!2^u$ such bijections: choose the matching of components and the image of one vertex per component, then propagate along edges since both incoming and outgoing edges in each color are unique when present. The product of the component sizes is at most $2^u$.

Using $c!/(v!w!)\le2^{v+w} k^{c+1-v-w}$, the total connected weight with given $a,b,c$, including $D^u$, is bounded by
$$
 C_{h,D}^{\,u}\frac{m}{k}
       \left(\frac{m}{k^2}\right)^{b-1} k^{c-a}.              \tag{8}
$$
The number of choices of $v,w$ is absorbed in the exponential constant. The factorial inequality follows on factoring out $\binom{v+w}v$ and using $c\le k$. Now $1\le c\le b$ and $u=a+b\le 2b+(a-c)$. Sum geometrically over $b-1$ and $a-c$ with an extra factor at most $b$ for $c$. Omitting $b=1,a=c$ omits precisely the free pairs and gives $O_{h,D}(E_0)$ for the connected sum. This proves the first assertion.

For (5) take $D=1$ and bound weights on nonfree clusters by one. In a free pair either slot may be selected, either value order is possible, and any nonempty subset of colors moves the selected slot. Their summed last-map factor is $2^{h-1}(1+q)-1$. The unweighted (7) here is $m/k$. Summing the exponential series gives (5). $\square$

In particular a connected map with $b$ outside targets other than a single has total expected count $O(E_0)$ even when weighted by any fixed exponential in $b$ and any fixed polynomial in its size, reducing the allowed constant in $m\le ck^2$ if needed. This follows from the first assertion with $h=j=1$.

For positive real $t$ set $h=\lceil t\rceil$ and $\eta=t-h+1$. Equations (3) and (4) give $M^t\le M^{h-1}Z(2^\eta-1)$. Its expected upper bound (5) proves the upper side of (1) for $t>0$.

## 4. Single replacements and the lower side of (1)

In increasing first-coordinate order on $S$, let the selected abscissae be $u_i$, with second-coordinate ranks $\sigma_i$ among the selected points. Let $v_j$ be the increasing list of selected ordinates, adjoining endpoints 0 and 1 in both lists. A point can replace the $i$th selected point alone exactly in
$$
 R_i=(u_{i-1},u_{i+1})\times(v_{\sigma_i-1},v_{\sigma_i+1}).
$$
Null boundaries can be ignored. A point lies in at most two rectangles, and two can overlap only for indices adjacent in both selected orders. Assign each point of the union to the lowest eligible index. Write $p_i$ for the resulting disjoint areas, $W=\sum_i p_i$, and $B_\sigma$ for the number of adjacent pairs with $|\sigma_{i+1}-\sigma_i|=1$.

The two independent spacing vectors have the laws of independent rate-one exponentials $X_i,Y_i$, $1\le i\le k+1$, divided by their respective sums $S_X,S_Y$. Their normalized vectors are independent of the sums and of the uniform $\sigma$, by the constant simplex density after sorting uniforms, or the exponential-density change of variables. Thus
$$
 U_i=S_X S_Y p_i=(X_i+X_{i+1})(Y_{\sigma_i}+Y_{\sigma_i+1})
 -{\bf1}_{i>1,\ |\sigma_{i-1}-\sigma_i|=1} X_iY_{\max(\sigma_i,\sigma_{i-1})},      \tag{9}
$$
with the subtraction zero when $i=1$. Conditional on $\sigma$, $\mathbb E U_i$ is four minus this indicator and $\mathbb E U_i^2\le36$. Also $\mathbb E B_\sigma\le2$ by the probability $2/k$ for each adjacency when $k\ge2$. Consequently
$$
 \mathbb E W=4/k+O(k^{-2}),\qquad
 \mathbb E\sum_i p_i^2=O(k^{-3}),\qquad \mathbb E W^2=O(k^{-2}).  \tag{10}
$$
Indeed $\mathbb E S_XS_Y=(k+1)^2$, and $\mathbb E(S_XS_Y)^2\ge(k+1)^4$; the last bound also uses Cauchy–Schwarz. The expected area of the doubly covered set is $\mathbb E B_\sigma/(k+1)^2$.

Write $z=2^t>0$. Conditional on the selected points, let $Q$ count omitted points in the union of the rectangles. Weight the law of the $m$ omitted points by $z^Q$, normalizing by $A^m$ with $A=1+(z-1)W$. Under this tilted law the omitted points remain independent; their densities relative to the original measure are bounded by $\max(z,1/z)$ each. Denote tilted conditional expectation by $\mathbb E_z$.

For $z>1$, count by $D_+$ all unordered pairs of the $Q$ points assigned to equal or adjacent selected indices in either order. Removing at most one point per conflict yields a compatible set of size at least $Q-D_+$, whence $M\ge 2^{Q-D_+}$ by (3). The graph $G_\sigma$ on selected indices joining neighbors in either order has maximum degree four. Hence
$$
 \mathbb E\,\mathbb E_z D_+\le C_z m^2 \mathbb E\sum_i p_i^2=O_z(E_0)
$$
by the degree bound and $2p_i p_j\le p_i^2+p_j^2$.

For $0<z<1$, let $D_-$ count omitted points in the double coverage plus the number of connected maps that are not singles. Then $M\le 2^{Q+D_-}$, since $Q+D_-$ counts all vertices in (3). The double-coverage contribution to $\mathbb E\,\mathbb E_z D_-$ is $O_z(m/k^2)$. A connected map with $b$ outside labels depends only on the selected points and these $b$ omitted points. Its tilted conditional probability is at most $z^{-b}$ times its original one. The counting lemma therefore gives $\mathbb E\,\mathbb E_z D_-=O_z(E_0)$.

In both cases conditional expectation of $M^t$ is at least
$A^m\mathbb E_z\exp(-|\log z|D_\pm)$ with the applicable sign. Apply Jensen first conditionally and then over selected points. Since $\log A=(z-1)W+O_z(W^2)$ uniformly on $[0,1]$, (10) gives
$$
 \log\mathbb E M^t\ge m\,\mathbb E\log A-|\log z|\,\mathbb E\,\mathbb E_z D_\pm
   \ge\lambda(z-1)-O_z(E_0).
$$
The case $t=0$ is immediate.

## 5. Upper bound for negative real moments

Put $0<z=2^t<1$, $d=1-z$. We must control an expectation that can be exponentially small. In particular an ordinary union bound for the chance of a conflict is insufficient.

Condition on the selected points. Thin points assigned to index $i$ independently so the retained probability per omitted point is $p_i^*=p_i/(1+B m p_i)$ with a constant $B\ge1$ to be chosen. Let $N_i$ count retentions, $Q^*=\sum_i N_i$, and form a compatible set of $I$ singles by keeping one per occupied index and discarding indices to remove all adjacent occupied pairs in $G_\sigma$. We have $M^t\le z^I$ and
$$
 Q^*-I\le
 \sum_i (N_i-1)_++
 \sum_{\{i,j\}\in G_\sigma}{\bf1}_{N_iN_j>0}=D.
$$
Under the tilt by $z^{Q^*}$ the counts are multinomial with cell probabilities $q_i=z p_i^*/(1-d\sum_j p_j^*)\le p_i^*$ and one residual category. Put $\mu_i=mq_i\le1$.

We claim that under this tilt
$$
 \mathbb E_{\rm tilt} e^{|\log z|D}\le \exp(C_z\sum_i\mu_i^2).       \tag{11}
$$
Greedily color the edges with at most seven colors (each edge meets at most six others). Apply Hölder with eight equal exponents to the seven matchings, padding with empty ones, and the one duplicate-count sum. For $b=8|\log z|$, use
$$
 e^{b(N_i-1)_+}\le1+\sum_{r\ge2}e^{br}\binom{N_i}{r},\qquad
 e^{b{\bf1}_{N_iN_j>0}}\le1+(e^b-1)N_iN_j .
$$
In a matching no two edges use the same index. Products of binomial factors on distinct indices have expectation at most the product of $\mu_i^{r_i}/r_i!$, since the simultaneous factorial moment has numerator $(m)_{\underline{\sum r_i}}\prod q_i^{r_i}$. Expanding positive terms bounds the duplicate exponential expectation by $\prod_i(1+C_b\mu_i^2)$ using $\mu_i\le1$. Each matching gives at most $\prod_{\{i,j\}}(1+C_b\mu_i\mu_j)$. This proves (11).

Using the tilt normalizer $(1-d\sum_i p_i^*)^m$, conditional expectation of $M^t$ is bounded by
$$
 \exp\!\left\{-d\sum_i m p_i^*+C_z\sum_i(m p_i^*)^2\right\}
 \le \exp\!\left\{-\sum_i g(m p_i)\right\},\qquad
 g(x)=\frac{d x}{1+2B x}.                                    \tag{12}
$$
Indeed $d x/(1+Bx)-C_z x^2/(1+Bx)^2\ge g(x)$ for $B\ge 2C_z/d$. Fix such a $B$.

Here is a common averaging step, also used below with $d=1$ and $g(x)=x$. Write $\theta=m/(k+1)^2$. The map $(s_i)\mapsto\exp(-\sum_i g(s_i))$ is convex on the nonnegative orthant by concavity of $g$ and monotone convexity of the exponential. Condition on the normalized spacings and $\sigma$; $\mathbb E[\theta U_i\mid\text{normalized spacings},\sigma]=m p_i$. By Jensen,
$$
 \mathbb E\exp\!\left(-\sum_i g(m p_i)\right)
   \le\mathbb E\exp\!\left(-\sum_i g(\theta U_i)\right).
$$
Given $\sigma$, color the vertices of $G_\sigma$ with five colors. Within each color the $U_i$ are jointly independent by (9). Using Hölder between colors, $g(x)\le dx$, $g(x)\ge dx-2Bd x^2$, and $e^{-y}\le1-y+y^2/2$ for $y\ge0$, gives
$$
 \begin{aligned}
 \mathbb E\!\left[\exp(-\sum_i g(\theta U_i))\mid \sigma\right]
 &\le \prod_i(\mathbb E[e^{-5g(\theta U_i)}\mid\sigma])^{1/5}\\
 &\le\exp\{-d\theta(4k-B_\sigma)+O_z(k\theta^2)\}.
 \end{aligned}                                               \tag{13}
$$
The second bound uses the uniform second moments from (9) and $1+x\le e^x$.

For any $r$ prescribed adjacent position pairs, their consecutive-value requirements force each run of pairs to be a monotone interval of consecutive values. Contract the runs, allowing at most $2^r$ orientations. Thus $\mathbb E\binom{B_\sigma}r\le\binom{k-1}r2^r (k-r)!/k!\le 2^r/r!$, for $0\le r\le k-1$. In particular
$\mathbb E e^{d\theta B_\sigma}\le\exp(2(e^{d\theta}-1))$.
Averaging (13) gives an upper bound $\exp(-d\lambda+O_z(E_0))$, since $\theta=O(1)$ and $k\theta=m/k+O(m/k^2)$. Together with (12) this finishes (1).

## 6. The uniqueness endpoint

A unique occurrence requires no single, of conditional probability $(1-W)^m\le e^{-mW}$ for the latter avoidance. Using (13) with $g(x)=x$ gives the upper bound for (2).

For the lower bound we adapt the conditional avoidance argument of the companion *Distinct permutation patterns above the square-root scale*, §4, now forbidding **all** connected alternatives. Assume $m>0$. Given the selected points, for each nonempty set $Y$ of omitted labels let $B_Y$ be the event that some connected map uses exactly these outside labels. Let $p_s'$ denote its conditional probability for $|Y|=s$, $a_s=\binom ms p_s'$. We have $p_1'\ge W$. Put
$$
 B'=m(p_1'-W)+\sum_{s\ge2}s2^s a_s,\qquad
 R=\frac{2a_1+\sum_{s\ge2}s2^s a_s}{m}.
$$
A witness to the singleton excess must be a nonsingle map. By the counting lemma $\mathbb E B'=O(E_0)$; moreover $B'/m\le R\le2W+2B'/m$.

If $m<k$, subtract the expected number of nonsingle connected maps from $\mathbb E(1-W)^m\ge (1-\mathbb E W)^m$. The latter is bounded away from zero and is $\exp(-\lambda+O(m/k^2))$, while the subtraction is $O(E_0)$, so the lower log estimate follows.

For $m\ge k$, the selected-point event $H=\{R\le1/4\}$ has probability $1-O(1/k)$ by (10) and the bound on $\mathbb E B'$. On $H$ take weights $t_Y=(1+4R)p_1'$ at singletons and $t_Y=2^s p_s'$ otherwise. The sum of weights containing any given omitted label is at most $R$ by counting incidences. Events on disjoint label sets are jointly independent of the event on $Y$ in the sense that it is independent of the entire family indexed by subsets of the complement of $Y$. For distinct intersecting sets write $Z\sim Y$. Then
$$
 t_Y\prod_{Z\sim Y}(1-t_Z)\ge t_Y e^{-2s R}\ge p_s'
$$
using $\log(1-u)\ge-2u$ and $\log(1+4u)\ge2u$ on $[0,1/4]$ and $\log2>1/2$. This implies conditional avoidance probability at least $\prod_Y(1-t_Y)$. Indeed induct on the size of a list of avoided events to bound the next conditional event probability by its weight. Conditioning only on the nonneighbors leaves its probability unchanged, and further conditioning on neighbors inflates it by at most the reciprocal product of their $1-t_Z$ by the shorter-list induction. Positive avoidance probabilities follow at each step. This is the asymmetric local lemma argument.

Here $\sum t_Y\le mW+B'+2mR^2$ by $a_1\le mR/2$, and $\sum t_Y^2\le mR^2$. Using $\log(1-u)\ge-u-u^2$ on $[0,1/4]$, conditional avoidance on $H$ is therefore at least $\exp(-mW-B'-3mR^2)$. On $H$, $mR^2\le8mW^2+8(B')^2/m\le8mW^2+2B'$. Jensen restricted to $H$ gives
$$
 \log\Pr(M=1)\ge\log\Pr(H)-\frac{m\,\mathbb E W+O(E_0)}{\Pr(H)}
     \ge-\lambda-O(E_0),
$$
where $1/k\le E_0$ here. Avoidance is precisely uniqueness by (3). This proves (2).

## 7. Large deviations and scope

For $k\ll m\ll k^2$, $\lambda\to\infty$ and $E_0=o(\lambda)$. From (1),
$\lambda^{-1}\log\mathbb E e^{sX}\to e^s-1$ for each real $s$, using $t=s/\log 2$. Exponential Markov bounds on a shrinking neighborhood of each $x\ge0$ give the upper rate $\sup_s(sx-e^s+1)=I(x)$ in the limit of small neighborhoods. More explicitly, for any number below the infimum of $I$ on a closed set, take around each nonnegative point of that set a neighborhood and fixed $s$ with $sy-e^s+1$ above this number throughout the neighborhood. Use a finite subcover on a bounded interval and the bound with $s=1$ beyond a sufficiently large interval. Negative values are impossible. This gives the closed-set upper bound.

For any $x>0$ tilt by $e^{sX}$ with $s=\log x$. Under this law $X/\lambda$ concentrates at $x$, since Markov at small positive and negative increments $u$ uses log-moments per $\lambda$ tending to $x(e^u-1)$, with derivative $x$ at zero. Undoing the tilt on $|X/\lambda-x|<\delta$ gives the lower rate $-I(x)-|s|\delta$ or better. Send $\delta$ to zero inside the open set. At zero (2) gives the bound directly. This proves the stated principle, with the usual empty-infimum convention.

The proportional-mask Poisson approximation in *How often does a random permutation pattern recur?* and the run method in *Rare multiplicities and the first correction to the number of distinct permutation patterns* motivate the counting lemma. Our connection between the reciprocal moment and distinct patterns also recovers the sparse mean theorem above by a different upper-bound argument. No uniformity in $t\to\pm\infty$, host-conditional deviation law or fixed positive $m/k^2$ limit is asserted.

Related work: [uniform random hosts](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md), [Fokuoh's thesis](https://dc.etsu.edu/etd/3461/), [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557), [He and Kwan](https://arxiv.org/abs/1911.12878), and [Borrás-Serrano et al., v1 §4](https://arxiv.org/pdf/2601.13194v1#page=20) (subsequently [withdrawn](https://arxiv.org/abs/2601.13194); no bounds used). Searches on 2026-12-12 for random pattern occurrence counts, repeated patterns, distinct subpermutations, multiplicity, sparse sampling and large deviations did not locate the same growing sampled-pattern law. This is not a priority claim.

Run python3 -I -B verify.py and compare replay.txt for finite diagnostics, not numerical evidence in place of the proof.

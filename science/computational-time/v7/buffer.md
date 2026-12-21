# A uniform comparison to the actual speed

**Candidate theorem.** Let $L=\log(1/p)$, $T=np$. Write $H_n$ for the maximum number of edges in any path in the independent forward-edge graph on $1,\ldots,n$, and $R_n$ for the same maximum starting at 1. Couple the two by using the very same graph. Write $C(p)$ for the limiting length per vertex, as in [the fixed-$p$ law](https://arxiv.org/pdf/1610.04043#page=2). We propose, uniformly for $T\ge L^2$ and $p$ sufficiently small,
$$
 \begin{aligned}
    \|H_n-R_n-L\|_2 &\le C\log L,\\
    |\mathbb E H_n-n C(p)-L|+|\mathbb E R_n-n C(p)|&\le C\log L .
 \end{aligned}                                                       \tag{1}
$$
The subscript 2 denotes the root mean square. In particular these errors do not grow with the horizon. There is also a candidate variance bound
$$
                \operatorname{Var}(H_n)+\operatorname{Var}(R_n)
                \le C(1+np/L^3)(\log L)^2 .                         \tag{2}
$$
For (1) we use just the elementary [walk estimates](kernel.md), the elementary Poisson construction in [the forest note](forest.md), and the fixed-$p$ law. For (2) we also use the proposed [free lower bound](free-lower.md) and [free upper bound](free-upper.md) only on an interval of length comparable to $L^3/p$. Thus (2) is conditional on the more involved path estimates in those arguments.

The central estimate is approximate additivity with an explicit interface cost. All blocks below are consecutive. An interval of order $L^2/p$ vertices will serve as a buffer, separating two arbitrary external pieces of the graph.

## 1. Connecting two sets through a buffer

Fix $K=\lfloor1/p\rfloor$. Take $1\le k,l\le K$ prescribed start and end sites, respectively, before and after a buffer of $m$ vertices. Only the intermediate vertices of a path belong to the buffer. Take $t=mp\in[L^2/10,L^2]$. With failure probability $O(L^{-16})$ there exists such a path from the start set to the end set with at least
$$
           \mathrm e t-L+\log k+\log l-C\log L                       \tag{3}
$$
edges. This is uniform in both set sizes. All tested edges have at least one end inside the buffer.

Work first with Poisson vertices of rate $1/p$ over time $t$. We will use the following growth estimate. Given $r$ reached vertices, all assigned at least some common depth, a fresh interval of duration 32 contains a Poisson number of additional vertices reached at that depth or higher, of mean
$$
                  32(1-(1-p)^r)/p\ge16\min(r,1/p).
$$
This follows by looking at incoming edges from just the $r$ vertices. Thus while $r\le1/p$ the set can at least double, retaining earlier sites, with conditional probability at least $3/4$ per interval by a Poisson lower-tail bound. Once $r\ge1/p$, a fresh interval of duration $100\log L$ provides at least $40(\log L)/p$ new such vertices except with probability at most $\exp(-c(\log L)/p)$. In particular multiplying an initial count by any fixed power of $L$, up to the threshold $1/p$, costs only $C\log L$ time with failure $O(L^{-25})$. This follows by taking a sufficiently large constant times $\log L$ successive attempts and comparing the successes to a binomial variable. Counts and target sizes are rounded to integers as needed.

Take
$$
     w=L-200\log L,\quad
     x=\max(1,\min(w-2,\log k)),\quad
     y=\max(1,\min(w-2,L-\log l)).
$$
In particular $e^x\le \mathrm e k$ and $e^y\ge c/(pl L^{200})$. Use an initial period of duration $H_1=C_1\log L$ to reach $M=\lceil L^{40} e^x\rceil$ eligible vertices counting the initial $k$, retaining any $M$ of them. This is possible with the stated growth estimate because $M\ll1/p$. Reserve $H_2=C_2\log L$ time at the end for a second growth step. Begin the middle period at time $H_1$ irrespective of the time at which the seeds were obtained. Let $s=t-H_1-H_2$ and put
$$
                        j=\lfloor\mathrm e s+x-y-1\rfloor.
$$
This is between two fixed positive multiples of $w^2$. Search from the $M$ seeds, ignoring earlier length, for generation-$j$ paths with
$$
         U_i=x+\mathrm e X_i-i\in[0,w],\qquad U_j\in[y,y+1],
$$
where $X_i$ is elapsed time in the middle period. By the definition of $j$ all such endpoints are reached by $s$.

First take $M$ independent rate-one birth trees with the indicated corridor, before competition. Let $Z$ count qualifying endpoints from one seed. By the exponential walk identity, a path from $x$ to $u$ carries mean measure $e^{u-x}$ times the corresponding centered exponential-minus-one walk law. We have
$$
        \mathbb E Z\ge c e^{y-x} L^{-3},\qquad
        \mathbb E Z^2\le C L^2 e^{2y-x}.                            \tag{4}
$$
For the first estimate the probability of the walk restriction is at least $c w^{-3}$. To see the uniformity in $x,y$, use [Section 2 of the walk estimates](kernel.md). At every initial position in $[1,w-1]$, after any fixed positive multiple of $w^2$ steps the surviving mass in a central interval $[\delta w,(1-\delta)w]$ is at least $c/w$. In that proof the lower bound on the integral of $g_0$ is of order at least $g_0(x)$, while the two end regions contribute at most $C\delta g_1(x)\le C'\delta g_0(x)$ on this range. The same bound holds in reverse from each point in $[y,y+1]$. A short central bridge has density at least $c'/w$ between those central regions by the gamma bridge estimate there. Integrating yields the bound.

For the second estimate sum over the generation $i$ of the last common ancestor. Its expected measure at $u$ is $e^{u-x}$ times a subprobability measure. The expected count of admissible descendants is at most $e^{y+1-u}$ by the path identity. Square this latter bound for two distinct branches by the Poisson second factorial moment at the split. This also covers the diagonal at $i=j$, since the terminal indicator equals its square. Use $u\ge0$ and sum $j+1=O(L^2)$ terms. This proves (4).

By independence and Chebyshev's inequality, except with probability $O(L^8 e^x/M)=O(L^{-32})$, the full forest has at least $c L^{37}e^y$ qualifying endpoints. To retain distinct graph vertices use the ranked thinning in [Section 1 of the forest note](forest.md). The same construction works with initial coordinate $x$ and slope $\mathrm e$ in the present convention. At time $X$ a parent eligible for a depth-$i$ child must have been born already. If it outranks that child's parent, it has generation at least $i-1$. The full number of such possible parents is bounded by the count at generations at least $i-1$ through time $(i+w-x)/\mathrm e$. Even without the corridor its expectation is at most
$$
           M\sum_{a\ge i-1}\exp(i+w-x-a)\le C M e^{w-x},
$$
using $z^a/a!\le\exp(\mathrm e z-a)$. The sum of these population bounds through generation $j$, multiplied by $p$, has expectation at most $C L^2 M p e^{w-x}=O(L^{-158})$. With failure at most $O(L^{-128})$ this sum times $p$ is therefore at most $L^{-30}$.

Conditional on the full forest on this event, each qualifying path loses its mark with probability at most $L^{-30}$ by a union bound on its first failed mark. Thus the expected lost fraction is at most $L^{-30}$, without any assumption of independence among paths. Markov's inequality keeps at least half the endpoints except with probability at most $2L^{-30}$. The marked arrivals give distinct graph vertices. The graph can only have additional paths. Independence of the external untested edges holds because the construction up to this deterministic deadline uses only internal arrivals and past edges.

In the final growth period we therefore start with at least $c L^{37}e^y\ge c/(pl L^{163})$ reached sites. Grow to at least $40\log L/(pl)$ sites. This takes at most a fixed polynomial multiplication and, if needed, the extra saturated growth interval described above. At least one final edge to the $l$ prescribed sites exists except with probability at most $\exp(-40\log L)$. The path contains at least $j$ edges, and $x-y\ge\log k+\log l-L-O(\log L)$. This proves (3) in Poisson time. The failure event is decreasing in the number of buffer vertices. A Poisson variable of mean $m$ is at most $m$ with probability at least $1/3$ for large $m$, so the fixed-count cost is at most three times the Poisson failure probability.

We also need a crude fallback. For any one specified start and one end the chance of **no** route through the buffer is at most $C e^{-cL^2}$. Indeed in the first half use order $L^2$ of the doubling attempts to reach $1/p$ sites. Only $O(L)$ successful attempts are needed. In the second half at least $c L^2/p$ new vertices are reached except with probability $e^{-c'L^2/p}$. Connecting to the one end fails with probability at most $e^{-cL^2}$. Apply the same count comparison as above.

## 2. Arbitrary surrounding graphs

Condition on a graph to the left of the buffer and one to the right, exposing just their internal edges. The two outside graphs may be empty. In the free-start problem let $a_i$ be the best length ending at each left site and $b_j$ the best length starting at each right site. Pad both lists with $K$ zeros. The zeros allow the respective endpoint to be chosen inside the buffer. We also consider the rooted case when the left graph consists just of the compulsory root. Then the left list is the single zero with no padding. The right end is always free.

For a list $a$ define its score, with coordinates ordered from largest to smallest, by
$$
       V(a)=\max_{1\le k\le\min(K,|a|)}(a_{(k)}+\log k).
$$
Let $Y$ be the optimum over the whole graph for the chosen start rule. Conditionally on the two outside graphs,
$$
 \left\|Y-\left(\mathrm e t-L+V(a)+V(b)\right)\right\|_2
                             \le C\log L .                         \tag{5}
$$

**Upper estimate.** Write $B=\mathrm e t-L+V(a)+V(b)$. A path not entering the buffer has length at most $\max a+\max b+1<B$ for large $L$. For a path using $r\ge1$ buffer sites keep each external endpoint adjacent to the buffer if its score ranks among the first $K$ actual entries. Otherwise forget that endpoint and the requirement for its edge. For a forgotten side use the upper allowance $V(a)-\log K$ or $V(b)-\log K$ for the external length. This is nonnegative by padding, so it covers paths starting or ending in the buffer too. The compulsory root is always kept. Break ties by putting real vertices before zeros added by padding.

For any choices of kept vertices and forgotten sides let $a',b'$ be their lengths or allowances and $u$ be the number of forgotten sides. The expected number of the remaining witnesses through $r$ buffer sites is at most
$$
        {m\choose r}p^{r+1-u}\le p^{1-u}e^{\mathrm e t-r}.
$$
If $Y>B+z$ the original path needs $r+1+a'+b'>B+z$. Summing this geometric bound in $r$ and then in endpoint choices gives
$$
                  \Pr(Y>B+z)\le C(1+L)^2 e^{-z}.
$$
Indeed $\sum_{k\le K}\exp(a_{(k)}-V(a))\le1+\log K$ and the forgotten option costs $p^{-1}/K=O(1)$ on each side. Integrating this tail, cut off at one, bounds the root mean square of the positive part by $C\log L$.

**Lower estimate.** Take the top $k,l$ entries achieving $V(a),V(b)$. For padding zeros use fictitious sites with independent edges into or from the buffer. Applying (3) and appending the exterior paths gives $Y\ge B-C\log L$ except with probability $O(L^{-16})$. Removing a fictitious endpoint loses at most one edge per side.

On this exceptional event a deficit depending on the size of the exterior graphs would be unacceptable. When both sides are nonempty, fix actual maximizers for the left and right lengths. By the crude fallback a route through the buffer between these two vertices exists except with probability $Ce^{-cL^2}$. If it exists the deficit is at most $C L^2$ because $V(a)-\max a$ and $V(b)-\max b$ are at most $L$. If it fails, take the left maximizing endpoint and try direct edges to successive vertices of a longest right path in order. These edges were never used for the buffer tests. The loss below $\max a+\max b$ is bounded by the number of failures before a geometric success of probability $p$, extending with fresh trials if the entire path fails. In that last case simply end at the left maximizer. The geometric second moment is $O(p^{-2})$, multiplied here by $O(e^{-c L^2})$. When one side is empty the other is available without connection and the deficit is always at most $C L^2$. These comparisons give (5) with constants independent of the two outside graphs.

## 3. From conditional scores to means

Set $m_0=\lfloor L^2/(5p)\rfloor$. Consider two adjacent blocks of sizes $u,v\ge m_0$. Separate their outer portions by the final $m_0$ sites of the first block and the initial $m_0$ of the second. Let $H'_v$ be the free height of the second block. Apply (5) to the double buffer in the full graph and to the single buffers in their respective blocks. The score on an empty free side is $\log K=L+O(p)$. Subtract the three expressions and use the triangle inequality in mean square to obtain
$$
              \|H_{u+v}-H_u-H'_v+L\|_2\le C\log L.                 \tag{6}
$$
The same outer scores occur on both sides of the comparison, and $H_u,H'_v$ are independent. For $n\ge m_0+1$ use a single buffer of size $m_0$ immediately after vertex one. With the left graph consisting of that vertex, its score changes from $\log K$ to zero when the root is compulsory. Subtracting the two instances of (5) gives the first bound of (1).

Put $a(n)=\mathbb E H_n-L$. From (6), $|a(u+v)-a(u)-a(v)|\le C\log L$. Iteration at a fixed $n\ge m_0$ and division by the number of copies yields $|a(n)-n C(p)|\le C\log L$ since $H_j/j$ is bounded and tends almost surely to $C(p)$ at fixed $p$. This and the first part of (1) give the remaining mean bounds. These arguments never replace the actual speed by a truncated series.

## 4. A variance consequence

For $L^2\le np\le 3L^3$ the [free upper tail](free-upper.md) gives a bounded second moment above $v_0 T+L-3\log L$. The [fixed free lower argument](free-lower.md) gives a bounded second moment below it. Explicitly the loss by stage $s$ is at most $C s$ on success, with failure $O(e^{-4s})$ up to $s=\lceil6\log L\rceil$. The squared worst loss on final failure is $O(L^6)$ times $O(L^{-24})$. The same comparison with a Poisson count at most $n$ transfers this squared shortfall. Hence the standard deviation $\sigma(n)$ of $H_n$ is bounded on that range.

By (6) and independence,
$$
             \sigma(u+v)\le\sqrt{\sigma(u)^2+\sigma(v)^2}
                                           +C\log L .
$$
For larger horizons repeatedly halve into nearly equal blocks. Take depth $d=\lfloor\log_2(np/L^3)\rfloor$ so that the final blocks have clock lengths in $[L^3-p,2L^3+p]$. At each level use the largest standard deviation of any block at that level. Summing the resulting geometric series gives $\sigma(n)\le C2^{d/2}\log L$. The rooted standard deviation is at most $\sigma(n)+C\log L$ by (1). This proves (2). This argument does not identify a limiting variance coefficient.

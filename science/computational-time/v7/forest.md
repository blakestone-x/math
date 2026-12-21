# Keeping the fastest paths when different parents compete

**Candidate lower bound.** For each forward pair of vertices in $1,\ldots,n$ put an edge independently with probability $p$. Write $R_n$ for the maximum length in edges from 1. Let
$$
 L=\log(1/p),\quad W=L+3\log L,\quad \kappa=\pi^2/2,\quad
 b_0=\exp(\kappa/W^2),\quad v_0=\mathrm e/b_0,\quad T=np.
$$
For large $L$ and every $T\ge L^2$ we propose
$$
        \mathbb E[(v_0 T-3\log L-R_n)_+]\le C(1+T/L^3).           \tag{1}
$$
Here and below $C,c>0$ may change. This lower bound and [the record upper bound](records.md) give a third-order expansion of the infinite-volume speed. The sharper [upper bound at a fixed horizon](terminal-upper.md) retains the same $3\log L$ centering in (1).

The argument has two parts. First, test only paths confined to an interval of width $w$ in a suitable coordinate. A collision with a better parent costs only order $p e^w/w^3$ after summing over all possible times and competing families. Second, allow a long block to end at any of many acceptable generations. This avoids paying a terminal penalty at every restart. Only the final unfinished block has to meet a prescribed deadline.

## 1. A forest and the graph

Consider Poisson vertices of rate $1/p$ on the positive time axis and a distinguished root at zero. Thin forward edges independently with probability $p$. The order of the first $n-1$ arrivals after the root gives the required finite graph. First work at a deterministic time horizon. We may start a search from $M$ previously reached vertices, all at or before a reference time called zero, using fresh edges and future vertices. Ignore their depth gains and label all $M$ as generation zero. All later times are measured from this common reference.

Take $w\to\infty$, $\gamma=\kappa/w^2$, $b=e^\gamma$. Grow $M$ independent trees from the seeds. Each individual has its own rate-one Poisson process of births forever. For generation $i$ at time $t$ use coordinate
$$
                         x=\mathrm e t/b-i.
$$
If a birth has coordinate outside $[0,w]$, discard it and all its descendants, even if they would later reenter. The remaining forest is called full, before a second thinning below. It is finite on bounded time intervals since its expected population by time $t$ is at most $M e^t$.

Mark the seeds. At a birth time $t$, consider the marked individuals eligible to have a child at that instant, meaning the child's coordinate would be in $[0,w]$. Rank them by decreasing generation, breaking ties by a fixed rule. A full birth from a marked eligible parent of rank $r$ is marked with probability $(1-p)^{r-1}$, independently using a new uniform. No other birth receives a mark.

The marked tree is realizable as a family of actual paths in the Poisson graph. At each graph arrival inspect the edges from eligible marked vertices, assign the new vertex to the first successful parent, or leave it unused. With $m$ eligible parents the transition rate at rank $r$ is $(1-p)^{r-1}$ and the unused rate is $(1-p)^m/p$. These rates agree with the thinned forest on adding unused arrivals. Eligibility can vary continuously in time between changes of the marked state. On that interval it is a deterministic function of the state and the current time. Thinning each active Poisson process and superposing the unused rate gives the same waiting law and next-parent probabilities. Iteration gives the coupling. The labels describe the particular paths retained by this procedure. The graph may have longer paths.

## 2. Two targets in a single full tree

Use the [strip kernel estimates](kernel.md). Write $D(x)=1+\min(x,w-x)$, $f_i=(1+\min(i,w^2))^{-3/2}$, and $K_i$ for the exponential-minus-one walk killed outside $[0,w]$, multiplied by $e^{\gamma i}$. For $i\ge1$ its density satisfies
$$
      K_i(x,y)\le C D(x)D(y) f_i,\qquad
      K_i(x,y)\le C D(x)D(y)w^{-3}\quad (|x-y|\ge w/4).             \tag{2}
$$
For the increasing direction only $x\le w/4,\ y\ge w/2$ is needed. The same proof works for any fixed separation by placing the two stopping levels at the trisection points. Take $K_0(x,dy)=\delta_x(dy)$. Take $N=\lfloor5w^3\rfloor$ and allow kernel sums through $6w^3$, so
$$
              \sum_{i=0}^N K_i(x,dy)\le\delta_x(dy)+C D(x)D(y)\,dy.
                                                                    \tag{3}
$$
A tree path of $i$ steps from $x$ has expected endpoint measure $e^{y-x}K_i(x,dy)$. Indeed the offspring time measure is $(b/\mathrm e)\mathbf1_{\{y\ge x-1\}}dy$, equal to $e^{y-x}K_1(x,dy)$.

We use either of two target counts $Z$ in a full tree. All restrictions refer to paths from its seed.

1. **Window.** Take any set $\mathcal J$ of generations in $[w^3/2,4w^3]$. Count all individuals at these generations with coordinate in $[0,1]$.
2. **Deadline.** Take one generation $h$ with $2w^2\le h\le 5w^3$. Put $a=3\log w$, $m=\lfloor w^2\rfloor$. On the last $m$ steps require every new coordinate to be in $[a,w]$. Count endpoints in $[a+1/2,a+1]$.

In both cases $\mathbb E Z^2\le C$. The first moments satisfy
$$
     c|\mathcal J|/w^3\le \mathbb E Z\le C\quad\text{or}\quad
                   c\le\mathbb E Z\le C,                          \tag{4}
$$
respectively. For the window use (2) and (7) of the kernel note. For the deadline use the raised floor in that note, (10) and the paragraph following it. The endpoint factor $e^a=w^3$ cancels the order $w^{-3}$ density.

Here are details of the moment bounds. Given a prefix ending at index $i$, position $y$, let $B_i(y)$ be the expected number of completions including the individual itself if applicable, disregarding restrictions on the earlier prefix. Use zero past a fixed deadline or if the current point itself is inadmissible. In the window case (3) gives $B_i(y)\le C e^{-y}D(y)$. For ordered pairs of endpoints use their last common ancestor. For distinct outgoing branches the second factorial measure of Poisson births is a product, hence the contribution from an ancestor is bounded by $B_i(y)^2$. Include pairs where one endpoint is that ancestor and the diagonal as well. In fact if $B_i=d+m'$ where $d\in\{0,1\}$ tests the ancestor itself and $m'$ counts expected later hits, the bound is $d+2dm'+(m')^2=B_i^2$. Integrating against the ancestor means and using (3) bounds the second moment by a constant plus $C\int_0^w e^{-y}D(y)^3dy$.

For the deadline count, when $h-i\ge m/2$,
$$
                       B_i(y)\le C e^{-y}D(y).                    \tag{5}
$$
Reserve a fixed fraction of $w^2$ steps at the start and at the end of the suffix and another such piece for density smoothing. The final piece lies entirely above the raised floor. Equation (2) with the final wall adjustment of the kernel note gives the bound after multiplying by $e^{a+1-y}$. The common-ancestor sum in this range is bounded as for the window. For $h-i<m/2$, an admissible prefix ends at $y\ge a$ and has expected density at most $Ce^y(1+y-a)w^{-3}$, since at least $m/2$ final steps have raised floor. The suffix lies in the narrower interval, so
$$
                  B_i(y)\le C e^{a-y}(1+y-a) f_{h-i}
$$
including $i=h$. Combining these bounds gives at most $C f_{h-i}^2$ per index by $e^a=w^3$, proving the claim.

An important supplementary estimate for **both** targets is
$$
 B_i(y)\le C e^{-y}
 \begin{cases}
    D(y), & y\ge w/2,\\
    w^3(1+w)^2, & y<w/2 .
 \end{cases}                                                     \tag{6}
$$
Only the short deadline suffix at a high starting point needs explanation. It travels from $y\ge w/2$ to $[a+1/2,a+1]$ in $[a,w]$. Apply the decreasing-direction estimate (11) of the kernel note, with separation at least a fixed fraction of the width. Again $e^a$ cancels $w^{-3}$. If the prefix violates a target restriction its actual contribution is zero.

## 3. Bounding the cost of competition

We claim that over $M$ trees the expected number of target individuals lost by the second thinning is at most
$$
                             C M^2 p e^w/w^3 .                    \tag{7}
$$
For each target path consider the first failed mark. Conditional on the full forest, the chance of a first failure at step $i$ is bounded by $p$ times the number of other possible earlier-ranked parents in the full forest. This uses a fresh uniform before which the past marks are known. A competitor at generation $r$ with coordinate $z$ must have been born before the proposed child at generation $i$ and coordinate $y$, and must have generation at least $i-1$. Thus
$$
                      -1\le r-i\le y-z.                          \tag{8}
$$
We can drop all other eligibility restrictions. For a given $i$-child its own descendants cannot compete, and of its ancestors only its parent meets the generation test. The parent itself is excluded. No competitor has generation greater than $N$ if $i\le4w^3$ for large $w$. For deadline tests up to $5w^3$ simply extend competitor and kernel sums to $6w^3$, which changes constants only.

Fix the last common ancestor of the proposed child and competitor at generation $k$ with coordinate $x$. Write $u=i-k$ and $v=r-k$, both positive for branches in the same tree. For different trees take $k=0,x=0$, and allow $v=0$ for another seed. The case $v=0$ requires $i=1$ and contributes at most $C M^2p$ by (4). For positive $u,v$, the expected loss divided by $p$ is bounded after summation by the integrals of
$$
   e^{y+z-x} K_k(0,dx)K_u(x,y)K_v(x,z) B_{k+u}(y)\,dy\,dz .       \tag{9}
$$
In different trees the first kernel is the point mass at zero. In the same tree Poisson factorial moments at the split justify the product. Continuing the selected child to its target uses descendants independent of the other branch. We have discarded restrictions where doing so increases the bound.

First consider $x\le w/4,\ y\ge w/2$. By (6) the exponential factor becomes $C e^{z-x}$ times $D(y)$. For each $v$, (8) allows at most $2+y-z$ positive indices $u$ when $z\le y+1$ and none otherwise. Bound $K_u$ by the off-diagonal estimate in (2). Sum the other two kernels by (3). The resulting cost for one pair of trees, apart from $p$, is bounded by
$$
 \frac{C}{w^3}\int_{[0,w]}e^{-x}D(x)^2
       [\delta_0(dx)+D(x)dx]\,
       \int_0^w\int_0^{\min(w,y+1)}e^z(2+y-z)D(y)^2D(z)\,dz\,dy .
$$
The first integral is bounded. In the second put $s=w-y$, $t=w-z$. The domain has $0\le s\le t+1$. After taking out $e^w$ the integrand is at most $e^{-t}$ times a polynomial in $1+t$, so the cost is $O(e^w/w^3)$. For $x>w/4$ or $y<w/2$ use the crude polynomial part of (6) and (3). The remaining exponential $e^{z-x}$ is at most $e^{3w/4+1}$ by (8), which absorbs all polynomial losses. This proves (7).

The gain of $w^{-3}$ comes from a crossing between opposite sides of the strip. The time ordering in (8) allows us to use a supremum over one transition time while summing the other. Bounding the number of possible competitors by the total number of births loses this factor.

## 4. From full-tree trials to graph success

Combining (4), the second moments and Cauchy–Schwarz gives full-tree success probability at least $c(|\mathcal J|/w^3)^2$ for a window, and at least $c$ for a deadline. Full trees are independent. An unsuccessful marked forest therefore has probability at most
$$
               \exp(-c M\eta^2)+CM^2 p e^w/w^3,                  \tag{10}
$$
where $\eta=|\mathcal J|/w^3$ or $\eta=1$, respectively. We can obtain $M$ seeds by reserving $H=2M$ time units and using the first $M$ new vertices directly reached from the current tip. There are Poisson$(2M)$ successes, so this adds at most $e^{-c M}$ failure probability. Begin the forest at time $H$, whether or not all seeds were obtained early. This is a statement about existence of graph paths. Different parameter choices may be tested on the same graph. We will use only their marginal failure bounds.

For integer $s=1,\ldots,S=\lceil D_0\log L\rceil$, with $D_0$ a sufficiently large fixed constant, take
$$
                       w_s=W-s,\qquad b_s=\exp(\kappa/w_s^2).
$$
Uniformly over these choices,
$$
 p e^{w_s}/w_s^3\le C e^{-s},\qquad 0\le b_s-b_0\le C s/L^3.       \tag{11}
$$
Below, polynomial multiples of $e^{-s}$ can be bounded by $C e^{-c s}$ with fixed $c>0$. The constants for the kernel estimates are uniform once all $w_s/L$ are sufficiently close to one. Choose $D_0$ after fixing $c$ and then $L$ sufficiently large.

## 5. A terminal interval

Let $R(t)$ denote the rooted graph height by deterministic Poisson time $t$. For $0.95L^2\le t\le1.4L^3$ we show
$$
                    \mathbb E[(v_0t-3\log L-R(t))_+]\le C.        \tag{12}
$$
At level $s$ take $M=s$ seeds, $H=2s$ and deadline generation
$$
        h=\left\lfloor\frac{\mathrm e(t-H)}{b_s}
                         -3\log w_s-1\right\rfloor .
$$
It lies between $2w_s^2$ and $5w_s^3$ throughout this range for large $L$. The terminal restriction puts the endpoint by time $t$. The difference $v_0t-3\log L-h$ is at most $C(1+s)$ by (11). Failure is at most $C e^{-c s}$ by (10) and the seed bound. Sum the tails up to level $S$ and use the trivial bound $O(L^3)$ on failure there. This gives (12).

## 6. A block with no terminal logarithmic charge

A block starts from a reached tip with fresh future. It will last between $0.4L^3$ and $0.8L^3$. Divide this range of possible stopping times into consecutive windows indexed by $1\le s\le S$, with lengths $0.4L^3/[s(s+1)]$, starting at $0.4L^3$. Leave the unused end of the range for the failure case.

At stage $s$ test $M=s^6$ seeds from time $[0,H]$ with $H=2M$ measured from the **start of the block**, and use width $w_s$. For the window target take all integers $h$ such that
$$
       [H+b_s h/\mathrm e,\ H+b_s(h+1)/\mathrm e]
                \ \subseteq\ \text{the stage's time window}.
$$
These generations lie in $[w_s^3/2,4w_s^3]$ and number at least $c w_s^3/s^2$. By (10) and (11), stage failure has probability at most $C e^{-c s}$. The test means existence of a path from one of those seeds satisfying the coordinate constraints in the graph itself. It can be decided at each new arrival using only information through that arrival, for example by keeping all admissible generation labels at each vertex.

Stop at the first qualifying endpoint in its own stage window and take its path. On total failure stop at $0.8L^3$ and retain the starting tip. Write $\tau$ for the time spent and $G$ for the added length. On success at stage $s$ we have $G\ge h$ and
$$
                 v_0\tau-G\le C(1+s^6)
$$
by (11). For $s>1$ reaching the stage implies failure of the previous test on the same graph. No conditional independence of overlapping tests is assumed. Total failure is bounded by failure of the final test. The exponential bounds give
$$
                     \mathbb E[(v_0\tau-G)_+]\le C .              \tag{13}
$$
The polynomial cost of paying for seeds in a late window is summable. An arbitrary endpoint in a window works because the hit is required to have coordinate in $[0,1]$, so its actual arrival time determines its guaranteed length to constant accuracy apart from the stage cost.

## 7. Concatenation and a fixed count

While remaining time exceeds $1.4L^3$, use the block of Section 6. At a stopping time the future Poisson process and all edges into new vertices are fresh. This follows by exposing marks only upon arrival of their heads and using independent Poisson increments, or the strong Markov property. It applies also on total failure, where a new test uses the old tip. No future information is used to choose that tip. Each block costs at least $0.4L^3$, and the residual time at the last stop is at least $0.6L^3$ when any block was used. Finish with (12) conditional on the remaining horizon. The path pieces concatenate, so (12) and (13) give
$$
           \mathbb E[(v_0t-3\log L-R(t))_+]\le C(1+t/L^3)
                    \qquad(t\ge0.95L^2).
$$

For $T=np\ge L^2$ take $t=T(1-L^{-3})$. The Poisson number of arrivals by $t$ is at most $n-1$ with probability at least one half for all sufficiently large $L$ by Chebyshev, since $n/L^6\to\infty$ uniformly. Use a common infinite graph independent of the count. On that event its rooted height at $n$ vertices dominates $R(t)$. Multiply the fixed-count expected shortfall at the threshold $v_0t-3\log L$ by the probability of the event, then apply the preceding bound. Replacing $t$ by $T$ costs $O(T/L^3)$. This proves (1).

The power three in $W=L+3\log L$ enters twice. The strip-crossing estimate controls conflicts at that width. Allowing order $L^3$ possible endpoints lets the path renew without paying $3\log L$ at each block. An argument that insists on a predetermined endpoint generation in every block would lose the precision needed for the third term.

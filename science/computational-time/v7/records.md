# A third-order upper bound by descending records

**Candidate theorem.** On the ordered vertices $1,2,\ldots$, keep each forward edge independently with probability $p$. Let $R_n,H_n$ count edges in the longest paths through the first $n$ vertices with start respectively fixed at one and free. Denote the almost sure limit of $H_n/n$ at fixed $p$ by $C(p)$. Put $L=\log(1/p)$ and $\kappa=\pi^2/2$. For sufficiently large $L$,
$$
         \frac{C(p)}{\mathrm e p}
          \le 1-\frac{\kappa}{(L+3\log L)^2}+O(L^{-3})
          =1-\frac{\kappa}{L^2}
              +\frac{3\pi^2\log L}{L^3}+O(L^{-3}).                 \tag{1}
$$
More precisely there are absolute constants $c,K,D>0$ such that with
$$
           v=\mathrm e\left(1-\frac{\kappa}{(L+3\log L)^2}
                                    +\frac{D}{L^3}\right)
$$
and every $z\ge0$,
$$
 \Pr(\exists n\ge1:\ R_n>v p n+z)\le K e^{-cz},
 \qquad
 \Pr(\exists n\ge1:\ H_n>v p n+z)\le K p^{-1}e^{-cz}.              \tag{2}
$$
The constants in (2) are uniform in the number of vertices.

The fixed-$p$ speed law is recorded in [Mallein and Ramassamy, equation (1.1)](https://arxiv.org/pdf/1610.04043#page=2). In [the same paper, Theorem 1.6 and the paragraph immediately before Remark 1.7](https://arxiv.org/pdf/1610.04043#page=6), the authors establish the second term and predict the third under additional assumptions. Equation (1) is an upper bound at their predicted coefficient. A matching lower bound requires a separate argument.

The mechanism here is that a path can take many small downward steps without making a new minimum. We split a path at new minima. Most such segments can be charged in full. For the others we retain only the last vertex above a barrier and the segment's remaining steps. Discarding all routes to that vertex is what makes the counting estimate finite at the required scale.

## 1. A walk trapped between two barriers

Let $S_i$ have independent increments with the law of a rate-one exponential minus one and $S_0=0$. For $W$ sufficiently large and $x=0$ or $W<x<W+1$ define
$$
 B_d(x)=\{0\le x+S_i\le W\ (1\le i<d),\quad x+S_d<0\}.
$$
For $d>W^2$ we will use
$$
     \Pr(B_d(x))\le K_0 W^{-3}
                  \exp\big[-(\kappa/W^2-D_0/W^3)d\big]             \tag{3}
$$
with absolute $K_0,D_0$. For fixed $x$ the events $B_d(x)$ are disjoint.

Here is a direct kernel calculation. For either sign of the walk, the probability of staying below $a\ge0$ for $m$ steps is at most $K_1(1+a)/\sqrt m$. Indeed stop the signed walk $Y$ when it exits $[-\sqrt m,a]$, or at $m$ if earlier. On each exit side the conditional overshoot is bounded by one or is a rate-one exponential. Stopping $Y$ gives a lower-exit probability at most $(a+1)/(\sqrt m+a+1)$. Stopping $(\sqrt m+Y_i)(a-Y_i)+i$ bounds the mean stopping time by $\sqrt m\,a+\sqrt m+a+2$ since the product has expected negative part at most $\sqrt m+a+2$. Divide by $m$ for the probability of no exit.

Let $P$ be the walk kernel killed on leaving $[0,W]$, and put
$$
  r=\frac{\pi}{W+2},\quad t=1-r\cot r,\quad
  g(y)=e^{ty}\sin(r(y+1)),\quad \lambda=e^{-t}\frac{\sin r}{r}.
$$
Then $Pg\le\lambda g$. The unrestricted identity follows from $e^{-t-\mathrm i r}/(1-t-\mathrm i r)=\lambda$. The excluded contribution from $[-1,0)$ is nonnegative. The contribution from $(W,\infty)$ is zero because
$$
 \int_W^\infty e^{-(1-t)u}\sin(r(u+1))\,du
 =\frac{e^{-(1-t)W}}{(1-t)^2+r^2}
    ((1-t)\sin(r(W+1))+r\cos(r(W+1)))=0.
$$
The nearer-boundary estimate above for $m=\lceil W^2\rceil$ gives $P^m1\le K_2g$. Iteration on $g$, together with $\lambda^{-m}=O(1)$ and $\sup g=O(1)$, gives $P^\ell1\le K_3\lambda^\ell$ for all $\ell\ge0$. Expansion of $-\log\lambda=\kappa/(W+2)^2+O(W^{-4})$ gives the rate in (3) after choosing $D_0$ large enough.

To finish (3), reserve the first $a=\lfloor W^2/4\rfloor$ steps, the last $a$ steps and $a$ free steps just before those last ones. The first reserve has probability at most $K_4/W$ by the lower barrier at $x=0$ or the upper barrier at $x>W$. On the last reserve the reversed sums $S_d-S_{d-i}$ for $1\le i\le a$ are all negative, costing at most $K_4/W$. Conditional on all increments outside the free reserve, its sum must lie in an interval of length one since the terminal point is in $[-1,0)$. The gamma density bound by Stirling's formula costs another $K_5/W$. Between the first and free reserves impose interval survival over $d-3a$ steps. The bound on $P^{d-3a}1$ costs at most a constant times the claimed exponential. The reversed sums condition uses only the last reserve and all constants are uniform in the stated starts.

## 2. A segment ending at a new minimum

On the positive real line take Poisson vertices of intensity $1/p$, with an extra root at zero. Retain independent forward edges with probability $p$. Fix two positive constants $A,C_0$, to be chosen in that order, and put
$$
 W=L+3\log L+C_0,\quad \gamma=\log b=\kappa/W^2-A/W^3,
 \qquad \beta=1/2,\quad q=W^{-3}.
$$
For a path from the root through times $X_i$ use coordinate $x_i=\mathrm e X_i/b-i$. A segment from one strict descending record to the next has relative coordinates
$$
      y_i=\mathrm e(X_{r+i}-X_r)/b-i,\qquad
       y_0=0,\quad y_i\ge0\ (0<i<h),\quad y_h<0 .
$$
Here $r$ is the starting index and $h$ is the segment length. Assign the weight $\exp(-\beta y_h-qh)$. We upper-bound the expected sum of weights of a collection of witnesses which includes one for every possible segment starting from a fixed inserted vertex. Distinct segments may map to the same witness. A witness retains the endpoint, $h$ and $y_h$, so its weight is well defined.

For any $d$ consecutive retained edges, integrating over successive positive time gaps has measure $\prod_i dz_i$ because the vertex intensity times the edge probability is one. Equivalently it is
$$
             b^d e^{S_d}\,d\Pr,\qquad z_i=(b/\mathrm e)(1+S_i-S_{i-1}),
                                                                    \tag{4}
$$
as seen from the exponential density. These integrations follow from the Poisson factorial moment formula. On a bounded interval this formula follows by conditioning on the Poisson count and using the corresponding falling factorial moment for distinct vertices. Extend to the positive half-line by monotone convergence. Ordering the vertices leaves no permutation factor.

**Type I.** If every intermediate coordinate is at most $W$, keep the full segment. The expected total weight from a fixed start is
$$
       \sum_{h\ge1}e^{(\gamma-q)h}
               \mathbb E[e^{(1-\beta)S_h}\mathbf1_{B_h(0)}].         \tag{5}
$$
For $h\le W^2$ the sum tends as $L\to\infty$ to
$$
        \rho=\sum_{h\ge1}
               \mathbb E[e^{(1-\beta)S_h}\mathbf1_{\{\tau=h\}}]<1,
        \qquad \tau=\inf\{i\ge1:S_i<0\}.
$$
In fact the summands are dominated by $e^\kappa\Pr(\tau=h)$ and converge termwise. The strict inequality follows already on the positive-probability event $S_1<0$. No recurrence theorem is needed. For $h>W^2$, (3) bounds the sum by
$$
        K_0 W^{-3}\sum_{h\ge1}
                  e^{-(A+1-D_0)h/W^3}\le\frac{K_0}{A+1-D_0}         \tag{6}
$$
when $A>D_0$. Fix $A$ sufficiently large that (6) is less than $(1-\rho)/4$.

**Type II.** Otherwise keep the rank $i\ge1$ of the last intermediate point above $W$, that point itself and all $d=h-i\ge1$ subsequent edges and their vertices. Forget the $i-1$ earlier points and all $i$ earlier edges. Relative to the starting vertex the retained point has time $(b/\mathrm e)(x+i)$ for $x>W$ and intensity $(b/\mathrm e)e^L\,dx$. Its next step decreases position by at most one, so only $x\in(W,W+1)$ matters. From there impose $B_d(x)$ on the relative walk. The endpoint position is $x+S_d$. Equations (4) and the segment weight bound the expected total by
$$
 \frac b{\mathrm e}e^L\sum_{i\ge1}e^{-qi}
   \int_W^{W+1}e^{-x}
      \sum_{d\ge1} e^{(\gamma-q)d}
          \mathbb E[e^{(1-\beta)(x+S_d)}\mathbf1_{B_d(x)}]\,dx .   \tag{7}
$$
This counts every possible retained point once per index $i$, regardless of how many routes could lead to it. The inner sum is uniformly bounded. For $d\le W^2$ use the disjointness of the events and $x+S_d<0$. For $d>W^2$ use (6). Since $\sum_{i\ge1}e^{-qi}\le W^3$, expression (7) is at most
$$
                       K_6 W^3 e^{L-W}
                       =K_6(W/L)^3 e^{-C_0}.                        \tag{8}
$$
Choose $C_0$ large and then $L$ large. The sum of (5) and (7) is at most some $\theta<1$ independent of $L$. The balance in (8) accounts for the coefficient three in the width.

## 3. Concatenation and a simultaneous bound

Concatenate $m$ witnesses, starting from the root, with each endpoint used as the next start. Count all such ordered lists with product weights. Their expected total is bounded by $\theta^m$. To verify this, fix segment types and indices. All retained vertices other than shared endpoints are distinct and lie in successive disjoint time intervals. Each shared endpoint is integrated only as the last vertex of its earlier segment. Every required edge is distinct. The Poisson factorial integral therefore separates into the product of the single-segment integrals after translating the time origin at each endpoint. Summing nonnegative terms proves the bound. This does not require independence between witnesses for different possible paths.

For any actual path reaching rank $h$ at time $X_h$ with
$$
                 h>\mu X_h+z,\qquad
                  \mu=\frac{\mathrm e}{b(1-q/\beta)},\qquad z\ge0,
$$
we have $-\beta x_h-qh>(\beta-q)z$. The first index attaining the minimum coordinate through $h$ is a strict descending record, with at least as large a value of $-\beta x_i-qi$. The witnesses of the consecutive records up to this minimum have product weight $\exp(-\beta x_i-qi)$, by telescoping. Summing the expected weights over $m\ge1$ bounds the probability of any such path, at any time, by
$$
                    \frac{\theta}{1-\theta}e^{-(\beta-q)z}.          \tag{9}
$$

Order the Poisson vertices by arrival, with the root numbered one. The successive arrival gaps are independent exponentials of mean $p$. If $U_j$ is the time of arrival after $j$ gaps, then
$$
               \exp\{\mu U_j-(\mu+q)pj\},\qquad j\ge0,
$$
is a nonnegative supermartingale starting at one for large $L$. Indeed the log mean multiplier is $-\log(1-\mu p)-(\mu+q)p=O(p^2)-qp<0$. Stopping at a threshold on a bounded horizon and then increasing the horizon shows that the probability its logarithm ever exceeds $z/2$ is at most $e^{-z/2}$. Combine this with (9) at $z/2$. This proves the first inequality of (2) with $\mu+q$ in place of $v$. No independence of the maximizing path and the arrival times is needed.

For the second inequality add an extra first vertex before all the original vertices. If a free-start violation occurs, choose a witnessing path at its first violating $n$ using only original edges. The extra vertex connects to that path's first vertex with conditional probability $p$. This gives a rooted violation on $n+1$ vertices since one edge is gained and $(\mu+q)p<1$. The factor $p^{-1}$ follows.

Finally $\mu+q=\mathrm e(1-\kappa/(L+3\log L)^2)+O(L^{-3})$. This gives (2) on increasing $D$. The supremum of $H_n-vpn$ is finite almost surely for each such fixed $p$. Divide by $n$ and use the fixed-$p$ speed law to conclude (1).

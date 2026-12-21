# A terminal correction at the third-order speed

**Candidate theorem.** Keep the notation of [the record bound](records.md) and put
$$
              v_0=\mathrm e\exp\left(-\frac{\kappa}{(L+3\log L)^2}\right).
$$
There are absolute $c,C,D>0$ such that for $p$ sufficiently small, $T=np\ge L^2$ and $z\ge0$,
$$
 \Pr\left(R_n>v_0 T-3\log L+D\frac{T}{L^3}+z\right)\le C e^{-cz}. \tag{1}
$$
In particular $\mathbb E[(R_n-v_0T+3\log L)_+]\le C'(1+T/L^3)$. The prescribed starting point matters. This proof uses the single-record witness estimate and the elementary walk estimates of [the preceding argument](records.md). It gives a uniform upper bound on length with the terminal delay retained.

## 1. A terminal test

Use $W=L+3\log L+C_0$, $\gamma=\log b=\kappa/W^2-A/W^3$, $q=W^{-3}$, $\beta=1/2$ with the fixed constants in the record estimate, and $m=\lfloor W^2\rfloor$. Put $\alpha=\kappa/W^2-D_0/W^3$, so $\alpha-\gamma=(A-D_0)/W^3>0$. Starting from a fixed vertex in the Poisson graph of intensity $1/p$, set $Z_k=\mathrm e X_k/b-k$ with times measured from that vertex.

Take an integer $\ell\ge m$ and $y>0$. Consider paths of length $\ell$ satisfying
$$
          Z_i\ge0\quad(0\le i\le\ell-m),\qquad
          Z_\ell\le 3\log W-y.
$$
We claim the probability of any such path is at most $C e^{-\beta y}$, uniformly in $\ell$. Extend this bound to $y\le0$ trivially by increasing $C$ to at least one.

For $0\le k\le\ell$ put
$$
             f(k)=\tfrac32\log\frac{m+1}{1+\min(m,\ell-k)} .
$$
Thus $f(\ell)\ge3\log W$. Count first crossings $Z_k\le f(k)-y$, possible only for $\ell-m<k\le\ell$. At a crossing
$$
       f(k)-y-3\le Z_k\le f(k)-y,\qquad
       Z_k-Z_{k-i}\le f(k)-f(k-i)\le\tfrac32\log(i+1)
            \quad(1\le i\le k).                                    \tag{2}
$$
Indeed increments are at least $-1$ and $f$ grows by at most $\tfrac32\log 2$ per step. The first inequality also holds for $k=1$ because $Z_0=0>-y$.

## 2. A walk estimate for the last segment

For the centered exponential walk $S_i$ we need
$$
 \Pr(S_i\le B\log(i+1),\ 1\le i\le h)\le C_B/\sqrt h.              \tag{3}
$$
For completeness let $g_i=B\log(i+1)$, $\tau$ its first upper crossing, and $u=\lfloor h/2\rfloor$. By the flat bound in [Section 1 of the record proof](records.md), freezing the last boundary at $g_h$ and conditioning at $u$ costs at most
$$
      C h^{-1/2}\mathbb E[(1+g_h-S_u)\mathbf1_{\{\tau>u\}}].
$$
The difference $g_h-g_u$ is bounded. By the stopped martingale identity,
$$
 \mathbb E[(g_u-S_u)\mathbf1_{\{\tau>u\}}]
 \le 1+\sum_{i=1}^u(g_i-g_{i-1})\Pr(\tau\ge i),
$$
since the overshoot has mean one. The sum is bounded uniformly by applying the flat estimate with boundary $g_i$ and summing $O_B((1+\log i)i^{-3/2})$. This proves (3).

For a first crossing at $k$, consider either the whole path with no prior position above $W$, or only the suffix after the last prior position above $W$. Denote the segment length by $d$ and its start position by $s$. Thus $d=k$ and $s=0$ in the first case. In the second case $d<k$ and $s\in(W,W+1)$, because the next step must return below or to $W$ and $f(k)<W$. Impose all the following necessary conditions on the segment under the law of $s+S_i$.

- All intermediate positions are at most $W$ and at least $-y$.
- At indices through $\ell-m$ in the original path, intermediate positions must be at least zero.
- The terminal position and the last $d$ reversed sums obey (2).

With $a=\lfloor\min(d,m)/4\rfloor$ the first $a$ steps cost at most $C(1+y)/\sqrt a$ for $s=0$ by the lower barrier and at most $C/\sqrt a$ for $s>W$ by the upper barrier. By (3) the reversed last $a$ steps cost at most $C/\sqrt a$. Reserve $a$ free steps immediately before that final part. Conditional on all increments outside the free reserve, the terminal interval of length three costs at most $C/\sqrt a$ by the gamma density.

Between the first and free reserves, retain only the part still required to stay in $[0,W]$. At most $m$ steps near the end of the path need to be dropped. If $d>3a+m$ this leaves at least $d-3a-m$ consecutive steps from a point in the interval. The uniform survival estimate in the proof of (3) of [the record bound](records.md) gives a cost at most $C e^{-\alpha d}$ since $\alpha(3a+m)=O(1)$. The bound also holds trivially if $d\le3a+m$. This argument uses disjoint increment sets for the two end tests, confinement and free smoothing. For $a=0$ enlarge the constant. The resulting probability bound is
$$
        C\,B_s\,(1+\min(d,m))^{-3/2}e^{-\alpha d},
       \qquad B_0=1+y,\quad B_s=1\text{ for }s>W.                  \tag{4}
$$

## 3. Summing over crossings

By the Poisson path identity (4) of [the record bound](records.md), the segment measure under walk coordinates is $e^{\gamma d+S_d}\,d\Pr$. Its terminal restriction gives $S_d\le f(k)-y-s$. Set
$$
             a_d=(1+\min(d,m))^{-3/2} e^{-(\alpha-\gamma)d}.
$$
The total $\sum_{d\ge1}a_d$ is bounded by a constant, since the tail beyond $m$ costs at most $m^{-3/2}/(\alpha-\gamma)=O(1)$.

For a crossing with no earlier position above $W$ the expected count at $k$ is at most $C(1+y)e^{-y}e^{f(k)}a_k$. We have
$$
                    \sum_{\ell-m<k\le\ell}e^{f(k)}a_k=O(1).
$$
Indeed $f(k)$ is bounded for $k\le\ell/2$. For $k>\ell/2$, $a_k\le C m^{-3/2}$ and $e^{f(k)}=(m+1)^{3/2}(1+\ell-k)^{-3/2}$.

For a crossing with a last high ancestor, ignore the entire route to that point. For fixed $k,d$ the intensity at the retained position $s$ of rank $k-d$ is $(b/\mathrm e)e^L\,ds$. Integrating (4) with the path weight over $W<s<W+1$ gives an expected count at most $C e^{L-W} e^{f(k)-y} a_d$. Sum first over $d<k$, then over $k$. Since
$$
       \sum_{\ell-m<k\le\ell} e^{f(k)}=O(W^3),\qquad
       W^3 e^{L-W}=O(1),
$$
the total is $O(e^{-y})$. Combining cases gives $C(1+y)e^{-y}\le C'e^{-\beta y}$, as claimed.

## 4. Joining the terminal test to the last record

Take $j\ge m$ and $x\ge0$. We now bound the probability of any rooted generation-$j$ path with
$$
                         Z_j\le3\log W-x-2qj.                     \tag{5}
$$
For any such path take its last strict descending record through rank $j-m$, counting the root at rank zero. Write $h$ for that record rank. Measured from this record, the remaining $\ell=j-h$ steps satisfy the terminal test with
$$
                         y=x+Z_h+2qj.
$$
The terminal probability bound is at most
$$
             C e^{-\beta x}e^{-\beta Z_h-qj}
                      \le C e^{-\beta x}e^{-\beta Z_h-qh}.         \tag{6}
$$
Use all witness lists for consecutive records up to $h$, including the empty list. The last factor in (6) is precisely the product weight. We do not condition on a record being the last one. For each candidate list the future beyond its endpoint has the fresh Poisson graph law in the factorial integral, because every retained prefix vertex and required edge is at or before that endpoint, and the future uses only the endpoint and later vertices. This factorization follows by inserting the list vertices in the Poisson process on a bounded interval, integrating its required independent edges and then increasing the interval. Overcounting invalid lists only increases the bound. The total expected list weight is at most $\sum_{i\ge0}\theta^i$ by [the record argument](records.md). Thus (5) has probability at most $C'e^{-\beta x}$.

By deterministic time $T$ every generation-$j$ path has $Z_j\le\mathrm e T/b-j$. Set
$$
                   D_T=\frac{\mathrm e T/b-3\log W}{1-2q}.
$$
For $T\ge L^2$ and large $L$ we have $D_T\ge m$. A height exceeding $D_T+z$ has a prefix of $j=\lfloor D_T+z\rfloor+1$ steps satisfying (5) with $x=(1-2q)z$. This gives an exponential upper tail independent of $T$. For a graph with $n$ vertices including the root, the Poisson count of subsequent vertices by $T=np$ has mean $n$ and probability at least $1/3$ to be at least $n-1$ for large $n$, by the central limit theorem. Conditional on any such count the height stochastically dominates $R_n$ by using the first $n$ vertices. The fixed-count tail therefore costs at most a factor three. Finally
$$
                D_T\le v_0 T-3\log L+O(T/L^3)
$$
from the definitions of $b,W,q$, which proves (1).

# A uniform upper bound by the first low crossing and the last high ancestor

**Candidate proof.** In a graph on $1,\ldots,n$ retain each forward edge independently with probability $p$. Let $R_n$ count the edges in a longest path from vertex one, with its end free. Put $T=np$, $L=\log(1/p)$ and $\kappa=\pi^2/2$. For $L$ sufficiently large and $T\ge L^2$ we obtain
$$
 \mathbb E\left[\left(R_n-\mathrm e T
     +\kappa\frac{\mathrm e T}{L^2}+3\log L\right)_+\right]
            \le C\left(1+\frac{T\log L}{L^3}\right).                 \tag{1}
$$
In particular the excess is tight through $T=O(L^3/\log L)$. When $T/L^2\to\infty$, replacing $3\log L$ by $\tfrac32\log(\mathrm e T)$ changes (1)'s centering by $o(T/L^2)$, giving the upper bound on path length in [Stone IX](../v6/CONJECTURES.md). The proof uses direct counting in the discrete graph. We also state the continuous-time version of its crossing estimate for use with the ranked tree.

## 1. Flat and logarithmic barriers

Let $S_m$ be a walk started at zero with increments distributed as a rate-one exponential minus one. For either $Y=S$ or $Y=-S$, $A\ge0$ and $m\ge1$,
$$
 \Pr\{Y_i\le A\text{ for }1\le i\le m\}
                         \le C(1+A)m^{-1/2}.                        \tag{2}
$$
Stop at the first exit from $[-\sqrt m,A]$, or at $m$ if earlier. On each exit side, conditional on the pre-exit history and side, the overshoot is bounded by one or has the rate-one exponential law. The stopped mean-zero walk bounds the chance of a lower exit by $(A+1)/(\sqrt m+A+1)$. Stopping the martingale $(\sqrt m+Y_i)(A-Y_i)+i$ gives an expected stopped time at most $\sqrt m\,A+\sqrt m+A+2$, since the expected negative part of the product on exit is at most $\sqrt m+A+2$. Divide by $m$ to bound the chance of no exit. This proves (2).

The same estimate holds with boundary $g_i=A+B\log(i+1)$ for fixed $B\ge0$, with constant depending on $B$. Indeed let $\tau$ be the first upper crossing and $q=\lfloor m/2\rfloor$. For $m\ge2$, replacing the last boundary by $g_m$ and using (2) conditional at $q$ gives the bound
$$
 \frac{C}{\sqrt m}\mathbb E[(1+g_m-Y_q)\mathbf1_{\{\tau>q\}}].
$$
Here $g_m-g_q$ is bounded. By stopping $Y$ at $\tau\wedge q$,
$$
 \mathbb E[(g_q-Y_q)\mathbf1_{\{\tau>q\}}]
  =A+\sum_{i=1}^q (g_i-g_{i-1})\Pr(\tau\ge i)
     +\mathbb E[(Y_\tau-g_\tau)\mathbf1_{\{\tau\le q\}}].
$$
The last term is at most one. The sum is $O_B(1+A)$ by the crude bound $\Pr(\tau\ge i)\le C(1+g_i)/\sqrt i$ from (2).

## 2. Uniform survival in a moving interval

Use the two rates
$$
       \nu=\frac{\kappa}{L^2}-5000\frac{\log L}{L^3},
       \qquad \gamma=\frac{\kappa}{L^2}-1000\frac{\log L}{L^3}.
$$
Both are positive for all sufficiently large $L$. Starting anywhere inside an interval of width at most $W=L+82\log L$, the probability that $S_i-\nu i$ stays in that interval for $m$ steps is at most
$$
                             C e^{-\gamma m}.                       \tag{3}
$$
We first use zero slope on $[0,W]$. Write $r=\pi/(W+2)$, $t=1-r\cot r$, and $g(y)=e^{ty}\sin(r(y+1))$. For a full walk step,
$$
     \mathbb E g(y+S_1)=\lambda g(y),\qquad
                      \lambda=e^{-t}\sin r/r.
$$
Indeed $e^{-t-ir}/(1-t-ir)=\lambda$ is real. Removing landings below zero can only decrease this integral because the walk cannot fall below $-1$ in one step from the interval. The integral over landings above $W$ is zero, since it is proportional to
$$
     \int_W^\infty e^{-(1-t)z}\sin(r(z+1))\,dz
     =\frac{e^{-(1-t)W}}{(1-t)^2+r^2}
       \big((1-t)\sin(r(W+1))+r\cos(r(W+1))\big)=0.
$$
Thus for the killed transition $K$ we have $Kg\le\lambda g$. Over $h=\lceil W^2\rceil$ steps (2) at the nearer boundary gives
$$
          K^h1(y)\le C(1+\min(y,W-y))/W\le C'g(y).
$$
Iterating on $g$ and using $\sup g=O(1)$ and $\lambda^{-h}=O(1)$ yields the bound $C\lambda^m$ for all $m$, including $m<h$. In particular there is no prefactor growing with $L$.

For slope $\nu$ replace the exponential means by $b=1+\nu$. Over $m$ steps the original likelihood divided by the changed likelihood is
$$
      \exp\{m(\log b-\nu)-(\nu/b)(S_m-\nu m)\}.
$$
On survival this is at most $\exp(\nu W/b)=O(1)$. Under the changed law $(S_i-\nu i)/b$ has the original centered walk law, and the scaled interval fits in one of width $W$. Finally $-\log\lambda=\kappa/(W+2)^2+O(W^{-4})\ge\gamma$ for large $L$. This proves (3).

## 3. The crossing estimate

For a path with vertices $i_0<\cdots<i_k$ define its positions
$$
        V_r=\mathrm e p(i_r-1)-r .
$$
Take $d=0$ for paths from vertex one and $d=L$ for paths from any vertex. Let $1\le j\le L^5$, $0\le x\le20\log L$, and $N=\lfloor L^2\rfloor$. Define
$$
 F_j(k)=\tfrac32\log\frac{N+1}{1+\min(j-k,N)},\quad
 f(k)=\nu k+F_j(k)-d-x,\quad h(k)=\nu k+L+60\log L-d .
$$
In the argument below we may also set $F_j$ identically zero. For the displayed nonzero profile assume $j\ge N$, so $F_j(0)=0$. We claim
$$
 \Pr\{\exists\text{ path and }1\le k\le j:\ V_k\le f(k)\}
                      \le C(1+d+x)e^{-x}.                           \tag{4}
$$
This estimate is uniform in $n$. Taking $d=0$, $x=20\log L$ and zero profile shows that with failure probability $O(L^{-19})$ all rooted paths stay above $\nu k-20\log L$ through generation $\lfloor L^5\rfloor$.

**Counting identity.** From a fixed vertex and position $y$, count retained path extensions of $m$ edges. Each list of positive index gaps $g_i$ has weight $p^m$, the volume of a cell given by $p(g_i-1)<z_i\le pg_i$. On that cell the actual positions differ from $y+\sum_{\ell\le i}(\mathrm e z_\ell-1)$ by a nonnegative error at most $\mathrm e p m$. This is less than one throughout the proof. The integral on all positive $z_i$ is exactly the walk expectation weighted by $e^{S_m}$, by the density of $S_1$. We may drop the upper bound on available vertex indices for estimates from above. In particular an endpoint requirement $V_k\le f(k)$ gives a weight at most $\exp(f(k)-y)$ for the counted extension.

**Paths with no high ancestor.** Take a first crossing at $k$. First suppose $V_i\le h(i)$ for all $0\le i<k$. At the crossing $f(k)-4\le V_k\le f(k)$, since downward steps are bounded by one, the initial value is at least $f(0)$ and the boundary increases by at most $\nu+\tfrac32\log 2$. From each start $y=V_0$ the expected number of such paths is at most
$$
 \frac{C(1+d+x+y)}{(1+\min(k,N))^{3/2}}
                    \exp(f(k)-y-\gamma k).                          \tag{5}
$$
To prove this take $a=\lfloor\min(k,N)/4\rfloor$. Bounded $k$ are immediate. Use the first $a$ steps, the next $k-3a$ steps, $a$ free steps and the final $a$ steps. The first segment stays above $-d-x-y-1$ in walk coordinates and costs at most $C(1+d+x+y)/\sqrt a$ by (2). The next segment in coordinates $y+S_i-\nu i$ stays in $[-d-x-1,L+60\log L-d]$, so (3) costs at most $Ce^{-\gamma k}$ since $\gamma a=O(1)$. The last segment reversed obeys
$$
    S_k-S_{k-i}\le 1+\nu i+F_j(k)-F_j(k-i)
                \le C+\tfrac32\log(i+1),\qquad 1\le i\le a,
$$
which costs at most $C/\sqrt a$ by Section 1. Given the other increments, the free segment sum lies in an interval of length at most five, costing at most $C/\sqrt a$ by the gamma density and Stirling's formula. Multiplication and the counting identity prove (5).

For free starts sum over $y=\mathrm e p(i_0-1)$, using $\sum_{i_0\ge1}(1+y)e^{-y}=O(1/p)$, canceled by $e^{-d}$. For prescribed start $y=0$. The remaining sum is bounded uniformly since
$$
 \sum_{k=1}^j\frac{\exp(F_j(k)-(\gamma-\nu)k)}
                         {(1+\min(k,N))^{3/2}}\le C.               \tag{6}
$$
For $k\le j/2$, $F_j(k)$ is bounded, and summing beyond $N$ costs at most $C N^{-3/2}/(\gamma-\nu)=O(1)$. The same estimate applies on $k>j/2$ with $j-k\ge N$. In the final part with $j-k<N$, $k>j/2$ and $j\ge N$ the ratio excluding the exponential decay is at most $C(1+j-k)^{-3/2}$. The zero profile needs only the first summation estimate.

**Paths with a high ancestor.** At a first low crossing at $k$ take the last $r<k$ with $V_r>h(r)$. Forget the entire prefix to this vertex. Count the suffix starting there at position $y=V_r$. Its intermediate sites, after subtracting the linear slope, lie in the interval used in (5) with the same rounding allowance. Ignore the first and final steps for confinement. Condition on the first step entering the interval and apply (3) to the next $k-r-2$ steps. For one or two steps use the trivial bound with an enlarged constant. The expected count per fixed $r,k$ and fixed vertex there is at most
$$
 C e^{f(k)-y-\gamma(k-r)}
    \le C e^{-L}L^{-60} e^{-x}e^{F_j(k)}.
$$
The number of possible vertices at $r$ is at most $C L^5/p$, even when $n$ is larger, because $V_k\le f(k)$ implies $\mathrm e p(i_k-1)\le k+f(k)\le2L^5$. There are at most $L^{10}$ pairs $r,k$ and $\exp(F_j(k))\le C L^3$. The resulting bound is $O(L^{-42}e^{-x})$. We counted possible continuation vertices once per rank and crossing time. Counting all prefixes to the high vertex instead would lose this estimate. Combining the two cases proves (4).

## 4. Continuous ranked births

The same bound (4) with $d=0$ applies to the marked genealogies in the [ranked tree construction](../v6/critical-window.md), with $V_r=\mathrm e X_r-r$ for birth times $X_r$. This version needs no graph deadline. From the root the full-tree path intensity is exactly the integral over positive birth gaps used above, without any rounding error. For a last high ancestor sum instead over actual marked births by time $2L^5$. Their expected number is at most $1+2L^5/p$ by the combined arrival rate. Conditional at each such birth the entire future full subtree of that individual is fresh. The suffix count is therefore bounded by the same integral as before. Neither the last-high condition nor the eventual crossing is imposed before this conditional count. Taking the union proves the claim without any independence assumption on the final marked population.

## 5. From crossings to the height bound

First suppose $L^2\le T\le 2L^4$. Put
$$
    b_d=\frac{\mathrm e T-3\log L+d}{1+\nu},\qquad
                    j=\left\lceil b_d+\frac{x}{1+\nu}\right\rceil.
$$
Then $N\le j\le L^5$ for large $L$. Every path of $j$ edges satisfies $V_j\le\mathrm e(T-p)-j<f(j)$, as $F_j(j)\ge3\log L$. Apply (4) for $0\le x\le20\log L$. Integrating gives $\mathbb E[(R_n-b_0)_+]\le C$. In detail, beyond this range up to $4T$ use the probability at $20\log L$ throughout. Beyond $4T$ the path count bound $nT^k/k!\le n(\mathrm e/4)^k$ is summable with negligible tail since $\log n=L+\log T$. For the free-start maximum $H_n$ in edges the same argument gives $\mathbb E[(H_n-b_L)_+]\le C(1+L)$. Expanding $1/(1+\nu)$ gives (1) in this range.

For $T>2L^4$ partition the consecutive vertices as equally as possible into $\lceil T/(2L^4)\rceil$ blocks. Their clock lengths $T_i$ lie in $[L^4-p,2L^4+p]$. The preceding estimates apply without change up to $2L^4+p$. A path visits each block in one segment, so its length is at most the sum of the free-start lengths plus one per block. Taking positive parts about the linear centers $\mathrm e T_i(1-\kappa/L^2)$ costs at most $C(L+T_i\log L/L^3)$ per block. Their sum and the single $3\log L$ adjustment are bounded by $CT\log L/L^3$. This proves (1).

The constants in the barriers were chosen for asymptotic slack. They give no useful numerical error estimate at moderate $L$.

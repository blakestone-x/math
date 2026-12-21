# Direct path counting with a shared graph

This candidate proof uses the [killed exponential walk estimates](kernel.md) but no branching-tree embedding. Its main issue is that paths in the graph can split and rejoin repeatedly. Each rejoining must be priced within the second moment. Summing two unrestricted time gaps independently would lose the logarithmic correction to the strip width.

## 1. Two estimates for many starting sites

Take a Poisson process of intensity $1/p$ in the positive half-line, retaining each forward edge independently with probability $p$. Also give $M\ge1$ distinct eligible starting vertices at or before zero, with outgoing edges to this half-line fresh. Paths take a single starting vertex and then only new Poisson sites. For every such path write $X_i$ for its $i$th new site and
$$
 S_i=\mathrm e\,e^{-\gamma}X_i-i,\quad S_0=0,\quad
 \gamma=\kappa/w^2,\quad \kappa=\pi^2/2,\qquad
 \theta=p e^w/w^3 .
$$
Always measure $X_i$ from the reference zero, even for a starting vertex before it. Suppose $w\to\infty$ and $\theta\le\theta_0$ for a sufficiently small fixed constant. Write $J=\lfloor 5w^3\rfloor$. In the following two experiments $N$ counts all allowed paths, including their choice of starting vertex.

- **Window.** For a set $I$ of generations $2w^2\le j\le J$, count paths of length $j\in I$ with $0\le S_i\le w$ throughout and $S_j\in[0,1]$. Then
$$
     \mathbb EN\ge c M |I|/w^3,\qquad
     \operatorname{Var}N\le C(M+M^2\theta).                       \tag{1}
$$
- **Fixed horizon.** Fix $2w^2\le j\le J$. Count length $j$ with the same strip except that in the last $m_*=\lfloor w^2\rfloor$ steps raise the lower wall to $a=3\log w$ and require $S_j\in[a,a+1]$. Then
$$
     \mathbb EN\ge c M,\qquad
     \operatorname{Var}N\le C(M+M^2\theta).                       \tag{2}
$$
One may instead take $j\ge c_0w^2$ and $m_*=\lfloor\min(c_0/2,1)w^2\rfloor$, with constants depending on $c_0>0$.

Let $K_h$ be the kernels in [the strip estimates](kernel.md), including the factor $e^{\gamma h}$. Each new point with its incoming edge has mean measure $dX_i=e^{S_i-S_{i-1}}K_1(S_{i-1},dS_i)$ within the strip, since the bond probability cancels the Poisson intensity. Thus the terminal multiplier is $e^{S_j}$. The first moments follow from (7) and (10) there. The corresponding upper bounds are the same up to constants by (4) and the terminal estimate in Section 4 of that note.

## 2. Splitting pairs into shared runs

In the Poisson factorial integral over pairs of paths, pairs with no common new site contribute $(\mathbb EN)^2$. This includes paths leaving the same eligible vertex. Shared new sites occur in the same order. Group them into runs, extending a run while each next incoming edge is common to the two paths. If the first match also has the same incoming edge, it starts a shared prefix from the same eligible vertex. Every other run begins with a different incoming edge. The bookkeeping below uses the two factors $e^{S_j}$ and $e^{S'_{j'}}$ for the final positions, set aside until the end. A prime identifies the second path.

Suppose the current pair of positions is $x,y$ at the previous common site, or zero and zero at the reference. Then $d_0=y-x$ is the difference in path indices at that location, an integer. The next nonprefix run has first-path length $l\ge1$ in matched sites, starting at position $u$ and ending at $v$. The corresponding second-path positions are $u+d,v+d$ with the same integer offset $d$. In particular
$$
                         -v\le d\le w-u.                          \tag{3}
$$
The first path takes $m\ge1$ steps up to and including the first matched site. The second takes $n\ge0$ private steps to position $z$, then a different edge to the first matched site. Consequently
$$
                   d=d_0+m-n-1 .                                 \tag{4}
$$
The measure of such a transition, with the terminal factors set aside, is bounded by
$$
 \begin{aligned}
   &K_m(x,du)\ K_n(y,dz)\ K_{l-1}(u,dv)\\
   &\qquad{}\times p e^{u-v}\,e^{z-u-d}\mathbf1_{\{z\le u+d+1\}} .  
 \end{aligned} \tag{5}
$$
Here both the first point and remaining run are integrated on the first path. On the second path the first edge costs $p$ with no new Poisson point, and subsequent shared edges cost one. Removing the telescoping exponential for those prescribed sites gives $e^{z-(v+d)}$. The indicator imposes the order of the incoming edge. All other restrictions can be dropped for an upper bound. For the fixed horizon we retain some raised-floor constraints later. Formula (5) uses only independent edge marks and ordered factorial integration. A shared prefix of $i\ge1$ steps has measure $K_i(0,dv)e^{-v}$ and leaves the two positions equal to $v$, with just $M$ possible starting choices. This also covers paths that coincide throughout.

## 3. Bounding any number of returns

Let $B(x,y)=(1+x)^3(1+y)$. Summing (5) over all possible lengths and offsets, with the remaining contribution bounded by $B(v,v+d)$, gives at most
$$
                          C\theta B(x,y).                        \tag{6}
$$
Each separate length here can be bounded by $J+1$ since we count paths through $J$. In the following applications of the kernel estimates the constant 5 in their time range may be increased to 6.

For the proof fix $d$. For each $n$ there is at most one $m$ by (4). Use the second estimate in (9) of [the kernel note](kernel.md) for the density of that $K_m$,
$$
                C w^{-3}(1+x)^3(1+w-u)^3 .
$$
For the second gap the first estimate in (9) yields
$$
 \sum_{n=0}^J\int K_n(y,dz)e^{z-u-d}\mathbf1_{\{z\le u+d+1\}}
                       \le C(1+y)(1+w-u-d).                       \tag{7}
$$
Indeed the atom is bounded by $\mathrm e$, and the integral of $(1+w-z)e^{z-u-d}$ up to $u+d+1$ inside the strip is bounded by $C(1+w-u-d)$ for $u+d\in[0,w]$.

Put $\xi=w-u$. The remaining kernel summed in $l$ is bounded by $\delta_u(dv)+C(1+\xi)(1+v)\,dv$. There are at most $1+\xi+v$ integers satisfying (3). The remaining factors $1+\xi-d$ and $B(v,v+d)$ are bounded by fixed powers of $1+\xi+v$. Thus the integrand after removing the factor $C p e^w w^{-3}B(x,y)$ is bounded by a fixed polynomial times $e^{-\xi-v}$. Its integral over $\xi,v\ge0$ is bounded, including the diagonal atom where $\xi+v=w$. This proves (6). The gain $w^{-3}$ arises because the two gap lengths differ by a prescribed integer.

For (1), from the last common site let both paths finish with private steps. Summing both lengths independently costs at most $C(1+x)(1+y)$ by (9) integrated over $[0,1]$ and the bounded terminal factors. For any number $g\ge1$ of nonprefix runs, apply (6) backwards $g$ times. The integral for an optional initial shared prefix costs a bounded factor, since
$$
                  \sum_{i=1}^J\int K_i(0,dv)e^{-v}B(v,v)\le C .
$$
The sum over $g$ is geometric for sufficiently small $\theta_0$. The common-prefix terms are $O(M)$, and terms with no common prefix but at least one nonprefix run are $O(M^2\theta)$. This proves (1).

## 4. The fixed horizon and the last return

For (2) the terminal factors cost $O(w^6)$ together. We show how to gain the missing $w^{-6}$ before iterating (6). Pairs with only a shared prefix already cost $O(M)$ by the [tree second moment](lower.md), equation (4a). There the floor switch is at the midpoint. Here let $b=j-m_*$. For $i\le b$ the remaining length is at least $m_*$ and the reverse end estimate uses the raised floor. For $b<i<b+m_*/2$ both pieces have length at least a fixed multiple of $w^2$, and for $i\ge b+m_*/2$ the prefix ends with at least $m_*/2$ raised steps. These are exactly the three bounds used there, now with the [fixed upper wall](kernel.md). They apply because after splitting the two paths have no more matches.

If there is at least one nonprefix run, consider the last such run. Write $h,h'$ for the two suffix lengths after it. If both are at least $m_*/2$, their lengths are already determined by the previous indices and the run parameters. Each terminal probability with its kernel discount but before its terminal factor is at most $Cw^{-3}(1+v)$ or $Cw^{-3}(1+v+d)$ by the final reverse estimate. This gives the desired saving, and (6) applies to the last run as before.

Otherwise $h'=h+d$ since the full lengths are equal, and $|d|\le w$. Thus both suffixes are shorter than $3m_*/4$ for large $w$. Write $v=a+\beta$, so $\beta,\beta+d\ge0$. Replace (3) by $-\beta\le d\le \xi$. For a fixed $h$ and fixed incoming gap lengths the run length $l$ is determined, since the first path has to end at $j$. In (5) the factor $e^{u-v}$ becomes $e^w w^{-3}e^{-\xi-\beta}$. If $l\ge2$, the discounted density for that run from $u$ to $v$ is at most
$$
               Cw^{-3}(1+\xi)^3(1+\beta)^3.                        \tag{8}
$$
Indeed for $l-1\ge m_*/8$ the last part is in the raised strip for a fixed multiple of $w^2$ steps, so use the density estimate with this terminal wall. For shorter runs the whole run is in the raised strip. Apply the decreasing crossing bound (11) there if $u-v\ge w/4$. Otherwise $\xi+\beta\ge 3w/4-a$ and a uniform constant density bound suffices. When $l=1$, the atom $v=u$ has $\xi+\beta=w-a$ and costs less than any inverse power of $w$ after multiplication by $e^{-\xi-\beta}$ and integration. In particular it also supplies the factor $w^{-3}$, leaving $e^{-(\xi+\beta)/2}$ to absorb polynomials.

The two suffix kernels integrated over $[a,a+1]$ now cost at most
$$
                     C(1+\beta)(1+\beta+d) f_h f_{h+d},
 \qquad f_k=(1+\min(k,w^2))^{-3/2},
$$
including lengths zero. For fixed $d$ the sum of $f_h f_{h+d}$ over allowable $h$ is bounded uniformly by summability up to $J$. Hence the incoming-gap calculation (7) still applies after bounding the sum in $h$ uniformly for each pair of gap lengths. The two extra $w^{-3}$ factors cancel the terminal cost. All residual factors are fixed powers of $1+\xi+\beta$ against a decreasing exponential. We have proved that the last run with both suffixes and terminal factors costs at most $C\theta B(x,y)$, uniformly in the previously attained indices. Earlier runs follow from (6). This proves (2).

## 5. Turning (1) and (2) into probability bounds

Let $L=\log(1/p)$ and $w_*=L+3\log L$. Choose an integer $s$ between a sufficiently large fixed $s_0$ and $\lceil 6\log L\rceil$. Take
$$
       w_s=w_*-4s,\qquad M_s=\lceil e^{4s}\rceil .
$$
Then $\theta_s\le C e^{-4s}$. Starting from any earlier reached vertex, an initial interval of length $H_s=C_0 s$ supplies at least $M_s$ reached starting sites except with probability $O(e^{-4s})$. To see this use consecutive intervals of length $32$. Given $m<M_s$ reached sites, the number of fresh sites in the next interval connected to some one of them is Poisson of mean $32(1-(1-p)^m)/p\ge16m$ for large $L$. This uses $pM_s=o(1)$. The probability of at least $2m$ successes is greater than $3/4$ by a Poisson lower-tail bound. Keep old sites on failure. A binomial lower-tail bound gives the assertion for an absolute sufficiently large $C_0$. The unexposed bonds beyond the interval are fresh. Use $H_s$ as the reference time.

For a deterministic target $j$ in the range (2) the failure probability is $O(e^{-4s})$ by Chebyshev's inequality. The resulting path of at least $j$ edges ends by a time $X$ satisfying
$$
          \mathrm e X\le j\,e^{\kappa/w_*^2}+3\log L+C_1s,           \tag{9}
$$
since $j/w_*^3$ is bounded. The cost of preparing the sites is included. Thus (9) gives a tight one-sided bound including the logarithmic term, even at order $L^3$ generations.

For a random endpoint use (1). For each $s$ take the integers in the interval
$$
              [(2-1/s)L^3,(2-1/(s+1))L^3).
$$
The chance of no success is $O(s^4e^{-4s})$ and any success by this rule ends at a time satisfying
$$
                 \mathrm e X\le j\,e^{\kappa/w_*^2}+C_2s .          \tag{10}
$$
One can monitor every rule as the sites arrive, using deterministic choices of the first $M_s$ prepared sites for each rule. Stop at the earliest successful endpoint. Its time lies between positive constant multiples of $L^3$. To see the expected cost bound without assuming independence, a success at stage $s$ bounds the stopping time by its latest possible deadline. The windows are separated in the variable $j$ except for adjacent boundaries. For large $L$ every stage $s+2$ or later must start after the latest endpoint at stage $s$, since the intervening window has length of order at least $L^3/(\log L)^2$, whereas all timing errors relative to $j e^{\kappa/w_*^2}$ are $O(\log L)$. Hence a first success at stage $s+2$ or later requires failure of stage $s$. The bound remains true on the same underlying full random graph, regardless of which edges were examined at stopping.

If no window succeeds, stop at a deterministic upper deadline $3L^3$ and retain the previous reached vertex. Such failure has probability $O((\log L)^4L^{-24})$. With $J_{\rm gain}$ the number of new edges credited, using only the chosen $j$ or zero on failure, (10) therefore gives
$$
      \mathbb E\big(\mathrm e X-e^{\kappa/w_*^2}J_{\rm gain}\big)_+=O(1).
$$
The expected square of the same positive part is also bounded. The stopping rule depends only on the past. The future Poisson process and the future incident edges of the chosen vertex remain fresh. Iterating produces a rooted lower bound on the asymptotic number of edges per unit time of
$$
       \mathrm e\,e^{-\kappa/w_*^2}-O(L^{-3})
       =\mathrm e\left(1-\frac{\kappa}{L^2}
             +\frac{6\kappa\log L}{L^3}+O(L^{-3})\right).
$$
For this final infinite-time implication use independent successive increments at fixed $p$ and the strong law, then send $p$ to zero. Dividing by the arrival rate $1/p$ converts to edges per vertex. A matching upper bound requires a separate argument.

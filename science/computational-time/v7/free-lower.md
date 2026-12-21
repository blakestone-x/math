# The gain from choosing the first vertex

Let $p\to0$, $L=\log(1/p)$, $T=np$, $\kappa=\pi^2/2$, $w_*=L+3\log L$, and $v_0=\mathrm e\exp(-\kappa/w_*^2)$. Let $H_n$ count edges of a longest path with both endpoints free in the independent forward-edge graph on $n$ ordered vertices. Our candidate bound, uniform in $T\ge c_0L^2$ for any fixed $c_0>0$, is
$$
       \mathbb E[(v_0T+L-3\log L-H_n)_+]
                              \le C_{c_0}(1+T/L^3).                \tag{1}
$$
The gain relative to the corresponding rooted prediction is $L$ edges, up to bounded errors when $T=O(L^3)$. The proof builds on the [direct overlap calculation](overlaps.md). It restricts the upper wall near the beginning in addition to the lower wall near the end. Merely allowing more initial sites in the rooted calculation would leave an error of order $\log L$.

## 1. Two modified path counts

In the Poisson graph with intensity $1/p$ use $M$ eligible starting sites at or before the reference time zero. Put $\gamma=\kappa/w^2$, $a=3\log w$, $b=w-a$, $\theta=p e^w/w^3$. Require
$$
             S_i=b+\mathrm e\,e^{-\gamma}X_i-i\in[0,w]
$$
for the new sites, with $S_0=b$. In the first $m_*=\lfloor\delta w^2\rfloor$ steps impose $S_i\le b$, with $\delta>0$ a sufficiently small fixed constant. For any constants $0<c<C<\infty$ consider lengths in $[cw^2,Cw^3]$ and take $\delta< c/4$.

- In the window experiment allow lengths $j\in I$ and require $S_j\in[0,1]$. Put $F=|I|/w^3$.
- In the fixed experiment require one length $j$, with $S_i\ge a$ at the last $m_*$ steps and $S_j\in[a,a+1]$. Put $F=1$.

Let $N$ count the eligible paths. We claim, for $\theta$ sufficiently small, that
$$
 \mathbb EN\ge c_1 M e^{-b}F,\qquad
 \operatorname{Var}N\le C_1 M^2e^{-2b}
                       \left(\theta+\frac{e^b}{M}\right).          \tag{2}
$$

For the first moments the telescoping weight is $e^{S_j-b}$. The constrained walk probability after multiplying by $e^{\gamma j}$ is at least $c_2 w^{-3}$ at each allowed length, in both experiments. Here are details of the lower bound with two switches. Use the initial strip $[0,b]$, the middle strip $[0,w]$ and, in the fixed experiment, the last strip $[a,w]$. Reserve a bridge of length $\lfloor\tau w^2\rfloor$ centered at each switch for small fixed $\tau$. At the start require the first step to take the walk a distance between $1/2$ and $3/4$ below $b$, an event of constant probability. Integrate the final point between $1/2$ and $1$ above the applicable lower wall. The two exterior portions each contribute discounted mass at least $c_3/w$ into a central subinterval by [the strip estimates, Sections 2 and 4](kernel.md). In the case of two switches, the middle portion contributes discounted mass bounded below by a positive constant from any first central subinterval to a sufficiently broad central subinterval. Indeed $g_0$ in (5) of that note is bounded below on the first central subinterval, and (6) bounds the loss on excluding sufficiently small boundary regions. Each bridge contributes density at least $c_4/w$ across the applicable central subintervals, as proved there. With two bridges integrate the entrance location of the middle portion over a central interval of length comparable to $w$. This gives $c_2 w^{-3}$ in either case. The restrictions to narrower strips last only $O(w^2)$ steps and change the exponential discount by $o(1)$ in the exponent.

## 2. First and last shared runs

Use the [run decomposition](overlaps.md) with the same notation $x,y,u,v,z,d,m,n,l$. Here $m,n$ denote the two incoming gap lengths there, distinct from the cap duration $m_*$. Remove a common factor $e^{-2b}$ from the second moment, leaving the same terminal factors as before. Return estimates after a shared site still hold unchanged since the cap only removes paths. We need bounds for paths starting at $b$ instead of zero.

Write $A_i(b,dt)$ for the discounted walk from $b$ with the initial cap, optionally including the terminal restriction on the floor but omitting the endpoint target. Then
$$
 \sum_{1\le i\le Cw^3} A_i(b,dt)\le C_5(1+t)\,dt .                \tag{3}
$$
For $i\le m_*$ use (4) of [the kernel note](kernel.md) in $[0,b]$, with initial distance factor one. For $i>m_*$ the first reserve of order $w^2$ lies inside the cap. Bounding the other end by the lower wall zero gives $Cw^{-3}(1+t)$ per density. On this latter range one may alternatively use $C w^{-3}(1+w-t)$ by the upper wall. These long-piece estimates hold even for $i\ge m_*/4$ by taking sufficiently short reserves. If a final reserve lies wholly in the raised strip, one may instead use $Cw^{-3}(1+t-a)$.

For a shared prefix with endpoint $v$ the weight after the common factor is removed is $e^{b-v}A_i(b,dv)$. By (3) this costs $O(e^b)$ after integration against the polynomial $B(v,v)$ in the overlap argument. In the fixed experiment with no subsequent returns, for $i\le j-m_*/2$ each remaining terminal kernel costs at most $Cw^{-3}(1+v)$ before the terminal factor. For $i>j-m_*/2$ the prefix density is at most $Cw^{-3}(1+v-a)$, and the remaining kernels cost at most $C(1+v-a)f_{j-i}$ each. The additional $e^{-a}=w^{-3}$ from $e^{-v}$ cancels the rest of the terminal cost as in the rooted calculation. Thus all pairs with a shared prefix contribute $O(M e^b)$ before restoring $e^{-2b}$.

It remains to bound the first nonprefix run when there is no shared prefix. Here $x=y=b$ and $d=m-n-1$. We must replace the bound $C\theta B(x,y)$ for this first return by $C\theta$, with no power of $b$. There are two cases.

**Late entrance.** If $\max(m,n+1)>m_*/2$, both $m,n\ge m_*/4$ for large $w$ since $|d|\le w$. For fixed $d,n$ the first gap density is at most $Cw^{-3}(1+w-u)$, by the initial reserve in the cap. At the second incoming gap the sum over $n\ge m_*/4$ of the densities at $z$ is at most $C(1+w-z)$. Integration with $e^{z-u-d}\mathbf1_{\{z\le u+d+1\}}$ costs at most $C(1+w-u-d)$. These are the needed gap estimates with no initial position factors. The rest of the return and, if necessary, the fixed terminal test follow exactly as in (6) and (8) of [the overlap argument](overlaps.md).

**Early entrance.** If $\max(m,n+1)\le m_*/2$, both $u,u+d\le b$. Put $\xi=b-u$, so $-v\le d\le\xi$. The incoming first density is at most $C(1+\xi)$ by the capped kernel, and the second integral summed in $n$ is at most $C(1+\xi-d)$ using the same cap, including the $n=0$ atom. We have lost the factor $w^{-3}$ from the incoming gap but recovered it in
$$
                      p e^{u-v}=\theta e^{-\xi-v}.
$$
The sum over run lengths is at most $\delta_u(dv)+C(1+\xi)(1+v)\,dv$. For runs of less than $m_*/2$ further steps use the capped strip. For longer runs take the first reserve inside the cap, with factor $1+\xi$. This gives $C\theta$ against any continuation bounded by $B(v,v+d)$.

If this early run is also the last return in the fixed experiment, long final suffixes again pay both terminal factors. Otherwise both suffixes are shorter than $3m_*/4$ and the run stretches from the initial cap into the final raised region. For $v=a+\beta$ the offset satisfies $-\beta\le d\le \xi$. The exponential gives the additional factor $w^{-3}$ from $e^{-v}$. At fixed incoming gaps and first suffix length the run length is determined. The discounted run density is at most $Cw^{-3}(1+\xi)(1+\beta)$ by reserves in the initial cap and final raised strip. The summation of suffix lengths as in Section 4 of [the overlap argument](overlaps.md) supplies the asserted bound $C\theta$ including both terminal factors. This completes the two cases. The remaining returns sum geometrically and prove (2).

## 3. Stopping and completing the path

Take $M=\lfloor e^L/2\rfloor$ sites in the first unit interval, which has Poisson mean $e^L$. The probability of too few is at most $\exp(-c_5e^L)$. Reset the reference to the end of that interval. Apply (2) with
$$
        w_s=w_*-4s,\qquad s_0\le s\le \lceil6\log L\rceil
$$
for integers $s$ and a sufficiently large fixed $s_0$. Both $\theta$ and $e^b/M$ are $O(e^{-4s})$. The probability of failure is at most $C e^{-4s}/F^2$ by Chebyshev's inequality, plus the initial shortage probability.

For deterministic $c_0L^2\le T\le 8L^3$, take the fixed length
$$
         j=\left\lfloor \mathrm e\,e^{-\gamma}(T-1)+b-a-1\right\rfloor .
$$
Then the terminal condition ensures the path fits. It has length at least $v_0 T+L-3\log L-C_6s$. The available lengths meet the hypotheses of (2) by choosing its fixed $c,C$ appropriately. Sum the exponential failure bounds over $s$. At the largest $s$ the trivial deficit is $O(L^3)$ and the failure probability $O(L^{-24})$. This proves a bounded expected positive deficit.

For $T>8L^3$, begin with a free window exactly as in [Section 5 of the overlap argument](overlaps.md), with the same stage lengths and initial cap, omitting the raised terminal floor. Here $F\asymp 1/(s(s+1))$. Stop at the earliest successful endpoint $X$, now in absolute time, crediting $j$ edges. Since $b=L-4s+o(1)$ and the terminal value lies in $[0,1]$,
$$
                   j\ge v_0 X+L-C_7s .
$$
The same separated-window argument gives bounded expectation of the positive deficit relative to $v_0 X+L$. For total failure use time $3L^3$ and zero credit, with a fictitious start for subsequent steps if needed. The probability of this case is $O((\log L)^4L^{-24})$. The fictitious start uses fresh independent edges and can be removed afterwards at a cost of at most one edge. The future after the stopping time is fresh.

While more than $5L^3$ time remains use the rooted window lower bound. Each step uses between fixed positive multiples of $L^3$, at most $3L^3$, and has expected positive deficit relative to $v_0$ times its duration bounded by a constant, conditionally on the past. The final remaining time lies in $[2L^3,5L^3]$. Apply the fixed rooted estimate (9) of [the overlap argument](overlaps.md), using its proof with a fixed enlarged time range through $20w^3$, and sum its exponential tails as above. This costs $3\log L+O(1)$ in expected deficit. The number of attempts is at most $C(1+T/L^3)$, which proves the desired bound in Poisson time. All paths concatenate because every new attempt starts at an already reached vertex or the single removable start on total initial failure.

Finally the number of sites by time $T=np$ has probability at least $1/3$ of being at most $n$ for large $n$. Conditional on such a count the free height is stochastically dominated by $H_n$ by appending vertices. Thus the positive deficit at fixed $n$ is at most three times the Poisson expectation, proving (1).

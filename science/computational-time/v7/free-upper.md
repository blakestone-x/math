# The delay when the start can be chosen freely

**Candidate theorem.** On $1,\ldots,n$ keep each forward edge independently with probability $p$. Let $H_n$ be the longest path length in edges with both endpoints free. Write $L=\log(1/p)$, $T=np$, $\kappa=\pi^2/2$ and $v_0=\mathrm e\exp(-\kappa/(L+3\log L)^2)$. For absolute constants $c,C,D>0$, all sufficiently large $L$, all $T\ge L^2$ and $z\ge0$,
$$
       \Pr(H_n>v_0 T+L-3\log L+D T/L^3+z)\le C e^{-cz}.              \tag{1}
$$
In particular the expected positive excess over $v_0 T+L-3\log L$ is $O(1+T/L^3)$. This adds $L$ to the [prescribed-start upper bound](terminal-upper.md). It would cost more to apply a union bound to that tail over all possible starts. We use a barrier depending on the rank of the last high vertex. The proof gives the same conclusion for $T\ge c_* L^2$ with any fixed $c_*>0$, allowing constants depending on $c_*$ as explained at the end.

## 1. Setup and a short-duration estimate

Use the [descending record proof](records.md) with $W=L+3\log L+C_0$, $\gamma=\log b=\kappa/W^2-A/W^3$, $\beta=1/2$, $q=W^{-3}$, $\alpha=\kappa/W^2-D_0/W^3$ and $A>D_0$, increasing $C_0$ if needed. Work on a Poisson process of intensity $1/p$ on the positive half-line with independent edge marks. For a free path $X_0<\cdots<X_j$ define
$$
       Z_i=L+\mathrm e X_i/b-i,\quad
       m=\lfloor W^2\rfloor,\quad
       w_i=L+\tfrac32\log(1+\min(i,m)).
$$
Call rank $i$ high when $Z_i>w_i$. Every start is high. For large $L$, $w_i\le W$. Two estimates used below are
$$
       w_{i+r}-w_i\le \tfrac32\log(r+1),\qquad
             \sum_{i\ge0}\exp(L-w_i-qi)\le C.                       \tag{2}
$$
The second follows by summing $(1+i)^{-3/2}$ up to $m$, then a geometric tail of order $W^3 e^{-3\log W}$.

We will need a downward deviation together with survival. For the walk with independent rate-one exponential increments minus one, put $A_h=\{S_r\le\tfrac32\log(1+r),\ 1\le r\le h\}$. By [the logarithmic estimate](terminal-upper.md) $\Pr(A_h)\le C/\sqrt{h+1}$. For all $h\ge1$ and $u\ge0$ we have
$$
        \Pr(A_h,\ S_h\le-u)\le C(h+1)^{-1/2}e^{-c u^2/h}.           \tag{3}
$$
For $u\le\sqrt h$ this follows from survival alone. Otherwise put $t_l=\lfloor h/2^l\rfloor$ and partition the increments into intervals $(t_{l+1},t_l]$, stopping when $t_l=0$. If $S_h\le-u$ at least one interval has sum at most $-u(1-2^{-1/4})2^{-l/4}$. This event is independent of $A_{t_{l+1}}$. A sum of $a$ increments is below $-v$ with probability at most $\exp(-v^2/(2a))$ by the exponential moment bound $s-\log(1+s)\le s^2/2$ for $s\ge0$. Use $t_l-t_{l+1}\le h/2^l$ and $1+t_{l+1}\ge h/2^{l+1}$. Summing gives the claimed bound since
$$
       \sum_{l\ge0}2^{l/2}\exp(-c_1\,2^{l/2}u^2/h)
                           \le C_1\exp(-c_2 u^2/h)
                    \qquad(u^2/h\ge1).
$$

## 2. A path with no early descent

Fix $j\ge m$ and $x\ge0$. We seek an upper bound on the probability of any path with
$$
                    Z_j\le 3\log W-x-2qj.                         \tag{4}
$$
First restrict to paths staying nonnegative through rank $j-m$. Set $y=x+2qj$ and
$$
                   f(k)=\tfrac32\log\frac{1+m}{1+\min(j-k,m)} .
$$
Such a path first crosses below or to $f(k)-y$ at some $j-m<k\le j$. Choose its last high rank $i<k$, put $d=k-i$ and $s=Z_i$. Forget the entire route to that point. Its intensity in $ds$ at this specified rank is $(b/\mathrm e)e^L\,ds$. The next step can drop by at most one, so $w_i<s\le w_{i+1}+1\le w_i+3$. The remaining $d$ edges have the walk measure $e^{\gamma d+S_d}d\Pr$ by [the Poisson path identity](records.md). Their positions relative to the fixed coordinate system are $s+S_r$.

The following bound holds for the walk probability of these suffix conditions:
$$
                            C W^{-3} e^{-\alpha d}.                \tag{5}
$$
Indeed the intermediate points satisfy $s+S_r\le w_{i+r}$, so the forward sums obey $S_r\le\tfrac32\log(1+r)$. As in [the terminal estimate](terminal-upper.md), the endpoint must lie in $[f(k)-y-3,f(k)-y]$ and the reversed sums $S_d-S_{d-r}$ obey the same logarithmic upper boundary. For $d\ge m$ use first and reversed final reserves and a free reserve, each of $\lfloor m/4\rfloor$ steps. The two logarithmic bounds and the gamma density give $C W^{-3}$. In the remaining middle segment impose survival in $[0,W]$ through rank $j-m$, dropping at most $m$ more steps. The uniform interval bound in [Section 1 of the record proof](records.md) gives $C e^{-\alpha d}$ since $\alpha m=O(1)$.

If $d<m$, the required downward displacement is at least $W/2$ for large $L$, since $s>L$ and $f(k)\le3\log W+1$. Thus $d\ge W/2$. Split the $d$ increments into four nearly equal consecutive pieces. One must have sum at most $-W/8$. Use the forward barrier on the first piece and the reversed barrier on the last. If either is the designated large deviation, use (3) there. If a middle piece is designated, use the ordinary downward exponential bound there instead. In either case the other middle piece, still free, supplies the $O(d^{-1/2})$ density factor for the terminal interval conditional on everything else. Summing over the four choices costs at most
$$
                   C d^{-3/2}e^{-c W^2/d}\le C'W^{-3},
$$
as required for (5).

Multiply (5) by the path and point factors, using $S_d\le f(k)-y-s$. The expected number of suffixes of given $i,k$ is at most
$$
             C e^{L-w_i} e^{f(k)-x-2qj} W^{-3}
                            e^{-(\alpha-\gamma)d}.
$$
Now $2qj\ge qi$ and $\sum_{j-m<k\le j}e^{f(k)}\le C W^3$. Summing by (2) bounds the no-early-descent probability by $Ce^{-x}$.

## 3. A path with an early descent

A first strict crossing below zero at rank $h\le j-m$ may occur before the terminal test. Retain its last high point at rank $i<h$ and the $d=h-i$ steps to that crossing, with weight $e^{-\beta Z_h-qh}$. The expected sum of these weights is bounded by an absolute constant, even summing all $h\ge1$.

To check this use the same point integration over $w_i<s\le w_{i+1}+1$ as above. The walk factor including the weight is
$$
         e^{-s-qi}\,e^{(\gamma-q)d}
                          e^{(1-\beta)(s+S_d)} .
$$
The last exponential is at most one. For $d\le m$, summing the walk probabilities costs at most one for fixed $i,s$ since the first crossing below zero has only one time. In this range $e^{(\gamma-q)d}$ is bounded. For $d>m$ the terminal position is in $[-1,0)$, the reversed sums are negative and the intermediate positions are all in $[0,W]$. The proof of the long-duration case of (5) gives the same bound here. Summing $C W^{-3}\exp(-(\alpha-\gamma+q)d)$ costs a constant. Integrate the remaining $O(e^{L-s-qi})$ factor and sum over $i$ using (2).

After the first negative value, take all further strict descending records through rank $j-m$. Their successive witness lists have expected total product weight at most $\sum_{r\ge0}\theta^r$ by [the record proof](records.md). If the last such record, including the initial negative value, is at $h'$ then the remaining trajectory is nonnegative relative to $Z_{h'}$ through rank $j-m$. Apply the [one-start terminal test](terminal-upper.md) with $\ell=j-h'$ and argument $x+2qj+Z_{h'}$. This gives the probability bound
$$
                   C e^{-\beta x}e^{-\beta Z_{h'}-qh'}.
$$
The second factor telescopes over the initial negative crossing and all further records. The sums multiply by the ordered Poisson factorial argument, with the terminal event using only the fresh future at the last retained endpoint. We impose no conditioning on which candidate list is actually last. This proves a total bound $Ce^{-\beta x}$ for (4).

## 4. Back to a fixed graph

For a free path ending by time $T$ we have $Z_j\le L+\mathrm e T/b-j$. Take
$$
          j=\left\lfloor
               \frac{\mathrm e T/b+L-3\log W}{1-2q}+z
                      \right\rfloor+1.
$$
This exceeds $m$ for $T\ge L^2$ and large $L$. Any such path satisfies (4) with $x=(1-2q)z$. The Poisson number of vertices by $T=np$ is at least $n$ with probability at least $1/3$ for large $n$. By monotonicity the fixed-count probability is at most three times the Poisson probability. Expanding the centering as in [the terminal proof](terminal-upper.md) gives (1).

For $T\ge c_*L^2$ with fixed $c_*>0$ take $m=\lfloor\min(1,c_*/2) W^2\rfloor$ throughout the two terminal tests, retaining $\lfloor W^2\rfloor$ in $w_i$. In (4) and the one-start terminal test use $\tfrac32\log(m+1)$ instead of $3\log W$, a bounded change. All reserves still have order $W^2$ and the estimate (2) is unchanged. The resulting constants may depend on $c_*$.

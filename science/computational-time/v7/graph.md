# How a finite deadline changes the speed calculation

For each $1\le i<j\le n$, include the edge $i\to j$ independently with probability $p$. Write $R_n$ for the longest path from 1 and $H_n$ for the longest path with a free start. The end is always free. Lengths count edges. If every vertex is a compulsory one-round task and independent tasks can run in parallel, $H_n+1$ rounds are necessary along a longest path and sufficient by scheduling each vertex immediately after all its predecessors. The assumption of compulsory tasks is essential.

## Joint estimates

Put $T=np$, $L=\log(1/p)$, $W=L+3\log L$, $\kappa=\pi^2/2$ and $v_0=\mathrm e\exp(-\kappa/W^2)$. For all sufficiently small $p$ and every $T\ge L^2$ we propose
$$
 \begin{aligned}
    \mathbb E|R_n-v_0T+3\log L| &\le C(1+T/L^3),\\
    \mathbb E|H_n-v_0T-L+3\log L| &\le C(1+T/L^3).
 \end{aligned}                                                        \tag{1}
$$
The [record](records.md) and [deadline](terminal-upper.md) estimates give the first upper bound. The [kernel](kernel.md) and [forest](forest.md) estimates give the first lower bound. For the second line use [the free-start upper](free-upper.md) and [lower](free-lower.md) arguments with the [overlap estimate](overlaps.md). No critical-window distributional limit from a previous draft is needed. Below $O_{L^1}(a)$ means a variable with expected absolute value at most $Ca$.

**Choice of start.** On $L^2\le T\le C_0L^3$ one has $H_n-R_n=L+O_{L^1}(1)$ by the triangle inequality on the same graph. An [additional argument](buffer.md) uses a short intervening block to control the discrepancy even at arbitrary larger $T$ with a weaker error.

**Arbitrarily slow departure from the critical scale.** With $c_n=T/L^2\to\infty$, the first line yields the [Stone IX](../v6/CONJECTURES.md) limit in mean absolute error. In detail,
$$
 \mathbb E\left|\frac{\mathrm eT-\frac32\log(\mathrm eT)-R_n}
                        {\mathrm e c_n}-\kappa\right|
 \le C\left(\frac{1+\log c_n}{c_n}+\frac{\log L}{L}\right).
$$
Indeed $\tfrac32\log(\mathrm e T)=3\log L+\tfrac32(1+\log c_n)$ and $L^2(1-v_0/\mathrm e)=\kappa+O(\log L/L)$. A [shorter argument](long.md) for a more restricted range addresses the long regime of [Foss et al., Conjecture 5.16](https://doi.org/10.1214/24-PS28) independently of the third-order estimate.

**Cancellation.** For $t_n=T/L^3$ in any compact subinterval of $(0,\infty)$, expand (1) to get
$$
 R_n=\mathrm eT-\kappa\,\mathrm eT/L^2+
                  (3\pi^2\mathrm e\,t_n-3)\log L+O_{L^1}(1).
$$
Thus for $t_n=1/(\pi^2\mathrm e)+O(1/\log L)$ the third-order speed gain cancels the terminal loss to bounded mean absolute error. For fixed $t_n$ strictly on either side, the residual after subtracting the first two terms has a predictable sign with probability tending to one. Replacing $t_n$ by its limit without a rate can spoil the bounded error.

## Consequences for the infinite graph

Let $C(p)$ be the limiting length per vertex for the free-start height. By the fixed-$p$ law and $0\le H_n\le n$, expectation converges after division by $n$. Sending $n$ to infinity at fixed small $p$ in the second line gives
$$
 \boxed{\displaystyle \frac{C(p)}{\mathrm e p}
  =1-\frac{\pi^2}{2L^2}+\frac{3\pi^2\log L}{L^3}+O(L^{-3}).}       \tag{2}
$$
In fact the first line suffices. For fixed $p$, with probability at least $1-n(1-p^2)^{m-1}$ all vertices after $m$ are reachable from 1 in two steps via vertices $2,\dots,m$. Choose $m=\lceil\sqrt n\rceil$. On this event discarding the initial part of a free path up to its first vertex after $m$ costs at most $m$ edges. Paths entirely inside the initial block have length below $m$. Thus $\mathbb E(H_n-R_n)=o(n)$ at fixed $p$. This isolates the proof of (2) from the more involved free-start analysis.

[Mallein and Ramassamy, Theorem 1.6 and the discussion following it](https://arxiv.org/pdf/1610.04043#page=6) prove the leading deficit and predict precisely this next logarithmic coefficient. Their equation (7.11) discusses the selection connection. The [comparison note](selection.md) treats two particle models by inequalities. The graph and discrete-generation bounded-family proofs are separate. [Ding, Sun and Wilson](https://arxiv.org/abs/1504.00918) previously used exponential-minus-one walks confined to strips and path overlap estimates in the minimum mean-weight cycle problem. We make no priority claim for the strip method. Our main proof obligations here are the record count, the competitive loss estimate and the passage to a finite horizon.

## A separate exact check on the strip

For the walk from zero with increments exponential of mean one minus one, let $P^h(0,y)$ denote the density after killing outside $[0,w]$. Remove the exponential weight by setting $u_h(y)=e^{h+y}P^h(0,y)$. Then $u_1=1$ and
$$
 u_{h+1}(y)=\int_0^{\min(w,y+1)}u_h(x)\,dx,\qquad
 Q_d(z)=1+\sum_{k\ge1}(-z)^k(d-k)_+^k/k!.
$$
For $0\le y\le w$ one has
$$
                \sum_{h\ge1}z^{h-1}u_h(y)=Q_{w-y}(z)/Q_{w+1}(z).
$$
Indeed the right-hand side equals 1 at $y=-1$ and has derivative $z$ times its value at $y+1$ below $w-1$, then zero above that point. Integration gives the recurrence coefficient by coefficient. The [kernel diagnostic](kernel_check.py) compares both methods exactly at 528 triples of integer width, time and target and checks 348 eligible-parent transitions against edge masks. It also evaluates the series at larger indices by polynomial coefficient extraction at two precisions. Agreement there provides a numerical diagnostic only. In particular, large constants at $h=w^3$ are consistent with a bounded factor from a rate shift of order $w^{-3}$.

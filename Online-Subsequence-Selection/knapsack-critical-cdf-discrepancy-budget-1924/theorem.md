# The exact CDF budget for an offline packing profile

A square-root error in a power-law size distribution has a sharp cost in interval discrepancy. We give the equivalence for a prescribed **signed** error interval. Only the width restricts the attainable expected deficits. Every feasible profile can be realized with this exact interval as the cluster set of its CDF error, including for purely atomic laws.

## 1. Results

Let $W$ be a positive random size with CDF $F$. For $n$ iid copies, unit rewards and capacity one, let $P_n$ be the maximum count after seeing all sizes and $P_{f,n}$ the fractional optimum with proportional sizes and rewards. Put
$$
 H_n=\sup_{0\le b\le1}\{n\mathbb E b(W):n\mathbb E[W b(W)]\le1\},
 \qquad D_n=H_n-\mathbb E P_{f,n}.
$$
Here $b$ is measurable and boundary atoms may be split. Absence at infinity, if allowed, contributes zero. These are expected-value comparisons with the fluid bound, not online regret. Fix $d>0$ and set
$$
 a_0=d/(d+1),\quad \gamma=1/(d+1),\quad a=\gamma/2,\quad
 c=(d+1)/(d+2),\quad C=c\gamma/2,\quad t_n=(a_0 n)^a/a .
$$
For a standard normal $Z$, set $K(x)=\mathbb E(\sqrt c\,Z-|x|)_+$. For a positive locally finite Borel measure on the **whole line** write
$$
 \mathcal D(\mu)=\sup_{s<t}|\mu((s,t])-\gamma(t-s)|,\qquad
 P_\mu(x)=\int_{\mathbb R}K(x-y)\,d\mu(y).
$$
At finite discrepancy the potential is finite and uniformly Lipschitz by bounded unit-interval masses and Gaussian tails.

**Theorem 1 (budget equivalence).** Fix real $l\le h$ and a real sequence $(X_n)$. The following are equivalent:

1. For one fixed law, $D_n=X_n+o(1)$ and the normalized error
$$
                  E(t)=\frac{F(t)-t^d}{t^{d+1/2}}                     \tag{1}
$$
satisfies $\liminf_{t\downarrow0} E(t)\ge l$ and $\limsup_{t\downarrow0} E(t)\le h$.
2. There is a positive measure $\mu$ with
$$
               \mathcal D(\mu)\le(h-l)/d,\qquad X_n=P_\mu(t_n)+o(1).   \tag{2}
$$
3. In part 1 the cluster set of $E$ at zero can be made **exactly** $[l,h]$, separately by a strictly positive smooth density on $(0,\infty)$, a purely atomic law, and an atomless singular law of full support on $(0,\infty)$.

For the integral deficit $H_n-\mathbb E P_n$ add $1/2$ to the profile in (2). Thus a limsup bound $B\ge0$ on $|E|$ corresponds to discrepancy at most $2B/d$. A singleton signed interval gives only the constant fractional profile $C$ up to $o(1)$, regardless of its location.

**Theorem 2 (intrinsic minimum).** Suppose $X_n=P_\mu(t_n)+o(1)$ for some $\mu$ of finite discrepancy. Put
$$
 M_*=\sup_{A>0}\limsup_{s\to+\infty}
             \sup_{0\le w\le A}|\mu((s,s+w])-\gamma w|.              \tag{3}
$$
Then $M_*$ is independent of the choice of such a representative. Among fixed laws with $D_n=X_n+o(1)$ and bounded $E$ near zero, the least width of the cluster set of $E$ is $d M_*$ and the least $\limsup |E|$ is $d M_*/2$. Both minima are achieved simultaneously and in each class of part 3. The moving intervals in (3) are tested **first at each fixed maximum length**, not on arbitrary growing windows.

The input is [1864, critical profile representation](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md). It gives equivalence with *some* bounded discrepancy when (1) is merely bounded. Here we keep the numerical error budget with no slack in its limiting value, in both directions and through atom splitting.

## 2. Inverse rank and the actual error

Write
$$
 m(t)=\mathbb E[W1_{\{W\le t\}}],\qquad
 y(v)=\inf\{t:m(t)\ge v\},\qquad v(r)=a_0(ar)^{-1/a}.
$$
For bounded $E$ near zero, [1864 §§2–3](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md) gives on a late half-line
$$
      G(r)=1/y(v(r))=(ar)^2+ar\,b(r),\quad b=O(1),\qquad
      D_n=C+(K'*b)(t_n)+o(1).                                       \tag{4}
$$
Use a bounded extension of $b$ to the left. The kernel $K'(x)=-\operatorname{sgn}(x)\mathbb P(\sqrt c Z>|x|)$ off zero has integral zero. The integral result differs by $1/2+o(1)$ by the same source. Since $G$ is nondecreasing and right continuous,
$$
                  db\ \ge\ -(\gamma+b(r)/r)\,dr .                     \tag{5}
$$
These are inequalities of measures. In particular $b$ has uniformly bounded variation on late unit intervals. Bounded changes of $b$ tending to zero in $L^1$ on moving unit intervals have vanishing effect on (4) by truncation. Also any bounded function varying by $o(1)$ on every fixed moving window contributes $o(1)$ by the zero integral.

For $\alpha>0$ define
$$
 T_\alpha f(r)=\int_1^\infty f(ru)u^{-\alpha-1}\,du
             =r^\alpha\int_r^\infty f(s)s^{-\alpha-1}\,ds .
$$
On bounded functions this is bounded and locally absolutely continuous with $r(T_\alpha f)'=\alpha T_\alpha f-f$ almost everywhere. Thus it varies by $O(1/r)$ on each fixed moving window. If bounded $f$ tends to zero in $L^1$ on moving unit intervals then $T_\alpha f\to0$, by summing the weighted unit intervals in the second expression.

Use $\alpha=2d+1$. Set $t=y(v(r))$ and $S(r)=\int_0^{v(r)}1/y(w)\,dw$. Changing variables $w=v(s)$ gives exactly
$$
 S(r)=(ar)^{-2d}\left(1+\frac{2d}{ar}T_\alpha b(r)\right).
$$
Here $S(r)$ is the CDF mass counting just the used part of a possible boundary atom. Indeed the size-weighted measure is the image of rank Lebesgue measure under $y$ on this small-rank range; dividing by size gives $F(t-)\le S(r)\le F(t)$. Expanding $t=(ar)^{-2}(1+b(r)/(ar))^{-1}$ yields
$$
 \frac{S(r)-t^d}{t^{d+1/2}}
         =d\,(I+2T_\alpha)b(r)+O(1/r).                              \tag{6}
$$
Both $F(t-)$ and $F(t)$ obey the bounds in part 1 with errors $o(1)$ after normalization if the hypothesis holds, by approaching $t$ from the left in the first case. Consequently
$$
           u=(I+2T_\alpha)b\quad\text{lies in }[l/d,h/d]+o(1).         \tag{7}
$$
The increment of the new term on fixed windows is negligible in (4), but ignoring it in (6) would give a spurious shift of the budget.

## 3. Normalizing a primitive exactly

Suppose $u$ is bounded, right continuous and locally of bounded variation on a tail, with $|u|\le A+o(1)$ and $du\ge-(\gamma+\eta(r))\,dr$ for $\eta\ge0$, $\eta\to0$. There is a right-continuous function $w$ on $\mathbb R$ such that
$$
        |w|\le A,\qquad dw+\gamma\,dr\ge0,\qquad w-u\to0
                         \quad\text{at }+\infty.                    \tag{8}
$$
First clip to $[-A,A]$. This preserves the lower derivative bound by comparing increments (clipping is increasing and 1-Lipschitz). For $A=0$ we are done. Otherwise on a late half-line starting at $r_0$ take
$$
 \epsilon(r)=\frac2\gamma\sup_{s\ge r_0}
          \eta(s)\exp(-\gamma|r-s|/(2A)).
$$
This function tends to zero, majorizes $2\eta/\gamma$ and satisfies $|\epsilon'|\le\gamma\epsilon/(2A)$ almost everywhere by the two-sided exponential ratio bound, including the trivial identically zero case. Choose $r_0$ so $\epsilon\le1/2$. Multiply the clipped function by $1-\epsilon$; its derivative is bounded below by
$$
         [-(1-\epsilon)(\gamma+\eta)-\gamma\epsilon/2]\,dr
                   \ \ge\ -\gamma\,dr .
$$
Extend constantly to the left with the joining value. This proves (8).

Apply (8) to $u-(h+l)/(2d)$ from (7), with $A=(h-l)/(2d)$. Its derivative has the needed lower bound by (5) and the $T_\alpha$ derivative formula. The resulting $\mu=\gamma\,dr+dw$ is positive with discrepancy at most $2A$. Integration by parts gives $P_\mu=C+K'*w$ since $\int K=c/2$, $K$ is continuous and the boundary terms vanish. Constants and the slowly varying correction in (7) do not affect (4) in the limit. This proves part 2.

## 4. Inversion and endpoint freedom

Conversely suppose (2). Take a bounded right-continuous primitive $w$ with $dw=\mu-\gamma\,dr$, e.g. normalize $w(0)=0$. Its oscillation on the whole line is $\mathcal D(\mu)$. Write $m_-=\liminf_{r\to\infty}w(r)$ and $m_+=\limsup_{r\to\infty}w(r)$. The interval
$$
                    [\,l/d-m_-,\ h/d-m_+\,]
$$
is nonempty. Add to $w$ a continuous function taking values in this interval, alternating between its ends along points where $w$ tends respectively to $m_-,m_+$. Choose those points at least doubling in succession and interpolate linearly between them. This adds a function of derivative $O(1/r)$, varying negligibly on fixed windows. Call the sum $u$. It has lower and upper limits $l/d,h/d$, $du\ge-(\gamma+O(1/r))\,dr$ and $C+(K'*u)(t_n)=X_n+o(1)$.

Invert (7) by
$$
                     b=(I-2T_{\alpha+2})u.                           \tag{9}
$$
This works because $2T_\alpha T_{\alpha+2}=T_\alpha-T_{\alpha+2}$ by integrating the dilation kernels, and the two operators commute. Thus $(I+2T_\alpha)b=u$ exactly. The correction again has derivative $O(1/r)$, so $b$ is bounded, has uniformly bounded variation on late unit intervals, and $db\ge-(\gamma+O(1/r))\,dr$.

We detail why the [three realizations in 1864 §§4–5](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md) keep the endpoints, even near jumps.

1. Smooth with a nonnegative, even, smooth probability density supported inside $(-1,1)$ by averaging $b(r+v/r)$ against that density in $v$, then multiply by $1-1/\log r$. Denote the result by $b_s$. The unscaled average has derivative at least $-\gamma-O(1/r)$: each change of variable $r+v/r$ is increasing with derivative $1+O(1/r^2)$, so the lower bound follows by increments. Thus $G_s=(ar)^2+ar b_s$ has $G_s'/(ar)\ge\gamma/\log r-O(1/r)>0$. The average differs from $b$ in $L^1$ on $[r-1,r+1]$ by $O(1/r)$ via the variation on $[r-2,r+2]$ times twice the maximum shift. The scaling changes it by $o(1)$ uniformly.
2. Use $G_s$ itself for the smooth law. For the atomic law take its left-node values on the half-open cells of the mesh $r_i=\sqrt i$. For the singular law interpolate these same nodal values with a fixed continuous strictly increasing singular CDF on the unit interval rescaled to each cell. Write $\widetilde G$ for any resulting function and $\widetilde b=(\widetilde G-(ar)^2)/(ar)$. These are the choices in 1864. The mesh near $r$ is $O(1/r)$ and all values stay between the two nodal ones. Thus $\widetilde b$ is bounded. The integral of $|\widetilde b-b_s|$ over $[r-1,r+1]$ is $O(1/r)$: bound the integral of the corresponding difference of $G$'s by the mesh times the telescoped increments $G_s(r+2)-G_s(r-2)=O(r)$, then divide by at least $a(r-1)$.
3. These facts imply $(K'*\widetilde b)(t_n)=(K'*u)(t_n)+o(1)$ and $T_\alpha(\widetilde b-b)(r)=o(1)$. More precisely, $\widetilde b(r)$ lies between the infimum and supremum of $b$ within distance $O(1/r)$ of $r$, up to $o(1)$: this holds for smoothing by positivity, and replacing the nodal factors $(ar_i)^2,ar_i$ by the corresponding factors at $r$ costs $O(1/r)$ after division. Since $T_\alpha b$ varies by $o(1)$ there, $\widetilde u=(I+2T_\alpha)\widetilde b$ lies in the same local range of $u$ up to $o(1)$. It therefore stays in $[l/d,h/d]+o(1)$ **and reaches both ends in the limit**. Indeed near an upper-extreme point $r$, evaluate instead at $r+r^{-1/2}$: the local interval lies to the right of $r$, where $u$ cannot drop faster than $\gamma+O(1/r)$. At a lower-extreme point evaluate at $r-r^{-1/2}$ and use the same bound to the left.

On the small-rank tail let $\widetilde y(v(r))=1/\widetilde G(r)$ and push forward $dv/\widetilde y(v)$ by $\widetilde y$. The pushforward construction and completion away from zero in 1864 give the stated three probability laws, with exactly this generalized inverse of the size-weighted distribution and $F(t)=t^d(1+O(\sqrt t))$. By (4) and step 3 they give the required deficits.

It remains to pass from split atoms in (6) to the actual CDF. For the two strictly increasing continuous choices of $\widetilde G$, all sufficiently small sizes occur in the parametrization and there are no atoms there. For the staircase, on each plateau of $\widetilde y$ the split mass ranges between the two endpoint masses of that atom, using one-sided limits as needed. Equation (6) therefore bounds both normalized endpoint values. In a gap of the atomic support $F$ is constant and
$$
                 E'(t)=t^{-3/2}\left(\tfrac12-(d+1/2)F(t)/t^d\right)<0
$$
near zero. So the endpoint bounds hold throughout. Any sequence attaining the upper split limit forces the upper actual limit, since $F(t)\ge S$; the lower limit follows from $F(t-)\le S$ by approximation from the left. Finally (1) is right continuous, with only upward jumps as $t$ increases. Thus every intermediate level is approached at zero: take a value above it followed by one below it arbitrarily near zero, and use the first downward crossing. This proves Theorem 1.

## 5. Reading the minimum from any representative

The quantity (3) equals the supremum of $\mathcal D(\lambda)$ over vague subsequential limits of $\mu(s_j+\cdot)$ with $s_j\to\infty$. Such limits exist along subsequences by the unit mass bound. One inequality follows by testing intervals with non-atomic endpoints, then approximating half-open intervals. For the converse take intervals of bounded length, translate their left endpoints to zero, and pass to a subsequence with lengths converging to $w$. The upper limiting mass is at most $\lambda([0,w])$, the lower limiting mass at least $\lambda((0,w))$, by slightly expanding and shrinking before passing to the limit. Both obey the same discrepancy bound by endpoint approximation, including $w=0$ where the lower bound is trivial. This proves the equality. By [1864 §6](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md), two measures of finite discrepancy representing the same profile modulo $o(1)$ have the same translated limits. Thus $M_*$ is intrinsic and is at most the discrepancy of any representative.

We can reach this bound. Let $w$ be a bounded primitive of $\mu-\gamma\,dr$. By (3), the oscillation of $w$ on every sufficiently late interval of length $3j$ is at most $M_*+1/j$, for each positive integer $j$. Choose successive nodes $x_i\to\infty$ with gaps $j_i=x_{i+1}-x_i$ tending to infinity, nondecreasing by increments of at most one, slowly enough for this bound on each two-gap interval $[x_{i-1},x_{i+1}]$ with $j=j_i$. For instance retain each integer gap until the preceding node is past the threshold for the next gap. Center the range of $w$ on that interval by its midrange $m_i$. Interpolate the $m_i$ linearly at the nodes to obtain $m$. On $[x_i,x_{i+1}]$ both centers work, so $|w-m|\le M_*/2+o(1)$. The slopes of $m$ tend uniformly to zero since the $m_i$ are bounded. Apply (8) to $w-m$ with $A=M_*/2$. The resulting primitive gives a measure of discrepancy at most $M_*$ and the same profile, since the subtracted function has negligible increments on fixed windows. Theorem 1 with the centered interval of width $dM_*$ now gives Theorem 2.

## Context and checks

The input is the Gaussian deficit and rank theory referenced above, not a sampling theorem. For background see [Boshuizen–Kertz on smallest fit](https://doi.org/10.1239/aap/1029954272) and [Arlotto–Xie §9 on the offline bound](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21). Literature checks on 2026-12-13 included smallest-fit asymptotics, regular variation, order-statistic sums and offline packing; no historical priority is asserted.

Run **python3 -IB verify.py** and compare **replay.txt** for finite exact examples testing the dilation inverse, generalized inverse values at split ranks and the moving-window discrepancy reduction. The profile, asymptotic and singular-law assertions are analytic, not inferred from finite tests.

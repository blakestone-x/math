# Simultaneous degree, location and delay budgets

The fixed-budget estimate acquires a factor when the number of locations increases. We give bounds with constants independent of both budgets.

**Proposed uniform theorem.** In the [location theorem](locations.md), take $L=\log(1/\epsilon)$ and $k'=\min(k,\lceil L\rceil)$. Use the finite minimization (1) there. For all $k\ge1$ and all sufficiently small $\epsilon$,
$$
 \boxed{d_k(\epsilon)\asymp k'D_{k'}(\epsilon).}                   \tag{8}
$$
The upper estimate holds simultaneously with peak proper delay at most $C/\epsilon$, the least possible order even without location restrictions.

In particular, order $L$ distinct locations are necessary and sufficient for order $L^2$ determinant degree. When $k\to\infty$ and $k=o(L)$ the extra cost satisfies
$$
 \log\frac{d_k(\epsilon)}{kL}\sim\frac{5L}{2k}.                    \tag{9}
$$
The [allocation table](allocation.md) concerns fixed $k$. For growing $k$ use the inverse count there before taking any limit.

## 1. The comparison problem

For $D=D_k$, put $R=D/L$. For $1\le k\le\lceil L\rceil$, one has $1<R\le\exp(C L/k)$. The lower inequality follows from the positive demands in the inverse count. For the upper one take $G=1$ and allocate at least $\lfloor(k-1)/8\rfloor$ refinements per change. In the notation of the inverse count,
$$
 K=1+2h+6s-\text{saving}=\frac{(5/2)L-4\log L}{\log R}+O(1).
$$
Apply this at the least feasible $R$ and just below it to obtain the same equality with $k$ on the left. The two bounds use only the ceiling errors and the binary saving. This gives (9) from (8). In particular $R$ is large when $k/L$ is small.

## 2. A covering estimate counting multiplicity

Let $d$ be the determinant degree of a feasible design. At one change put $T=\log(1/\sigma_i)$ and measure height by $t=\log(r/\sigma_i)$, so $T=L/2$ or $L$. By (3) of [the location theorem](locations.md) the determinant loss at some horizontal position is at least $ct$ for $a\le t\le T+\log r_0$, with fixed $a>1$ sufficiently large.

On any subinterval where a specified group of poles supplies at least $ct/2$, put the log widths $\log(\gamma/\sigma_i)$ of this group in unit bins labeled by their integer left endpoints $b$. For every occupied bin let $m_b$ be its total degree and set
$$
 M_b=\sum_j m_j e^{-|j-b|}.
$$
Then $\sum_b M_b\le C d$. The subinterval is covered by one interval for each occupied bin, namely
$$
 t\, e^{|t-b|}\le C(M_b+L),\qquad a\le t\le T+\log r_0 .             \tag{10}
$$
Indeed if $|t-b|\le3$ for some occupied bin this is immediate. Otherwise apply the exponential bound following (4). On each side the contribution is at most $C e^{-|t-b|}M_b$ for the nearest occupied bin on that side. At least one side supplies $ct/4$. Each set (10) is an interval since $t>1$. Any segment $[u,v]$ in that interval satisfies
$$
 v-u\le 2\log\frac{C(M_b+L)}{\sqrt{uv}}.                            \tag{11}
$$

Applying (11) with the full group on $[T/3,2T/3]$ and using concavity of log gives
$$
 L\le C k\log\left(C(1+d/(kL))\right).
$$
Pad unused counts with zero mass. Consequently, for $k\le c_0 L$ with sufficiently small absolute $c_0$,
$$
 B=2\log(d/(kL))\ge c L/k .                                         \tag{12}
$$

## 3. Logarithmic factors in the lower bound

For $k\ge c_0 L$ use the unrestricted [degree bound](../2026-12-19-heat-cost/cost.md) $d\gtrsim L^2$ and Section 1. For bounded $k$ use the fixed-budget theorem. We may assume $k_0\le k\le c_0 L$, taking $k_0$ sufficiently large, and $d\le kD_k$. Thus $B\le C L/k$ as well. All constants below are uniform on this range.

Choose $G$, the distinguished pole and the assignment as in Section 3 of [the location theorem](locations.md). Again $dG\ge cL$, by the fixed-radius estimate or (12) when $G$ is bounded below. Write $A=1/G$ at the distinguished change and $A=G$ elsewhere. The exterior contribution, including the distinguished pole, is at most $C d A r$, provided $r<G/2$ in the distinguished case. With sufficiently large fixed $C_0$ take
$$
 t_{\rm end}=T-\log(dA/L)-C_0 .
$$
This lies between $3T/4$ and $T+\log r_0$ for all sufficiently small losses. Indeed $cL\le dA\le C d^2/L$ and $\log d\le\log(kL)+C L/k$. At the distinguished change the end radius is $e^{-C_0}GL/d<G/2$. At the end the exterior contribution is at most $ct_{\rm end}/2$ and hence at most $ct/2$ throughout $[a,t_{\rm end}]$, since $e^t/t$ is increasing. Thus (10) applies using only the $n=n_i$ local locations.

This forces $n\ge c' k$. Otherwise (11) on $[T/3,2T/3]$ would give
$$
 L\le C n\log(C(1+d/(nL)))\le C' n\left(L/k+1+\log(k/n)\right),
$$
which fails for sufficiently small $n/k$. Zero local locations cannot cover this interval.

Partition $[a,t_{\rm end}]$ by the covering intervals into consecutive segments, each in a distinct bin's interval. Extend as far as possible from the current endpoint, which uses a new bin each time. Pad at the beginning by degenerate segments at $a$ with $M_b=0$ to have $n$ segments. Denote the endpoints by $t_0,\ldots,t_n$. Choose the last index $j$ with $t_j<a+jB$ if such exists, and take $j=0$ otherwise. The initial length through $j$ is at most $jB$. For $l>j$, use (11) in the form
$$
 t_l-t_{l-1}\le B+2\log\frac{C k(M_b+L)}d
       +\log(L/t_{l-1})+\log(L/t_l).
$$
The sum of the positive parts of the second term is $O(k)$ by $\log^+ x\le x$, the mass bound and (12). The starting endpoint $t_j$ costs at most $\log L$, and the rest cost $O(k)$ in total since $t_l\ge lB\ge c l L/k$ for $l>j$ and $\sum_{l=1}^k\log(k/l)\le k$. The case $j=n$ needs only the initial bound. Consequently
$$
 t_{\rm end}\le n B+\log L+O(k),\qquad
 T\le\log(dA)+2n\log(d/(kL))+O(k).                                  \tag{13}
$$

Keep this allocation, padding spare counts, but take $\widetilde G=\min(1,kG)$ and trial degree $\widetilde d=C_1 d/k$ in (1). Then $\widetilde d\widetilde G\ge L$ for large enough $C_1$. Each $\widetilde A$ is at least $A/k$, so replacing $dA$ in (13) by $\widetilde d\widetilde A$ loses at most $2\log k$. Since $n\ge c'k$, adding $2n\log C_1$ absorbs this loss and the entire $O(k)$ term. This proves feasibility and $kD_k\lesssim d$.

## 4. Uniform construction and delay

It suffices to use at most $\min(k,\lfloor c_0L\rfloor)$ locations. For larger $k$ this restriction costs only a bounded factor by Section 1. With this reduced budget write $D=D_k$ again. The ratio $D/L$ is at least a large constant by Section 1 and the choice of $c_0$. Use Sections 4 through 7 of [the location theorem](locations.md) with the stopping and minimum-width convention of [the delay proof](allocation.md). We check uniformity explicitly.

* In the kernel (6) the estimate $h m^2/D^2=O(1/L)$ holds uniformly using $D\ge L$ and the ceilings. Normalization costs $O(D)$ with $\log D=O(L)$. The angle buffers use a fixed $b_0$ and threshold $\eta$ at every depth.
* Each update is a convex average of two functions in $[0,1]$. In the inner half the old coefficient is at most $\epsilon^{12}$. In the annulus both approximations are accurate to the existing additive error plus $O(\epsilon^{12})$. Outside the parent the new coefficient is at most $\epsilon^{12}$. The accumulated additive error in (7) is thus at most $C(k+1)\epsilon^{12}\le C'\epsilon^{11}$, while the decaying term has a single uniform constant. Its square root still gives the stated moment and score estimates with uniform constants. There are four edge gates independently of depth.
* The common denominator uses multiplicity $O(D)$ per location. Each local pair of trigonometric polynomials enters the update linearly in the previous approximation, so the sum of their degrees suffices at that location. The determinant degree is $O(kD)$. Along each of the eight chains the widths decrease geometrically by the factor $b_0(L/D)^2$ after the first local width, except possibly at the final floor $D\epsilon$. Every width, including the base, is at least $D\epsilon$. Thus the sum of reciprocal widths is $O(1/(D\epsilon))$ by a geometric sum and one extra term per chain. The trace bound gives peak proper delay $O(1/\epsilon)$.

Finally the fixed constant reduction in working loss preserves this estimate. Keep $G$ and the counts, and multiply $D$ by a fixed sufficiently large constant in (1). This absorbs both the fixed changes in $\sigma_i$ and the ratio of the new $L$ to the old one at every exponent. The independent [delay lower bound](../2026-12-19-heat-cost/speed.md) finishes the claim.

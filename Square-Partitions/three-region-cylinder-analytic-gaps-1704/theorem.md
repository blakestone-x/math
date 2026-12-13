# Analytic gap coordinates at the three-region cylinder transition

A consequence and extension of [batch 1698](../three-region-cylinder-critical-stability-1698/theorem.md). Its cubic exceptional direction concerns **straight lines** in the prescribed volumes. There is no upper bound on the order of divergence along regular analytic curves, even with the circumference held fixed.

## 1. Definitions

Use the labeled relative-perimeter problem on the free-wall cylinder $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$ with three prescribed areas $A=(A_1,A_2,A_3)$ summing to $H$. Put
$$
c=\pi/6+\sqrt3/4,\qquad H_*=\frac{5}{3c},\qquad
a_*=\frac{H_*}{3},\qquad A_*=(a_*,a_*,a_*),\qquad
\rho=\|A-A_*\|_\infty .
$$
Work in a sufficiently small open neighborhood of $A_*$ inside the box of 1698. The four comparison families are indexed by $0$ (transverse strips, cost $M_0=3$) and $i=1,2,3$ (the half-chain with winding label $i$, cost $M_i$ and the other two labels filling the disks). Write $m=\min M_i$ over all four. The distance of partitions is the sum of label symmetric differences; $d_{\rm opt}$ is distance to all minimizers at the same prescribed areas, and
$$
\mathcal B(A)=\sup_{0<L-m<\infty}\frac{d_{\rm opt}^2}{L-m},
\qquad L=\tfrac12\sum_i P(E_i;C_H).
$$
Use the two positive distances between competing families at the central tie from 1698, §4:
$$
d^*_{0i}=d^*_{i0}=D,\qquad d^*_{ij}=H_*\quad (1\le i\ne j\le3),
$$
where $p=H_*/2$ and
$$
D=8\left[(2/3-cp)p/3+p^2\int_{1/6}^{1/2}\sqrt{1-v^2}\,dv\right]<H_*.
$$

## 2. A uniform law for arbitrary approaches

Set $x_i=M_i-3$ and $x_0=0$. Define $J=\arg\min_{0\le i\le3}x_i$ (all winners), $g_i=x_i-\min_jx_j$, $w_i(J)=\min_{j\in J}d^*_{ij}$ for $i\notin J$.

**Theorem.** The three chain coordinates $(x_1,x_2,x_3)$ form an analytic coordinate system at $A_*$. Thus all cost ties there, including ties among losing families, are given simultaneously by linear comparisons. Uniformly for $0<\rho$ sufficiently small,
$$
\boxed{\displaystyle
\mathcal B(A)=(1+O(\rho))\max_{i\notin J}\frac{w_i(J)^2}{g_i}.} \tag{1}
$$
The error is relative with no lower bound on the ratio of the smallest positive gap to $\rho$. For instance, when strips are among the winners, every losing chain has weight $D$; when they are not, losing chains have weight $H_*$ and strips have weight $D$. At $\rho=0$ all four families minimize and $\mathcal B$ is finite instead.

**Proof.** The signed continuation through equal disk volumes in 1698, §5, makes the costs analytic. The linear part in §6 there gives the Jacobian
$$
\frac c5(7\mathbf1\mathbf1^{\mathsf T}-6I)
$$
with eigenvalues $3c,-6c/5,-6c/5$. Hence the analytic inverse function theorem applies. In particular only the central point has all four costs equal locally.

By 1698, Theorem 1, $\mathcal B$ lies between $W$ and $W+10^6$, where $W$ is the maximum of the squared distances of rival families to the minimizing union divided by their respective positive gaps. At fixed data the cylinder isometries act transitively on each of the four families without relabeling, as in §4 there. Each pairwise distance is $d^*_{ij}+O(\rho)$: the normalized unit-period model boundaries move by at most $C\rho$ by bounded derivatives on a smaller neighborhood, uniformly under isometries, and the boundary tube bound converts this to area. The same estimate passes to the minimum over any nonempty subset of other families. Thus $W$ is the maximum in (1) times $1+O(\rho)$, uniformly even if the identity of that maximum changes. Each $g_i$ is $O(\rho)$ by smoothness and every $w_i$ is bounded below by a positive constant. Away from the central point at least one rival exists, so the additive $10^6$ gives only another $O(\rho)$ relative error. This proves (1).

## 3. Every analytic approach

Suppose $A(t)$ is a nonconstant real analytic germ at zero with $A(0)=A_*$, approached from $t>0$. Eventually the winner set $J$ is constant, since every analytic cost difference either vanishes identically or has a fixed sign on a sufficiently small right-hand interval. For each nonwinner write
$$
g_i(t)=b_it^{r_i}+O(t^{r_i+1}),\qquad b_i>0,\qquad
r=\max_{i\notin J}r_i .
$$
Then
$$
\mathcal B(A(t))=t^{-r}\max_{r_i=r}\frac{w_i(J)^2}{b_i}+O(t^{1-r}) .
\tag{2}
$$
This follows directly from (1) since $\rho=O(t)$. In particular in cost coordinates the path $(2t,t,t^r)$ for any integer $r\ge2$ makes strips the only minimizing family, nonzero velocity also in the original volume coordinates and $\mathcal B\sim D^2/t^r$. The divergence order is not an artifact of stopping the parametrization to high order.

## 4. Even at fixed circumference

If $H=H_*$ and $A\ne A_*$ put
$$
T=\max_i A_i-a_*,\qquad
\Delta=\max_i A_i-\max\{A_i:A_i<\max_j A_j\}.
$$
Here indices in the volume formulas run from 1 to 3. Both $T,\Delta$ are positive; in particular the second maximum defining $\Delta$ skips any exact tie at the top. Uniformly as $A\to A_*$ on this plane, exactly the chains of largest volume label minimize, and
$$
\boxed{\displaystyle
\mathcal B(A)=\frac{H_*}{2}(1+O(\rho))
\max\left\{\frac{D^2}{T},\frac{H_*^2}{\Delta}\right\}.} \tag{3}
$$

Indeed $T\ge\rho/2$ because the three changes sum to zero. A chain with largest winding label costs $3-2T/H_*+O(\rho^2)$ by the Jacobian, strictly less than strips. For all pairs of chain roles the stronger difference formula is
$$
M_i-M_j=(A_j-A_i)(2/H_*+O(\rho)).
$$
Unlike two separate Taylor expansions this remains useful at arbitrarily small splits. The difference vanishes identically on $A_i=A_j$ by label symmetry; integrate its derivative from that hyperplane along the pair difference keeping the sum fixed, using the Jacobian and bounded second derivatives. This proves the exact order comparison and (3) by (1).

Finally consider the path
$$
A(t)=(a_*+t,\ a_*+t-\epsilon(t),\ a_*-2t+\epsilon(t)),\qquad
0<\epsilon(t)=o(t).
$$
Here $T=t$, $\Delta=\epsilon(t)$ for small positive $t$. Formula (3) gives
$$
\mathcal B(A(t))=\frac{H_*^3}{2\epsilon(t)}(1+O(t)).
$$
The choices $\epsilon(t)=t^r$, $r\ge2$ integer, give every higher analytic order with nonzero velocity. A smooth example $\epsilon(t)=\exp(-1/t^2)$, extended by zero at zero, gives faster than any power. In contrast setting $\epsilon=0$ identically creates an exact tie and the definition now gives $\Delta=3t$, only order $t^{-1}$. Thus resolving an arbitrarily narrow strict split is different from combining the two winning families.

**Scope and provenance.** The input inequalities, local analytic model and central distances are from [1698](../three-region-cylinder-critical-stability-1698/theorem.md), with the underlying chain comparison from [1695](../three-region-cylinder-unequal-phase-1695/theorem.md). The inference here uses the inverse function theorem and analytic difference factorization, not a new variational estimate or a change to the straight-ray classification. The local-coordinate observation and the regular example in §3 arose in the independent review of 1698. No priority claim is made.

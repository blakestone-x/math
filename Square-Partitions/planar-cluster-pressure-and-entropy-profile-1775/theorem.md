# Uniform absolute pressures and entropy semiconcavity of the planar cluster profile

## 1. Statement

For a positive finite list $A=(A_1,\ldots,A_N)$, let $I(A)$ be the minimum in the full plane of
$$
 \mathcal P(E)=\tfrac12\sum_{i=0}^N P(E_i),\qquad |E_i|=A_i\quad(1\le i\le N),
$$
over pairwise essentially disjoint prescribed finite-perimeter chambers with exterior $E_0$ the complement of their union. Thus each interface has unit tension and counts once. Neither competitors nor minimizers are required to have connected chambers. For **any** minimizer at $A$, let $p=(p_i)$ be its pressure vector, exterior pressure zero; on an arc oriented with $i$ on the left, counterclockwise turning curvature is $p_i-p_j$ if $j$ is on the right.

**Theorem.** There are absolute positive constants $C,K$, independent of the number of chambers, their areas, and the choice of minimizer, with the following properties. For any lower bound $a>0$ and all $A_i,B_i\ge a$:

1. Each pressure satisfies
$$
 \boxed{|p_i|\le C a^{-1/6} A_i^{-1/3}.} \tag{1}
$$
2. The profile satisfies the global upper support inequality
$$
 \boxed{I(B)\le I(A)+p\cdot(B-A)+\frac K{\sqrt a}
         \sum_{i=1}^N \big[B_i\log(B_i/A_i)-B_i+A_i\big].} \tag{2}
$$
In particular $I(A)-(K/\sqrt a)\sum_i A_i\log(A_i/a)$ is jointly concave on $[a,\infty)^N$. The slope in (2) is for the specified minimizer; no differentiability of $I$ or uniqueness of the pressures across different minimizers is presumed.
3. In both directions,
$$
 |I(B)-I(A)|\le C a^{-1/6}\sum_i |B_i^{2/3}-A_i^{2/3}|. \tag{3}
$$

For unit areas (1) bounds **every** pressure absolutely by a universal constant. More generally $\sqrt{\min_i A_i}\max_i|p_i|\le C$, with an extra factor $(\min_j A_j/A_i)^{1/3}$ available in the individual bound. These are not pressure positivity, convergence of each individual pressure to the honeycomb pressure, or concavity of the uncorrected profile. The exponent on $A_i$ in (1) is not claimed optimal.

The geometric dependency is [the planar uniform estimates, Theorem A](../planar-cluster-uniform-regularity-1757/theorem.md), in fact only the upper length and chamber perimeter bounds, plus the classical qualitative planar regularity, compactness of the minimizing network and pressure convention used there. We use the field from [the area repair argument](../planar-cluster-uniform-regularity-1757/repair.md) with a weighted Euclidean norm. No pressure concentration theorem is needed.

## 2. A two-sided comparison which does not differentiate the profile

For $t>0$ we have
$$
 -9\sqrt t\ \le\ I(A+t e_i)-I(A)\ \le\ 2\sqrt{\pi t}, \tag{4}
$$
where $e_i$ is the $i$th coordinate vector. To increase one chamber, place a disjoint round disk of area $t$ in the unbounded exterior at positive distance from the compact cluster. This is an admissible additional component of that label.

Conversely start from a minimizer at $A+t e_i$, and write $E$ for chamber $i$. Put $l=\sqrt t$. Translate a square grid of side $l$. For each open square $Q$ record
$$
 u_Q=|E\cap Q|,\qquad d_Q=\mathcal H^1(E\cap\partial Q)
$$
using the regular open representative. For almost every translation no grid line contains a positive length of existing boundary, and the lines cut the finite network transversely whenever they meet it, away from junctions. Averaging over one translation period and summing by Fubini gives expected $\sum_Q d_Q=4|E|/l$: each of the two directions costs $|E|/l$ and is counted on both sides. Choose a generic translation with sum at most this average.

There are only finitely many positive $u_Q$ by boundedness, their sum is $|E|>t$, and each is at most $t$. Order these squares by nondecreasing $d_Q/u_Q$ and take the shortest initial list whose areas sum to at least $t$. Its total area is at most $2t$, and its area-weighted mean ratio is at most the overall mean. Hence the sum of its $d_Q$ is at most $8\sqrt t$. Reassign $E$ on these squares to the exterior, taking only the required fraction of the last square by a parallel line cut. The area swept inside $E$ in the last square is continuous from zero to the full amount, and the cut costs at most $l$ even if it is not transverse. No other prescribed area changes. Relabeling a whole side of an existing interface does not add length there: it remains a single interface or disappears. New length is bounded by the selected grid costs and the one last cut. This proves the lower inequality in (4). In particular the two signs have been compared without assuming a ball of uniform radius inside a chamber, or even a positive density estimate.

## 3. A weighted volume variation

Normalize for now to $A_i\ge1$. At a fixed minimizer set $M=\max_i |p_i|$, a finite number not yet bounded uniformly. Write $\mu$ for interface length once, $T=\tau\otimes\tau\,\mu$ for its tangential stress, and $p(x)=\sum_{i\ge1}p_i\mathbf1_{E_i}(x)$. We prove that for absolute $\delta>0$, $C_0>0$,
$$
 I(A+h)\le I(A)+p\cdot h+C_0(1+M)|h|_A^2,\qquad
 |h|_A^2=\sum_{i=1}^N h_i^2/A_i,\quad |h|_A\le\delta . \tag{5}
$$
Here and below the varied target need only be positive: for $\delta\le1/2$, $|h_i|\le\delta\sqrt{A_i}\le A_i/2$ ensures this even on the lower boundary.

Choose a fixed smooth nonnegative radial mollifier $\zeta$ supported in the unit disk, integral one, and use $\zeta_b(x)=b^{-2}\zeta(x/b)$ at a small **fixed** absolute radius $b$. By the geometric dependency we can ensure
$$
 \sup_x (\zeta_b*\mu)(x)\le C,\qquad
 bP(E_i)/A_i\le 1/16
$$
simultaneously: $\mu(B_b(x))\le C b$ and $P(E_i)\le C A_i$. For a real vector $z$ define
$$
 f_z=\sum_i (z_i/A_i)\mathbf1_{E_i},\qquad
 Y_z=\nabla\Phi*(\zeta_b*f_z),\qquad \Phi(x)=\frac1{2\pi}\log|x|.
$$
Thus $\|f_z\|_2=|z|_A$. The fields are smooth and decay at infinity for each fixed cluster. We need no uniform displacement bound. With $W=D^2\Phi*f_z$, the Fourier multiplier $\xi\otimes\xi/|\xi|^2$ has Frobenius norm one off zero, so $\|W\|_2=|z|_A$ by Plancherel. Now $DY_z=\zeta_b*W$, $\operatorname{div}Y_z=\zeta_b*f_z$, and
$$
 \|DY_z\|_\infty+\|DY_z\|_{L^2(dx)}+\|DY_z\|_{L^2(d\mu)}\le C|z|_A . \tag{6}
$$
Indeed the first follows by Cauchy–Schwarz with $\|\zeta_b\|_2$, the second by averaging, the third by integrating $|\zeta_b*W|^2\le\zeta_b*|W|^2$ against $\mu$. All constants are now absolute.

Write $(Bz)_i=\int_{E_i}\operatorname{div}Y_z$. Each column $j$ of $B-I$ has absolute sum at most $\|\zeta_b*\mathbf1_{E_j}-\mathbf1_{E_j}\|_1/A_j\le bP(E_j)/A_j\le1/16$ by the finite-perimeter translation inequality. Moreover $B_{ij}A_j=B_{ji}A_i$ by symmetry of convolution. Thus $B$ is self-adjoint for the inner product of $|\cdot|_A$, and the spectral radius bound from the column sums gives
$$
 |(B-I)z|_A\le |z|_A/16,\qquad |B^{-1}z|_A\le2|z|_A . \tag{7}
$$
In particular this passage from column sums to a Euclidean estimate loses no factor depending on $N$ or the area ratio.

For $F=\mathrm{id}+Y_z$ the exact area equations are
$$
 h=Bz+U(z),\qquad U_i(z)=\int_{E_i}\det DY_z .
$$
Indeed $\det DF=1+\operatorname{div}Y_z+\det DY_z$ in two dimensions. By (6),
$$
 |U(z)|_A\le \|U(z)\|_1\le\tfrac12\|DY_z\|_{L^2(dx)}^2\le C|z|_A^2 .
$$
Consequently $z\mapsto B^{-1}(h-U(z))$ maps the closed ball $|z|_A\le4|h|_A$ into itself for $\delta$ small, and has a fixed point by Brouwer's theorem. Throughout the ball $\|DY_z\|_\infty\le1/4$ after decreasing $\delta$. The inverse equation $x=y-Y_z(x)$ is a contraction, so $F$ is globally bi-Lipschitz, orientation preserving. It maps the entire partition to one of the requested areas. If compact support is desired for the field, it suffices to cut off outside a sufficiently large neighborhood of the cluster, where the field and its derivative decay; this does not change the image of the prescribed chambers or its interfaces.

For any smooth field $Y$ on a neighborhood of the cluster the first variation identity is $\int DY:dT=\int p(x)\operatorname{div}Y(x)\,dx$, by integration along arcs and triple-point balance. The length expansion, (6) and the exact area equations give
$$
 \begin{aligned}
 I(A+h)-I(A)
 &\le \mathcal P(F(E))-\mathcal P(E)\\
 &\le \int DY_z:dT+C\int |DY_z|^2\,d\mu\\
 &=p\cdot h-\sum_i p_i U_i(z)+C\int |DY_z|^2\,d\mu\\
 &\le p\cdot h+C(1+M)|z|_A^2.
 \end{aligned}
$$
This proves (5). The multiplier cost is kept here, not dropped.

## 4. Absorbing the largest pressure

Choose $i$ with $|p_i|=M$ and, if $M>0$, put $h=-t\operatorname{sgn}(p_i)e_i$, where $0<t\le\min(\delta,1/2)$ is fixed so that $C_0t\le1/2$. For **either** sign, (4) gives $I(A+h)-I(A)\ge-9\sqrt t$. Consequently (5) implies
$$
 tM\le9\sqrt t+C_0(1+M)t^2/A_i\le9\sqrt t+C_0t^2+\tfrac12tM .
$$
This bounds $M$ by an absolute constant. In particular neither a pressure sign assumption nor an estimate on the graph distance to the exterior was used. We obtain (5) with $C_0(1+M)$ replaced by an absolute constant $C_1$.

## 5. From local supports to a joint inequality

Stay in the normalization $a=1$ and put $H(A)=\sum_i A_i\log A_i$. If $|h|_A\le\delta\le1/2$, Taylor's theorem and $A_i+u h_i\le 3A_i/2$ for $0\le u\le1$ give
$$
 H(A+h)-H(A)-\nabla H(A)\cdot h
 =\sum_i h_i^2\int_0^1\frac{1-u}{A_i+u h_i}\,du
 \ge\tfrac13 |h|_A^2 .
$$
Take $K\ge3C_1$. For $G=I-KH$ the vector $p-K\nabla H(A)$ is a local upper supporting slope relative to $[1,\infty)^N$.

To see that each of these is a global support, divide any segment from $A$ to $B$ into $m$ equal increments $v=(B-A)/m$ with $\|v\|_2\le\delta$. At every interior division point $X$ we have $|v|_X\le\delta$. Adding its two local support inequalities gives $G(X+v)+G(X-v)\le2G(X)$. Hence the increments of $G$ are nonincreasing. Their sum is at most $m$ times the first increment, itself bounded by the specified initial support applied to $v$. This proves the global assertion and (2) at $a=1$. The existence of these supports at every point gives concavity, by applying the support at an intermediate point to the two endpoints.

For general $a$, divide areas by $a$, lengths by $\sqrt a$ and multiply pressures by $\sqrt a$. Apply the normalized inequality and multiply it by $\sqrt a$. This gives exactly (2) and the stated concavity; the entropy remainder is homogeneous of degree one under common scaling of the two vectors.

## 6. Area-sensitive bounds

Again set $a=1$. At coordinate $i$ take $t=A_i^{2/3}/2\le A_i/2$ and $h=-t\operatorname{sgn}(p_i)e_i$ for $p_i\ne0$. To use (2) with a **decrease** that crosses the floor, apply it throughout this comparison with lower bound $1/2$. The same lower bound works for an increase. The entropy remainder is at most $t^2/A_i$, since $(A_i+u h_i)^{-1}\le 2/A_i$. Therefore by (4)
$$
 |p_i|\le 9/\sqrt t + \sqrt2 K t/A_i \le C A_i^{-1/3}.
$$
Scaling back proves (1).

Finally divide the segment from $A$ to $B$ into $m$ equal increments $v$. Apply (2) at the left endpoints, and use (1). The summed entropy error is at most $K m\|v\|_2^2/(2a^{3/2})$, tending to zero. The remaining upper bound tends to
$$
 C a^{-1/6}\sum_i |B_i-A_i|\int_0^1((1-u)A_i+u B_i)^{-1/3}\,du
 =\tfrac32 C a^{-1/6}\sum_i|B_i^{2/3}-A_i^{2/3}|.
$$
Exchanging the endpoints and enlarging $C$ proves (3).

## 7. Consequences and limits

For pressures $p$ and $p'$ of any two minimizers at $A$ and $B$, summing (2) in both directions gives
$$
 (p'-p)\cdot(B-A)\le\frac K{\sqrt a}
      \sum_i(B_i-A_i)\log(B_i/A_i).
$$
This is a **one-sided** estimate. The proof does not require, or establish, a smooth branch of minimizers.

For the [stationary pressure theorem](../planar-honeycomb-pressure-concentration-1746/theorem.md) applied to minimizers, (1) now allows the truncation to be removed directly. Indeed let $b=\max_i A_i$, $a=\min_i A_i$, $\rho=12^{1/4}$ and $p_*=\rho/2$. Then
$$
 \sum_i A_i a|p_i-p_*/\sqrt b|^2
 \le C\left(\sqrt b\,I(A)-\rho\sum_i A_i\right).
$$
The squared quantity $a|p_i-p_*/\sqrt b|^2$ is uniformly bounded and at most $b|p_i-p_*/\sqrt b|^2$. Apply the truncated estimate after dividing areas by $b$, then multiply by $b$. In particular for unit areas this recovers the $O(N^{-1/2})$ mean-square bound with a uniformly bounded maximum instead of a logarithmic one. It is a shortcut for true minimizers, not a strengthened assertion for arbitrary stationary clusters.

[Sources and comparison](sources.md) · [arithmetic diagnostics](check.py).

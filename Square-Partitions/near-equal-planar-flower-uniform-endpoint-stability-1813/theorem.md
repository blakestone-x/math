# Uniform strict stability, even at the two ends of the six-petal family

Use the unit tension, labelling, pressure normalization and embedded topology of the [all-shapes theorem](../all-shapes-near-equal-planar-flower-1810/theorem.md), and normalize throughout by dilating lengths by the central pressure so that $P_c=1$. The exterior pressure is zero, $P_j=1-\delta_j$ and $\eta=\max_j|\delta_j|$.

**Theorem.** For every equilibrium in this topology with $\eta$ sufficiently small the second variation at fixed **individual areas** is strictly positive modulo rigid motion. In fact it satisfies the following estimate with absolute constants, without any lower bound on the central area or spoke lengths.

On each oriented edge use the signed curvature $\kappa$, unit tangent $\tau$ and right unit normal $n=-J\tau$ where $J$ is counterclockwise rotation by $\pi/2$. A compatible real $H^1$ normal velocity field $u$ has at each vertex $v$ a common vector $V_v$ whose projections on the incident edge normals are their endpoint values. The vector is unique since the incident normals are not parallel. On reversing an edge negate $u$. The area constraints say that $\sum_e\int_e u=0$ around every bounded face oriented positively. Use the stationary Lagrangian form
$$
 Q(u)=\sum_e\left(\int_e (|u'|^2-\kappa^2 |u|^2)\,ds
                   -\kappa [u w]_{\rm start}^{\rm end}\right),\qquad
 w(v)=V_v\cdot\tau(v),
 \tag{1}
$$
each edge counted once, as derived in the [reference calculation](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md). Then on this area kernel
$$
 Q(u)\ \ge\ c\,\inf_{R}\left\{
  \sum_v|V_v-R(v)|^2+
  \sum_e\|u-R\cdot n\|_{H^1(e)}^2\right\},\qquad c>0,
 \tag{2}
$$
where $R(X)=a+\omega JX$ ranges over infinitesimal rigid motions. The constants do not depend on the realization, the deficits or the distance from collapse. No estimate at a genuinely collapsed network is asserted.

## 1. A limiting contradiction

Assume no such constants exist. Take a sequence with $\eta\to0$ having nonrigid area-kernel fields for which $Q$ is less than $1/m$ times the infimum in (2), with sequence index $m\to\infty$. For each subtract the rigid field minimizing the **vertex** squared norm. This makes the vertex velocities orthogonal to the three rigid vertex velocities. It does not change $Q$: rigid fields are in the radical of the stationary Lagrangian Hessian by invariance at a stationary point, or by differentiating the first variation under rigid motions, first on smooth fields and then by continuity. They preserve the areas. Rescale the residual field to
$$
 \sum_v |V_v|^2+\sum_e\int_e |u'|^2\,ds=1 .
 \tag{3}
$$
This sum is positive since zero vertex velocities and zero derivatives force the zero field. The edge lengths are uniformly bounded by §1 of the all-shapes theorem. On an edge of length $l$ one has $|u(s)|\le |V_{\rm start}|+\sqrt l\|u'\|_2$. Thus the fields are uniformly bounded and the infima in (2) after normalization are bounded above, by using $R=0$. We have $\limsup Q\le0$.

After rigid normalization and taking a subsequence, the all-shapes theorem gives reference parameters $x_m=D_m/3\to x\in[0,1]$. Write
$$
 z_j=e^{ij\pi/3},\qquad e_j=e^{i(j+1/2)\pi/3}.
$$
Outer and inner vertices tend to $\sqrt3\,e_j$ and $\sqrt3 x e_j$. The outer arcs tend to unit-radius arcs of turn $2\pi/3$, while the inner sides and spokes have curvatures tending to zero. Their lengths are, **relatively**,
$$
 l_{i,j}=\sqrt3\,x_m(1+o(1)),\qquad
 l_{s,j}=\sqrt3(1-x_m)(1+o(1)).
 \tag{4}
$$
Indeed the exact endpoint factors in (5) of the all-shapes theorem give these limits for chord lengths; arc/chord ratios tend to one. The inner and spoke normals tend uniformly to $z_j$ and $Je_j$ when the inner sides are oriented from $Y_{j-1}$ to $Y_j$ and the spokes from $X_j$ to $Y_j$. Keep all twelve vertex velocities distinct as variables even when positions coincide in the limit.

Pass to limits of vertex velocities. On edges of positive limiting length, transfer the interval by linear rescaling to that length. The fields have a weak $H^1$ and uniform limit along a subsequence, agreeing with the limiting endpoint projections. On a shrinking edge both endpoint normal values must have the same limit and $u$ differs from that value by $o(1)$ uniformly, by (3). Its integral tends to zero. All zeroth-order and endpoint terms of (1) therefore converge, with shrinking edges contributing zero to those terms. The squared-derivative terms are lower semicontinuous; those on shrinking edges may be discarded for the lower bound.

Write $Q_{\rm lim}$ for the limiting form retaining only the positive-length edges. It satisfies $Q_{\rm lim}\le0$. Area constraints pass to the limit by putting the missing integrals equal to zero. At $x=0$ we also keep one rescaled condition. Write vertex velocities in their radial bases as
$$
 V_{X_j}=A_j e_j+B_j Je_j,\qquad V_{Y_j}=a_j e_j+b_j Je_j
$$
for the limits. The sum of the six central integrals divided by $\sqrt3 x_m$ tends by (4) to the sum of the common endpoint projections on the collapsed central edges. This equals the sum of their endpoint averages. By the [endpoint table (2)](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md) it is $(\sqrt3/2)\sum_j a_j$. Thus
$$
 x=0\quad\Longrightarrow\quad \sum_j a_j=0.
 \tag{5}
$$

## 2. The two limiting kernels

If $0<x<1$, the reference positivity proof applies directly. At $x=0,1$, we now show that $Q_{\rm lim}$ on the described data is nonnegative and can vanish only on rigid data.

Use the [reference interval and Fourier computation, §§2–4](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md), including its normalization by multiplying $Q$ by $\sqrt3$. Let the coefficients for mode $k$ be $A,B,a,b$ and put
$$
 h=k\pi/6,\quad s=\sin h,\quad c_0=\cos h,\quad v=s^2,\qquad
 B=iT,\quad b=it,\quad \gamma=2-2\pi/(3\sqrt3)\in(0,2).
$$
There is no division by a zero length in what follows. A missing interval has integral zero and equal endpoint normal velocities, with no energy. All positive-length intervals have exactly the same minimum formulas and strictly positive remainders as before.

**Mode zero.** At $x=0$ the collapsed side forces $t=0$, and (5) forces $a=0$. At $x=1$ the collapsed spoke forces $t=T$. In each case the area constraints put the outer integral and any surviving central integral equal to zero, while any surviving spoke integral is free. Thus the minima are
$$
 (9/\gamma-3)|A|^2\quad (x=0),\qquad
 (9/\gamma-3)|A|^2+9|a|^2\quad (x=1).
$$
Indeed the outer base gives $-3|A|^2-|T|^2$ and the outer integral penalty is $9|A|^2/\gamma$; at $x=0$ the spoke term is $|T|^2$, leaving zero net cost in $T$. At $x=1$ the side term $|t|^2$ likewise cancels $-|T|^2$ and its integral penalty is $9|a|^2$. In either case the only kernel is the rotation direction $b=x B$ with $a=A=0$.

**Nonconstant modes.** It suffices by conjugacy to take $k=1,2,3$. Put
$$
 y=\sqrt3\,s a-c_0t,\qquad z=T-t.
$$
Equal endpoint normal velocities on a collapsed central side mean precisely $y=0$ at $x=0$; on a collapsed spoke they mean $z=0$ at $x=1$. For fixed $A,T$, $y,z$ are independent coordinates before these restrictions since $s>0$. The surviving base costs are the outer form on $(A,T)$ with matrix
$$
 H=\begin{pmatrix}6v-3&2\sqrt3\,c_0 s\\2\sqrt3\,c_0 s&-1-2v\end{pmatrix}
$$
and $|z|^2$ at $x=0$, respectively $|y|^2$ at $x=1$. There is one constraint on the integrals $m_o-m_i+(1-e^{-2ih})m_s=0$, with the missing integral zero. Its residual penalty is
$$
 \frac{3}{C_*}\left|
 f^{\mathsf T}\binom{A}{T}-\frac{x c_0}{2s}y+
       \left(s+\frac{x(1-2v)}{2s}\right)z
 \right|^2,\qquad C_*=\gamma+x^3/4+v(1-x)^3 ,
$$
where $f=(\sqrt3 c_0,-3s-x(1-4v)/(2s))^{\mathsf T}$. To see that this formula still applies, the free integral of the missing interval is zero, and its contribution to the constraint denominator is also zero: the surviving denominator before division by $\sqrt3$ is $C_o+4vC_s$ at $x=0$ and $C_o+C_i$ at $x=1$. Both are positive. The reference weighted Cauchy–Schwarz argument thus uses only the surviving intervals.

Minimize in the one free variable ($z$ or $y$) by completing the square. The resulting matrix is
$$
 H+3ff^{\mathsf T}/K,\qquad
 K=\begin{cases}
 C_*+3s^2 & x=0,\\
 C_*+3c_0^2/(4v)& x=1 .
 \end{cases}
$$
In particular this is the same matrix (9) in the reference calculation evaluated at the endpoint; no null direction was created in the elimination. At $k=1$ it is the outer product of $(1,-1)$ with itself times $3(7-2\gamma-3x^3)/(4K)>0$. At $k=2,3$ its upper-left entry is positive, and $K$ times its determinant is respectively
$$
 3(9-2\gamma+x^3-6x^2),\qquad
 \tfrac92(10-2\gamma+3x^3-9x^2).
$$
Both are strictly positive at $x=0,1$. This gives at most one real kernel dimension in the constant mode and one complex dimension for modes $1,5$ together. The rigid data are in the kernel: they are limits of rigid data on the reference flowers, with the energy of any shrinking edge tending to zero since the rigid fields have uniformly bounded derivatives. They are independent on the six outer vertices alone. Hence the kernel is exactly the rigid data, including the vertex velocities and the surviving normal fields.

## 3. Closing the estimate

The limiting data are therefore rigid by $Q_{\rm lim}\le0$, including if $x$ is an endpoint. Orthogonality on the twelve marked vertices passes to the limit and forces the rigid field to be zero. In (1) all endpoint and zeroth-order terms now tend to zero. Since $\limsup Q\le0$, the sum of squared derivative integrals on **all** edges tends to zero as well, contradicting (3). This proves (2).

The estimate is in normalized coordinates and is for the fixed-topology variation space. It makes no assertion about competitors that change topology or about the minimum over all partitions. Unlike the earlier [compact-subarc openness argument](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md#3-stability-is-open-here), it applies to every realization at sufficiently small relative pressure spread. The proof uses the exact identities of the [fixed reference calculation](https://github.com/blakestone-x/math/blob/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d/Square-Partitions/stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md) and the all-shapes result linked above; no numerical eigenvalue or external stability assertion is needed.

### Redundant exact endpoint check

Run `python3 -IB check.py` with SymPy and compare [the output](replay.txt). The [checker](check.py) assembles the real quadratic form directly, without Fourier reduction. It weakens the outer integral penalty by replacing $\gamma<1$ (since $\pi>3$ and $\sqrt3<2$) by 1, and uses tangential vertex components scaled by $\sqrt3$ so that the matrix is rational. At either endpoint there are 24 scalar vertex coordinates and 12 surviving integrals. The six collapsed-edge equalities, the six petal area conditions and the central area condition (rescaled at zero) have rank 13. Exact positive pivots on the kernel give rank 20 with three null directions, consistent with the analytic proof. The checker is not needed for the limiting argument.

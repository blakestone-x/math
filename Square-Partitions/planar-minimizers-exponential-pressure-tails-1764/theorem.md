# Exponential pressure tails in minimizing planar clusters

## 1. Hypotheses and conclusions

This is a deduction from the [uniform regularity proof, especially the pressure oscillation (E1)](../planar-cluster-uniform-regularity-1757/edges.md), the [stationary pressure theorem](../planar-honeycomb-pressure-concentration-1746/theorem.md), and, for the chamber-specific reference only, the [metric theorem](../planar-honeycomb-metric-stability-1736/theorem.md). It uses neither a curvature-energy estimate nor a formula for the vertex correction to the second moment.

Let $E$ be a **globally perimeter-minimizing** cluster in the full plane with a finite list of positive prescribed areas $A_i$. Write $\mathcal P=\tfrac12\sum_{i=0}^N P(E_i)$ with exterior $E_0$, and $p_i$ for the standard real pressure multipliers, exterior pressure zero, unit line tension. Put
$$
a=\min_i A_i,\quad b=\max_i A_i,\quad M=\sum_{i=1}^N A_i,
\quad \rho=12^{1/4},\quad p_*=\rho/2,\quad
D_b=\sqrt b\,\mathcal P-\rho M .
$$
Use either of the two reference choices $r_i=p_*/\sqrt b$ or $r_i=p_*/\sqrt{A_i}$, and put $q_i=\sqrt a\,|p_i-r_i|$.

**Theorem.** There are absolute $c,C>0$, independent of both $N$ and the area ratio, such that
$$
\boxed{\displaystyle
 \sum_{i=1}^N A_i\big(e^{c q_i}-1-cq_i\big)\le C D_b.}
\tag{1}
$$
In particular, for all real $r\ge2$ and $t\ge1$,
$$
\sum_i A_i q_i^r\le C_r D_b,\qquad
\sum_{i:q_i>t}A_i\le C e^{-ct}D_b. \tag{2}
$$
Here $D_b$ is the excess with the **largest-area** normalization, nonnegative by the metric theorem. It need not be small for a strongly polydisperse list. Neither changing the reference nor the two-scale normalization asserts that individual pressures are prescribed by their areas.

For unit areas, $q_i=|p_i-p_*|$ and $D_b=\mathcal P-\rho N=O(\sqrt N)$ by the near-square regular hexagon patch comparison. Hence
$$
\frac1N\sum_i |p_i-p_*|^2=O(N^{-1/2}),\qquad
\max_i|p_i-p_*|=O(\log(2+N)).
\tag{3}
$$
The empirical pressure measures converge to $\delta_{p_*}$ in every fixed finite Wasserstein distance $W_r$, with upper rates $O(N^{-1/4})$ for $1\le r\le2$ and $O_r(N^{-1/(2r)})$ for $r\ge2$. Indeed the cost to a point is the corresponding moment, and the lower moments are controlled by the second. These are **upper bounds**, not matching lower bounds or uniform convergence label by label. The non-minimizing example in [the stationary estimate, §8](../planar-honeycomb-pressure-concentration-1746/theorem.md) shows why the extension from stationary clusters to minimizers matters at the second moment.

## 2. A uniform mean-oscillation estimate

Use the scalar function
$$
g(x)=\sqrt a\sum_{i=1}^N(p_i-r_i)\mathbf1_{E_i}(x).
$$
For squares $Q$ with sides parallel to the axes write $g_Q=|Q|^{-1}\int_Q g$. We claim
$$
\sup_Q |Q|^{-1}\int_Q |g-g_Q|\le B \tag{4}
$$
for an absolute $B\ge1$. This bounded mean oscillation (BMO) estimate is independent of $D_b$.

Scale positions by $a^{-1/2}$ so all areas are at least one and pressures become $\sqrt a\,p_i$. Dilation preserves the left side of (4) for functions transported with their values. In these coordinates temporarily denote the pressure by $p$ and the interface stress by $T=\tau\otimes\tau\,\mu$, where $\mu$ counts seam length once and $\tau$ is a unit tangent. The subtracted reference function is bounded by $p_*$ and thus contributes at most $2p_*$ to (4).

Use a smooth radial nonnegative averaging kernel $\zeta_\delta$ of integral one supported in a disk of sufficiently small **fixed** absolute radius $\delta>0$. By [the uniform estimates](../planar-cluster-uniform-regularity-1757/theorem.md) and [the local difference estimate (E1)](../planar-cluster-uniform-regularity-1757/edges.md),
$$
\|T*\zeta_\delta\|_\infty\le C,\qquad
\|p-p*\zeta_\delta\|_\infty\le C.
$$
For the first bound use the length estimate on the support disk. For the second, the pressure difference between any two labels present on open pieces in the disk, including the exterior, is bounded. A single disk cluster satisfies both directly.

Stationarity gives $\operatorname{div} T=\nabla p$, so
$$
p*\zeta_\delta=\mathscr R(T*\zeta_\delta),\qquad
 \widehat{\mathscr R U}(\xi)=\sum_{j,k}
 \frac{\xi_j\xi_k}{|\xi|^2}\widehat U_{jk}(\xi) \quad (\xi\ne0).
$$
See the [scalar stress projection](../planar-honeycomb-pressure-concentration-1746/analysis.md) for the Fourier and kernel details. The value at the zero frequency does not matter as both smoothed sides are in $L^2$.

Here is the standard BMO bound for this operator. Write $U=T*\zeta_\delta$, bounded and compactly supported. For a square $Q$ of side $l$ and center $x_Q$, split $U$ into its restriction to $4Q$ and the rest. The average absolute value on $Q$ of the transform of the first part is at most $4\|U\|_\infty$ by the $L^2$ operator bound. The transform of the second part differs throughout $Q$ from its value at $x_Q$ by at most
$$
C\|U\|_\infty
\int_{|y-x_Q|\ge 2l}\frac{l}{|y-x_Q|^3}\,dy\le C'\|U\|_\infty ,
$$
using the derivative bound off zero for the kernel $D^2((2\pi)^{-1}\log|x|)$. Thus the mean absolute deviation from this chosen constant is bounded; deviation from the actual mean costs at most twice as much. Adding back the bounded errors proves (4) and we return to the original coordinates.

## 3. The set at unit height

Scale instead by $b^{-1/2}$ to apply the [stationary estimate (2)](../planar-honeycomb-pressure-concentration-1746/theorem.md) to the finite list of areas at most one. Multiplying by $b$ gives
$$
\sum_i A_i\min\{1,b|p_i-p_*/\sqrt b|^2\}\le C D_b .
$$
Since $a\le b$ this proves
$$
\int\min(1,|g|^2)\le C D_b \tag{5}
$$
for the common reference. For the chamber-specific one, the change in the value on label $i$ is bounded by
$$
p_*\sqrt{a/A_i}(1-\sqrt{A_i/b})\le p_*(1-A_i/b).
$$
By [the metric estimate (1)](../planar-honeycomb-metric-stability-1736/theorem.md) in the same scaled coordinates,
$$
\sum_i A_i(1-A_i/b)^2\le
\sum_i\sqrt{b A_i}(1-A_i/b)\le C D_b.
$$
This proves (5) in both cases. In particular $S=\{|g|>1\}$ has area at most $CD_b$.

## 4. Distribution above unit height

For clarity we give the dyadic John–Nirenberg argument. On any square $Q$ choose the maximal proper dyadic descendants $R$ with average of $|g-g_Q|$ exceeding $2B$. By (4) their total area is at most $|Q|/2$; the parent comparison gives $|g_R-g_Q|\le8B$. Off their union $|g-g_Q|\le2B$ almost everywhere by differentiation. Repeat inside each selected square about its own mean. The area still retained after $k$ steps is at most $2^{-k}|Q|$, and outside that retained set $|g-g_Q|\le 8kB+2B$ almost everywhere. Hence
$$
 |\{x\in Q:|g-g_Q|>t\}|\le C e^{-c_1 t/B}|Q|\quad(t\ge0)
$$
for numerical constants.

Now take the maximal dyadic squares $Q$ in the plane on which $S$ has relative area greater than $1/8$. They cover $S$ up to a null set and have total area at most $8|S|$; maximal ancestors exist since $S$ has finite area. In each selected square, $S$ occupies at most half by comparison to its parent. Thus $|g_Q|\le1+2B$ by integrating $|g-g_Q|$ over $Q\setminus S$. The preceding estimate and summation show for $t\ge1$ that
$$
|\{|g|>t\}|\le C e^{-c_2 t}D_b
$$
with absolute $c_2>0$. The argument also covers $|S|=0$ directly. Choose $0<c<c_2$. On $|g|\le1$ the integrand in (1) is at most $C|g|^2$ and (5) applies. On $S$ integrate the displayed exponential tail with the derivative of $e^{ct}-1-ct$, including its value at one times $|S|$. This proves (1) and the moment and tail assertions (2).

[Scope and references](sources.md).

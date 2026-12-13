# Unequal areas: the four-label phase plane

**Theorem 2.** On the same free-wall cylinder as [Theorem 1](theorem.md), suppose the four positive prescribed labeled areas each satisfy $A_i\ge0.57$. Put $H=\sum_i A_i$. Then the exact minimum of internal relative perimeter is
$$
\boxed{\min\{4,\ 2+\sqrt3\,H/2\}} .
$$
The only minimizers are strips if $H>4/\sqrt3$, straight staircases as below if $H<4/\sqrt3$, and both families at equality. Thus in this explicit unequal-area range the transition depends on **total area**, not on the three independent imbalances. This includes a neighborhood of the critical equal-area quadruple. No such formula is claimed for unrestricted smaller areas.

**Construction and proof.** The lower bound and limiting alternatives of [§§1–5](theorem.md) apply with the stated $0.57$ hypothesis. Strips are always admissible. If $H\le4/\sqrt3$, assign the four area labels to indices $j\bmod4$ in any order. The label at $j$ is the cell **opposite** leg $j$. Choose either alternating assignment of leg sides. Determine $x_j$ by the unique fixed point in $[0,0.43]^4$ of
$$
x_j=1-\sqrt{A_j/\sqrt3+(x_{j-1}^2+x_{j+1}^2)/2}.
$$
Existence, uniqueness and strict interior membership follow from the contraction calculation in §5. The solution depends real analytically on the areas: the derivative of the fixed-point map in $x$ has sup norm less than one, so identity minus that derivative is invertible, and the positive radicals are analytic.

Take successive marked points inward distances $x_j$ from the selected walls, with positive height increments $\sqrt3 q_j$, $q_j=1-x_j-x_{j+1}$. Take an arbitrary initial height. The increments sum to exactly $H$:
$$
H/\sqrt3=\sum_j\big((1-x_j)^2-(x_{j-1}^2+x_{j+1}^2)/2\big)=4-2\sum_jx_j=\sum_j q_j.
$$
Join successive points by straight segments and each point horizontally to its assigned wall. The central graph is single-valued in height with consecutive legs at different heights, so no crossing or degeneration occurs. Two successive central segments from $j-1$ through $j$ to $j+1$, with the outer legs at $j-1,j+1$, bound the indicated cell against its wall. By elementary trapezoid areas it has area
$$
\sqrt3\big((1-x_j)^2-(x_{j-1}^2+x_{j+1}^2)/2\big)=A_j.
$$
The length is $\sum x_j+2\sum q_j=2+\sqrt3 H/2$. This proves attainment. Conversely the two limiting alternatives identify just these families, and which can minimize follows by comparing their lengths.

For example at the transition the first three areas may all be $0.57$ and the fourth $4/\sqrt3-1.71$. Both families still minimize. For any equal area $0.57\le A\le1/\sqrt3$, the staircase uses distances $(1-A/\sqrt3)/2$; its regular critical member is the one in Theorem 1.

The supported claims are specific to four labels. In particular the corresponding three-label transition need not be determined by total area alone; see [1695](../three-region-cylinder-unequal-phase-1695/theorem.md).

# A marked-curve estimate with control of positions and tangents

This appendix proves the local estimate used in [the cluster theorem](theorem.md). It uses Hales's plane-curve theorem. See also the stronger explicit small-area range of Caroccia–DeMason–Maggi, Theorem 5.1, and their quantitative inequality, Theorem 1.7, discussed in [the source notes](sources.md). The compactness threshold below is not effective.

## A. Statement

Put $\rho=12^{1/4}$, $\lambda=.0505$, $a_0=2\pi/\sqrt3$ and $\gamma=1-\rho/(2\sqrt\pi)>0$. Give a rectifiable Jordan curve positive orientation and mark $k\ge2$ points in cyclic order. Denote its area, length and interior by $B,L,F$. For an arc $e$ between consecutive marks let $x_e$ be its signed area closed with the reverse chord, computed by $\int x\,dy$. Set
$$
\tau(x)=\max(-1/2,\min(1/2,x)),\quad T=\sum_e\tau(x_e),
\quad g=L+\rho T+\lambda(k-6)-2\rho\min(1,B).
$$

There are absolute constants $0<\eta<1/2$, $c>0$, $C<\infty$, $g_0>0$ with the following properties. For $2\le k<128$ assume $B\ge(1-\eta)a_0/k^2$. For $k\ge128$ impose no area condition. Then

1. $g\ge c|k-6|$ and $\gamma L\le g+2\rho+6\lambda$.
2. If $k=6$ and $g\le g_0$, then $.9<B<1.1$, $L<4$, and there is a positively oriented regular unit-area hexagon $H$, with its sides ordered to match the arcs, such that
$$
|B-1|+\sum_{j=1}^6
\left(
 \|r_j-h_j\|_\infty^2+
 \int_0^1 |r'_j-h'_j|^2\,dt
\right)\le C g. \tag{A1}
$$
Here $r_j,h_j:[0,1]\to\mathbb R^2$ parametrize the arc and the matching side at constant speed. All six arc lengths are in $(.4,.8)$. In particular
$$
|F\triangle H|+\|V_F-V_H\|_{\rm BL}\le C\sqrt g, \tag{A2}
$$
where $V$ records boundary positions and unoriented normal lines as in the main theorem.

## B. Compactness at Hales's threshold

For any rectifiable closed path of length $l$, the absolute signed area is at most $l^2/(4\pi)$, by the periodic Wirtinger inequality and Cauchy–Schwarz applied to $\frac12\int(x\,dy-y\,dx)$ in arclength, subtracting the mean position. Reflecting an arc in its chord line and returning along the reversed reflection doubles its signed excess (use any line through the endpoint for a zero chord). Thus, writing $l_e$ for the arc length,
$$
|x_e|\le l_e^2/(2\pi),\qquad |\tau(x_e)|\le l_e/(2\sqrt\pi).
$$
Consequently $\gamma L\le g+2\rho+6\lambda$ and, for $k\ge128$,
$$
g\ge\gamma L+\lambda(k-6)-2\rho\ge .01k .
$$

We recall [Hales, §4, Theorem 4](https://arxiv.org/pdf/math/9906042#page=10): for a closed piecewise simple rectifiable plane curve with $k$ ordered marked points, allowing repetitions, if its signed area $B\ge a_0/k^2$, then $g\ge0$ and equality requires a regular unit-area hexagon. The minimum with one in his threshold is redundant for $k\ge2$.

Here is the limiting argument in detail. At fixed $k$, in any sequence with $g$ bounded above, $L$ is bounded. Translate the first mark to zero and parametrize each arc separately at constant speed on $[0,1]$. Pass to a subsequence with uniform convergence on all arcs and convergence of the individual lengths. Signed areas and the $x_e$ converge: for the linear integrand $x\,dy$ use uniform convergence in $x$ and bounded variation in $y$, then integrate by parts against the limiting $x$. The limiting arcs are Lipschitz, with lengths at most the corresponding limits, but simplicity need not persist.

To apply Hales in this limit, replace each limiting arc by a shortest arc with the same endpoints and signed excess. This is a line segment for zero excess. For chord length $d>0$ and nonzero excess $x$, take a circular arc of angle $0<\theta<2\pi$ with the correct sign and
$$
|x|/d^2=(\theta-\sin\theta)/(8\sin^2(\theta/2)).
$$
The right side is continuous from zero to infinity. Append the rest of that circle to any competing arc; the resulting closed path has the full circle's signed area, hence at least its circumference, proving the length comparison. For $d=0$ use the whole circle with the indicated signed area, or a constant path. The concatenated replacement is piecewise simple (subdivide a circle if needed), with any constant arcs suppressed but their marks retained as repeated points. It has unchanged signed area and $T$. Thus if $B$ in the limit is at least $a_0/k^2$ and $\limsup g\le0$, Hales forces equality in both the length comparison and his inequality.

In that event the replacement is a regular unit-area hexagon, and the marks must be exactly its vertices. In fact, even interpreting the hexagon as an oriented boundary current, its six supporting lines each require a straight portion of the replacement: circles meet each such line in only finitely many points. So $k\ge6$, with total length at least $2\rho$ from the straight pieces alone. Those pieces have zero excess; every other piece contributes at least $\gamma l_e$ to $L+\rho T$. Equality requires $k=6$ with just the six straight sides. The limiting lengths in the original sequence must equal these six side lengths as there can be no loss in their sum. In particular the marked vertices converge, up to rigid motion and cyclic indexing, to regular vertices, all excesses tend to zero and $B\to1$.

For each $2\le k<128$ other than six this proves a uniform strictly positive lower bound for $g$ even with a slightly lowered area threshold: otherwise take successively $B\ge(1-1/j)a_0/k^2$ and $g<1/j$. For $k=6$ the same contradiction works in a thin strip **below** the threshold, since $a_0/36<1$. Choose one $\eta$ for the finitely many cases. Together with Hales above the threshold this proves assertion 1. It also shows that, for $k=6$ under the relaxed threshold, as $g\to0$ all the preceding regular-hexagon limits hold.

## C. The local six-vertex calculation

For the chord polygon near a regular unit-area hexagon let $p$ be its perimeter and $B_c$ its signed area. We record the quadratic bound of $p^2-8\sqrt3 B_c$ on its vertex errors, modulo translation, rotation and scale. A calculation is included to specify the coercivity used here.

Identify the plane with $\mathbb C$, let $\omega=\exp(i\pi/3)$ and index vertices by $j=0,\ldots,5$. Translate their mean to zero and divide by their complex first Fourier coefficient so that the normalized vertices are
$$
z_j=\omega^j(1+u_j),\qquad u_j=\sum_{k=1}^4 U_k\omega^{kj},\qquad
\sum_j u_j=\sum_j\omega^j u_j=0 .
$$
Before normalization the first coefficient has modulus close to $\rho/3$, hence is bounded away from zero and infinity. In normalized units the $j$th edge has length $|1+D_j|$ with $D_j=\bar\omega u_{j+1}+\omega u_j$. In the expansion at $u=0$, use
$$
|1+D|=1+\Re D+\tfrac12(\Im D)^2+O(|D|^3),\qquad
B_c=\tfrac12\sum_j\Im(\bar z_j z_{j+1}).
$$
The constant and linear terms of $p^2-8\sqrt3 B_c$ vanish. The quadratic term is
$$
\begin{aligned}
Q&=6\sum_j(\Im D_j)^2-4\sqrt3\sum_j\Im(\omega\bar u_j u_{j+1})\\
 &=18|U_1|^2+72|U_2|^2+54|U_4|^2+72\Re(U_2 U_4)
     +90|U_3|^2+54\Re(U_3^2).
\end{aligned}
$$
Indeed the four Fourier multipliers of $D$ are $1+\omega,2\omega,i\sqrt3,\omega^2$. The displayed form is at least $18\sum|U_k|^2$ by $2|U_2U_4|\le |U_2|^2+|U_4|^2$. This identity is checked independently in [check.py](check.py) by polarization over rational coordinates.

Let $Z=\sum|U_k|^2$. Absorbing the cubic error in a sufficiently small neighborhood, undoing the bounded scaling and dividing by $p+2\rho\sqrt{B_c}$ gives
$$
p-2\rho\sqrt{B_c}\ge c Z . \tag{A3}
$$
The original vertices differ from a translated and rotated regular unit-area hexagon's by at most $C(\sqrt Z+|B_c-1|)$: the normalized vertices are within $C\sqrt Z$ of regular ones, and normalized signed area differs from $3\sqrt3/2$ by $O(\sqrt Z)$, controlling the required scale.

## D. Bowing and matching

By §B, for $g_0$ sufficiently small the chord polygon lies in the preceding neighborhood, $.9<B<1.1$, $L<4$, all arc lengths $l_e\in(.4,.8)$, $|T|<.1$ and no excess is truncated. Thus $B_c=B-T$. Put $s=L-p$, the sum of arc length excesses over chords.

In coordinates along a chord, write $y$ for the transverse offset, zero at the endpoints, and use arclength. For chord length $d_e$, $\int|y'|^2\le2(l_e-d_e)$. The zero-endpoint Wirtinger inequality and Cauchy–Schwarz give
$$
|x_e|^2=\left|\int y\,dx\right|^2
\le \frac{2}{\pi^2} l_e^3(l_e-d_e).
$$
Summing and using Cauchy–Schwarz,
$$
s\ge\frac{\pi^2}{2\sum_e l_e^3}T^2\ge1.5\,T^2.
$$
By (A3),
$$
g\ge s+c Z+2\rho\left(\sqrt{B-T}-\min(1,B)\right)+\rho T .
$$
At $B=1$ the radical terms including $\rho T$ equal $-\rho T^2/(1+\sqrt{1-T})^2\ge-.6T^2$. Moving $B$ away from one adds at least $c|B-1|$, by the one-sided derivatives on the stated box. Thus
$$
g\ge .6s+c Z+c|B-1|.
$$
In particular $T^2+|B_c-1|^2\le Cg$, and §C controls the vertex errors by $C\sqrt g$. For an arc $r_e$ at constant speed on $[0,1]$ with displacement $b_e$,
$$
\int_0^1|r'_e-b_e|^2=l_e^2-d_e^2\le1.6(l_e-d_e).
$$
Combine this with the vertex estimate and integrate along the arcs to obtain (A1).

Finally, linear homotopy from the boundary to the matched hexagon preserves winding number outside a $C\sqrt g$ neighborhood of the latter's sides. This neighborhood has area $O(\sqrt g)$. For the boundary measures, the speed errors and the $L^1$ errors of the unit tangents are $O(\sqrt g)$ by (A1) and the lower speed bound. Normal projectors change by at most twice the corresponding unit-tangent errors. Testing against functions bounded by one with Lipschitz constant one proves (A2).

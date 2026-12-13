# A rational obstruction at five equal areas of 0.545

This is a competitor, not a proposed classification of minimizers. The topology is the balanced two-ended block in [§4](theorem.md) with a spanning fifth label. It is distinct from a cyclic even-cell staircase.

**Data.** Set
$$
a=109/200,\quad H=5a,\quad n=40,\quad z=.6576,\quad l=.38075,\quad k=.08656.
$$
Use the bottom-end notation of [the two-end estimate](caps.md), with bottom central junction $(z,0)$ and first leg junction $(l,t)$. A polygonal arm of width $w$ and parameter $b$ uses $n$ equal intervals of inward distance. With $s_j=(j+1/2)/n$, $0\le j<n$, prescribe positive vertical increments of magnitude
$$
r_j=\frac{w}{n}\left\lfloor 10^{10}
\sqrt{\frac{(bs_j)^2}{1-(bs_j)^2}}\right\rfloor/10^{10}.
$$
The index $j$ is determined by the inward-coordinate interval $[wj/n,w(j+1)/n]$, even on a leg traversed in reverse. Its signed area contribution in the positive-rise direction is $\sum_j ws_j r_j$ by trapezoids, and its total rise is $\sum_j r_j$.

Use these three arms:

* Bottom left, from wall to central junction, $(w,b)=(z,.6913)$, area contribution $E$.
* Bottom right, from wall to central junction, $(w,b)=(1-z,.2802)$, area contribution $F$.
* Left leg from $(l,t)$ **to** its wall, $(w,b)=(l,.0887)$, area contribution $J$. The leg rises toward the wall.

Thus both cap arms lie below the junction except at its tip, and the leg is above its junction except at its tip. Put
$$
X_j=z+(l-z)j/n+k\,j(n-j)/n^2,\quad
M=\frac1{2n}\sum_{j=0}^{n-1}(X_j+X_{j+1}),\qquad
t=\frac{a-E-J}{M}.
$$
Join $(X_j,jt/n)$ in succession from $j=0$ to $n$. The first narrow cell then has area $E+J+Mt=a$ by $\int x\,dy$. Set
$$
h=4a-2(E+F+t),\qquad T=2t+h.
$$
Add a straight middle segment from $(l,t)$ to $(1-l,t+h)$ and complete the other end by half-turn $(x,y)\mapsto(1-x,T-y)$ of the first end.

**Checks.** The exact [obstruction.py](obstruction.py) verifies $0<l<1/2<z<1$, strictly decreasing $X_j$, $t>0$, and $h$ greater than twice the leg rise. In particular the two legs cannot hit each other. The lower leg goes left while the middle goes right and the upper leg has the rotated geometry. These height intervals and the monotone central path preclude other internal intersections. The total height including both cap extensions is less than $H$, so the block embeds on the cylinder and leaves a spanning exterior. Its area is $T+2(E+F)=4a$ by (2.1) in the end estimate. The two narrow cells have area $a$ each, and the two remaining block cells are exchanged by the half-turn, hence have area $a$ each. The exterior has area $H-4a=a$.

Every coordinate is rational. The verifier bounds each Euclidean segment length above by rounding its square root down to a multiple of $10^{-10}$ and adding one such unit. The total, including both capped ends and the middle segment, is at most
$$
49999470103/10^{10}=4.9999470103<5.
$$
The strict inequality persists on vertical dilation by factors sufficiently close to one, with all five areas multiplied by the same factor. This proves the strict lower endpoint for the minimum-area guarantee in the main result.

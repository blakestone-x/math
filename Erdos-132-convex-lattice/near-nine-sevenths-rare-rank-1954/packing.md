# A shortest-edge bound using every nearly diametral site

Let $S$ consist of $n$ distinct planar points with diameter $D\to1$, minimum separation $m=O(1/n)$, and $M$ unordered pairs at distance $m$. Put
$$
     T=\{X\in S:\max_{Y\in S}|X-Y|^2\ge D^2-m/100\}.
$$

**Packing lemma.** One has
$$
                          M\le3n-2|T|+O(\sqrt n).                      \tag{P}
$$
Suppose further that $H\subseteq T$ satisfies
$$
    \sup_{X\in H}\big(D^2-\max_{Y\in S}|X-Y|^2\big)=o(m),
                 \qquad M\ge3n-2|H|-z,\quad z\ge0 .
$$
Then $|T\setminus H|=O(z+\sqrt n)$ and all but $O(z+\sqrt n)$ sites of $H$ have a shortest neighbor in $H$. The constants are absolute for sufficiently large $n$.

The argument adapts the [narrow-tile count in 1872, §§2–3](../joint-shortest-second-longest-multiplicities-1872/theorem.md). Here $T$ need not belong to a fixed number of convex layers.

## 1. Near supports

For each $X\in T$ choose a farthest site $P_X$, let $\ell_X=|X-P_X|$, and use the normal $v_X=(X-P_X)/\ell_X$. For every $Z\in S$,
$$
        v_X\cdot(Z-X)\le\frac{D^2-\ell_X^2-|Z-X|^2}{2\ell_X}
                         \le0.006m,                                   \tag{1}
$$
eventually, since $\ell_X\to1$ uniformly. Tile by half-open squares of side $W=m\sqrt n$. At a site the shortest rays are separated by at least $\pi/3$, hence there are at most $3n$ shortest pairs. A random translation of the grid cuts each such edge with probability at most $\sqrt2/\sqrt n$. Choose a translation cutting $O(\sqrt n)$ and discard those edges.

The normals in each tile span an arc of width less than $2\pi/5$. Indeed pairwise differences in norm are at most
$$
           \sqrt2 W+D+2\sup_{X\in T}|1-\ell_X|
                 =1+o(1)<2\sin(\pi/5).
$$
Unwrap about any of them: the resulting spread is less than $4\pi/5$, so the angle between the extremes itself is less than $2\pi/5$. For an empty collection use width zero.

In particular every tile contains $O(\sqrt n)$ sites of $T$. To see this, let $v$ bisect a covering arc of width at most $2\pi/5$ and use the direction perpendicular to $v$ for tangential coordinates. If two marked sites $X,Y$ differ tangentially by less than $m/3$, orient them with $v\cdot(Y-X)\ge0$. Then (1) gives
$$
         v\cdot(Y-X)\le
         \frac{0.006+\sin(\pi/5)/3}{\cos(\pi/5)}\,m < m/3 .
$$
This violates minimum separation. The available tangential interval has length at most $\sqrt2 W$.

Fix $\beta=10^{-4}$. A tile is bad if its normal spread exceeds $\beta$. There are $O(1)$ bad tiles. In fact fix a circular net with mesh less than $\beta/4$, and a maximizing site of $S$ for each net direction. In a bad tile choose extreme normals $v_X,v_Y$ and a net direction in the middle third of their arc. Let $Z$ be its chosen maximizer. The projections of $Z-X$ on the two normals are bounded above by $0.006m$ and $0.006m+\sqrt2 W$ by (1). Their positive combination giving the net projection is nonnegative, with coefficient ratio bounded above and below by absolute constants (use the sines of the two subangles). Thus both projections have magnitude $O(W)$. Their determinant is bounded away from zero, so $|Z-X|=O(W)$. Only boundedly many tiles meet the resulting disks about the fixed maximizers. Hence bad tiles contain only $O(\sqrt n)$ sites of $T$, even if other sites there are numerous.

## 2. Two tilts

Within each tile orient all retained shortest edges by increasing generic projection, so every vertex has outdegree at most three. In a good tile with marked sites take the projection direction strictly between $0.02$ and $0.025$ radians counterclockwise beyond the upper end of its normal arc, avoiding finitely many ties. Its positive angle $\xi$ past any marked normal is at most $0.026$. At a marked site an outgoing unit direction $w$ of a shortest step has $v_X\cdot w\le0.006$ by (1). In the outgoing semicircle $(\xi-\pi/2,\xi+\pi/2)$ relative to that normal, the eligible part is contained in $[\pi/2-\arcsin(0.006),\pi/2+\xi]$, since $\xi>0.02$. Thus at most one shortest edge is outgoing. Summing and adding the bad and cut losses proves (P).

Now apply the extra assumptions, which immediately give $|T\setminus H|=O(z+\sqrt n)$. In the same good tiles take a new projection direction between $0.001$ and $0.0015$ radians beyond the arc, again generic. At sites in $H$, the upper bound in (1) can be replaced by $o(m)$ since $D^2-\ell_X^2=o(m)$ uniformly. The same outgoing-arc argument therefore gives outdegree at most one on $H$ in good tiles. Summing with three elsewhere and comparing with the assumed $M$ shows all but $O(z+\sqrt n)$ sites in $H$ have such an outgoing edge (also discard the bad-tile sites in $H$).

If $X\in H$ has an outgoing edge $XY$ in a good tile then $v_X\cdot(Y-X)\ge-0.0016m$, since the projection differs in angle from the normal by less than $0.0016$. Consequently
$$
                  |Y-P_X|^2\ge\ell_X^2-0.0032\ell_X m
                                     \ge D^2-m/100
$$
eventually. Thus $Y\in T$. At most $6|T\setminus H|$ such edges end outside $H$. This proves the second assertion.

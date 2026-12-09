# Two-anchor cap compression for the m5/s9 forest

This further reduces the endpoint-and-isolate coordinate catalogue in the $m=5,s=9$ two-edge-path plus three-isolated-diameters scope. It is a necessary reduction, not a palette-realization or N17 exclusion.

Normalize diameter to one. Put the repeated endpoint of the fork at $B_0=(0,0)$ and its unit leaves at $A_0,A_1=(c,\mp s)$ with $c^2+s^2=1$, $0<s<1/2$. Let $k=4s^2=d(A_0,A_1)^2$. The other 14 points have two common squared radii $a,b$ to $(A_0,A_1)$, because the fork is its own diameter component. Once the seven ambient common squared lengths are fixed, each ordered pair $(a,b)$ gives **at most one interior candidate** and at most one cap candidate. The exact coordinates are
$$
y=\frac{a-b}{4s},\qquad
x=c\pm\sqrt{\frac{a+b}{2}-s^2-y^2}.
$$
A candidate still has to satisfy $x^2+y^2=r$ for a common squared radius $r$ to $B_0$. This follows by subtracting the two squared-distance equations, then solving for $(x-c)^2$. Both diameter support half-planes at $B_0$ give $cx\pm sy>0$ for all other points, so $x>0$.

## Diameter cap and endpoint order

All points lie in the unit disk about $B_0$. Call $x\ge c$ the closed cap side. The cap's diameter is precisely $2s$, uniquely attained by its two endpoints $A_0,A_1$. Indeed the cap is the convex hull of its circular arc; the maximum chord of that arc joins the ends, and an interior convex combination cannot introduce another diameter pair. Therefore every non-leaf point in the cap has $a<k$ and $b<k$. If the fork length has rank $j$ among the seven common lengths, the full candidate list uses at most
$$
49+(j-1)^2
$$
positions: at most 49 from the minus branch and at most $(j-1)^2$ from the plus branch. This replaces the more general $7^3$ three-anchor list for this specific fork. Boundary points at $x=c$ can be deduplicated. If the fork length is smallest the cap has no other point; if it is second-smallest there is at most one, with $a=b$ both equal to the minimum squared length (and hence on the axis).

The six other diameter endpoints lie strictly on the interior side of $A_0A_1$, which is an edge of the **endpoint** hull. This fact is not assumed for all isolates; they are why the cap branch is retained. In the fork-first order $A_0,\ldots,A_4,B_0,\ldots,B_3$, the rays at $B_0$ toward the six endpoints are strictly outside the sector between the two fork rays. Indeed the radial order at a strict convex vertex is the cyclic order of the other vertices. The three $A$-endpoints satisfy $y/x>s/c$ and the three $B$-endpoints satisfy $y/x<-s/c$. In the three-anchor squared variables
$$
X=2(1+r)-a-b=4cx,\qquad Y=a-b=4sy,
$$
this is the strict polynomial test
$$
(4-k)|a-b|>k[2(1+r)-a-b],
$$
with the appropriate sign of $a-b$. Moreover the angular order within either chain can be tested by comparing $(a-b)/[2(1+r)-a-b]$ using positive denominators. A complete search using these tests must still check the endpoint pair distances and the eight-isolate extension frequencies.

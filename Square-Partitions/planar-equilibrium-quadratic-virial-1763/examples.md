# Exact checks, including the sign of the vertex correction

All examples use the physical tensions of [the theorem](theorem.md), with exterior pressure zero. None requires a claim of optimality. The [symbolic replay](check.py) checks the linear and quadratic balances, square completion, and the equality condition in (2a) from the geometric data. It also computes force-polygon areas by cross products and separately integrates the pair factors of (6) for regular three- and four-ray stars.

## 1. Two equal lobes, general middle tension

Take two unit circles centered at $(\pm d,0)$, $0<d<1$. Their intersection points are $(0,\pm h)$ with $h=\sqrt{1-d^2}$. Keep the major exterior arc of each and the common vertical chord. Let exterior tensions be $w$ and the chord tension $2wd$. At the upper junction the outgoing physical forces are
$$
 w(h,d),\quad w(-h,d),\quad(0,-2wd),
$$
in counterclockwise angular order. They balance and form a triangle of area $w^2hd$. Reflection gives the same area at the lower vertex. These are **not** unit vectors in general. Reversing the traversal orientation in the boundary proof contributes $-2w^2hd$ at each junction before moving this term to the other side and dividing by two.

With $\theta=\pi+2\arcsin d$, each pressure is $w$, each area is $(\theta+2dh)/2$ by the circular segment formula, and each weighted perimeter is $w\theta+4wdh$. Thus
$$
\underbrace{w^2(\theta+2dh)}_{\sum A_i p_i^2}
 +\underbrace{2w^2dh}_{\sum B_v}
 =\underbrace{w^2(\theta+4dh)}_{\frac12\sum p_iP_i^w}.
$$
For $w=1,d=1/2$ this is the symmetric double bubble: the two weighted perimeters are $4\pi/3+\sqrt3$, areas $2\pi/3+\sqrt3/4$ and the two triangle contributions are **each** $\sqrt3/4$. For $w=5,d=3/5,h=4/5$ the areas of the two force triangles are each $12$.

## 2. Multiple components and nested loops

Use concentric circles of radii one and three, and a separate distant circle of radius three. The annulus and the separate disk have the same label $1$, and the central disk has label $2$. Unit tensions give
$$
(A_1,p_1,P_1)=(17\pi,1/3,14\pi),\qquad
(A_2,p_2,P_2)=(\pi,4/3,2\pi),\qquad P_0=12\pi .
$$
There are no vertices. The two sides of (1) are both $11\pi/3$.

## 3. Fourfold central junction

Place four outer vertices at the coordinate unit vectors and their negatives, with radial unit spokes from the origin. In each quadrant join adjacent outer vertices by the convex circular arc that makes triple angles of $120^\circ$ at the endpoints. For the first quadrant the initial and final tangent angles on the exterior arc are $\pi/3$ and $7\pi/6$, respectively. The turning angle is $\theta=5\pi/6$ and the endpoint chord length is $\sqrt2$, giving radius $R=\sqrt3-1$. The center is $(R/2,R/2)$. Each of the four congruent regions has
$$
 A=\tfrac12+\tfrac12 R^2(\theta-1/2),\quad
 p=1/R,\quad P=2+R\theta .
$$
All tensions are one. The central vertex contributes a unit square, not a triangle. The total force area is $1+\sqrt3$.

## 4. Twelve petals and a negative central pressure

Take twelve radial spokes from radius $1$ to radius $4$ at angles $j\pi/6$. Join consecutive inner endpoints by circular arcs bulging toward the center and consecutive outer ones by arcs bulging outward. All tensions are one. In the sector $0\le\arg x\le\pi/6$, oriented counterclockwise about the origin, the inner arc goes from tangent angle $2\pi/3$ to $\pi/2$, turning $-\pi/6$ with radius one. The outer arc goes from $\pi/3$ to $5\pi/6$, turning $\pi/2$ with radius $R=2(\sqrt3-1)$. The chord lengths are $2r\sin(\pi/12)$ for $r=1,4$, as required. These tangent directions and their rotations give triple angles with the spokes. The inner arc is in the wedge at radii at most one and the outer arc at radii at least four: the respective circle centers are on the sector bisector, with the inner arc the near branch and the outer arc the far branch. Equivalently their polar angles increase along the arcs because the oriented position–tangent cross products are positive (for the inner circle the center distance is $2\cos(\pi/12)$, and for the outer arc its radius direction stays within $\pi/4$ of the outward bisector). Thus the described arcs form the embedded network.

The petal pressure is $p_b=1/R=(1+\sqrt3)/4$, whereas the central pressure is $p_c=p_b-1<0$. The area enclosed per sector by either arc with its radial sides is the triangle area plus the signed segment area:
$$
 B_{\rm in}=\tfrac14+\tfrac12(-\pi/6+1/2),\qquad
 B_{\rm out}=4+\tfrac12R^2(\pi/2-1).
$$
Hence the center has area $12 B_{\rm in}=6-\pi$ and perimeter $2\pi$. Each petal has area $B_{\rm out}-B_{\rm in}$ and perimeter $6+\pi/6+R\pi/2$. There are twenty-four equilateral force triangles, of summed area $6\sqrt3$. This checks the signed-pressure convention in a case where replacing $p_i$ by $|p_i|$ on the right of (1) would be wrong.

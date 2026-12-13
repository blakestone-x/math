# Sharpness: two or three circular sides and short straight bevels

We prove that the values in the [inradius theorem](theorem.md) are best possible. Normalize the curvature bound to one. Use the notation
$$
   k=\lfloor m/2\rfloor,\quad A=k\beta<\pi,\quad
   a=\sin(A/2),\quad b=\sin(\beta/2),\quad c=\cos(A/2).
$$
We will use *closed* unit disks. The principal pieces are an intersection of two disks in the even case, or three in the odd case. Each long group of $k$ corners arises from one intersection point by a local bevel. All examples are convex, and every actual corner turns by exactly $\beta$.

## 1. The initial disks

For $m=2k$ put two centers at distance $d=2a-\epsilon$. Use $\epsilon=0$ for $k=1$ and small positive $\epsilon$ for $k\ge2$. The intersection is a lens of inradius $1-d/2$, by its width on the line of centers and the disk about their midpoint.

For $m=2k+1$ use three centers forming an isosceles triangle of side lengths $d,d,2b$, with $d,\epsilon$ as above. At $\epsilon=0$ it is acute since $a\ge b>0$; it remains acute for the indicated small $\epsilon$. Its circumradius is
$$
         R_\epsilon=\frac{d^2}{2\sqrt{d^2-b^2}}
             \ \longrightarrow\ \frac{2a^2}{\sqrt{4a^2-b^2}}=u_m<1 .
$$
The intersection has inradius $1-R_\epsilon$: the circumcenter supplies that radius. Conversely any inscribed disk of radius $s$ has center within distance $1-s$ of each triangle vertex. The maximum distance is at least $R_\epsilon$, as is seen by taking the mean of the squared distances with the positive barycentric weights of the circumcenter. This mean equals $R_\epsilon^2$ plus the squared distance to the circumcenter.

The three-disk boundary uses one arc from each circle and each pair contributes one transverse corner. Indeed put any pair at $(\pm h,0)$ and the third at $(x,y)$ with $y>0$. Let $(0,l)$ be the circumcenter. The two intersections are $(0,\pm H)$ with $H=\sqrt{1-h^2}>|l|$. The squared distances of these points to the third center minus one are $2y(l\mp H)$: one is strictly inside, the other strictly outside. Also each disk contributes an actual arc: from its center take the ray through the circumcenter, and follow it to the unit circle. This point is strictly inside the other disks by strict triangle inequality. The portions inside each other disk are short circular intervals of length less than $\pi$, so their nonempty intersection is a single interval. All of these assertions hold at $\epsilon=0$ and persist for small $\epsilon$.

At a meeting of two unit circles whose centers are $2h$ apart, the exterior turn of the intersection boundary is $2\arcsin h$, by the distance between the two outward unit normals. Thus $k=1$ needs no further work: the lens and the intersection with three equilateral centers respectively attain equality for $m=2,3$. For $k\ge2$ the two corners corresponding to the distance $d$ each tend to a turn $A$. In the lens they are the two intersections from the same center pair. In the three-disk case they come from the two long sides; the third corner already has turn $\beta$.

## 2. Exact turns on the bevel

Work in coordinates with the relevant pair of centers at $(\pm d/2,0)$ and the corner being replaced at the upper intersection. The retained arc on the right meets the point $P_+=(\epsilon/2,c)$ on the circle centered at $(-d/2,0)$, and the left arc meets $P_-=(-\epsilon/2,c)$ on the opposite circle. These are indeed on the intersection boundary: their outward unit normals are $(a,c)$ and $(-a,c)$, respectively, and each is strictly inside the other disk. In the three-disk case they remain strictly inside the third disk by the preceding calculation at $\epsilon=0$.

In the positive traversal replace the boundary portion from $P_+$ to $P_-$ by $k-1$ straight segments. For $j=1,\ldots,k-1$ let
$$
 t_j=-A/2+j\beta,\quad
 n_j=(-\sin t_j,\cos t_j),\quad
 T_j=(-\cos t_j,-\sin t_j),\qquad
 L=\frac{\epsilon}{\sum_{j=1}^{k-1}\cos t_j}.
$$
Each segment has direction $T_j$ and length $L>0$. The displacement is exactly $(-\epsilon,0)$ by symmetry. The outward normals of the incident retained arcs are given by the same formula for $n_0$ and $n_k$. Thus the replacement creates precisely $k$ turns of $\beta$ and no other junction.

These cuts are legitimate for small $\epsilon>0$. The path is strictly decreasing in the first coordinate. Every step direction satisfies $n_0\cdot T_j=-\sin(j\beta)<0$; in reverse order $n_k\cdot(-T_j)=-\sin((k-j)\beta)<0$. Thus, from either end, a point at positive path distance $s$ has squared distance to the corresponding circle center at most
$$
                          1-2s\min_{1\le j<k}\sin(j\beta)+s^2<1,
$$
since the total path length is $O(\epsilon)$ for fixed $m,\beta$. The open path lies in the interior of the original intersection; the third disk if present has strict slack throughout. The two cuts lie in disjoint small neighborhoods of the distinct limiting corners, leaving each circular side of positive length. The resulting curve is simple. It bounds a subset of the initial intersection by convexity of that intersection. It is itself convex since all smooth curvatures are nonnegative and all the corners turn left (equivalently, the tangent turns monotonically through one full turn, so every tangent is supporting).

The result has exactly $2k$ or $2k+1$ corners. Its inradius is no larger than that of the initial intersection, which tends to $1-u_m$, and is bounded below by (1) of the theorem. This proves the claimed infimum without assuming that zero-length sides are admissible. Dilating back by $1/\kappa$ proves sharpness for any positive upper curvature bound.

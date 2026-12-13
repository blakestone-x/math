# Realizing the ordered-block bounds with exact corner turns

Use [the statement and notation](theorem.md), with curvature bound one. We always use the specified positive angles exactly. When a block of total $G\in(0,\pi)$ contains $k$ successive turns, let
$$
 t_0=-G/2,\qquad t_j=t_0+\sum_{i=1}^j\beta_i\quad(1\le j\le k),
 \qquad t_k=G/2 ,
$$
renumbering within the block. Set
$$
    n(t)=(-\sin t,\cos t),\qquad T(t)=(-\cos t,-\sin t)
$$
for the outer normal and positive tangent in a local frame.

## 1. Two blocks: a strip with independently adjustable ends

For a maximizing pair $A\le B$ with $S<2\pi$ one necessarily has $B<\pi$. Otherwise $B$ has at least two corners. Split it into any two nonempty consecutive parts $B_1,B_2$. If one exceeds $A$, separating it alone increases the pair score, since the complement also exceeds $A$. Thus both are at most $A<\pi$. Now $\sin^2(B_1/2)+\sin^2(B_2/2)\ge1>\sin^2(A/2)$ since $B_1+B_2\ge\pi$, and $\sin(A/2)$ is largest. The triple would pass the acute test and improve on the pair, a contradiction.

Choose $0\le z<\sin(A/2)$, tending to $\sin(A/2)$, or set $z=\sin(A/2)$ if every minimum block is a singleton. Write $w=1-z>0$. We build an upper path from $(w,0)$ to $(-w,0)$ carrying the ordered block of total $G=A$ and a second upper path with $G=B$. Rotate the second path by $\pi$ to close the boundary in the given cyclic order. Each path is prescribed as follows.

* Follow the tangent $T(t)$ with displacement element $q(t)T(t)\,dt$ on the separate intervals $[-\pi/2,-G/2]$, $[G/2,\pi/2]$, with $q$ smooth, at least one, identically one near the ends of those intervals. The curvature is $1/q$.
* Between them perform the exact tangent jumps $t_{j-1}\to t_j$, with a small positive straight segment $\epsilon T(t_j)$ between jumps $j$ and $j+1$.

For $q\equiv1$ the sum of the curved displacements is $(-2(1-\sin(G/2)),0)$. The extra displacement required from the straight segments and additions to $q$ is
$$
                       (-2(\sin(G/2)-z),0).
$$
If the right side vanishes, this is an allowed singleton block and no change is needed. Otherwise fix a nonzero smooth nonnegative bump compactly supported in the interior of the first interval, and its reflection on the second. Adding them to $q$ with separate coefficients contributes positive multiples of the two vectors $(-h,\pm l)$, $h,l>0$, by the signs of $T$. The required vector lies in the interior of their positive cone. Subtracting the finite sum of the straight displacements keeps it in that cone for all sufficiently small $\epsilon>0$. This realizes the required endpoints exactly with $q\ge1$.

Each path is strictly decreasing in the first coordinate and lies strictly above the axis except at its ends: the vertical tangent component changes sign only from positive to negative, and the endpoint heights agree. After rotation the two paths form a Jordan curve in the strip $|x|\le w$. At their joins they are portions of the same unit circle locally, since $q=1$ near the ends and the tangents agree. These joins are smooth points, not additional corners. Every side has positive length and is $C^2$ in arclength up to its endpoints. The full tangent turns monotonically through $2\pi$, so the domain is convex. Indeed at any smooth point the displacement projected on the inward normal first increases and then decreases back to zero around the traversal, giving a supporting line there; take one-sided limits at corners.

The inradius is at most $w$, proving sharpness and, with the permitted endpoint choice, attainment. The longer block can have many corners even at attainment; the two ends of the strip need not be congruent.

For a **single corner** take $z=0$, use the same construction for its positive block, and use an unmodified lower unit semicircle as the other path. This realizes inradius one by the lower bound. With no corners take the unit disk.

## 2. Three acute blocks: unequal bevels

Take a maximizing eligible triple. At parameter zero let the three centers in counterclockwise order form the acute triangle of the score, the successive directed edges corresponding in order to the three blocks. Its circumradius $u_*<1$. The intersection of the three closed unit disks has inradius $1-u_*$: a disk of this radius about the circumcenter fits, while a disk of radius $s$ inside the intersection has center within $1-s$ of every vertex. The mean squared distance to the three vertices with the positive barycentric weights of the circumcenter is at least $u_*^2$. The same argument works for all sufficiently small perturbations of this acute triangle, replacing $u_*$ by the new circumradius.

For each directed edge the corresponding two circles have a transverse intersection on the left of the edge strictly inside the third disk; the other intersection is outside. Indeed place the two centers at $(\pm h,0)$, the third at $(x,y)$ with $y>0$ and the circumcenter at $(0,l)$. At the intersections $(0,\pm H)$, $H=\sqrt{1-h^2}>|l|$, the squared distance to the third center minus one is $2y(l\mp H)$. Each circle contributes a positive boundary arc: on the ray from its center through the circumcenter the unit point lies strictly inside the other disks by the strict triangle inequality; the permitted angular intervals for the other two disks are shorter than semicircles. At the left intersection the positive boundary changes from the first center's arc to the second's, as seen in these same coordinates. In particular the blocks occur in the required order.

At parameter zero each such intersection has turn $G$ for its block. For a small positive parameter $\epsilon$, compute the following vector separately for each block:
$$
 V=n(t_0)-n(t_k)+\epsilon\sum_{j=1}^{k-1}T(t_j).
$$
Use **lengths** $|V|$ as the three new triangle sides, with the same cyclic orientation. They tend to $2\sin(G/2)$, so the triangles exist, stay acute, and have circumradius below one. For each edge rotate its local frame to identify $V$ with that directed center difference $C_1-C_0$. These are individual rotations, not reflections. Thus the boundary path
$$
 C_0+n(t_0)\ \xrightarrow{\ \epsilon T(t_1),\ \ldots,\ \epsilon T(t_{k-1})\ }\ C_1+n(t_k)
$$
closes exactly, including when the straight sum has a transverse component. For a singleton it is simply the desired intersection. When $k>1$, the intermediate vertices and two endpoints give exactly the prescribed $k$ turns against the retained tangent directions.

To justify each cut, the open path is strictly inside both disks. Each step direction has scalar product $-\sin(t_j-t_0)<0$ with $n(t_0)$, and the reversed step has product $-\sin(t_k-t_j)<0$ with $n(t_k)$. Measured from either end, at path distance $s>0$ the squared distance to that end's center is at most $1-2s\mu+s^2<1$ for $\epsilon$ small, using the positive minimum $\mu$ of those finitely many sines. This includes the other endpoint. All steps decrease the first local coordinate since $G<\pi$. At zero the path collapses to the left intersection, strictly inside the third disk, so that disk still has strict slack. The endpoints are therefore on the allowed arcs near the intersection, one immediately before and one immediately after it in positive boundary order. The three limiting corners are distinct, so the cuts have disjoint neighborhoods and leave each circular side of positive length.

The resulting simple curve has nondecreasing tangent angle of total turn $2\pi$ (each replacement tends in total turn to its original corner, and the full turning number is one). It is convex by the same support argument. Its bounded region lies inside the original perturbed disk intersection by convexity of the latter. Its inradius is therefore no greater than one minus the perturbed circumradius, tending in the limit to $1-u_*$ as an upper bound. Together with the lower bound this proves sharpness. If all three are singletons the original unperturbed intersection itself attains the result.

## 3. Total positive turn at least a full revolution

If $S\ge2\pi$ take a convex polygon with successive exterior turns $\beta_i'=2\pi\beta_i/S\in(0,\pi)$. For instance use the support lines of the unit circle with successive outward normal gaps $\beta_i'$; all sides have positive length. If $S=2\pi$ this already uses the desired turns.

If $S>2\pi$, make the following replacements at the corners. Cut the two incident sides at equal small arclengths from the vertex. In a local frame with their connecting chord directed to the right, the incoming and outgoing tangent angles are $-\beta_i'/2,+\beta_i'/2$. Use two equal-length smooth bends. On the first, parameterized by fraction $t\in[0,1]$ of its arclength, prescribe tangent angle
$$
                \theta(t)=-\beta_i'/2
                  -\frac{\beta_i-\beta_i'}2(3t^2-2t^3).
$$
On the second prescribe $-\theta(1-t)$. The intervening positive jump is exactly $\beta_i$; both bends have curvature nonpositive and zero at their joins to the straight sides. The net displacement is horizontal by symmetry and its horizontal component per unit length is strictly positive since $\beta_i<\pi$. Choose the common length to realize the chord. The paths are graphs in the chord direction, so they are simple and meet neither retained incident ray except at the relevant end. For sufficiently small cuts their neighborhoods are disjoint and avoid all nonincident edges. Hence these are legitimate $C^2$-side replacements on a positively oriented Jordan curve.

All smooth curvatures in this construction are nonpositive. Uniform shrinking preserves the upper curvature bound and makes the inradius tend to zero. A Jordan domain has nonempty open interior, so the value zero is never attained.

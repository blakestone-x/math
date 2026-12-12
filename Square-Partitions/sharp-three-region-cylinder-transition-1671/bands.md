# The transverse crossing lemma

This is the one part of the finite-cylinder proof where we use a classification theorem. Both steps matter: first pass to an **auxiliary** long torus, then check the permitted areas there. Directly doubling the original cylinder would give a different torus and need not prove the required lower bound.

## 1. A convenient torus test

Let $D>6$. On the flat rectangular torus with periods $2,D$, partition into three measurable labels, each of area at least $11/10$. Then the least internal perimeter is $6$, and equality requires three consecutive bands with boundaries parallel to the period of length $2$.

Indeed three bands cost $6$. The existence and regularity theorem of [Morgan, Theorem 2.3, especially modified problem (4), and §2.4](https://msp.org/pjm/1994/165-2/pjm-v165-n2-p07-p.pdf#page=6) applies on this closed smooth compact surface. For finite-perimeter partitions the rectifiable current boundaries have union length $\tfrac12\sum P(E_i)$, since almost every interface has exactly two incident labels. Thus a minimizer has a representative bounded by a finite regular network. We use [Corneli, Holt, Lee, Leger, Schoenfeld and Steinhurst, Theorem 6.1](https://arxiv.org/pdf/math/0308262#page=37), allowing all relabelings. A torus with these periods is not hexagonal. Any essential simple boundary curve of a minimizer has homology along the short direction: a nonzero winding in the long direction would alone cost at least $D>6$, and a simple essential closed curve has primitive homology. Thus any chain axis has length $2$, and bands have the same short direction.

* For a standard double bubble, the two contractible lobes and their union lift to planar regions with the same areas and boundary lengths. The union is a disk, the two lobes sharing one common separating arc. Adding the three planar isoperimetric bounds and dividing by two gives at least $(2+\sqrt2)\sqrt{11\pi/10}>6$.
* In a band lens let $r$ be the radius of the two lens arcs. The area of the lens is $2r^2(\pi/3-\sqrt3/4)$, and the internal length is $4+(4\pi/3-\sqrt3)r$ by [Proposition 7.3.1](https://arxiv.org/pdf/math/0308262#page=45) after scaling. If the length is at most $6$, then $r\le2/(4\pi/3-\sqrt3)$ and the area is less than $11/10$.
* For a standard chain put $A(\theta,b)$ for the area of the circular segment of chord $b$ with half central angle $\theta$, taking $A(0,b)=0$. Its arc has length $b f(\theta)$, with $f(\theta)=\theta/\sin\theta$ and $f(0)=1$. By [§7.2, Propositions 7.2.1 and 7.2.2](https://arxiv.org/pdf/math/0308262#page=41), write the two exterior chord lengths as $u,2-u$, with corresponding half-angles $\theta_1=\pi/6-\eta,\ \theta_2=\pi/6+\eta$, $0\le\eta<\pi/6$. The first lobe has higher or equal pressure. Its two separating arcs of chord $v$ have half-angle $\eta$. In particular
$$
\begin{aligned}
I&=2u f(\theta_1)+2(2-u)f(\theta_2)+2v f(\eta),\\
V_1&=2A(\theta_1,u)+2A(\eta,v)+uv .
\end{aligned}
$$
We do not assume uniqueness of a chain with prescribed areas or infer equal pressures from equal areas.

The higher-pressure lobe has no larger exterior radius than the other, so
$$
\frac{u}{2\sin\theta_1}\le\frac{2-u}{2\sin\theta_2},
\qquad
u\le\frac{2\sin\theta_1}{\sin\theta_1+\sin\theta_2}
=1-\sqrt3\tan\eta .
$$
This also holds for equal pressure with $\eta=0,u=1$. On $[0,\pi/3]$, $f$ is increasing and convex: the reciprocal $\int_0^1\cos(t\theta)\,dt$ is positive, decreasing and concave. Since $u\le1$, the larger weight is on the larger angle. Consequently $I\ge4 f(\pi/6)+2v=4\pi/3+2v$, so $v\le3-2\pi/3<1$. The area of a minor segment increases with chord at fixed angle by scaling, and increases with angle at fixed chord by inclusion. Its height is $(v/2)\tan(\eta/2)$ for the separating segment. Thus
$$
\begin{aligned}
V_1
&\le 2A(\pi/6,1)+v^2\tan(\eta/2)+uv\\
&\le 2(\pi/6-\sqrt3/4)+v\\
&\le 3-\pi/3-\sqrt3/2<11/10 .
\end{aligned}
$$
Here $v\tan(\eta/2)\le 1-u$, and the segment-height estimate uses the enclosing rectangle. This excludes every relevant chain.

The only remaining possibility is the double band, bounded by three shortest closed geodesics, which proves the torus test.

## 2. Unwrapping a crossing face

Consider a finite polygonal partition on the cylinder $(0,1)\times(\mathbb R/H\mathbb Z)$ with three labels, length $L\le 3.001$, and a connected face of label $F$ incident to both walls in intervals. Suppose the other two labels $X,Y$ each have area at least $11/20$. Then $L\ge3$. Moreover, for any sequence of such partitions at fixed $H$ with $L\to3$ and areas converging to three positive numbers, a subsequence converges in measure to transverse strips, each label a single cyclic interval in $y$.

Join the wall intervals by a simple arc with interior in the face and endpoints interior to the wall contacts. Cutting along it opens the cylinder. More explicitly, in the covering strip $(0,1)\times\mathbb R$ use the region between a lift of the arc and its next translate by $H$. Its interior projects one-to-one onto the cut cylinder. Extend $F$ everywhere outside this region. There is no new interface on the cut and both other labels keep their areas.

Group the $X,Y$ faces by edge adjacency, ignoring the distinction between those labels for grouping only. For a connected group $G$ its $y$-projection has length at most $|G|+P(G)$, where $P$ omits the free walls. Indeed full rows cost one in area and almost every other occupied row has at least one internal endpoint. The projection is an interval up to endpoints, and $|G|\le H,\ P(G)\le L$. Translate each group independently by an integer multiple of $H$ in $y$ to bring some point of it into $[0,H)$. No interiors can overlap since their projections on the cylinder are disjoint. No new shared segment is possible between groups: it would have joined them in the cylinder already. This places every group inside $[-H-4,2H+4]$ in $y$, regardless of the winding of the chosen cut. Translating groups preserves the $X,Y$ labels and only moves their interfaces.

Reflect in $x=1$ and identify $x=0,2$. Now close the $y$-direction with period $D=10H+30$ on $[-D/2,D/2]$. Both $y$-ends have a fixed collar occupied only by $F$. Reflection introduces no seam cost at the free walls. The resulting torus partition has length $2L$, areas $2|X|,2|Y|$ and $2D-2|X|-2|Y|$, all at least $11/10$. The torus test gives $2L\ge6$.

For the limit assertion choose a subsequence with fixed label roles. Compactness in $BV$ on this fixed torus and lower semicontinuity give a limit with length at most $6$ and the limiting doubled areas for $X,Y$. The torus test forces three bands. Since the $y$-seam collar is still $F$, the $X,Y$ bands occupy consecutive ordinary intervals of widths equal to their original limiting cylinder areas. Restrict to $0<x<1$ and project these intervals modulo $H$. Their combined width is strictly less than $H$. For both labels summing the indicators over the finitely many relevant $H$-translates in this fundamental rectangle recovers the original cylinder indicators and contracts $L^1$ differences. Thus convergence gives precisely consecutive cyclic strips for $X,Y$ and their complementary strip for $F$. This step does not require that the original transverse path be straight or have a limit.

